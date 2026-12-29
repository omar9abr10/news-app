"""Renders a design preview mockup of the News App UI (not a screenshot)."""
from PIL import Image, ImageDraw, ImageFont

W, H = 1800, 1050
img = Image.new("RGB", (W, H), (11, 15, 25))
d = ImageDraw.Draw(img, "RGBA")

def font(size, bold=True):
    paths = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold
        else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
    ]
    return ImageFont.truetype(paths[0], size)

def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))

def gradient(box, c1, c2, radius=0):
    x0, y0, x1, y1 = box
    grad = Image.new("RGB", (max(1, x1 - x0), max(1, y1 - y0)))
    gd = ImageDraw.Draw(grad)
    for x in range(grad.width):
        gd.line([(x, 0), (x, grad.height)], fill=lerp(c1, c2, x / max(1, grad.width)))
    mask = Image.new("L", grad.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, grad.width, grad.height], radius=radius, fill=255)
    img.paste(grad, (x0, y0), mask)
    return ImageDraw.Draw(img, "RGBA")

def phone(x, label):
    d.rounded_rectangle([x, 90, x + 480, 960], radius=52, fill=(20, 24, 38),
                        outline=(255, 255, 255, 60), width=3)
    d.rounded_rectangle([x + 14, 104, x + 466, 946], radius=42, fill=(246, 247, 251))
    d.text((x + 240, 40), label, font=font(30), fill=(255, 255, 255), anchor="mm")
    return x + 14

INK = (11, 18, 32); RED = (225, 29, 72); ORANGE = (249, 115, 22)

# ---------- Phone 1: Home ----------
x = phone(70, "HOME")
d = gradient([x, 104, x + 452, 360], INK, RED, radius=42)
d = gradient([x, 300, x + 452, 360], lerp(INK, RED, 0.25), RED, radius=0)
d.ellipse([x + 310, 90, x + 450, 230], fill=(255, 255, 255, 28))
d.text((x + 34, 150), "News App", font=font(34), fill="white")
d.rounded_rectangle([x + 34, 205, x + 250, 238], radius=16, fill=(255, 255, 255, 40))
d.ellipse([x + 48, 216, x + 60, 228], fill=(74, 222, 128))
d.text((x + 70, 222), "Tuesday, Dec 29", font=font(17), fill="white", anchor="lm")
d.text((x + 34, 262), "Hello, reader", font=font(36), fill="white")
d.text((x + 34, 308), "Stay informed, anywhere", font=font(20, False), fill=(255, 255, 255, 215))
d.rounded_rectangle([x + 34, 392, x + 40, 424], radius=3, fill=RED)
d.text((x + 54, 408), "Explore categories", font=font(27), fill=INK, anchor="lm")
cats = [("General", (21, 101, 192), (66, 165, 245)), ("Business", (46, 125, 50), (102, 187, 106)),
        ("Entertainment", (106, 27, 154), (171, 71, 188)), ("Health", (198, 40, 40), (239, 83, 80)),
        ("Science", (0, 105, 92), (38, 166, 154)), ("Sports", (239, 108, 0), (255, 167, 38))]
