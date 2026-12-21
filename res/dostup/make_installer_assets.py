"""Картинки для установщика «Доступ», генерируются при сборке (в git не лежат).

- qr_stich_lab.bmp — QR-код на https://t.me/stich_lab
- wizard_side.bmp  — боковая картинка первой и последней страниц
- wizard_small.bmp — маленькая иконка в шапке остальных страниц

Запуск: python res/dostup/make_installer_assets.py <папка_вывода>   (нужны Pillow и qrcode)
"""
import os
import sys

import qrcode
from PIL import Image

sys.path.insert(0, os.path.dirname(__file__))
from make_icons import render  # noqa: E402

LINK = "https://t.me/stich_lab"


def main(out):
    os.makedirs(out, exist_ok=True)
    qr = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_M, box_size=8, border=2)
    qr.add_data(LINK)
    qr.make(fit=True)
    img = qr.make_image(fill_color=(28, 28, 30), back_color=(255, 255, 255)).convert("RGB")
    img = img.resize((240, 240), Image.NEAREST)
    img.save(os.path.join(out, "qr_stich_lab.bmp"))

    # Боковая картинка 164x314 (100%) и 2x для высокого DPI: спокойный светлый фон и иконка.
    for scale, name in [(1, "wizard_side.bmp"), (2, "wizard_side_2x.bmp")]:
        w, h = 164 * scale, 314 * scale
        side = Image.new("RGB", (w, h), (242, 242, 247))
        icon = render(96 * scale, inset=0.02).convert("RGBA")
        side.paste(icon, ((w - icon.width) // 2, int(h * 0.30)), icon)
        side.save(os.path.join(out, name))
    for scale, name in [(1, "wizard_small.bmp"), (2, "wizard_small_2x.bmp")]:
        s = 55 * scale
        small = Image.new("RGB", (s, s), (255, 255, 255))
        icon = render(int(s * 0.86), inset=0.02).convert("RGBA")
        small.paste(icon, ((s - icon.width) // 2, (s - icon.height) // 2), icon)
        small.save(os.path.join(out, name))
    print("installer assets ok")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "build-installer")
