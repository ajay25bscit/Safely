"""Generate SAFELY brand assets (shield logo, launcher icons, web icons).

Run from the project root:
    python tool/generate_brand_assets.py
Requires Pillow (PIL).
"""
from __future__ import annotations

import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
NAVY = (18, 59, 101)
DEEP_NAVY = (9, 32, 58)
SKY = (33, 150, 243)
LIGHT_SKY = (144, 202, 249)
WHITE = (255, 255, 255)


def lerp(a, b, t):
    return tuple(round(a[i] + (b[i] - a[i]) * t) for i in range(3))


def shield_points(cx, top, half_w, shoulder, bottom, steps=28):
    """Return a smooth shield polygon."""
    pts = []
    # Left shoulder curve: from top-center to left top edge.
    p0 = (cx, top)
    p1 = (cx - half_w * 0.55, top + 6)
    p2 = (cx - half_w, shoulder)
    for i in range(steps):
        t = i / (steps - 1)
        x = (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t**2 * p2[0]
        y = (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t**2 * p2[1]
        pts.append((x, y))
    # Left side down to the pointed base.
    p0 = p2
    p1 = (cx - half_w, bottom - (bottom - shoulder) * 0.42)
    p2 = (cx, bottom)
    for i in range(1, steps + 1):
        t = i / steps
        x = (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t**2 * p2[0]
        y = (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t**2 * p2[1]
        pts.append((x, y))
    # Right side rising from the base.
    p0 = (cx, bottom)
    p1 = (cx + half_w, bottom - (bottom - shoulder) * 0.42)
    p2 = (cx + half_w, shoulder)
    for i in range(1, steps + 1):
        t = i / steps
        x = (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t**2 * p2[0]
        y = (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t**2 * p2[1]
        pts.append((x, y))
    # Right shoulder back to top-center.
    p0 = p2
    p1 = (cx + half_w * 0.55, top + 6)
    p2 = (cx, top)
    for i in range(1, steps):
        t = i / steps
        x = (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t**2 * p2[0]
        y = (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t**2 * p2[1]
        pts.append((x, y))
    return pts


def gradient_layer(size, p0, p1, c0, c1):
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    px = img.load()
    dx, dy = p1[0] - p0[0], p1[1] - p0[1]
    denom = dx * dx + dy * dy
    for y in range(size):
        for x in range(size):
            t = max(0.0, min(1.0, ((x - p0[0]) * dx + (y - p0[1]) * dy) / denom))
            px[x, y] = (*lerp(c0, c1, t), 255)
    return img


def draw_shield(size=1024, with_card=True, pad_ratio=0.0):
    scale = 4
    s = size * scale
    canvas = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    draw = ImageDraw.Draw(canvas)

    if with_card:
        # Rounded navy tile with a soft diagonal gradient.
        margin = int(s * 0.035)
        radius = int(s * 0.23)
        card_mask = Image.new("L", (s, s), 0)
        ImageDraw.Draw(card_mask).rounded_rectangle(
            [margin, margin, s - margin, s - margin], radius=radius, fill=255
        )
        card = gradient_layer(s, (margin, margin), (s - margin, s - margin), (29, 78, 130), DEEP_NAVY)
        canvas.paste(card, (0, 0), card_mask)

        # Decorative glow circles.
        glow = Image.new("RGBA", (s, s), (0, 0, 0, 0))
        gd = ImageDraw.Draw(glow)
        gd.ellipse([int(s * 0.50), int(-s * 0.12), int(s * 1.12), int(s * 0.50)], fill=(33, 150, 243, 55))
        gd.ellipse([int(-s * 0.18), int(s * 0.55), int(s * 0.38), int(s * 1.12)], fill=(144, 202, 249, 30))
        glow = glow.filter(ImageFilter.GaussianBlur(s * 0.035))
        canvas = Image.alpha_composite(canvas, Image.composite(glow, Image.new("RGBA", (s, s), (0, 0, 0, 0)), card_mask))
        draw = ImageDraw.Draw(canvas)

    inner_pad = s * (0.175 + pad_ratio)
    left, right = inner_pad, s - inner_pad
    top = s * (0.145 + pad_ratio * 0.6)
    bottom = s * (0.865 - pad_ratio * 0.6)
    cx = s / 2
    half_w = (right - left) / 2
    shoulder = top + (bottom - top) * 0.30

    pts = shield_points(cx, top, half_w, shoulder, bottom)

    # Outer soft shadow.
    shadow = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).polygon([(x, y + s * 0.022) for x, y in pts], fill=(3, 18, 36, 120))
    shadow = shadow.filter(ImageFilter.GaussianBlur(s * 0.022))
    canvas = Image.alpha_composite(canvas, shadow)
    draw = ImageDraw.Draw(canvas)

    mask = Image.new("L", (s, s), 0)
    ImageDraw.Draw(mask).polygon(pts, fill=255)
    grad = gradient_layer(s, (left, top), (right, bottom), SKY, (18, 59, 101))

    # Soft top-left shine inside the shield.
    shine = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    sd = ImageDraw.Draw(shine)
    sd.ellipse([left - s * 0.05, top - s * 0.09, left + half_w * 1.25, top + (bottom - top) * 0.50], fill=(180, 222, 255, 95))
    shine = shine.filter(ImageFilter.GaussianBlur(s * 0.035))
    grad = Image.alpha_composite(grad, Image.composite(shine, Image.new("RGBA", (s, s), (0, 0, 0, 0)), mask))

    canvas.paste(grad, (0, 0), mask)
    draw = ImageDraw.Draw(canvas)

    # Inner border line for a polished badge look.
    inner = shield_points(cx, top + s * 0.032, half_w - s * 0.034, shoulder + s * 0.012, bottom - s * 0.046)
    draw.line(inner + [inner[0]], fill=(255, 255, 255, 80), width=max(2, int(s * 0.007)), joint="curve")

    # Checkmark.
    p1 = (cx - half_w * 0.42, shoulder + (bottom - shoulder) * 0.40)
    p2 = (cx - half_w * 0.09, shoulder + (bottom - shoulder) * 0.61)
    p3 = (cx + half_w * 0.48, shoulder + (bottom - shoulder) * 0.16)
    w = max(3, int(s * 0.052))
    check_shadow = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    cd = ImageDraw.Draw(check_shadow)
    cd.line([(p1[0], p1[1] + s * 0.012), (p2[0], p2[1] + s * 0.012), (p3[0], p3[1] + s * 0.012)], fill=(4, 26, 48, 90), width=w, joint="curve")
    for p in (p1, p2, p3):
        cd.ellipse([p[0] - w / 2, p[1] + s * 0.012 - w / 2, p[0] + w / 2, p[1] + s * 0.012 + w / 2], fill=(4, 26, 48, 90))
    check_shadow = check_shadow.filter(ImageFilter.GaussianBlur(s * 0.012))
    canvas = Image.alpha_composite(canvas, check_shadow)
    draw = ImageDraw.Draw(canvas)
    draw.line([p1, p2, p3], fill=WHITE, width=w, joint="curve")
    for p in (p1, p2, p3):
        draw.ellipse([p[0] - w / 2, p[1] - w / 2, p[0] + w / 2, p[1] + w / 2], fill=WHITE)

    return canvas.resize((size, size), Image.LANCZOS)


def main():
    images = ROOT / "assets" / "images"
    icons = ROOT / "assets" / "icons"
    images.mkdir(parents=True, exist_ok=True)
    icons.mkdir(parents=True, exist_ok=True)

    icon_master = draw_shield(1024, with_card=True)
    icon_master.save(images / "safely_app_icon.png")
    shield_only = draw_shield(1024, with_card=False)
    shield_only.save(images / "safely_shield.png")
    shield_only.resize((256, 256), Image.LANCZOS).save(images / "safely_shield_256.png")

    android_res = ROOT / "android" / "app" / "src" / "main" / "res"
    for folder, px in {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }.items():
        target = android_res / folder
        target.mkdir(parents=True, exist_ok=True)
        icon_master.resize((px, px), Image.LANCZOS).save(target / "ic_launcher.png")

    web = ROOT / "web"
    web_icons = web / "icons"
    web_icons.mkdir(parents=True, exist_ok=True)
    icon_master.resize((192, 192), Image.LANCZOS).save(web_icons / "Icon-192.png")
    icon_master.resize((512, 512), Image.LANCZOS).save(web_icons / "Icon-512.png")
    icon_master.resize((512, 512), Image.LANCZOS).save(web_icons / "Icon-maskable-192.png")
    icon_master.resize((512, 512), Image.LANCZOS).save(web_icons / "Icon-maskable-512.png")
    icon_master.resize((32, 32), Image.LANCZOS).save(web / "favicon.png")
    print("Generated SAFELY brand assets.")


if __name__ == "__main__":
    main()
