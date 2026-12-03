#!/usr/bin/env python3
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Import the Film Camera LUT data into neutral JSON for this project.

This tool only reads the sibling GPL project and writes data files here:
  profiles/super_lut_profiles.json  - 10 LUT -> matrix/gamma approximations

It does not copy Java/native implementation code.  The matrix/gamma fit is
produced by the Film Camera host tool `preview-fit`, which is run as a local
build step and is not redistributed.  Keep inputs/super-luts and the generated
files local unless the rights for the source material are cleared.

Usage:
  .venv/bin/python tools/import_super_data.py
  .venv/bin/python tools/import_super_data.py --film-camera /path/to/project
"""
from __future__ import annotations

import argparse
import os
import json
import re
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_FILM = Path(os.environ.get("A7R2_FILM_CAMERA", "A7R2-Film-Camera"))

# asset, preset id, Chinese menu name, family, native fallback (style, effect)
LUTS = (
    ("FJC200.CUB", "super-fuji-c200", "富士 C200", "fujifilm", "standard", None),
    ("FJ400H.CUB", "super-fuji-400h", "富士 PRO 400H", "fujifilm", "portrait", None),
    ("FJPROV.CUB", "super-fuji-provia100f", "富士 PROVIA 100F", "fujifilm", "standard", None),
    ("ILDEL400.CUB", "super-ilford-delta400", "伊尔福 Delta 400", "ilford", "mono", "richtone-mono"),
    ("KDPOR400.CUB", "super-kodak-portra400", "柯达 Portra 400", "kodak", "portrait", None),
    ("KDULT400.CUB", "super-kodak-ultramax400", "柯达 UltraMax 400", "kodak", "standard", None),
    ("KD5207.CUB", "super-kodak-5207", "柯达 5207 电影", "kodak", "neutral", None),
    ("GR3XNEG.CUB", "super-ricoh-gr3x-neg", "理光 GR3X 负片", "ricoh", "neutral", "retro-photo"),
    ("GR3XPOS.CUB", "super-ricoh-gr3x-pos", "理光 GR3X 正片", "ricoh", "standard", None),
    ("GR4CINE.CUB", "super-ricoh-gr4-cine", "理光 GR4 电影绿", "ricoh", "neutral", None),
)


def parse_preview_prv(path: Path):
    lines = path.read_text(encoding="ascii").splitlines()
    if len(lines) < 6 or lines[0] != "SONY_PREVIEW_V2":
        raise ValueError(f"unexpected preview profile: {path}")
    matrix = [int(v) for v in lines[4].split()]
    gamma = [int(v) for v in lines[5].split()]
    if len(matrix) != 9 or len(gamma) != 1024:
        raise ValueError(f"bad preview arrays: {path}")
    if any(v < -2048 or v > 2048 for v in matrix):
        raise ValueError(f"matrix out of range: {path}")
    if any(v < 0 or v > 1023 for v in gamma):
        raise ValueError(f"gamma out of range: {path}")
    if any(a > b for a, b in zip(gamma, gamma[1:])):
        raise ValueError(f"gamma not monotone: {path}")
    return matrix, gamma


def build_lut_profiles(film: Path, preview_fit: Path):
    source = film / "local-assets" / "android-assets"
    catalog = {e["asset"]: e for e in json.loads((source / "CATALOG.JSN").read_text(encoding="utf-8"))}
    dest = ROOT / "inputs" / "super-luts"
    dest.mkdir(parents=True, exist_ok=True)
    work = ROOT / "build-local" / "super-prv"
    work.mkdir(parents=True, exist_ok=True)
    presets = []
    for asset, preset_id, name, family, mode, effect in LUTS:
        entry = catalog[asset]
        cube = source / asset
        if not cube.exists():
            raise SystemExit(f"missing LUT: {cube}")
        target = dest / asset
        if not target.exists():
            shutil.copy2(cube, target)
        prv = work / (Path(asset).stem + ".PRV")
        result = subprocess.run(
            [str(preview_fit), str(cube), entry["sha256"], str(prv)],
            check=True, capture_output=True, text=True)
        metrics = json.loads(result.stdout)
        matrix, gamma = parse_preview_prv(prv)
        # Sony's ISP expects each colour-matrix row to preserve neutral
        # luminance (row sum 1024).  The raw LUT fit does not carry that
        # constraint; fold the row deficit into the diagonal so the hardware
        # accepts the matrix instead of silently ignoring it.
        grid_matrix = [matrix[i:i + 3] for i in range(0, 9, 3)]
        for i in range(3):
            grid_matrix[i][i] += 1024 - sum(grid_matrix[i])
        matrix = [v for row in grid_matrix for v in row]
        presets.append({
            "id": preset_id,
            "name": name,
            "official_film": name,
            "source_file": asset,
            "source_sha256": entry["sha256"],
            "matrix": grid_matrix,
            "gamma": gamma,
            "matrix_fit": [row[:] for row in grid_matrix],
            "family": family,
            "guide": f"{name} / 由用户指定 3D LUT 拟合的近似；需实拍校准。",
            "native": {"mode": mode, "picture_effect": effect},
            "fit": {"grid": metrics["grid"], "mae": round(metrics["mae"], 4),
                    "p95": round(metrics["p95"], 4), "identity_mae": round(metrics["identity_mae"], 4)},
        })
    out = ROOT / "profiles" / "super_lut_profiles.json"
    out.write_text(json.dumps({
        "schema": 1,
        "source": "A7R2-Film-Camera local built-in LUT catalog (user-supplied)",
        "note": "matrix/gamma fitted by preview-fit; personal use only until source rights are cleared",
        "presets": presets,
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"wrote {out} ({len(presets)} presets)")
    for p in presets:
        print(f"  {p['id']}: grid={p['fit']['grid']} mae={p['fit']['mae']} p95={p['fit']['p95']}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--film-camera", default=str(DEFAULT_FILM))
    ap.add_argument("--preview-fit", default=None)
    args = ap.parse_args()
    film = Path(args.film_camera)
    preview_fit = Path(args.preview_fit) if args.preview_fit else film / "out" / "preview-fit-host"
    if not preview_fit.exists():
        raise SystemExit(f"missing preview-fit host tool: {preview_fit}")
    build_lut_profiles(film, preview_fit)


if __name__ == "__main__":
    main()
