#!/usr/bin/env bash
set -euo pipefail
python3 h6orders.py > skeleton.txt
for f in profile6 reverseProfile6 near6all; do g++ -std=c++17 -O3 -march=native "$f.cpp" -o "$f"; done
python3 execstat.py ./profile6 < h6orders.txt > profile6.raw
python3 execstat.py ./reverseProfile6 < h6orders.txt > fix.raw
python3 execstat.py ./near6all > metric.raw
grep '^SET ' profile6.raw | cmp - metric.raw
python3 canon6.py < profile6.raw > near17.replay
cmp near17.txt near17.replay
sha256sum h6orders.txt profile6.raw near17.replay
python3 verify-tables.py
