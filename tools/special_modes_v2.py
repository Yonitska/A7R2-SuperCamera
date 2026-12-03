#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Improved night / HDR looks for sample evaluation.

Night: texture-aware shadow lift that keeps flat black sky/water black,
edge-aware denoise, gentle local contrast and highlight protection.

HDR: stronger single-frame shadow recovery, highlight roll-off, local
contrast and saturation recovery without turning the image grey.

Usage:
  .venv/bin/python tools/special_modes_v2.py --input samples/夜景 --mode night --output sim-v2
  .venv/bin/python tools/special_modes_v2.py --input samples/HDR --mode hdr --output sim-v2
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, uniform_filter

sys.path.insert(0, str(Path(__file__).resolve().parent))
from special_modes_sim import (RGB_TO_Y, from_yuv, guided_filter, load_rgb,
                               save_rgb, smoothstep, to_yuv)


def denoise(rgb: np.ndarray, amount: float) -> tuple[np.ndarray, np.ndarray]:
    """Return (denoised rgb, luma detail before base split)."""
    if amount <= 0:
        return rgb, rgb @ RGB_TO_Y
    yuv = to_yuv(rgb)
    y = yuv[..., 0]
    base = gaussian_filter(y, sigma=1.1, mode="reflect")
    edge = np.abs(y - base)
    keep = np.exp(-(edge / 0.045) ** 2)
    yuv[..., 0] = y + (base - y) * (amount * 0.75 * keep)
    for channel in (1, 2):
        smooth = gaussian_filter(yuv[..., channel], sigma=1.5 * amount, mode="reflect")
        shadow = np.clip((0.55 - y) / 0.55, 0.0, 1.0)
        yuv[..., channel] = yuv[..., channel] * (1 - shadow * amount * 0.55) + \
            smooth * (shadow * amount * 0.55)
    return np.clip(from_yuv(yuv), 0.0, 1.0), yuv[..., 0]


def tone(rgb: np.ndarray, strength: float, mode: str) -> np.ndarray:
    strength = float(np.clip(strength, 0.0, 1.0))
    den = 0.55 if mode == "night" else 0.38
    work, y_dn = denoise(rgb, den * strength)
    yuv = to_yuv(work)
    y = yuv[..., 0]
    height, width = y.shape
    radius = max(10, min(height, width) // 55)
    base = guided_filter(y, y, radius, 0.018 ** 2)
    detail = y - base

    # Texture mask: lift structured shadows (foliage, structures) more than
    # flat black sky/water, which keeps night blacks from turning grey.
    texture = gaussian_filter(np.abs(detail), sigma=2.0, mode="reflect")
    texture_mask = np.clip(texture / 0.030, 0.0, 1.0)
    shadow = np.clip((0.58 - base) / 0.58, 0.0, 1.0) ** 1.15
    floor = 0.30 if mode == "night" else 0.55
    lift_mask = shadow * (floor + (1.0 - floor) * texture_mask)
    if mode == "night":
        # Keep flat black sky/water black; only lift structured shadows.
        lift_mask = lift_mask * smoothstep(0.020, 0.100, base)
    else:
        lift_mask = lift_mask * smoothstep(0.003, 0.035, base)

    lift = (0.42 if mode == "night" else 0.85) * strength
    exponent = 1.35 if mode == "night" else 1.20
    base2 = base + lift * lift_mask * (1.0 - base) ** exponent

    if mode == "hdr":
        # Roll off the shoulder; single-frame HDR cannot recover clipped sky,
        # but it should not look like a flat white hole either.
        shoulder = smoothstep(0.62, 1.0, base2)
        base2 = base2 - 0.16 * strength * shoulder * base2
        # Local contrast on the lifted base, limited to shadow/midtone areas.
        radius_c = max(6, min(height, width) // 140)
        local = base2 - gaussian_filter(base2, sigma=radius_c, mode="reflect")
        base2 = base2 + local * 0.30 * strength * (0.35 + 0.65 * lift_mask)
    else:
        shoulder = smoothstep(0.78, 1.0, base2)
        base2 = base2 - 0.08 * strength * shoulder * base2
        radius_c = max(6, min(height, width) // 160)
        local = base2 - gaussian_filter(base2, sigma=radius_c, mode="reflect")
        base2 = base2 + local * 0.20 * strength * lift_mask

    detail_gain = 1.0 + (0.25 if mode == "hdr" else 0.12) * strength * lift_mask
    y2 = np.clip(base2 + detail * detail_gain, 0.0, 1.0)

    # Saturation recovery; keep bright coloured lights from shifting.
    hi = smoothstep(0.75, 1.0, y2)
    sat = 1.0 + ((0.10 if mode == "hdr" else 0.05) * (1.0 - hi)
                 + (0.18 if mode == "hdr" else 0.05) * lift_mask) * strength
    yuv[..., 0] = y2
    yuv[..., 1:] *= sat[..., None]

    out = np.clip(from_yuv(yuv), 0.0, 1.0)
    blend = (0.88 if mode == "night" else 0.90) * strength
    return out * blend + work * (1.0 - blend)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", type=Path, required=True)
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--mode", choices=("night", "hdr"), required=True)
    ap.add_argument("--strength", type=float, default=0.7)
    ap.add_argument("--max-size", type=int, default=1600)
    args = ap.parse_args()
    strength = args.strength / 100.0 if args.strength > 1.0 else args.strength
    paths = sorted(args.input.iterdir()) if args.input.is_dir() else [args.input]
    for path in paths:
        if path.suffix.lower() not in (".jpg", ".jpeg", ".png", ".tif", ".tiff"):
            continue
        rgb = load_rgb(path, args.max_size)
        out = tone(rgb, strength, args.mode)
        target = args.output / f"{path.stem}-{args.mode}-v2.jpg"
        save_rgb(out, target)
        print(f"{target}  {rgb.shape[1]}x{rgb.shape[0]}  {args.mode} {strength:.2f}")


if __name__ == "__main__":
    main()
