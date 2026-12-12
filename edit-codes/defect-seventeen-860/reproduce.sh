#!/usr/bin/env bash
set -euo pipefail
for f in t17family t17UnifiedH t17Phase phaseScalar seamStream hallEnd; do g++ -O3 -std=c++17 -march=native "$f.cpp" -o "$f"; done
for k in 0 2; do
 python3 execstat.py ./t17family "$k" > H"$k"
 grep '^DESIGN ' H"$k" > D"$k"
 python3 execstat.py ./t17Phase < D"$k" > G"$k"
 python3 execstat.py ./phaseScalar < D"$k" > A"$k"
 cmp G"$k" A"$k"
 python3 execstat.py ./seamStream G"$k"
 python3 execstat.py ./hallEnd G"$k"
done
python3 execstat.py ./t17UnifiedH > xor
cmp xor H0
sha256sum H0 H2 G0 G2
