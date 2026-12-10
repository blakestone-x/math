#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C
CXX=${CXX:-g++}
for name in tau3sym hall hallA t3types audit-distance-table; do
  "$CXX" -O3 -std=c++17 "$name.cpp" -o "$name"
done
./audit-distance-table
./tau3sym > raw.txt
sort raw.txt > sorted-raw.txt
printf '%s\n' '125a063ad4cbc9e256931cbc73666424636aad6024457c9cc56b50b7d07122de  sorted-raw.txt' | sha256sum -c
python3 tauFilt.py 3 < raw.txt | sort > cover3.txt
printf '%s\n' 'bb677bd67ed4fdf1f8e6918bba1ca2e1ca3f1562a84f66f01c030f1707525cf7  cover3.txt' | sha256sum -c
./hall cover3.txt > hall.out
./hallA cover3.txt > hallA.out
diff -u hall.out hallA.out
grep -Fx 't 3 profiles 121914 ordered pairs 112260476 one-gap survivors 0' hall.out
python3 isoAudit.py cover3.txt 0 > scalar.out
grep -Fx 'canonical balanced and scalar-edit-geodesic halfsets: 121914 pair distances independently audited: 819918' scalar.out
./t3types ../third-defect-hamming-818/census.txt cover3.txt > types.out
if [[ ${1:-} == --independent ]]; then
  "$CXX" -O3 -std=c++17 tau3.cpp -o tau3
  ./tau3 0 1 > shard0.txt &
  w0=$!
  ./tau3 1 27 > shard1.txt &
  w1=$!
  ./tau3 27 256 > shard2.txt &
  w2=$!
  ./tau3 256 4096 > shard3.txt &
  w3=$!
  wait "$w0"; wait "$w1"; wait "$w2"; wait "$w3"
  sort -u shard0.txt shard1.txt shard2.txt shard3.txt > independently-sorted.txt
  cmp sorted-raw.txt independently-sorted.txt
fi
