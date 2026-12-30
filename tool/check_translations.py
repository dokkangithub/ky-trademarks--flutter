"""Fail if any key used with .tr() is missing from either translation file,
or if the two files don't have the same keys."""
import json, re, sys, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
ar = json.loads((root / 'assets/translation/ar-EG.json').read_text(encoding='utf-8'))
en = json.loads((root / 'assets/translation/en-US.json').read_text(encoding='utf-8'))
errors = []
for k in sorted(set(ar) ^ set(en)):
    errors.append(f"key only in {'ar' if k in ar else 'en'}: {k}")
used = set()
for f in (root / 'lib').rglob('*.dart'):
    used |= set(re.findall(r"""['"]([A-Za-z0-9_ .\-]+)['"]\s*\.tr\(""", f.read_text(encoding='utf-8')))
for k in sorted(used):
    if k not in ar or k not in en:
        errors.append(f"used in code but missing: {k}")
print(f"{len(ar)} keys, {len(used)} used")
if errors:
    print("\n".join(errors[:200]))
    sys.exit(1)
