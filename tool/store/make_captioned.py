#!/usr/bin/env python3
"""Captioned store screenshots, one set per listing language.

Reads `art_src/store/captions.json` and the raw gameplay captures in
`art_src/store/screenshots/<target>/`, and writes
`art_src/store/captioned/<lang>/<target>/0N_<source>.png`: the capture shrunk
into the lower ~80% (rounded corners, soft cyan glow) under a caption band on
the game's background colour, at exactly the source's pixel size, RGB (no
alpha, as App Store Connect wants).

Fonts: RussoOne (bundled, OFL) for Latin-script languages. ja/ko need a CJK
font: a local Noto Sans CJK / Noto Sans JP / KR or Source Han Sans (all OFL),
searched in the user/local font folders (never Apple's system fonts), or the
path in $NH_CJK_FONT. Nothing is downloaded. Without one, ja/ko are skipped.

Usage (from the repo root, needs Pillow):
    python3 tool/store/make_captioned.py [--lang en,de] [--target play_1080]

Deterministic: same inputs, same pixels.
"""

from __future__ import annotations

import argparse
import glob
import json
import os
import random
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.normpath(os.path.join(os.path.dirname(__file__), "..", ".."))
STORE = os.path.join(ROOT, "art_src", "store")
SHOTS = os.path.join(STORE, "screenshots")
OUT = os.path.join(STORE, "captioned")
CAPTIONS = os.path.join(STORE, "captions.json")
RUSSO = os.path.join(ROOT, "assets", "fonts", "RussoOne-Regular.ttf")

TARGETS = ["play_1080", "ios_69", "ios_ipad13"]

# SpaceColors (lib/ui/kit/tokens.dart).
BG = (0x05, 0x08, 0x16)          # SpaceColors.bg
BG_TOP = (0x07, 0x0B, 0x1F)      # SpaceBackdrop gradient top
CYAN = (0x00, 0xB4, 0xD8)        # SpaceColors.cyan (glow, rule)
CYAN_BRIGHT = (0x5C, 0xE1, 0xFF)  # SpaceColors.cyanBright (subline text)
WHITE = (0xFF, 0xFF, 0xFF)

CJK_LANGS = {"ja": "JP", "ko": "KR"}

# Layout, as fractions of the canvas height (H) or width (W).
SHOT_FRAC = 0.77         # screenshot height budget
BOTTOM_PAD = 0.03        # gap under the screenshot
SIDE_PAD = 0.05          # min side gap, of W
TEXT_W = 0.90            # max text width, of W
HEAD_MAX = 0.075         # headline start size, of H
HEAD_MIN = 0.050         # smallest one-line headline before wrapping
SUB_RATIO = 0.62         # subline size / headline size
SUB_MIN = 0.034          # smallest subline
LINE_GAP = 0.18          # extra line spacing, of font size


# ---------------------------------------------------------------- fonts

def _cjk_candidates() -> list[str]:
    home = os.path.expanduser("~")
    dirs = [
        os.path.join(home, "Library", "Fonts"),
        "/Library/Fonts",
        "/opt/homebrew/share/fonts",
        "/opt/homebrew/Caskroom",
        "/usr/local/share/fonts",
        "/usr/share/fonts",
        # Noto Sans CJK (OFL, licence file alongside) shipped inside an app.
        "/Applications/RobloxStudio.app/Contents/Resources/StudioFonts",
    ]
    pats = [
        "NotoSansCJK-Bold.ttc", "NotoSansCJK*-Bold.*", "NotoSansCJK*Bold*",
        "NotoSansJP-Bold.*", "NotoSansKR-Bold.*", "NotoSans*JP*Bold*",
        "NotoSans*KR*Bold*", "SourceHanSans*-Bold.*", "SourceHanSans*Bold*",
    ]
    found: list[str] = []
    env = os.environ.get("NH_CJK_FONT")
    if env and os.path.isfile(env):
        found.append(env)
    for d in dirs:
        if not os.path.isdir(d):
            continue
        for p in pats:
            for f in sorted(glob.glob(os.path.join(d, "**", p), recursive=True)):
                if f.startswith("/System/"):
                    continue
                if f not in found:
                    found.append(f)
    return found


