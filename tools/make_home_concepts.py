"""Three alternative Home design concepts for the News App."""
from PIL import Image, ImageDraw, ImageFont

W, H = 1800, 1080
img = Image.new("RGB", (W, H), (24, 24, 28))
d = ImageDraw.Draw(img, "RGBA")

def font(size, bold=True, serif=False):
    if serif:
        p = "/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf" if bold \
            else "/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf"
    else:
        p = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold \
            else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
    return ImageFont.truetype(p, size)

def phone(x, bg, label, sub):
    d.rounded_rectangle([x, 110, x + 480, 990], radius=52, fill=(10, 10, 12),
                        outline=(255, 255, 255, 70), width=3)
    d.rounded_rectangle([x + 14, 124, x + 466, 976], radius=42, fill=bg)
    d.text((x + 240, 48), label, font=font(34), fill="white", anchor="mm")
    d.text((x + 240, 82), sub, font=font(19, False), fill=(190, 190, 200), anchor="mm")
    return x + 14

CATS = ["General", "Business", "Entertainment", "Health", "Science", "Sports", "Technology"]

# ============ A: Minimal newspaper editorial ============
x = phone(70, (250, 248, 243), "A — NEWSPAPER", "minimal editorial, black & white")
INK = (18, 18, 18); RED = (190, 30, 35); GREY = (110, 108, 100)
d.text((x + 36, 168), "TUESDAY, DEC 29", font=font(15), fill=GREY)
d.line([(x + 36, 196), (x + 416, 196)], fill=INK, width=3)
d.text((x + 226, 252), "The Daily", font=font(58, serif=True), fill=INK, anchor="mm")
d.text((x + 226, 302), "N E W S", font=font(30, serif=True), fill=INK, anchor="mm")
d.line([(x + 36, 338), (x + 416, 338)], fill=INK, width=1)
d.line([(x + 36, 344), (x + 416, 344)], fill=INK, width=4)
d.text((x + 36, 382), "SECTIONS", font=font(16), fill=RED)
y = 418
for i, c in enumerate(CATS):
    d.text((x + 36, y), f"0{i+1}", font=font(17), fill=GREY)
    d.text((x + 96, y - 6), c, font=font(30, serif=True), fill=INK)
    d.text((x + 416, y), "→", font=font(26), fill=INK, anchor="ra")
    y += 56
    d.line([(x + 36, y - 14), (x + 416, y - 14)], fill=(0, 0, 0, 45), width=1)
d.text((x + 226, 936), "EST. 2026  •  AR / EN", font=font(14), fill=GREY, anchor="mm")

# ============ B: Dark neon glass ============
x = phone(660, (8, 10, 22), "B — DARK NEON", "dark glass, glowing accents")
# glow blobs
for (cx, cy, r, col) in [(x + 360, 230, 95, (124, 58, 237, 80)),
                         (x + 70, 560, 80, (6, 182, 212, 55)),
                         (x + 380, 900, 85, (219, 39, 119, 55))]:
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=col)
d.text((x + 36, 172), "Good evening", font=font(20, False), fill=(180, 185, 210))
d.text((x + 36, 208), "What's happening", font=font(36), fill="white")
d.text((x + 36, 252), "today?", font=font(36), fill=(167, 139, 250))
# search glass
d.rounded_rectangle([x + 36, 312, x + 416, 368], radius=28, fill=(255, 255, 255, 22),
                    outline=(255, 255, 255, 50), width=1)
d.text((x + 66, 340), "Search news, sources...", font=font(18, False),
       fill=(170, 175, 200), anchor="lm")
neon = [(56, 189, 248), (52, 211, 153), (192, 132, 252), (251, 113, 133),
        (45, 212, 191), (251, 191, 36)]
for i, c in enumerate(CATS[:6]):
    cx = x + 36 + (i % 2) * 196; cy = 396 + (i // 2) * 158
    col = neon[i]
    d.rounded_rectangle([cx, cy, cx + 184, cy + 142], radius=28,
                        fill=(255, 255, 255, 18), outline=col + (160,), width=2)
    d.ellipse([cx + 20, cy + 20, cx + 68, cy + 68], fill=col + (60,))
    d.ellipse([cx + 34, cy + 34, cx + 54, cy + 54], fill=col)
    d.text((cx + 20, cy + 96), c, font=font(19 if len(c) > 10 else 21), fill="white")
d.rounded_rectangle([x + 36, 876, x + 416, 940], radius=32, fill=(255, 255, 255, 20),
                    outline=(255, 255, 255, 45), width=1)
for i, lab in enumerate(["Home", "Saved", "Settings"]):
    d.text((x + 96 + i * 130, 908), lab, font=font(17),
           fill="white" if i == 0 else (160, 165, 190), anchor="mm")

# ============ C: Soft bento pastel ============
x = phone(1250, (243, 244, 248), "C — BENTO", "soft pastel, playful cards")
d.text((x + 36, 168), "Hi Abdallah", font=font(22, False), fill=(110, 114, 130))
d.text((x + 36, 206), "Pick your", font=font(40), fill=(24, 26, 38))
d.text((x + 36, 252), "news mood", font=font(40), fill=(99, 102, 241))
d.rounded_rectangle([x + 352, 158, x + 416, 222], radius=22, fill=(224, 231, 255))
d.text((x + 384, 190), "☾", font=font(30), fill=(79, 70, 229), anchor="mm")
pastel = [((219, 234, 254), (37, 99, 235)), ((220, 252, 231), (22, 163, 74)),
          ((243, 232, 255), (147, 51, 234)), ((255, 228, 230), (225, 29, 72)),
          ((204, 251, 241), (13, 148, 136)), ((254, 243, 199), (217, 119, 6))]
# wide hero bento
d.rounded_rectangle([x + 36, 316, x + 416, 452], radius=32, fill=(24, 26, 44))
d.ellipse([x + 310, 300, x + 430, 420], fill=(99, 102, 241, 110))
d.text((x + 62, 348), "TOP STORY", font=font(15), fill=(165, 180, 252))
d.text((x + 62, 382), "General headlines", font=font(28), fill="white")
d.text((x + 62, 420), "from every source →", font=font(19, False), fill=(200, 205, 230))
for i, c in enumerate(CATS[1:7]):
    cx = x + 36 + (i % 2) * 196; cy = 472 + (i // 2) * 150
    bgc, fg = pastel[i]
    d.rounded_rectangle([cx, cy, cx + 184, cy + 134], radius=30, fill=bgc)
    d.ellipse([cx + 20, cy + 20, cx + 70, cy + 70], fill="white")
    d.ellipse([cx + 36, cy + 36, cx + 54, cy + 54], fill=fg)
    d.text((cx + 20, cy + 92), c, font=font(19 if len(c) > 10 else 21), fill=(24, 26, 38))

img.save("home_concepts.png")
print("saved", img.size)
