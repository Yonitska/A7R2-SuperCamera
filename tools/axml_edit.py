#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Add <uses-permission> rows to the binary AndroidManifest.xml.

apktool decodes this base with -r, so the manifest stays AXML.  The existing
axml_strings module can only change the length of one existing string.  Network,
wake-lock and Wi-Fi permissions do not exist in the base manifest, so this
module appends strings to the leading UTF-16 pool and inserts start/end element
chunks before the first <uses-feature>.

The implementation deliberately rejects anything outside the shape produced by
the pinned base APK: UTF-16 pool, no styles, standard 16-byte node headers.
"""
from __future__ import annotations

import argparse
import struct
import sys
from pathlib import Path

AXML_MAGIC = b"\x03\x00\x08\x00"
TYPE_STRING_POOL = 0x0001
TYPE_XML = 0x0003
TYPE_START_NAMESPACE = 0x0100
TYPE_END_NAMESPACE = 0x0101
TYPE_START_ELEMENT = 0x0102
TYPE_END_ELEMENT = 0x0103
TYPE_RESOURCE_MAP = 0x0180
POOL_HEADER = 28
NODE_HEADER = 16
ATTR_EXT = 20
ATTR_SIZE = 20
NO_INDEX = 0xFFFFFFFF
ANDROID_NS = "http://schemas.android.com/apk/res/android"


def _chunk_header(data: bytes, offset: int):
    typ, header, size = struct.unpack_from("<HHI", data, offset)
    if header < 8 or size < header or offset + size > len(data):
        raise ValueError(f"bad chunk at {offset:#x}: type={typ:#x} header={header} size={size}")
    return typ, header, size


def _pool(data: bytes):
    if data[:4] != AXML_MAGIC:
        raise ValueError("not a binary AXML document")
    typ, header, size = _chunk_header(data, 8)
    if typ != TYPE_STRING_POOL or header != POOL_HEADER:
        raise ValueError("leading chunk is not the expected string pool")
    count, styles, flags, strings_start, styles_start = struct.unpack_from("<IIIII", data, 16)
    if flags != 0 or styles or styles_start:
        raise ValueError("only an unstyled UTF-16 pool is handled")
    if strings_start != POOL_HEADER + 4 * count:
        raise ValueError("unexpected stringsStart")
    return size, count, strings_start


def _decode(data: bytes, count: int, strings_start: int):
    base = 8 + strings_start
    values, offsets = [], []
    for i in range(count):
        rel = struct.unpack_from("<I", data, 8 + POOL_HEADER + 4 * i)[0]
        offsets.append(rel)
        start = base + rel
        units = struct.unpack_from("<H", data, start)[0]
        end = start + 2 + 2 * units
        if data[end:end + 2] != b"\x00\x00":
            raise ValueError(f"string {i} is not NUL terminated")
        values.append(data[start + 2:end].decode("utf-16le"))
    return values, offsets


def _encode(text: str) -> bytes:
    units = text.encode("utf-16le")
    return struct.pack("<H", len(units) // 2) + units + b"\x00\x00"


def _rebuild_pool(data: bytes, values, offsets) -> bytes:
    size, old_count, old_strings_start = _pool(data)
    walked = 0
    for value, stored in zip(values, offsets):
        if walked != stored:
            raise ValueError("string offsets are not tightly packed")
        walked += len(_encode(value))
    if (old_strings_start + walked + 3) // 4 * 4 != size:
        raise ValueError("string area size mismatch")
    count = len(values)
    strings_start = POOL_HEADER + 4 * count
    encoded = [_encode(value) for value in values]
    new_offsets, position = [], 0
    for entry in encoded:
        new_offsets.append(position)
        position += len(entry)
    body = b"".join(encoded)
    pool_size = strings_start + len(body)
    padded = (pool_size + 3) // 4 * 4
    header = struct.pack("<HHIIIIII", TYPE_STRING_POOL, POOL_HEADER, padded,
                         count, 0, 0, strings_start, 0)
    header += struct.pack(f"<{count}I", *new_offsets)
    pool = header + body + b"\x00" * (padded - pool_size)
    rebuilt = data[:8] + pool + data[8 + size:]
    rebuilt = rebuilt[:4] + struct.pack("<I", len(rebuilt)) + rebuilt[8:]
    return rebuilt


def add_strings(data: bytes, additions):
    """Append unique strings, preserving every existing index."""
    size, count, strings_start = _pool(data)
    values, offsets = _decode(data, count, strings_start)
    added = []
    for value in additions:
        if value not in values and value not in added:
            added.append(value)
    if not added:
        return data
    values.extend(added)
    rebuilt = _rebuild_pool(data, values, offsets)
    return rebuilt


def _start_element(line: int, name: int, attributes):
    """One start element with attributes as (ns, name, raw, type, data)."""
    chunk_size = NODE_HEADER + ATTR_EXT + ATTR_SIZE * len(attributes)
    out = struct.pack("<HHIII", TYPE_START_ELEMENT, NODE_HEADER, chunk_size,
                      line, NO_INDEX)
    out += struct.pack("<IIHHHHHH", NO_INDEX, name, ATTR_EXT, ATTR_SIZE,
                       len(attributes), 0, 0, 0)
    for ns, attr_name, raw, data_type, data in attributes:
        out += struct.pack("<IIIHBBI", ns, attr_name, raw, 8, 0, data_type, data)
    if len(out) != chunk_size:
        raise AssertionError("start element size mismatch")
    return out


def _end_element(line: int, name: int):
    return struct.pack("<HHIII", TYPE_END_ELEMENT, NODE_HEADER, 24,
                       line, NO_INDEX) + struct.pack("<II", NO_INDEX, name)


def add_uses_permissions(data: bytes, permissions):
    """Return `data` with one <uses-permission android:name="..."> per entry."""
    strings, _ = _decode(data, *_pool(data)[1:])
    if ANDROID_NS not in strings:
        raise ValueError("manifest has no android namespace string")
    if "uses-permission" not in strings:
        raise ValueError("manifest has no uses-permission string")
    if "name" not in strings:
        raise ValueError("manifest has no name string")
    data = add_strings(data, [ANDROID_NS, "uses-permission", "name"] + list(permissions))
    _, count, strings_start = _pool(data)
    strings, _ = _decode(data, count, strings_start)
    android_ns = strings.index(ANDROID_NS)
    name_index = strings.index("name")
    element_index = strings.index("uses-permission")

    # Find the first <uses-feature> start chunk; insert before it.  If there is
    # none, insert before the manifest end element.
    insert_at = None
    line = 1
    offset = 8 + _pool(data)[0]
    while offset + NODE_HEADER <= len(data):
        typ, header, size = _chunk_header(data, offset)
        if typ == TYPE_START_ELEMENT:
            ns, name = struct.unpack_from("<II", data, offset + NODE_HEADER)
            if name < len(strings) and strings[name] == "uses-feature":
                insert_at, line = offset, struct.unpack_from("<I", data, offset + 8)[0]
                break
        if typ == TYPE_END_ELEMENT:
            ns, name = struct.unpack_from("<II", data, offset + NODE_HEADER)
            if name < len(strings) and strings[name] == "manifest":
                insert_at, line = offset, struct.unpack_from("<I", data, offset + 8)[0]
                break
        offset += size
    if insert_at is None:
        raise ValueError("could not find a manifest insertion point")

    chunks = []
    for permission in permissions:
        index = strings.index(permission)
        chunks.append(_start_element(line, element_index, [
            (android_ns, name_index, index, 0x03, index)]))
        chunks.append(_end_element(line, element_index))
    inserted = data[:insert_at] + b"".join(chunks) + data[insert_at:]
    inserted = inserted[:4] + struct.pack("<I", len(inserted)) + inserted[8:]
    _validate(inserted, permissions)
    return inserted


def _validate(data: bytes, expected):
    _, count, strings_start = _pool(data)
    strings, _ = _decode(data, count, strings_start)
    found = []
    offset = 8 + _pool(data)[0]
    while offset + NODE_HEADER <= len(data):
        typ, header, size = _chunk_header(data, offset)
        if typ == TYPE_START_ELEMENT:
            ns, name = struct.unpack_from("<II", data, offset + NODE_HEADER)
            if strings[name] == "uses-permission":
                attr_count = struct.unpack_from("<H", data, offset + 28)[0]
                attr_start = struct.unpack_from("<H", data, offset + 24)[0]
                for i in range(attr_count):
                    base = offset + NODE_HEADER + attr_start + ATTR_SIZE * i
                    attr_ns, attr_name, raw, tsize, res0, dtype, val = struct.unpack_from(
                        "<IIIHBBI", data, base)
                    if strings[attr_name] == "name" and dtype == 0x03:
                        found.append(strings[val])
        offset += size
    missing = [p for p in expected if p not in found]
    if missing:
        raise ValueError(f"permission insertion failed: {missing}")


def manifest_permissions(path: Path):
    data = path.read_bytes()
    _, count, strings_start = _pool(data)
    strings, _ = _decode(data, count, strings_start)
    result = []
    offset = 8 + _pool(data)[0]
    while offset + NODE_HEADER <= len(data):
        typ, header, size = _chunk_header(data, offset)
        if typ == TYPE_START_ELEMENT:
            ns, name = struct.unpack_from("<II", data, offset + NODE_HEADER)
            if strings[name] == "uses-permission":
                attr_count = struct.unpack_from("<H", data, offset + 28)[0]
                attr_start = struct.unpack_from("<H", data, offset + 24)[0]
                for i in range(attr_count):
                    base = offset + NODE_HEADER + attr_start + ATTR_SIZE * i
                    attr_ns, attr_name, raw, tsize, res0, dtype, val = struct.unpack_from(
                        "<IIIHBBI", data, base)
                    if strings[attr_name] == "name" and dtype == 0x03:
                        result.append(strings[val])
        offset += size
    return result


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("manifest", type=Path)
    ap.add_argument("--add", action="append", default=[], metavar="PERMISSION")
    ap.add_argument("--list", action="store_true")
    args = ap.parse_args()
    if args.add:
        data = args.manifest.read_bytes()
        args.manifest.write_bytes(add_uses_permissions(data, args.add))
    if args.list:
        for permission in manifest_permissions(args.manifest):
            print(permission)
    return 0


if __name__ == "__main__":
    sys.exit(main())