def _cjk_font_spec(region: str) -> tuple[str, int] | None:
    """(path, ttc index) of a bold CJK face covering `region` (JP / KR)."""
    for path in _cjk_candidates():
        for idx in range(12):
            try:
                f = ImageFont.truetype(path, 20, index=idx)
            except OSError:
                break
            family = f.getname()[0]
            if "Mono" in family:
                continue
            if region in family or (
                "CJK" not in family and region in os.path.basename(path)
            ):
                return path, idx
    return None


class Face:
    def __init__(self, path: str, index: int = 0):
        self.path, self.index = path, index
        self._cache: dict[int, ImageFont.FreeTypeFont] = {}

    def at(self, size: int) -> ImageFont.FreeTypeFont:
        size = max(8, int(size))
        if size not in self._cache:
            self._cache[size] = ImageFont.truetype(self.path, size, index=self.index)
        return self._cache[size]

    def missing(self, text: str) -> list[str]:
        """Characters the font draws as .notdef."""
        f = self.at(64)

        def glyph(ch: str) -> bytes:
            im = Image.new("L", (128, 128), 0)
            ImageDraw.Draw(im).text((16, 16), ch, font=f, fill=255)
            return im.tobytes()

        notdef = glyph("")
        return [ch for ch in sorted(set(text))
                if not ch.isspace() and glyph(ch) == notdef]


# ---------------------------------------------------------------- text

def text_w(font: ImageFont.FreeTypeFont, s: str) -> float:
    return font.getlength(s)


def _is_cjk(ch: str) -> bool:
    o = ord(ch)
    return (0x3000 <= o <= 0x9FFF) or (0xAC00 <= o <= 0xD7AF) or (0xFF00 <= o <= 0xFFEF)


NO_LINE_START = set("、。，．・ー）」』！？…ぁぃぅぇぉっゃゅょァィゥェォッャュョ")


def two_line_splits(s: str, cjk: bool) -> list[tuple[str, str]]:
    out = []
    if not cjk or " " in s and not any(_is_cjk(c) for c in s):
        words = s.split(" ")
        for i in range(1, len(words)):
            out.append((" ".join(words[:i]), " ".join(words[i:])))
        return out
    # CJK: after a space or ideographic comma first, else any char boundary.
    for i in range(1, len(s)):
        a, b = s[:i].rstrip(), s[i:].lstrip()
        if not a or not b or b[0] in NO_LINE_START:
            continue
        # Don't split inside a Latin word (e.g. "Talon", "Redoubt").
        if s[i - 1].isascii() and s[i - 1].isalnum() and s[i].isascii() and s[i].isalnum():
            continue
        out.append((a, b))
    return out


def fit_lines(face: Face, s: str, max_w: float, start: int, min_px: int,
              cjk: bool) -> tuple[list[str], int]:
    """One line at the largest size >= min_px that fits, else the best two-line
    split at the largest size that fits (never below 0.8 × min_px)."""
    size = start
    while size >= min_px:
        if text_w(face.at(size), s) <= max_w:
            return [s], size
        size -= 1
    best: tuple[list[str], int] | None = None
    splits = two_line_splits(s, cjk)
    for size in range(start, int(min_px * 0.8) - 1, -1):
        f = face.at(size)
        good = [(max(text_w(f, a), text_w(f, b)), a, b) for a, b in splits
                if max(text_w(f, a), text_w(f, b)) <= max_w]
        if good:
            # Most balanced split.
            good.sort(key=lambda t: (abs(text_w(f, t[1]) - text_w(f, t[2])), t[0]))
            best = ([good[0][1], good[0][2]], size)
            break
    if best:
        return best
    # Last resort: shrink one line until it fits.
    size = min_px
    while size > 8 and text_w(face.at(size), s) > max_w:
        size -= 1
    return [s], size


# ---------------------------------------------------------------- drawing

