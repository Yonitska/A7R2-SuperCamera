#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Offline simulator for the four post-capture looks.

These are the algorithms intended for the in-camera post-processing stage:
  night    - lift shadows, compress highlights, edge-aware denoise
  dehaze   - dark-channel transmission estimate, clarity and saturation
  portrait - skin-mask smoothing with edge protection and a warm balance
  hdr      - intra-frame shadow lift + highlight rolloff + local contrast

No camera code is touched here.  Run on sample images first, tune the
parameters, then port the accepted values to the native/Java pipeline.

Examples:
  .venv/bin/python tools/special_modes_sim.py --input samples --output sim-out
  .venv/bin/python tools/special_modes_sim.py --input one.jpg --output sim-out --mode night --strength 70
  .venv/bin/python tools/special_modes_sim.py --synthetic --output sim-out
"""
from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy.ndimage import gaussian_filter, minimum_filter, uniform_filter

# Rec. 601, matching the camera's JPEG YCbCr.
RGB_TO_Y = np.array([0.299, 0.587, 0.114], dtype=np.float32)
YUV_FROM_RGB = np.array([
    [0.299, 0.587, 0.114],
    [-0.168736, -0.331264, 0.5],
    [0.5, -0.418688, -0.081312],
], dtype=np.float32)
RGB_FROM_YUV = np.linalg.inv(YUV_FROM_RGB).astype(np.float32)


def load_rgb(path: Path, max_size: int = 0) -> np.ndarray:
    image = Image.open(path).convert("RGB")
    if max_size and max(image.size) > max_size:
        scale = max_size / float(max(image.size))
        image = image.resize((max(1, int(image.width * scale)),
                              max(1, int(image.height * scale))), Image.LANCZOS)
    return np.asarray(image, dtype=np.float32) / 255.0


def save_rgb(array: np.ndarray, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    image = Image.fromarray(np.clip(array * 255.0 + 0.5, 0, 255).astype(np.uint8), "RGB")
    image.save(path, quality=95, subsampling=0)


def to_yuv(rgb: np.ndarray) -> np.ndarray:
    return rgb @ YUV_FROM_RGB.T


def from_yuv(yuv: np.ndarray) -> np.ndarray:
    return yuv @ RGB_FROM_YUV.T


def luminance(rgb: np.ndarray) -> np.ndarray:
    return rgb @ RGB_TO_Y


def mix(a: np.ndarray, b: np.ndarray, amount: float) -> np.ndarray:
    return a * (1.0 - amount) + b * amount


def smoothstep(edge0: float, edge1: float, x: np.ndarray) -> np.ndarray:
    t = np.clip((x - edge0) / max(edge1 - edge0, 1e-6), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)


def shadow_weight(y: np.ndarray, low: float = 0.48) -> np.ndarray:
    return np.clip((low - y) / max(low, 1e-6), 0.0, 1.0) ** 1.35


def highlight_weight(y: np.ndarray, high: float = 0.62) -> np.ndarray:
    return np.clip((y - high) / max(1.0 - high, 1e-6), 0.0, 1.0) ** 1.35


def guided_filter(guide: np.ndarray, source: np.ndarray, radius: int,
                  eps: float) -> np.ndarray:
    """He et al. guided filter, O(N) box-filter implementation."""
    size = max(3, radius * 2 + 1)
    mean_g = uniform_filter(guide, size=size, mode="reflect")
    mean_s = uniform_filter(source, size=size, mode="reflect")
    corr_g = uniform_filter(guide * guide, size=size, mode="reflect")
    corr_gs = uniform_filter(guide * source, size=size, mode="reflect")
    var_g = corr_g - mean_g * mean_g
    cov_gs = corr_gs - mean_g * mean_s
    a = cov_gs / (var_g + eps)
    b = mean_s - a * mean_g
    return uniform_filter(a, size=size, mode="reflect") * guide + \
        uniform_filter(b, size=size, mode="reflect")


def tone_curve(y: np.ndarray, lift: float, compress: float) -> np.ndarray:
    """Shadow lift and highlight rolloff on a 0..1 luma plane."""
    y = np.clip(y, 0.0, 1.0)
    # Raised blacks: strongest at black, zero at white.
    y = y + lift * (1.0 - y) ** 2
    # Compressed highlights: strongest at white, zero at black.
    y = y - compress * y ** 3
    # Keep a soft shoulder instead of a hard clip.
    y = np.where(y > 0.82, 0.82 + (y - 0.82) * 0.55, y)
    return np.clip(y, 0.0, 1.0)


def edge_aware_smooth(plane: np.ndarray, sigma: float, amount: float,
                      edge_scale: float) -> np.ndarray:
    base = gaussian_filter(plane, sigma=sigma, mode="reflect")
    edge = np.abs(plane - base)
    keep = np.exp(-(edge / max(edge_scale, 1e-4)) ** 2)
    return plane + (base - plane) * (amount * keep)


def denoise(rgb: np.ndarray, strength: float) -> np.ndarray:
    """Edge-aware luma smoothing plus chroma averaging, strength 0..1."""
    if strength <= 0:
        return rgb
    yuv = to_yuv(rgb)
    y = yuv[..., 0]
    yuv[..., 0] = edge_aware_smooth(y, sigma=1.4, amount=0.75 * strength,
                                    edge_scale=0.055)
    for channel in (1, 2):
        yuv[..., channel] = gaussian_filter(yuv[..., channel],
                                            sigma=1.6 * strength, mode="reflect")
    return np.clip(from_yuv(yuv), 0.0, 1.0)


def local_contrast(y: np.ndarray, amount: float, radius: int = 9) -> np.ndarray:
    base = uniform_filter(y, size=radius, mode="reflect")
    return np.clip(y + (y - base) * amount, 0.0, 1.0)


def night(rgb: np.ndarray, strength: float = 0.7) -> np.ndarray:
    """Lift only the dark regions and denoise there; keep highlights and
    midtone contrast untouched. Local base/detail split with a guided filter."""
    yuv = to_yuv(rgb)
    y = yuv[..., 0]
    radius = max(8, min(rgb.shape[0], rgb.shape[1]) // 60)
    base = guided_filter(y, y, radius, 0.018 ** 2)
    detail = y - base
    shadow = shadow_weight(y, 0.40)
    base2 = base + 0.22 * strength * shadow * (1.0 - base) ** 2
    yuv[..., 0] = np.clip(base2 + detail * 0.92, 0.0, 1.0)
    smooth = guided_filter(yuv[..., 0], yuv[..., 0], 2, 0.006 ** 2)
    yuv[..., 0] += (smooth - yuv[..., 0]) * shadow * 0.55 * strength
    for channel in (1, 2):
        smooth_c = guided_filter(yuv[..., 0], yuv[..., channel], 3, 0.010 ** 2)
        yuv[..., channel] += (smooth_c - yuv[..., channel]) * shadow * 0.45 * strength
    out = np.clip(from_yuv(yuv), 0.0, 1.0)
    return mix(rgb, out, 0.65 * strength)


def dark_channel(rgb: np.ndarray, radius: int = 7) -> np.ndarray:
    return minimum_filter(np.min(rgb, axis=2), size=radius, mode="reflect")


def dehaze(rgb: np.ndarray, strength: float = 0.7) -> np.ndarray:
    """Dark-channel prior with guided transmission and a haze-only mask."""
    height, width = rgb.shape[:2]
    scale = max(1, min(height, width) // 700)
    small = rgb[::scale, ::scale]
    dark = minimum_filter(np.min(small, axis=2), size=7, mode="reflect")
    flat = dark.ravel()
    count = max(1, flat.size // 1000)
    brightest = np.argpartition(flat, -count)[-count:]
    atmosphere = np.percentile(small.reshape(-1, 3)[brightest], 90, axis=0)
    atmosphere = np.clip(atmosphere, 0.28, 0.98)
    transmission = 1.0 - 0.62 * (dark / max(float(atmosphere.max()), 1e-4))
    transmission = np.clip(transmission, 0.34, 1.0)
    gray = small @ RGB_TO_Y
    transmission = guided_filter(gray, transmission, 18, 0.001)
    trans_full = np.asarray(Image.fromarray(transmission.astype(np.float32), "F")
                            .resize((width, height), Image.BILINEAR),
                            dtype=np.float32)
    trans_full = np.clip(trans_full, 0.34, 1.0)[..., None]
    recovered = (rgb - atmosphere) / trans_full + atmosphere
    recovered = np.clip(recovered, 0.0, 1.0)
    haze = np.clip((1.0 - trans_full[..., 0]) / 0.55, 0.0, 1.0)[..., None]
    out = mix(rgb, recovered, strength * haze)
    yuv = to_yuv(out)
    yuv[..., 1:] *= 1.0 + 0.08 * strength * haze
    out = np.clip(from_yuv(yuv), 0.0, 1.0)
    return out


def skin_mask(rgb: np.ndarray) -> np.ndarray:
    yuv = to_yuv(rgb)
    y, u, v = yuv[..., 0], yuv[..., 1], yuv[..., 2]
    # Broad full-range skin envelope; deliberately conservative.
    mask = ((y > 0.16) & (y < 0.94) & (u > -0.19) & (u < 0.05) &
            (v > 0.03) & (v < 0.24)).astype(np.float32)
    mask = gaussian_filter(mask, sigma=2.0, mode="reflect")
    return np.clip(mask, 0.0, 1.0)


def portrait(rgb: np.ndarray, strength: float = 0.65) -> np.ndarray:
    """Skin-only guided smoothing with texture retention."""
    yuv = to_yuv(rgb)
    y = yuv[..., 0]
    mask = skin_mask(rgb)
    radius = max(4, min(rgb.shape[0], rgb.shape[1]) // 320)
    base = guided_filter(y, y, radius, 0.015 ** 2)
    detail = y - base
    smooth = base + detail * 0.42
    yuv[..., 0] = y + (smooth - y) * mask * strength
    for channel in (1, 2):
        smooth_c = guided_filter(y, yuv[..., channel], radius, 0.020 ** 2)
        yuv[..., channel] += (smooth_c - yuv[..., channel]) * mask * 0.35 * strength
    yuv[..., 1] += 0.004 * strength * mask
    yuv[..., 2] += 0.006 * strength * mask
    out = np.clip(from_yuv(yuv), 0.0, 1.0)
    return mix(rgb, out, 0.90 * strength)


def hdr(rgb: np.ndarray, strength: float = 0.7) -> np.ndarray:
    """Selective shadow lift + highlight rolloff with midtone protection."""
    yuv = to_yuv(rgb)
    y = yuv[..., 0]
    radius = max(12, min(rgb.shape[0], rgb.shape[1]) // 45)
    base = guided_filter(y, y, radius, 0.020 ** 2)
    detail = y - base
    shadow = shadow_weight(y, 0.40)
    highlight = highlight_weight(base, 0.66)
    base2 = base + 0.26 * strength * shadow * (1.0 - base) ** 2
    base2 = base2 - 0.12 * strength * highlight * base * base
    yuv[..., 0] = np.clip(base2 + detail * 0.98, 0.0, 1.0)
    yuv[..., 1:] *= 1.0 + 0.02 * strength * shadow[..., None]
    out = np.clip(from_yuv(yuv), 0.0, 1.0)
    return mix(rgb, out, 0.75 * strength)


MODES = {
    "night": night,
    "dehaze": dehaze,
    "portrait": portrait,
    "hdr": hdr,
}


def synthetic_scene(size: tuple[int, int] = (1200, 800)) -> np.ndarray:
    """A useful smoke-test scene: gradient sky, dark foreground, skin patch."""
    width, height = size
    x = np.linspace(0, 1, width, dtype=np.float32)[None, :]
    y = np.linspace(0, 1, height, dtype=np.float32)[:, None]
    sky = np.stack([
        0.10 + 0.45 * y + 0.10 * x,
        0.16 + 0.55 * y + 0.05 * x,
        0.28 + 0.62 * y - 0.05 * x,
    ], axis=2)
    image = np.clip(sky, 0, 1)
    # Dark foreground with a warm highlight.
    image[int(height * 0.62):, :, :] *= np.array([0.18, 0.16, 0.14], np.float32)
    # Skin-toned oval.
    yy, xx = np.mgrid[0:height, 0:width]
    oval = (((xx - width * 0.5) / (width * 0.10)) ** 2 +
            ((yy - height * 0.40) / (height * 0.18)) ** 2) < 1.0
    image[oval] = np.array([0.72, 0.55, 0.44], np.float32)
    # Noise in the shadows.
    rng = np.random.default_rng(7)
    image += rng.normal(0, 0.02, image.shape).astype(np.float32)
    return np.clip(image, 0, 1)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", type=Path, help="image file or directory")
    ap.add_argument("--output", type=Path, default=Path("sim-out"))
    ap.add_argument("--mode", choices=("all",) + tuple(MODES), default="all")
    ap.add_argument("--strength", type=float, default=0.7, help="0..100 or 0..1")
    ap.add_argument("--max-size", type=int, default=2400,
                    help="downscale the long edge for the preview simulation (0 = full size)")
    ap.add_argument("--synthetic", action="store_true", help="run a generated test scene")
    args = ap.parse_args()
    strength = args.strength / 100.0 if args.strength > 1.0 else args.strength
    strength = float(np.clip(strength, 0.0, 1.0))
    modes = list(MODES) if args.mode == "all" else [args.mode]

    jobs: list[tuple[str, np.ndarray]] = []
    if args.synthetic:
        jobs.append(("synthetic", synthetic_scene()))
    if args.input:
        if args.input.is_dir():
            for path in sorted(args.input.iterdir()):
                if path.suffix.lower() in (".jpg", ".jpeg", ".png", ".tif", ".tiff"):
                    jobs.append((path.stem, load_rgb(path, args.max_size)))
        else:
            jobs.append((args.input.stem, load_rgb(args.input, args.max_size)))
    if not jobs:
        raise SystemExit("give --input or --synthetic")

    for name, rgb in jobs:
        for mode in modes:
            out = MODES[mode](rgb, strength)
            target = args.output / f"{name}-{mode}.jpg"
            save_rgb(out, target)
            print(f"{target}  {rgb.shape[1]}x{rgb.shape[0]}  {mode} {strength:.2f}")


if __name__ == "__main__":
    main()
