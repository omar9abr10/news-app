"""Design board: EXACTLY 8 screens for the News App (+ Drawer component on Home)."""
from PIL import Image, ImageDraw, ImageFont

PW, PH = 400, 820          # phone size
GAP, TOP = 44, 150
W = 4 * PW + 5 * GAP
H = TOP + 2 * (PH + 96) + 70
img = Image.new("RGB", (W, H), (15, 23, 42))
d = ImageDraw.Draw(img, "RGBA")

def font(size, bold=True):
    p = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold \
        else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
    return ImageFont.truetype(p, size)

NAVY = (11, 31, 63); BLUE = (37, 99, 235); SKY = (14, 165, 233)
INK = (17, 24, 39); GREY = (100, 116, 139); BG = (247, 249, 252)

def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))

def gradient(box, c1, c2, radius=0):
    global d
    x0, y0, x1, y1 = box
    grad = Image.new("RGB", (max(1, x1 - x0), max(1, y1 - y0)))
    gd = ImageDraw.Draw(grad)
    for x in range(grad.width):
        gd.line([(x, 0), (x, grad.height)], fill=lerp(c1, c2, x / max(1, grad.width)))
    mask = Image.new("L", grad.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, grad.width, grad.height], radius=radius, fill=255)
    img.paste(grad, (x0, y0), mask)
    d = ImageDraw.Draw(img, "RGBA")

