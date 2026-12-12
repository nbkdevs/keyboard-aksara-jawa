#!/usr/bin/env python3
"""Draw icons (16/32/48/128), 300x300 logo into extension/src/icons and store/."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
ROOT = Path(__file__).resolve().parent.parent
FONT = str(ROOT / "extension/src/fonts/NotoSansJavanese-Regular.ttf")
BROWN, GOLD, GOLD2 = (74, 44, 23), (200, 150, 46), (232, 193, 104)

def icon(size):
    S = size * 4
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle([0, 0, S - 1, S - 1], radius=S // 5, fill=BROWN)
    if size >= 32:
        m = S // 14
        d.rounded_rectangle([m, m, S - 1 - m, S - 1 - m], radius=S // 6, outline=GOLD, width=max(2, S // 60))
    # keyboard keys hint (bottom row) for larger sizes
    f = ImageFont.truetype(FONT, int(S * 0.62))
    txt = "\uA9B2"
    bb = d.textbbox((0, 0), txt, font=f)
    w, h = bb[2] - bb[0], bb[3] - bb[1]
    d.text(((S - w) / 2 - bb[0], (S - h) / 2 - bb[1] - S * 0.02), txt, font=f, fill=GOLD2)
    return im.resize((size, size), Image.LANCZOS)

out = ROOT / "extension/src/icons"; out.mkdir(parents=True, exist_ok=True)
for s in (16, 32, 48, 128):
    icon(s).save(out / f"icon-{s}.png")
(ROOT / "store").mkdir(exist_ok=True)
# 300x300 logo: opaque (no alpha) on warm background
logo = icon(300)
bg = Image.new("RGB", (300, 300), (251, 243, 226))
bg.paste(logo.resize((260, 260), Image.LANCZOS), (20, 20), logo.resize((260, 260), Image.LANCZOS))
bg.save(ROOT / "store/logo-300x300.png")