for i, (name, c1, c2) in enumerate(cats):
    cx = x + 34 + (i % 2) * 202; cy = 448 + (i // 2) * 162
    d = gradient([cx, cy, cx + 188, cy + 148], c1, c2, radius=26)
    d.ellipse([cx + 120, cy - 40, cx + 220, cy + 60], fill=(255, 255, 255, 36))
    d.rounded_rectangle([cx + 18, cy + 18, cx + 72, cy + 72], radius=17, fill=(255, 255, 255, 56))
    d.text((cx + 18, cy + 112), name, font=font(19 if len(name) > 10 else 21), fill="white")

# ---------- Phone 2: News list ----------
x = phone(660, "NEWS LIST")
d.text((x + 34, 150), "Sports", font=font(36), fill=INK)
d.rounded_rectangle([x + 34, 195, x + 418, 252], radius=18, fill="white",
                    outline=(0, 0, 0, 18), width=2)
d.text((x + 62, 224), "Search articles...", font=font(19, False), fill=(120, 120, 130), anchor="lm")
for i, (name, sel) in enumerate([("BBC Sport", True), ("ESPN", False), ("Sky Sports", False)]):
    cx = x + 34 + i * 132
    if sel:
        d = gradient([cx, 272, cx + 124, 318], RED, ORANGE, radius=23)
        d.text((cx + 62, 295), name, font=font(16), fill="white", anchor="mm")
    else:
        d.rounded_rectangle([cx, 272, cx + 124, 318], radius=23, fill="white",
                            outline=(0, 0, 0, 16), width=2)
        d.text((cx + 62, 295), name, font=font(16), fill=(90, 90, 100), anchor="mm")
# featured card
d = gradient([x + 34, 340, x + 418, 640], (30, 41, 82), (190, 24, 60), radius=28)
d.ellipse([x + 270, 320, x + 418, 468], fill=(255, 255, 255, 26))
for yy in range(470, 640):
    d.line([(x + 34, yy), (x + 418, yy)], fill=(0, 0, 0, int(200 * (yy - 470) / 170)))
d = gradient([x + 54, 362, x + 196, 398], RED, ORANGE, radius=18)
d.text((x + 125, 380), "FEATURED", font=font(16), fill="white", anchor="mm")
d.text((x + 54, 520), "Championship final", font=font(29), fill="white")
d.text((x + 54, 558), "delivers a night to", font=font(29), fill="white")
d.text((x + 54, 596), "remember for fans", font=font(29), fill="white")
d.text((x + 34, 682), "Latest news", font=font(27), fill=INK)
for i in range(2):
    cy = 716 + i * 118
    d.rounded_rectangle([x + 34, cy, x + 418, cy + 104], radius=24, fill="white")
    d = gradient([x + 46, cy + 12, x + 126, cy + 92], (37, 99, 235), (6, 182, 212), radius=18)
    d.rounded_rectangle([x + 142, cy + 14, x + 252, cy + 38], radius=12, fill=(225, 29, 72, 26))
    d.text((x + 197, cy + 26), "BBC Sport", font=font(14), fill=RED, anchor="mm")
    d.text((x + 142, cy + 52), "Transfer window:", font=font(19), fill=INK)
    d.text((x + 142, cy + 78), "latest moves", font=font(19), fill=INK)

# ---------- Phone 3: Details ----------
x = phone(1250, "DETAILS")
d = gradient([x, 104, x + 452, 470], (17, 24, 39), RED, radius=42)
d = gradient([x, 420, x + 452, 470], lerp((17, 24, 39), RED, 0.25), RED, radius=0)
d.ellipse([x + 300, 90, x + 450, 240], fill=(255, 255, 255, 26))
d = gradient([x + 34, 330, x + 176, 366], RED, ORANGE, radius=18)
d.text((x + 105, 348), "BBC NEWS", font=font(16), fill="white", anchor="mm")
d.text((x + 34, 386), "A bold new era for", font=font(32), fill="white")
d.text((x + 34, 426), "global storytelling", font=font(32), fill="white")
for i, label in enumerate(["By Sarah Ahmed", "Dec 29, 2026"]):
    cx = x + 34 + i * 196
    d.rounded_rectangle([cx, 500, cx + 182, 544], radius=22, fill="white",
                        outline=(0, 0, 0, 18), width=2)
    d.text((cx + 91, 522), label, font=font(16), fill=INK, anchor="mm")
d.rounded_rectangle([x + 34, 576, x + 39, 668], radius=3, fill=RED)
for i, line in enumerate(["Editors say the shift", "toward live, visual", "reporting is changing",
                          "how audiences follow", "breaking stories."]):
    d.text((x + 58, 578 + i * 24), line, font=font(20), fill=(40, 44, 56))
for i in range(3):
    d.rounded_rectangle([x + 34, 724 + i * 26, x + 418 - i * 60, 738 + i * 26],
                        radius=7, fill=(0, 0, 0, 22))
d = gradient([x + 34, 838, x + 418, 900], RED, ORANGE, radius=18)
d.text((x + 226, 869), "Read Full Article", font=font(22), fill="white", anchor="mm")

img.save("ui_preview.png")
print("saved ui_preview.png", img.size)