def phone(i, label, bg=BG):
    col, row = i % 4, i // 4
    x = GAP + col * (PW + GAP)
    y = TOP + row * (PH + 96)
    d.rounded_rectangle([x, y, x + PW, y + PH], radius=44, fill=(5, 8, 16),
                        outline=(255, 255, 255, 70), width=3)
    d.rounded_rectangle([x + 12, y + 12, x + PW - 12, y + PH - 12], radius=36, fill=bg)
    d.text((x + PW // 2, y + PH + 34), label, font=font(25), fill="white", anchor="mm")
    d.text((x + PW // 2, y + PH + 66), f"Screen {i + 1} of 8", font=font(17, False),
           fill=(148, 163, 184), anchor="mm")
    return x + 12, y + 12, PW - 24, PH - 24  # inner x, y, w, h

def wrap(text, fnt, max_w):
    words, lines, cur = text.split(), [], ""
    for w in words:
        t = (cur + " " + w).strip()
        if d.textlength(t, font=fnt) <= max_w:
            cur = t
        else:
            lines.append(cur); cur = w
    if cur:
        lines.append(cur)
    return lines

def center_text(cx, y, text, fnt, fill, max_w=320, lh=1.25):
    for line in wrap(text, fnt, max_w):
        d.text((cx, y), line, font=fnt, fill=fill, anchor="ma")
        y += int(fnt.size * lh)
    return y

def logo(cx, cy, r=54):
    gradient([cx - r, cy - r, cx + r, cy + r], BLUE, SKY, radius=30)
    # simple newspaper glyph
    d.rounded_rectangle([cx - 30, cy - 24, cx + 30, cy + 24], radius=6,
                        outline="white", width=5)
    for i in range(3):
        yy = cy - 12 + i * 12
        d.line([(cx - 18, yy), (cx + 18, yy)], fill="white", width=4)

def dots(cx, y, active):
    for i in range(3):
        w = 30 if i == active else 9
        x = cx - 30 + i * 24
        if i == active:
            gradient([x, y, x + w, y + 9], BLUE, SKY, radius=5)
        else:
            d.rounded_rectangle([x, y, x + w, y + 9], radius=5, fill=(203, 213, 225))

def cta(x, y, w, label):
    gradient([x, y, x + w, y + 58], BLUE, SKY, radius=18)
    d.text((x + w // 2, y + 29), label, font=font(21), fill="white", anchor="mm")

d.text((W // 2, 52), "NEWS APP — UI DESIGN", font=font(44), fill="white", anchor="mm")
d.text((W // 2, 98), "Exactly 8 screens  •  Drawer is a component on Home  •  EN (LTR) / AR (RTL)  •  Light & Dark",
       font=font(21, False), fill=(148, 163, 184), anchor="mm")

# ---------- 1 Splash ----------
x, y, w, h = phone(0, "1. Splash Screen", NAVY)
gradient([x, y, x + w, y + h], NAVY, BLUE, radius=36)
d.ellipse([x + w - 130, y + 40, x + w - 10, y + 160], fill=(255, 255, 255, 26))
d.ellipse([x + 10, y + h - 170, x + 120, y + h - 60], fill=(255, 255, 255, 20))
logo(x + w // 2, y + 300)
d.text((x + w // 2, y + 400), "News App", font=font(44), fill="white", anchor="ma")
d.text((x + w // 2, y + 462), "Stay informed, anywhere", font=font(20, False),
       fill=(191, 219, 254), anchor="ma")
d.rounded_rectangle([x + w // 2 - 70, y + 560, x + w // 2 + 70, y + 566], radius=3,
                    fill=(255, 255, 255, 70))
d.rounded_rectangle([x + w // 2 - 70, y + 560, x + w // 2 + 10, y + 566], radius=3, fill="white")

# ---------- 2-4 Onboarding ----------
onb = [
    ("Discover by Category",
     "Explore news organized into categories like sports, technology, business and health.",
     (37, 99, 235), "Next"),
    ("Browse Trusted Sources",
     "Choose your favorite news sources for each category and switch between them anytime.",
     (18, 59, 122), "Next"),
    ("Stay Informed",
     "Follow the latest headlines and read the full story whenever you want.",
     (14, 165, 233), "Get Started"),
]
for i, (title, desc, col, btn) in enumerate(onb):
    x, y, w, h = phone(1 + i, f"{2 + i}. Onboarding {i + 1}")
    d.text((x + w - 30, y + 34), "Skip", font=font(19), fill=GREY, anchor="ra")
    cx, cy = x + w // 2, y + 270
    d.ellipse([cx - 128, cy - 128, cx + 128, cy + 128], fill=col + (28,))
    gradient([cx - 92, cy - 92, cx + 92, cy + 92], col, SKY, radius=92)
    if i == 0:  # grid glyph
        for gx in (-38, 8):
            for gy in (-38, 8):
                d.rounded_rectangle([cx + gx, cy + gy, cx + gx + 30, cy + gy + 30],
                                    radius=8, fill="white")
    elif i == 1:  # source list glyph
        for j in range(3):
            yy = cy - 42 + j * 36
            d.ellipse([cx - 52, yy, cx - 28, yy + 24], fill="white")
            d.rounded_rectangle([cx - 14, yy + 5, cx + 54, yy + 19], radius=7, fill="white")
    else:  # bell glyph
        d.ellipse([cx - 34, cy - 44, cx + 34, cy + 24], fill="white")
        d.rectangle([cx - 34, cy - 10, cx + 34, cy + 26], fill="white")
        d.ellipse([cx - 12, cy + 30, cx + 12, cy + 54], fill="white")
    ty = center_text(cx, y + 440, title, font(33), INK, max_w=330)
    center_text(cx, ty + 14, desc, font(20, False), GREY, max_w=300, lh=1.35)
    dots(cx, y + 652, i)
    cta(x + 28, y + h - 96, w - 56, btn)

# ---------- 5 Home (+ Drawer component) ----------
x, y, w, h = phone(4, "5. Home Screen")
d.text((x + 28, y + 28), "☰", font=font(30), fill=INK)
logo(x + 96, y + 44, r=24)
d.text((x + 132, y + 28), "News App", font=font(26), fill=INK)
d.text((x + 28, y + 88), "Tuesday, Dec 29", font=font(16), fill=BLUE)
d.text((x + 28, y + 112), "Hello, reader", font=font(34), fill=INK)
d.text((x + 28, y + 166), "Featured", font=font(23), fill=INK)
gradient([x + 28, y + 200, x + w - 28, y + 368], NAVY, BLUE, radius=26)
d.ellipse([x + w - 140, y + 186, x + w - 36, y + 290], fill=(255, 255, 255, 30))
d.text((x + 50, y + 278), "Championship final", font=font(24), fill="white")
d.text((x + 50, y + 308), "delivers a night to remember", font=font(17), fill="white")
d.text((x + 50, y + 338), "BBC News  •  Dec 29", font=font(15, False), fill=(191, 219, 254))
d.text((x + 28, y + 390), "Explore categories", font=font(23), fill=INK)
cats = [("General", (37, 99, 235)), ("Business", (22, 163, 74)),
        ("Entertainment", (147, 51, 234)), ("Health", (225, 29, 72)),
        ("Science", (13, 148, 136)), ("Sports", (217, 119, 6)),
        ("Technology", (79, 70, 229))]
for i, (name, col) in enumerate(cats):
    cx = x + 28 + (i % 2) * 164; cy = y + 428 + (i // 2) * 70
    d.rounded_rectangle([cx, cy, cx + 156, cy + 60], radius=18, fill="white",
                        outline=(0, 0, 0, 16), width=2)
    d.ellipse([cx + 12, cy + 12, cx + 48, cy + 48], fill=col + (36,))
    d.ellipse([cx + 23, cy + 23, cx + 37, cy + 37], fill=col)
    d.text((cx + 56, cy + 30), name, font=font(13 if len(name) > 10 else 17),
           fill=INK, anchor="lm")
# Drawer component panel (component of Home, not a screen)
py = y + h - 92
d.rounded_rectangle([x + 28, py, x + w - 28, py + 68], radius=20, fill=NAVY)
d.text((x + 46, py + 34), "Drawer", font=font(17), fill="white", anchor="lm")
d.text((x + 128, py + 34), "Dark", font=font(15, False), fill=(191, 219, 254), anchor="lm")
d.rounded_rectangle([x + 172, py + 20, x + 218, py + 48], radius=14, fill=BLUE)
d.ellipse([x + 193, py + 23, x + 215, py + 45], fill="white")
gradient([x + 230, py + 18, x + 282, py + 50], BLUE, SKY, radius=10)
d.text((x + 256, py + 34), "EN", font=font(14), fill="white", anchor="mm")
d.text((x + 306, py + 34), "AR", font=font(14), fill=(191, 219, 254), anchor="mm")

# ---------- 6 Sources ----------
x, y, w, h = phone(5, "6. News Sources")
d.text((x + 28, y + 32), "←", font=font(32), fill=INK)
d.text((x + 74, y + 34), "Sports", font=font(30), fill=INK)
d.text((x + 28, y + 96), "Select a news source", font=font(24), fill=INK)
sources = [("BBC Sport", "Live scores, results and analysis", True),
           ("ESPN", "Scores, highlights and stories", False),
           ("Sky Sports", "Football, F1, cricket and more", False),
           ("beIN Sports", "Match coverage and interviews", False),
           ("Eurosport", "Tennis, cycling and winter sports", False)]
for i, (name, desc, sel) in enumerate(sources):
    cy = y + 148 + i * 126
    d.rounded_rectangle([x + 28, cy, x + w - 28, cy + 110], radius=24, fill="white",
                        outline=BLUE if sel else (0, 0, 0, 16), width=3 if sel else 2)
    gradient([x + 46, cy + 24, x + 108, cy + 86], BLUE, SKY, radius=18)
    d.text((x + 77, cy + 55), name[0], font=font(30), fill="white", anchor="mm")
    d.text((x + 124, cy + 26), name, font=font(22), fill=INK)
    center = wrap(desc, font(16, False), 190)
    for j, line in enumerate(center[:2]):
        d.text((x + 124, cy + 58 + j * 22), line, font=font(16, False), fill=GREY)
    d.text((x + w - 48, cy + 55), "›", font=font(34), fill=BLUE if sel else GREY, anchor="mm")

# ---------- 7 Articles ----------
x, y, w, h = phone(6, "7. News Articles")
d.text((x + 28, y + 32), "←", font=font(32), fill=INK)
d.text((x + 74, y + 34), "Sports", font=font(30), fill=INK)
for i, (name, sel) in enumerate([("BBC Sport", True), ("ESPN", False), ("Sky", False)]):
    cx = x + 28 + i * 118
    if sel:
        gradient([cx, y + 96, cx + 108, y + 140], BLUE, SKY, radius=22)
        d.text((cx + 54, y + 118), name, font=font(16), fill="white", anchor="mm")
    else:
        d.rounded_rectangle([cx, y + 96, cx + 108, y + 140], radius=22, fill="white",
                            outline=(0, 0, 0, 18), width=2)
        d.text((cx + 54, y + 118), name, font=font(16), fill=GREY, anchor="mm")
gradient([x + 28, y + 162, x + w - 28, y + 402], NAVY, BLUE, radius=26)
d.ellipse([x + w - 150, y + 142, x + w - 30, y + 262], fill=(255, 255, 255, 30))
gradient([x + 48, y + 182, x + 168, y + 216], BLUE, SKY, radius=17)
d.text((x + 108, y + 199), "FEATURED", font=font(14), fill="white", anchor="mm")
d.text((x + 48, y + 300), "Championship final", font=font(24), fill="white")
d.text((x + 48, y + 332), "delivers a night to", font=font(20), fill="white")
d.text((x + 48, y + 366), "BBC Sport  •  Dec 29, 2026", font=font(15, False),
       fill=(191, 219, 254))
d.text((x + 28, y + 428), "Latest news", font=font(24), fill=INK)
arts = [("Transfer window: latest moves", "Confirmed deals so far"),
        ("Star player returns from injury", "Squad confirmed for Sunday")]
for i, (t, desc) in enumerate(arts):
    cy = y + 470 + i * 132
    d.rounded_rectangle([x + 28, cy, x + w - 28, cy + 116], radius=24, fill="white",
                        outline=(0, 0, 0, 14), width=2)
    gradient([x + 42, cy + 14, x + 130, cy + 102], (56, 189, 248), BLUE, radius=18)
    d.rounded_rectangle([x + 146, cy + 16, x + 246, cy + 40], radius=12, fill=BLUE + (28,))
    d.text((x + 196, cy + 28), "BBC Sport", font=font(13), fill=BLUE, anchor="mm")
    for j, line in enumerate(wrap(t, font(18), 180)[:2]):
        d.text((x + 146, cy + 48 + j * 24), line, font=font(18), fill=INK)
    d.text((x + 146, cy + 92), desc, font=font(12, False), fill=GREY)
    d.text((x + 146, cy + 108), "BBC Sport • Dec 29, 2026", font=font(12, False), fill=GREY)

# ---------- 8 Details ----------
x, y, w, h = phone(7, "8. News Details")
gradient([x, y, x + w, y + 330], NAVY, BLUE, radius=36)
d.ellipse([x + w - 140, y + 30, x + w - 20, y + 150], fill=(255, 255, 255, 28))
d.text((x + 28, y + 30), "←", font=font(32), fill="white")
gradient([x + 28, y + 196, x + 150, y + 230], BLUE, SKY, radius=17)
d.text((x + 89, y + 213), "BBC SPORT", font=font(14), fill="white", anchor="mm")
d.text((x + 28, y + 246), "Championship final", font=font(27), fill="white")
d.text((x + 28, y + 282), "delivers a night to", font=font(21), fill="white")
for i, lab in enumerate(["By Sarah Ahmed", "Dec 29, 2026"]):
    cx = x + 28 + i * 164
    d.rounded_rectangle([cx, y + 356, cx + 152, y + 398], radius=21, fill="white",
                        outline=(0, 0, 0, 18), width=2)
    d.text((cx + 76, y + 377), lab, font=font(14), fill=INK, anchor="mm")
d.rounded_rectangle([x + 28, y + 428, x + 33, y + 522], radius=3, fill=BLUE)
desc = "Fans witnessed a dramatic final as the winning goal arrived in the last minutes of the match."
yy = y + 428
for line in wrap(desc, font(19), 290):
    d.text((x + 50, yy), line, font=font(19), fill=INK)
    yy += 27
body = ("The stadium erupted as players celebrated with supporters. "
        "Coaches praised the team's spirit and focus throughout the tournament.")
yy += 16
for line in wrap(body, font(18, False), 320):
    d.text((x + 28, yy), line, font=font(18, False), fill=GREY)
    yy += 26
cta(x + 28, y + h - 96, w - 56, "Read Full Article")

img.save("news_app_8_screens.png")
print("saved", img.size)
