#!/bin/sh
# Render design/*.html into images/*.png at 1600 x 1000 with Orca's browser: four 800 x 500 tiles, stitched.
# Usage: sh design/capture.sh   (from the repo root, inside Orca)
set -e
O="${ORCA_CLI_COMMAND:-orca}"
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
shot() { # page html out
  page=$("$O" tab create --url "file://$root/design/$1" --json | python3 -I -c 'import json,sys;print(json.load(sys.stdin)["result"]["browserPageId"])')
  i=0
  for ty in 0 500; do for tx in 0 800; do
    "$O" eval --page "$page" --expression "document.getElementById('stage').style.transform='translate(-${tx}px,-${ty}px)'" --json >/dev/null
    p=$("$O" screenshot --page "$page" --json | python3 -I -c 'import json,sys;print(json.load(sys.stdin)["result"]["path"])')
    cp "$p" "$tmp/$2-$i.png"; i=$((i + 1))
  done; done
  python3 -I "$root/design/stitch.py" "$root/images/$2.png" 2 2 800 500 "$tmp/$2-0.png" "$tmp/$2-1.png" "$tmp/$2-2.png" "$tmp/$2-3.png"
  "$O" tab close --page "$page" --json >/dev/null 2>&1 || true
}
shot cover.html cover
shot workspace.html dark
shot 'workspace.html?light' light
rm -r "$tmp"
