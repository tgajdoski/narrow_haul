#!/usr/bin/env python3
"""In-App Event (App Store) and Promotional content (Google Play) images.

Crops HUD-free flight renders into:
  <event>_card_1920x1080.jpg     App Store event card + Play promo image (16:9)
  <event>_details_1080x1920.jpg  App Store event details page (9:16)

Sources (render them first):
  art_src/store/screenshots/events/   integration_test/store_screenshots_test.dart
                                      with STORE_TARGETS=events (3840×2160)
  art_src/store/screenshots/key_art/  the header key art (5244×2950)

Both stores forbid text, logos, borders and gradients on these images, so the
art is the game's own frame, cropped and scaled only. Each event names the
point (fractions of the source frame) the crops centre on: the ship. Play's
safe zone (15% top, 10% sides, 20% bottom) is met when the subject sits near
the middle, so the card is centred a little above the frame's centre.

Usage: python3 tool/store/make_event_art.py   (needs Pillow)
Writes art_src/store/events/.
"""
import os
import sys

from PIL import Image

ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
SHOTS = os.path.join(ROOT, 'art_src', 'store', 'screenshots')
OUT = os.path.join(ROOT, 'art_src', 'store', 'events')

# event -> (source, card centre (x, y), details centre (x, y), card zoom).
# Centres are fractions of the source frame; zoom > 1 crops tighter.
EVENTS = {
    'daily_dispatch': ('key_art/01_alien_05.png', (0.5, 0.5), (0.5, 0.5), 1.0),
    'salvage_chaos': ('events/chaos_alien_05.png', (0.5, 0.5), (0.55, 0.5), 1.0),
    'salvage_chaos_spores': ('events/spores_alien_03.png', (0.5, 0.5), (0.7, 0.5), 1.0),
    'midwinter_airlift': ('events/midwinter_ice_03.png', (0.5, 0.5), (0.55, 0.5), 1.0),
    'relic_storm': ('events/relic_storm_alien_03.png', (0.5, 0.5), (0.55, 0.5), 1.0),
    'long_night': ('events/expedition_exp_03.png', (0.5, 0.5), (0.5, 0.5), 1.0),
    'long_night_alt': ('events/expedition_exp_06.png', (0.5, 0.5), (0.5, 0.5), 1.0),
}

# Per-event centre overrides from the command line or a tuning pass go here.


def crop(img, aspect, centre, zoom=1.0):
    """Largest box of [aspect] (w/h) inside [img], / [zoom], around [centre]."""
    w, h = img.size
    cw = min(w, h * aspect) / zoom
    ch = cw / aspect
    cx = min(max(centre[0] * w, cw / 2), w - cw / 2)
    cy = min(max(centre[1] * h, ch / 2), h - ch / 2)
    return img.crop((round(cx - cw / 2), round(cy - ch / 2), round(cx + cw / 2), round(cy + ch / 2)))


def main():
    os.makedirs(OUT, exist_ok=True)
    made = 0
    for name, (src, card_c, det_c, zoom) in EVENTS.items():
        path = os.path.join(SHOTS, src)
        if not os.path.exists(path):
            print(f'skip {name}: {src} missing', file=sys.stderr)
            continue
        img = Image.open(path).convert('RGB')
        card = crop(img, 16 / 9, card_c, zoom).resize((1920, 1080), Image.LANCZOS)
        card.save(os.path.join(OUT, f'{name}_card_1920x1080.jpg'), quality=92)
        if img.size[1] < 1920:
            print(f'warn {name}: source {img.size[1]} px tall, details image is upscaled', file=sys.stderr)
        det = crop(img, 9 / 16, det_c).resize((1080, 1920), Image.LANCZOS)
        det.save(os.path.join(OUT, f'{name}_details_1080x1920.jpg'), quality=92)
        made += 1
        print(f'{name}: card + details')
    print(f'{made} events -> {os.path.relpath(OUT, ROOT)}')


if __name__ == '__main__':
    main()
