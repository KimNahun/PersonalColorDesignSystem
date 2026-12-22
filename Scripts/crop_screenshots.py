"""Crop simulator screenshots to their content for the README.

Usage: python3 crop_screenshots.py <raw-dir> <out-dir>

Each shot is compared with raw-dir/blank.png (the gradient background alone).
Component shots keep the full width and are cut to the rows that differ from
the background (plus 20pt padding), then scaled from 3x to 2x.
Full-screen shots (overlays, the sample app) are kept whole at half size.
"""
import os
import sys

import numpy as np
from PIL import Image

FULL_SCREEN = {"modal", "bottomsheet", "actionsheet", "loadingoverlay", "app-theme-picker"}
PAD = 60           # px at 3x = 20pt
STATUS_BAR = 180   # px at 3x, ignored when finding content
HOME_BAR = 120


def main(raw, out):
    os.makedirs(out, exist_ok=True)
    blank = np.asarray(Image.open(os.path.join(raw, "blank.png")).convert("RGB")).astype(int)
    height = blank.shape[0]

    for f in sorted(os.listdir(raw)):
        name = f[:-4]
        if not f.endswith(".png") or name == "blank":
            continue
        im = Image.open(os.path.join(raw, f)).convert("RGB")
        if name in FULL_SCREEN:
            result = im.resize((im.width // 2, im.height // 2), Image.LANCZOS)
        else:
            changed = np.abs(np.asarray(im).astype(int) - blank).sum(axis=2) > 24
            changed[:STATUS_BAR, :] = False
            changed[height - HOME_BAR:, :] = False
            rows = np.where(changed.any(axis=1))[0]
            if len(rows) == 0:
                print(f"  skip {name}: nothing differs from blank")
                continue
            top, bottom = max(0, rows[0] - PAD), min(height, rows[-1] + PAD)
            crop = im.crop((0, top, im.width, bottom))
            result = crop.resize((crop.width * 2 // 3, crop.height * 2 // 3), Image.LANCZOS)
        result.save(os.path.join(out, f), optimize=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