def backdrop(w: int, h: int, seed: int, text_bottom: int) -> Image.Image:
    img = Image.new("RGB", (w, h), BG)
    px = ImageDraw.Draw(img)
    band = int(h * 0.45)
    for y in range(band):  # BG_TOP fading into BG
        t = y / band
        c = tuple(round(BG_TOP[i] * (1 - t) + BG[i] * t) for i in range(3))
        px.line([(0, y), (w, y)], fill=c)
    rnd = random.Random(seed)
    for _ in range(int(w * h / 9000)):
        x, y = rnd.randrange(w), rnd.randrange(h)
        if y < text_bottom and abs(x - w / 2) < w * 0.47:
            continue  # keep the caption clean: no star reads as a dot
        a = rnd.choice([60, 90, 120, 170])
        r = 1 if rnd.random() < 0.85 else 2
        r = max(1, round(r * h / 1080))
        c = (round(255 * a / 255 * 0.9 + BG[0]),) * 3
        px.ellipse([x - r, y - r, x + r, y + r], fill=c)
    return img


def rounded_mask(size: tuple[int, int], radius: int, scale: int = 4) -> Image.Image:
    w, h = size
    big = Image.new("L", (w * scale, h * scale), 0)
    ImageDraw.Draw(big).rounded_rectangle(
        [0, 0, w * scale - 1, h * scale - 1], radius=radius * scale, fill=255)
    return big.resize((w, h), Image.LANCZOS)


def draw_text_centered(img: Image.Image, lines: list[str], font, y: float,
                       color, w: int, gap: float) -> float:
    d = ImageDraw.Draw(img)
    asc, desc = font.getmetrics()
    lh = asc + desc
    for line in lines:
        lw = text_w(font, line)
        x = (w - lw) / 2
        # Soft shadow so text holds on any thumbnail.
        d.text((x, y + max(1, lh * 0.04)), line, font=font, fill=(0, 0, 0))
        d.text((x, y), line, font=font, fill=color)
        y += lh + gap
    return y


