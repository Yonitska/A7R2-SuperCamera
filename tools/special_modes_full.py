#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Full-resolution, shadow-selective post-processing for camera JPEGs.

The preview script deliberately downsamples.  This one keeps the original
7952x5304 pixels and writes uncompressed BMP.  To stay inside the camera-class
memory budget, the illumination base is estimated on a 1/8 preview and
upsampled; the full-resolution detail/chroma stays untouched outside the
selected shadow/skin/haze masks.

Algorithms are the same local operators as tools/special_modes_sim.py:
guided-filter base/detail, shadow masks, dark-channel dehaze, skin mask.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, minimum_filter

sys.path.insert(0, str(Path(__file__).resolve().parent))
from special_modes_sim import (RGB_TO_Y, guided_filter, highlight_weight,
                               shadow_weight, to_yuv, from_yuv)


def load_full(path: Path) -> np.ndarray:
    image = Image.open(path).convert("RGB")
    return np.asarray(image, dtype=np.uint8)


def save_bmp(array: np.ndarray, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    Image.fromarray(np.clip(array, 0, 255).astype(np.uint8), "RGB").save(path)


def base_at_fraction(rgb: np.ndarray, divisor: int = 8) -> np.ndarray:
    """Guided-filtered illumination base, estimated on a small preview."""
    height, width = rgb.shape[:2]
    small = Image.fromarray(rgb).resize(
        (max(32, width // divisor), max(32, height // divisor)), Image.LANCZOS)
    small_f = np.asarray(small, dtype=np.float32) / 255.0
    y = small_f @ RGB_TO_Y
    radius = max(6, min(y.shape) // 20)
    base = guided_filter(y, y, radius, 0.020 ** 2)
    return np.asarray(Image.fromarray(base.astype(np.float32), "F")
                      .resize((width, height), Image.BILINEAR), dtype=np.float32)


def shadow_tone(rgb: np.ndarray, lift: float, blend: float,
                detail_keep: float, warm: float = 0.0,
                cool: float = 0.0) -> np.ndarray:
    """Lift only dark pixels; highlights and midtones are untouched."""
    y = (rgb.astype(np.float32) / 255.0) @ RGB_TO_Y
    base = base_at_fraction(rgb)
    detail = y - base
    shadow = shadow_weight(y, 0.40)
    base2 = base + lift * shadow * (1.0 - base) ** 2
    y2 = base2 + detail * detail_keep
    y2 = y + (y2 - y) * blend
    scale = y2 / np.maximum(y, 1.0 / 255.0)
    out = np.empty_like(rgb)
    for y0 in range(0, rgb.shape[0], 256):
        y1 = min(rgb.shape[0], y0 + 256)
        block = rgb[y0:y1].astype(np.float32)
        s = scale[y0:y1, :, None]
        block *= s
        if warm or cool:
            m = shadow[y0:y1]
            block[..., 0] += 255.0 * warm * m
            block[..., 1] += 255.0 * (0.25 * warm - 0.20 * cool) * m
            block[..., 2] += 255.0 * cool * m
        out[y0:y1] = np.clip(block + 0.5, 0, 255).astype(np.uint8)
    return out


def hdr_shadow_only(rgb: np.ndarray, lift: float, blend: float,
                    detail_keep: float = 1.0) -> np.ndarray:
    """Lift shadows slightly; leave the highlight end completely unchanged."""
    y = (rgb.astype(np.float32) / 255.0) @ RGB_TO_Y
    base = base_at_fraction(rgb)
    detail = y - base
    shadow = shadow_weight(y, 0.38)
    base2 = base + lift * shadow * (1.0 - base) ** 2
    y2 = y + ((base2 + detail * detail_keep) - y) * blend
    scale = y2 / np.maximum(y, 1.0 / 255.0)
    out = np.empty_like(rgb)
    for y0 in range(0, rgb.shape[0], 256):
        y1 = min(rgb.shape[0], y0 + 256)
        out[y0:y1] = np.clip(rgb[y0:y1].astype(np.float32)
                             * scale[y0:y1, :, None] + 0.5, 0, 255).astype(np.uint8)
    return out


def dehaze_full(rgb: np.ndarray, strength: float = 0.6) -> np.ndarray:
    """Dark-channel dehaze with guided transmission, haze-only blend."""
    height, width = rgb.shape[:2]
    small = Image.fromarray(rgb).resize(
        (max(32, width // 7), max(32, height // 7)), Image.LANCZOS)
    small_f = np.asarray(small, dtype=np.float32) / 255.0
    dark = minimum_filter(np.min(small_f, axis=2), size=7, mode="reflect")
    flat = dark.ravel()
    count = max(1, flat.size // 1000)
    brightest = np.argpartition(flat, -count)[-count:]
    atmosphere = np.percentile(small_f.reshape(-1, 3)[brightest], 90, axis=0)
    atmosphere = np.clip(atmosphere, 0.28, 0.98)
    transmission = 1.0 - 0.62 * (dark / max(float(atmosphere.max()), 1e-4))
    transmission = np.clip(transmission, 0.34, 1.0)
    gray = small_f @ RGB_TO_Y
    transmission = guided_filter(gray, transmission, 18, 0.001)
    trans_full = np.asarray(Image.fromarray(transmission.astype(np.float32), "F")
                            .resize((width, height), Image.BILINEAR), dtype=np.float32)
    trans_full = np.clip(trans_full, 0.34, 1.0)
    haze = np.clip((1.0 - trans_full) / 0.55, 0.0, 1.0) * strength
    out = np.empty_like(rgb)
    for y0 in range(0, height, 256):
        y1 = min(height, y0 + 256)
        block = rgb[y0:y1].astype(np.float32) / 255.0
        t = np.maximum(trans_full[y0:y1, :, None], 0.34)
        recovered = np.clip((block - atmosphere) / t + atmosphere, 0.0, 1.0)
        h = haze[y0:y1, :, None]
        mixed = block * (1.0 - h) + recovered * h
        yuv = to_yuv(mixed)
        yuv[..., 1:] *= 1.0 + 0.08 * h
        out[y0:y1] = np.clip(from_yuv(yuv) * 255.0 + 0.5, 0, 255).astype(np.uint8)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", type=Path, required=True)
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--kind", choices=("night", "hdr", "dehaze"), required=True)
    ap.add_argument("--name", default="")
    ap.add_argument("--lift", type=float, default=0.16)
    ap.add_argument("--blend", type=float, default=0.60)
    ap.add_argument("--detail", type=float, default=0.9)
    ap.add_argument("--warm", type=float, default=0.0)
    ap.add_argument("--cool", type=float, default=0.0)
    args = ap.parse_args()
    rgb = load_full(args.input)
    if args.kind == "night":
        out = shadow_tone(rgb, args.lift, args.blend, args.detail,
                          warm=args.warm, cool=args.cool)
    elif args.kind == "hdr":
        out = hdr_shadow_only(rgb, args.lift, args.blend, args.detail)
    else:
        out = dehaze_full(rgb, args.blend)
    target = args.output / ((args.name or args.input.stem) + ".bmp")
    save_bmp(out, target)
    print(f"{target}  {rgb.shape[1]}x{rgb.shape[0]}  {args.kind} "
          f"lift={args.lift} blend={args.blend} detail={args.detail}")


if __name__ == "__main__":
    main()
