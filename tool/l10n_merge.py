#!/usr/bin/env python3
"""TEMPORARY (l10n extraction): merges lib/l10n/parts/en_*.json into
lib/l10n/app_en.arb. Duplicate keys are an error. Deleted after the pass."""
import glob, json, os, sys
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
out = {"@@locale": "en"}
seen = {}
for p in sorted(glob.glob(os.path.join(root, 'lib/l10n/parts/en_*.json'))):
    with open(p, encoding='utf-8') as f:
        d = json.load(f)
    for k, v in d.items():
        if k == '@@locale':
            continue
        if k in out:
            sys.exit(f'duplicate key {k} in {p} (also in {seen[k]})')
        out[k] = v
        seen[k] = p
dst = os.path.join(root, 'lib/l10n/app_en.arb')
tmp = dst + '.tmp%d' % os.getpid()
with open(tmp, 'w', encoding='utf-8') as f:
    json.dump(out, f, ensure_ascii=False, indent=2)
    f.write('\n')
os.replace(tmp, dst)
print('app_en.arb:', sum(1 for k in out if not k.startswith('@')), 'keys')
