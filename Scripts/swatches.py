"""Generate the color swatch PNGs in Docs/Swatches/ used by README tables.

Usage: python3 Scripts/swatches.py

Values must match Foundation/Theme/PTheme.swift and Colors/Color+Tokens.swift.
Also prints WCAG contrast of each accent against its onAccent text color.
"""
import os

from PIL import Image, ImageDraw

OUT = os.path.join(os.path.dirname(__file__), "..", "Docs", "Swatches")
BACKDROP = 0x18171E  # translucent tokens are drawn over the summer background

# accentPrimary, accentSecondary, onAccent, surface, bgTop, bgMid, bgBottom
THEMES = {
    "spring": [0xE3A08F, 0xE9BE9C, 0x2A1A15, 0x2A2220, 0x1C1715, 0x241D1A, 0x1E1917],
    "summer": [0xB7A6CC, 0xA3B7D4, 0x211B2B, 0x27252F, 0x18171E, 0x1F1D28, 0x1A1921],
    "autumn": [0xD2B470, 0xAEB47F, 0x2A2210, 0x29271F, 0x1A1913, 0x211F17, 0x1B1A14],
    "winter": [0x9CBEDB, 0x9ED3C5, 0x13212E, 0x212A34, 0x141A21, 0x19222C, 0x161D25],
}
THEME_KEYS = ["accent-primary", "accent-secondary", "on-accent", "surface", "bg-top", "bg-mid", "bg-bottom"]

WHITE, TEXT = 0xFFFFFF, 0xECEEF1
# name: (hex, alpha)
COMMON = {
    "glass-fill": (WHITE, 0.06), "glass-border": (WHITE, 0.10), "glass-selected": (WHITE, 0.11),
    "text-primary": (TEXT, 1.0), "text-secondary": (TEXT, 0.68), "text-tertiary": (TEXT, 0.48),
    "success": (0x93C4A8, 1.0), "warning": (0xDDB97E, 1.0), "destructive": (0xDE8F8F, 1.0),
    "toast-bg": (0x23262C, 0.96), "tabbar-bg": (0x14171C, 1.0), "shadow": (0x000000, 0.35),
}


def channels(h):
    return [(h >> s) & 0xFF for s in (16, 8, 0)]


def luminance(h):
    def lin(c):
        c /= 255
        return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
    r, g, b = (lin(c) for c in channels(h))
    return 0.2126 * r + 0.7152 * g + 0.0722 * b


def contrast(a, b):
    hi, lo = sorted((luminance(a), luminance(b)), reverse=True)
    return (hi + 0.05) / (lo + 0.05)


def save(name, h, alpha=1.0):
    size = 96
    c = channels(h)
    if alpha < 1.0:
        base = channels(BACKDROP)
        c = [round(c[i] * alpha + base[i] * (1 - alpha)) for i in range(3)]
    im = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    ImageDraw.Draw(im).rounded_rectangle(
        [0, 0, size - 1, size - 1], radius=20, fill=tuple(c) + (255,), outline=(255, 255, 255, 60), width=2)
    im.save(os.path.join(OUT, name + ".png"), optimize=True)


def main():
    os.makedirs(OUT, exist_ok=True)
    for theme, values in THEMES.items():
        for key, h in zip(THEME_KEYS, values):
            save(f"{theme}-{key}", h)
        print(f"{theme}: accent/onAccent {contrast(values[0], values[2]):.1f}:1, "
              f"accent on background {contrast(values[0], values[5]):.1f}:1")
    for name, (h, a) in COMMON.items():
        save(name, h, a)


if __name__ == "__main__":
    main()
