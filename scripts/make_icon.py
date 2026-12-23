#!/usr/bin/env python3
"""Usage: python3 scripts/make_icon.py plugins/ai-build-kit/.claude-plugin/icon.png

Draw the AI Build Kit plugin icon: 1024x1024 PNG (drawn at 4x, then downscaled for smooth edges)."""

import sys

from PIL import Image, ImageDraw

OUT = sys.argv[1]
S = 4096  # draw size; final = 1024
img = Image.new("RGB", (S, S))
px = img.load()

# Diagonal gradient: deep indigo (top-left) -> violet (bottom-right)
a, b = (30, 27, 75), (109, 40, 217)
for y in range(S):
    for x in range(0, S, 4):
        t = (x + y) / (2 * S - 2)
        c = tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))
        for dx in range(4):
            px[x + dx, y] = c

d = ImageDraw.Draw(img)
u = S / 16  # grid unit

# Three ascending blocks (plan -> build -> launch), bottom-aligned
base = 12.0 * u
w, gap, r = 2.9 * u, 0.45 * u, 0.55 * u
heights = [2.6 * u, 4.6 * u, 6.6 * u]
fills = [(199, 210, 254), (224, 231, 255), (255, 255, 255)]
x0 = 3.0 * u
for i, (h, f) in enumerate(zip(heights, fills, strict=True)):
    left = x0 + i * (w + gap)
    d.rounded_rectangle([left, base - h, left + w, base], radius=r, fill=f)

# Four-point sparkle (AI) above the tallest block
cx, cy, R, k = 11.6 * u, 3.4 * u, 1.55 * u, 0.32 * u
d.polygon(
    [
        (cx, cy - R),
        (cx + k, cy - k),
        (cx + R, cy),
        (cx + k, cy + k),
        (cx, cy + R),
        (cx - k, cy + k),
        (cx - R, cy),
        (cx - k, cy - k),
    ],
    fill=(250, 204, 21),
)

# Ground line
d.rounded_rectangle(
    [3.0 * u, base + 0.6 * u, 13.0 * u, base + 1.05 * u], radius=0.22 * u, fill=(165, 180, 252)
)

img.resize((1024, 1024), Image.LANCZOS).save(OUT, "PNG", optimize=True)
print("saved", OUT)