def compose(src: Image.Image, headline: str, subline: str | None,
            face: Face, cjk: bool, seed: int) -> Image.Image:
    W, H = src.size

    # Screenshot in the lower ~80%.
    max_h = H * SHOT_FRAC
    max_w = W * (1 - 2 * SIDE_PAD)
    s = min(max_h / src.height, max_w / src.width)
    sw, sh = round(src.width * s), round(src.height * s)
    sx = (W - sw) // 2
    sy = H - round(H * BOTTOM_PAD) - sh
    canvas = backdrop(W, H, seed, sy)
    radius = round(min(sw, sh) * 0.035)

    # Glow: cyan rounded rect, blurred, under the shot.
    pad = round(H * 0.03)
    glow = Image.new("L", (W, H), 0)
    ImageDraw.Draw(glow).rounded_rectangle(
        [sx - pad // 3, sy - pad // 3, sx + sw + pad // 3, sy + sh + pad // 3],
        radius=radius + pad // 3, fill=150)
    glow = glow.filter(ImageFilter.GaussianBlur(pad))
    canvas.paste(Image.new("RGB", (W, H), CYAN), (0, 0), glow)

    shot = src.convert("RGB").resize((sw, sh), Image.LANCZOS)
    mask = rounded_mask((sw, sh), radius)
    canvas.paste(shot, (sx, sy), mask)
    # Thin cyan rim.
    rim = Image.new("L", (sw, sh), 0)
    rw = max(2, round(H * 0.0025))
    ImageDraw.Draw(rim).rounded_rectangle(
        [0, 0, sw - 1, sh - 1], radius=radius, outline=110, width=rw)
    rim = ImageChops.multiply(rim, mask)
    canvas.paste(Image.new("RGB", (sw, sh), CYAN_BRIGHT), (sx, sy), rim)

    # Caption band: from the top to just above the glow.
    band_top = round(H * 0.02)
    band_bot = sy - round(H * 0.025)
    band_h = band_bot - band_top
    tw = W * TEXT_W

    head_start = round(H * HEAD_MAX)
    head_min = round(H * HEAD_MIN)
    for shrink in [1.0, 0.92, 0.85, 0.78, 0.7, 0.62]:
        hl, hs = fit_lines(face, headline, tw, round(head_start * shrink),
                           round(head_min * shrink), cjk)
        hf = face.at(hs)
        gap_h = hs * LINE_GAP
        a, dsc = hf.getmetrics()
        block = len(hl) * (a + dsc) + (len(hl) - 1) * gap_h
        sl, ss, sf = [], 0, None
        if subline:
            sub_start = max(round(H * SUB_MIN * shrink), round(hs * SUB_RATIO))
            sl, ss = fit_lines(face, subline, tw, sub_start,
                               round(H * SUB_MIN * shrink), cjk)
            sf = face.at(ss)
            a2, d2 = sf.getmetrics()
            block += round(hs * 0.22) + len(sl) * (a2 + d2) + (len(sl) - 1) * ss * LINE_GAP
        if block <= band_h:
            break
    y = band_top + (band_h - block) / 2
    y = draw_text_centered(canvas, hl, hf, y, WHITE, W, gap_h) - gap_h
    if subline:
        y += round(hs * 0.22)
        draw_text_centered(canvas, sl, sf, y, CYAN_BRIGHT, W, ss * LINE_GAP)
    return canvas


# ---------------------------------------------------------------- main

def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--lang", help="comma-separated languages (default: all)")
    ap.add_argument("--target", help="comma-separated targets (default: all present)")
    args = ap.parse_args()

    with open(CAPTIONS, encoding="utf-8") as fh:
        data = json.load(fh)
    langs = data["languages"]
    if args.lang:
        want = args.lang.split(",")
        unknown = [l for l in want if l not in langs]
        if unknown:
            print(f"unknown language(s): {', '.join(unknown)}", file=sys.stderr)
            return 2
        langs = [l for l in langs if l in want]
    targets = [t for t in TARGETS if os.path.isdir(os.path.join(SHOTS, t))]
    if args.target:
        targets = [t for t in targets if t in args.target.split(",")]
    if not targets:
        print("no screenshot targets found", file=sys.stderr)
        return 2

    # English caption limits.
    for i, sl in enumerate(data["slides"], 1):
        en = sl["captions"]["en"]
        if len(en["headline"]) > 26 or len(en.get("subline") or "") > 40:
            print(f"slide {i}: en caption over 26/40 chars", file=sys.stderr)
            return 2

    latin = Face(RUSSO)
    faces: dict[str, Face] = {}
    skipped: list[str] = []
    for lang in langs:
        if lang in CJK_LANGS:
            spec = _cjk_font_spec(CJK_LANGS[lang])
            if spec is None:
                skipped.append(lang)
                print(f"skip {lang}: no local Noto Sans CJK / Source Han Sans "
                      f"(set NH_CJK_FONT)")
                continue
            faces[lang] = Face(*spec)
            print(f"{lang}: {os.path.basename(spec[0])} #{spec[1]} "
                  f"({faces[lang].at(20).getname()[0]})")
        else:
            faces[lang] = latin

    # Every glyph must exist in the chosen font.
    for lang, face in faces.items():
        text = "".join(s["captions"][lang]["headline"] + (s["captions"][lang].get("subline") or "")
                       for s in data["slides"])
        miss = face.missing(text)
        if miss:
            print(f"{lang}: font lacks {miss!r}", file=sys.stderr)
            return 1

    for target in targets:
        sizes = set()
        for i, slide in enumerate(data["slides"], 1):
            p = os.path.join(SHOTS, target, slide["source"] + ".png")
            if not os.path.isfile(p):
                print(f"missing source {p}", file=sys.stderr)
                return 1
            with Image.open(p) as im:
                sizes.add(im.size)
        print(f"{target}: sources {sorted(sizes)}")
        for lang, face in faces.items():
            outdir = os.path.join(OUT, lang, target)
            os.makedirs(outdir, exist_ok=True)
            for i, slide in enumerate(data["slides"], 1):
                cap = slide["captions"][lang]
                with Image.open(os.path.join(SHOTS, target, slide["source"] + ".png")) as src:
                    src.load()
                    img = compose(src, cap["headline"], cap.get("subline"), face,
                                  lang in CJK_LANGS, seed=1000 + i)
                    assert img.size == src.size and img.mode == "RGB"
                name = f"{i:02d}_{slide['source']}.png"
                img.save(os.path.join(outdir, name), optimize=True)
            print(f"  {lang}/{target}: {len(data['slides'])} files")
    if skipped:
        print(f"skipped: {', '.join(skipped)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
