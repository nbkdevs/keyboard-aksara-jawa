import sys, glob
from PIL import Image
for f in glob.glob(sys.argv[1] + "/store/*.png"):
    im = Image.open(f)
    if im.mode != "RGB":
        bg = Image.new("RGB", im.size, (255, 255, 255)); bg.paste(im, mask=im.split()[-1] if im.mode == "RGBA" else None); im = bg
    im.save(f, optimize=True); print(f, im.size, im.mode)
