#!/usr/bin/env bash
set -euo pipefail
for f in greyGraphList greyStage greyAuditPairs t17Phase phaseScalar seamStream markedSeamAudit; do g++ -std=c++17 -O3 -march=native "$f.cpp" -o "$f";done
mkdir -p replay
./greyGraphList 4 >replay/graphs
while read -r m;do
 python3 execstat.py ./greyStage "$m" >replay/H.$m 2>replay/HL.$m
 python3 execstat.py ./greyAuditPairs "$m" >replay/AH.$m
 cmp <(LC_ALL=C sort replay/H.$m) <(LC_ALL=C sort replay/AH.$m)
 awk '/^DESIGN /' replay/H.$m >replay/D.$m
 ./t17Phase <replay/D.$m >replay/G.$m
 ./phaseScalar <replay/D.$m >replay/AP.$m
 cmp replay/G.$m replay/AP.$m
 ./seamStream replay/G.$m >replay/S.$m
 ./markedSeamAudit "$m" <replay/G.$m >replay/AS.$m
done <replay/graphs
python3 table16.py replay >replay/table.tsv
cmp replay/table.tsv summary.tsv
python3 t16Overflow.py replay/S.* >replay/close.txt
cmp replay/close.txt closeDP.log
while read -r m h g s;do
 echo "$h  replay/H.$m" | sha256sum -c -
 echo "$g  replay/G.$m" | sha256sum -c -
 echo "$s  replay/S.$m" | sha256sum -c -
done < manifest.txt
