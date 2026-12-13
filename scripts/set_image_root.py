"""Point the dataset JSONL image paths at your local Objects365 copy (run once after cloning).

The committed splits store images as "$O365_DIR/images/{train,val}/patchN/objects365_*.jpg".
  python scripts/set_image_root.py                  # uses $O365_DIR from env.sh
  python scripts/set_image_root.py /data/objects365  # or an explicit root
Rewrites obj365/*.jsonl in place; idempotent only from the placeholder form.
"""
import glob
import os
import sys

root = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("O365_DIR")
if not root:
    sys.exit("give the Objects365 root as an argument or set $O365_DIR (source env.sh)")
root = root.rstrip("/")
repo = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for p in sorted(glob.glob(os.path.join(repo, "obj365", "*.jsonl"))):
    s = open(p).read()
    n = s.count('"$O365_DIR/')
    if n:
        with open(p + ".tmp", "w") as f:
            f.write(s.replace('"$O365_DIR/', f'"{root}/'))
        os.replace(p + ".tmp", p)
    print(f"{p}: {n} paths rewritten")
