#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C
for f in tau4sym hall hallA; do
  "${CXX:-g++}" -O3 -march=native -std=c++17 "$f.cpp" -o "$f"
done
./tau4sym > raw.txt
sort raw.txt > all.txt
echo '9e5d7a9bff6911ec6a646bafc10e63b06a59c0915ab65b5c1a27664cc351a928  all.txt' | sha256sum -c
python3 tauFilt.py 4 < raw.txt | sort > cover4.txt
echo 'eb9db11a567c31c8362701d4e67ba224c6e51f19ca969d35af2f26860e686459  cover4.txt' | sha256sum -c
./hall cover4.txt > seam1.out
./hallA cover4.txt > seam2.out
diff -u seam1.out seam2.out
grep -Fx 't 3 profiles 30909 ordered pairs 17602497 one-gap survivors 0' seam1.out
python3 isoAudit.py cover4.txt 0
