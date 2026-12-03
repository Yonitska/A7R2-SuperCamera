#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Length-changing replacement in resources.arsc's global string pool.

The build uses apktool -r, so resources.arsc stays binary.  The base stores the
application label in one UTF-8 global pool; `理光相机` is 12 UTF-8 bytes while
`A7R2超级相机` is longer.  A raw bytes.replace() would invalidate the pool size,
every following string offset, the resource table size and the package offset,
so this module rebuilds the pool and the table header instead.

Only the leading global pool of the pinned table is edited.  Resource IDs and
the package chunk are left byte-identical.  Styled pools are rejected.
"""
from __future__ import annotations

import argparse
import struct
import sys
from pathlib import Path

RES_TABLE_TYPE = 0x0002
RES_STRING_POOL_TYPE = 0x0001
UTF8_FLAG = 0x00000100
POOL_HEADER = 28


def _pool_info(data: bytes):
    typ, header, size = struct.unpack_from("<HHI", data, 0)
    if typ != RES_TABLE_TYPE or header != 12 or size != len(data):
        raise ValueError("not a complete resources.arsc table")
    typ, header, pool_size, count, styles, flags, strings_start, styles_start = struct.unpack_from(
        "<HHIIIIII", data, 12)
    if typ != RES_STRING_POOL_TYPE or header != POOL_HEADER:
        raise ValueError("unexpected global string pool header")
    if styles or styles_start:
        raise ValueError("styled global pools are not handled")
    if strings_start != POOL_HEADER + 4 * count:
        raise ValueError("unexpected stringsStart")
    if count == 0:
        raise ValueError("empty global pool")
    return pool_size, count, flags, strings_start


def _read_len(data: bytes, offset: int, utf8: bool):
    first = data[offset]
    if first & 0x80:
        return ((first & 0x7F) << 8) | data[offset + 1], offset + 2
    return first, offset + 1


def _decode(data: bytes, count: int, flags: int, strings_start: int):
    base = 12 + strings_start
    values, offsets = [], []
    for i in range(count):
        rel = struct.unpack_from("<I", data, 12 + POOL_HEADER + 4 * i)[0]
        offsets.append(rel)
        start = base + rel
        if flags & UTF8_FLAG:
            u16_len, p = _read_len(data, start, True)
            u8_len, p = _read_len(data, p, True)
            end = p + u8_len
            if data[end] != 0:
                raise ValueError(f"string {i} is not NUL terminated")
            text = data[p:end].decode("utf-8")
            if len(text.encode("utf-16le")) // 2 != u16_len:
                raise ValueError(f"string {i} length mismatch")
        else:
            chars, p = _read_len(data, start, False)
            end = p + 2 * chars
            if data[end:end + 2] != b"\x00\x00":
                raise ValueError(f"string {i} is not NUL terminated")
            text = data[p:end].decode("utf-16le")
        values.append(text)
    return values, offsets


def _enc_len(value: int):
    if value > 0x7F:
        return bytes([0x80 | (value >> 8), value & 0xFF])
    return bytes([value])


def _encode(text: str, flags: int) -> bytes:
    if flags & UTF8_FLAG:
        raw = text.encode("utf-8")
        units = len(text.encode("utf-16le")) // 2
        return _enc_len(units) + _enc_len(len(raw)) + raw + b"\x00"
    raw = text.encode("utf-16le")
    return _enc_len(len(raw) // 2) + raw + b"\x00\x00"


def replace_strings(path: Path, old: str, new: str, count: int | None = None) -> int:
    data = path.read_bytes()
    pool_size, string_count, flags, strings_start = _pool_info(data)
    values, offsets = _decode(data, string_count, flags, strings_start)
    hits = [i for i, value in enumerate(values) if value == old]
    if count is not None and len(hits) != count:
        raise ValueError(f"{old!r} occurs {len(hits)} times, expected {count}")
    if not hits:
        return 0

    # Check the original packing before changing any value: the check proves
    # that re-encoding the untouched strings reproduces the stored offsets.
    walked = 0
    for value, stored in zip(values, offsets):
        if walked != stored:
            raise ValueError("global string offsets are not tightly packed")
        walked += len(_encode(value, flags))
    if (strings_start + walked + 3) // 4 * 4 != pool_size:
        raise ValueError("global string area size mismatch")
    for i in hits:
        values[i] = new

    encoded = [_encode(value, flags) for value in values]
    new_offsets, position = [], 0
    for entry in encoded:
        new_offsets.append(position)
        position += len(entry)
    body = b"".join(encoded)
    raw_size = strings_start + len(body)
    padded = (raw_size + 3) // 4 * 4
    header = struct.pack("<HHIIIIII", RES_STRING_POOL_TYPE, POOL_HEADER, padded,
                         string_count, 0, flags, strings_start, 0)
    header += struct.pack(f"<{string_count}I", *new_offsets)
    pool = header + body + b"\x00" * (padded - raw_size)
    rebuilt = data[:12] + pool + data[12 + pool_size:]
    rebuilt = rebuilt[:4] + struct.pack("<I", len(rebuilt)) + rebuilt[8:]
    if len(rebuilt) < 12:
        raise AssertionError("truncated table")
    path.write_bytes(rebuilt)
    return len(hits)


def labels(path: Path, wanted=("理光相机", "A7R2超级相机")):
    data = path.read_bytes()
    pool_size, count, flags, strings_start = _pool_info(data)
    values, _ = _decode(data, count, flags, strings_start)
    return [(i, v) for i, v in enumerate(values) if v in wanted]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("arsc", type=Path)
    ap.add_argument("--old", default="理光相机")
    ap.add_argument("--new", default="A7R2超级相机")
    ap.add_argument("--count", type=int, default=None)
    ap.add_argument("--list", action="store_true")
    args = ap.parse_args()
    if args.list:
        for index, value in labels(args.arsc, (args.old, args.new)):
            print(index, value)
    if args.new != args.old:
        print(f"replaced {replace_strings(args.arsc, args.old, args.new, args.count)} strings")
    return 0


if __name__ == "__main__":
    sys.exit(main())
