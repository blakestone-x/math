#!/usr/bin/env bash
set -euo pipefail
out=$1
while read -r m;do
 [ ! -s "$out/W.$m" ] || continue
 python3 execstat.py ./greyStageFast "$m" > "$out/H.$m" 2> "$out/HL.$m"
 awk '/^DESIGN /{print}' "$out/H.$m" > "$out/D.$m"
 python3 execstat.py ./t17Phase < "$out/D.$m" > "$out/half.tmp" 2> "$out/PL.$m"
 sha256sum "$out/half.tmp" > "$out/sum.$m"
 python3 execstat.py ./seamStream "$out/half.tmp" > "$out/S.$m" 2> "$out/SL.$m"
 python3 checkSurvival.py < "$out/S.$m" > "$out/W.$m.tmp"
 mv "$out/W.$m.tmp" "$out/W.$m"
 if grep -q '^WIN' "$out/W.$m"; then exit 0;fi
done < "$out/graphs"
