#!/usr/bin/env python3
"""Chrome theme 'Batik': kawung pattern, brown/gold. Writes theme/batik/{manifest.json,images/*} and release zip."""
import json, zipfile, os
from pathlib import Path
from PIL import Image, ImageDraw
ROOT = Path(__file__).resolve().parent.parent
T = ROOT / "theme/batik"; IMG = T / "images"; IMG.mkdir(parents=True, exist_ok=True)
SOGA = (59, 35, 20); DEEP = (43, 26, 14); GOLD = (200, 150, 46); CREAM = (251, 243, 226)

def kawung(w, h, base, line, cell=96, width=2, glow=None):
    S = 2
    im = Image.new("RGB", (w * S, h * S), base); d = ImageDraw.Draw(im)
    c = cell * S
    for gy in range(-1, h * S // (c // 2) + 3):
        for gx in range(-1, w * S // c + 2):
            cx, cy = gx * c + (c // 2 if gy % 2 else 0), gy * c // 2 * 1
            cy = gy * (c // 2)
            r = c // 2
            for dx, dy in ((0, -r // 2), (0, r // 2), (-r // 2, 0), (r // 2, 0)):
                ex, ey = cx + dx, cy + dy
                if dx == 0:
                    box = [ex - r // 4, ey - r // 2 + 0, ex + r // 4, ey + r // 2]
                else:
                    box = [ex - r // 2, ey - r // 4, ex + r // 2, ey + r // 4]
                d.ellipse(box, outline=line, width=width * S)
            d.ellipse([cx - 3 * S, cy - 3 * S, cx + 3 * S, cy + 3 * S], fill=glow or line)
    return im.resize((w, h), Image.LANCZOS)

def mix(a, b, t): return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))

kawung(1920, 128, SOGA, mix(SOGA, GOLD, 0.30), cell=64, width=1).save(IMG / "theme_frame.png")
kawung(1920, 128, mix(SOGA, (0, 0, 0), 0.25), mix(SOGA, GOLD, 0.18), cell=64, width=1).save(IMG / "theme_frame_inactive.png")
# toolbar: cream with fine gold hairline at the bottom
tb = Image.new("RGB", (1920, 64), CREAM); ImageDraw.Draw(tb).line([(0, 63), (1920, 63)], fill=GOLD, width=2); tb.save(IMG / "theme_toolbar.png")
kawung(1920, 128, mix(SOGA, GOLD, 0.10), mix(SOGA, GOLD, 0.35), cell=64, width=1).save(IMG / "theme_tab_background.png")
ntp = kawung(1920, 1080, DEEP, mix(DEEP, GOLD, 0.30), cell=160, width=2)
# soft vignette
v = Image.new("L", (1920, 1080), 0); vd = ImageDraw.Draw(v)
for i in range(60):
    vd.rectangle([i * 6, i * 4, 1920 - i * 6, 1080 - i * 4], outline=int(255 * (1 - i / 60) * 0.0 + i * 1.2))
ntp.save(IMG / "theme_ntp_background.png")

manifest = {
    "manifest_version": 3, "name": "Batik", "version": "1.0.0",
    "description": "Tema bernuansa batik: cokelat soga dengan emas dan pola kawung yang tenang untuk jendela dan tab baru.",
    "theme": {
        "images": {"theme_frame": "images/theme_frame.png", "theme_frame_inactive": "images/theme_frame_inactive.png",
                   "theme_toolbar": "images/theme_toolbar.png", "theme_tab_background": "images/theme_tab_background.png",
                   "theme_ntp_background": "images/theme_ntp_background.png"},
        "colors": {
            "frame": list(SOGA), "frame_inactive": [75, 55, 40], "toolbar": list(CREAM),
            "tab_text": [43, 26, 14], "tab_background_text": [245, 226, 180], "bookmark_text": [43, 26, 14],
            "ntp_background": list(DEEP), "ntp_text": [245, 226, 180], "ntp_link": [232, 193, 104],
            "ntp_header": list(DEEP), "ntp_section": list(SOGA), "button_background": [232, 193, 104],
            "toolbar_button_icon": [107, 66, 38], "omnibox_background": [255, 250, 240], "omnibox_text": [43, 26, 14]
        },
        "tints": {"buttons": [-1, -1, -1], "frame": [-1, -1, -1], "frame_inactive": [-1, -1, -1], "background_tab": [-1, -1, -1]},
        "properties": {"ntp_background_alignment": "center", "ntp_background_repeat": "no-repeat"}
    }
}
(T / "manifest.json").write_text(json.dumps(manifest, indent=2, ensure_ascii=False))
os.makedirs(ROOT / "release", exist_ok=True)
zp = ROOT / "release/batik-chrome-theme-1.0.0.zip"
with zipfile.ZipFile(zp, "w", zipfile.ZIP_DEFLATED) as z:
    for p in sorted(T.rglob("*")):
        if p.is_file(): z.write(p, p.relative_to(T).as_posix())
print(zp)
