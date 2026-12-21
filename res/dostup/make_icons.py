"""Генерирует все иконки «Доступ»: белая «Д» на спокойном синем скруглённом квадрате (squircle).

Запуск: python res/dostup/make_icons.py   (нужен Pillow)
Пишет файлы прямо в res/, flutter/assets, flutter/windows, flutter/android.
"""
import math
import os
from PIL import Image, ImageDraw

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TOP = (64, 140, 255)      # #408CFF
BOTTOM = (22, 104, 230)   # #1668E6
SS = 4                    # supersampling

# «Д» в координатах единичного квадрата (0..1), набор многоугольников.
W = 0.105  # толщина штриха


def glyph_polys(cx=0.5, cy=0.5, scale=1.0):
    def T(x, y):
        return (cx + (x - 0.5) * scale, cy + (y - 0.5) * scale)

    top, base, desc = 0.24, 0.66, 0.78
    lx_top, lx_bot = 0.385, 0.315          # левая ножка слегка наклонена
    rx = 0.665                             # правая ножка вертикальная
    left, right = 0.215, 0.785             # основание шире ножек
    polys = [
        # верхняя перекладина
        [(lx_top, top), (rx, top), (rx, top + W), (lx_top, top + W)],
        # правая ножка
        [(rx - W, top), (rx, top), (rx, base), (rx - W, base)],
        # левая ножка (наклон)
        [(lx_top, top), (lx_top + W, top), (lx_bot + W, base), (lx_bot, base)],
        # основание
        [(left, base - W), (right, base - W), (right, base), (left, base)],
        # хвостики вниз
        [(left, base - W), (left + W, base - W), (left + W, desc), (left, desc)],
        [(right - W, base - W), (right, base - W), (right, desc), (right - W, desc)],
    ]
    return [[T(x, y) for x, y in p] for p in polys]


def squircle_points(n_pts=720, exp=5.0, inset=0.0):
    pts = []
    r = 0.5 - inset
    for i in range(n_pts):
        t = 2 * math.pi * i / n_pts
        c, s = math.cos(t), math.sin(t)
        x = 0.5 + r * math.copysign(abs(c) ** (2 / exp), c)
        y = 0.5 + r * math.copysign(abs(s) ** (2 / exp), s)
        pts.append((x, y))
    return pts


def render(size, background=True, inset=0.0, glyph_scale=1.0, glyph_color=(255, 255, 255, 255)):
    S = size * SS
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    if background:
        grad = Image.new("RGBA", (S, S))
        gd = ImageDraw.Draw(grad)
        for y in range(S):
            k = y / max(1, S - 1)
            col = tuple(int(TOP[i] + (BOTTOM[i] - TOP[i]) * k) for i in range(3)) + (255,)
            gd.line([(0, y), (S, y)], fill=col)
        mask = Image.new("L", (S, S), 0)
        ImageDraw.Draw(mask).polygon([(x * S, y * S) for x, y in squircle_points(inset=inset)], fill=255)
        img.paste(grad, (0, 0), mask)
    d = ImageDraw.Draw(img)
    for p in glyph_polys(scale=glyph_scale * (1 - 2 * inset)):
        d.polygon([(x * S, y * S) for x, y in p], fill=glyph_color)
    return img.resize((size, size), Image.LANCZOS)


def svg():
    sq = " ".join(f"{x*1024:.1f},{y*1024:.1f}" for x, y in squircle_points(n_pts=240))
    glyph = "".join(
        '<polygon fill="#fff" points="%s"/>' % " ".join(f"{x*1024:.1f},{y*1024:.1f}" for x, y in p)
        for p in glyph_polys()
    )
    return (
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">'
        '<defs><linearGradient id="g" x1="0" y1="0" x2="0" y2="1">'
        '<stop offset="0" stop-color="#408CFF"/><stop offset="1" stop-color="#1668E6"/></linearGradient></defs>'
        f'<polygon fill="url(#g)" points="{sq}"/>{glyph}</svg>'
    )


def p(*parts):
    return os.path.join(ROOT, *parts)


def main():
    icon_inset = 0.04  # как у системных иконок: немного воздуха вокруг
    big = render(1024, inset=icon_inset)
    big.save(p("res", "icon.png"))
    big.save(p("res", "mac-icon.png"))
    render(512, inset=icon_inset).save(p("flutter", "assets", "icon.png"))
    for sz, name in [(32, "32x32.png"), (64, "64x64.png"), (128, "128x128.png"), (256, "128x128@2x.png")]:
        render(sz, inset=icon_inset).save(p("res", name))
    ico_sizes = [(16, 16), (20, 20), (24, 24), (32, 32), (40, 40), (48, 48), (64, 64), (128, 128), (256, 256)]
    big.save(p("res", "icon.ico"), sizes=ico_sizes)
    big.save(p("flutter", "windows", "runner", "resources", "app_icon.ico"), sizes=ico_sizes)
    render(256, inset=0.0).save(p("res", "tray-icon.ico"), sizes=[(16, 16), (20, 20), (24, 24), (32, 32), (48, 48), (64, 64)])
    with open(p("flutter", "assets", "icon.svg"), "w", encoding="utf-8") as f:
        f.write(svg())
    with open(p("res", "dostup", "icon.svg"), "w", encoding="utf-8") as f:
        f.write(svg())

    dens = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
    res = p("flutter", "android", "app", "src", "main", "res")
    for d, k in dens.items():
        folder = os.path.join(res, f"mipmap-{d}")
        os.makedirs(folder, exist_ok=True)
        render(int(48 * k), inset=0.02).save(os.path.join(folder, "ic_launcher.png"))
        render(int(48 * k), inset=0.02).save(os.path.join(folder, "ic_launcher_round.png"))
        # адаптивная иконка: 108dp, «Д» в безопасной зоне 66dp
        render(int(108 * k), background=False, glyph_scale=0.62).save(os.path.join(folder, "ic_launcher_foreground.png"))
        render(int(24 * k), background=False, glyph_scale=1.15).save(os.path.join(folder, "ic_stat_logo.png"))
    with open(os.path.join(res, "values", "ic_launcher_background.xml"), "w", encoding="utf-8") as f:
        f.write('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <color name="ic_launcher_background">#FF2B7AF2</color>\n</resources>\n')
    print("icons ok")


if __name__ == "__main__":
    main()
