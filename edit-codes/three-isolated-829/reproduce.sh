#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C
for f in iso3sym hall hallA; do
  "${CXX:-g++}" -O3 -march=native -std=c++17 "$f.cpp" -o "$f"
done
./iso3sym > raw.txt
sort -u raw.txt > all.txt
echo 'b337e6c01628e29ff0ecce9be3019a6dfc66db7e886954e20a13e2fad8d25809  all.txt' | sha256sum -c
./hall all.txt > seam1.out
./hallA all.txt > seam2.out
diff -u seam1.out seam2.out
test "$(grep -Ec '^t [1-7] profiles [0-9]+ ordered pairs [0-9]+ one-gap survivors 0$' seam1.out)" -eq 7
python3 isoAudit.py all.txt 3
if [[ ${1:-} == --independent ]]; then
  "${CXX:-g++}" -O3 -march=native -std=c++17 iso3.cpp -o iso3
  ./iso3 0 1 > shard0.txt &
  p0=$!
  ./iso3 1 16 > shard1.txt &
  p1=$!
  ./iso3 16 65 > shard2.txt &
  p2=$!
  ./iso3 65 210 > shard3.txt &
  p3=$!
  ./iso3 210 4096 > shard4.txt &
  p4=$!
  wait "$p0"; wait "$p1"; wait "$p2"; wait "$p3"; wait "$p4"
  sort -u shard0.txt shard1.txt shard2.txt shard3.txt shard4.txt > independent.txt
  cmp all.txt independent.txt
fi
