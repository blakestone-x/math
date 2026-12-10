#!/usr/bin/env bash
set -euo pipefail
for f in fourFew fourFixed fourMateGeneral fourGeneralAudit hallExtendGeneral hallExtendScalarGeneral;do g++ -O3 -std=c++17 "$f.cpp" -o "$f";done
./fourFew >a;cmp a fourFew.out
printf '3\n32769\n'|./fourFixed >fixed;cmp fixed fewFixed.out
./fourMateGeneral <a >b 2>mate.log;cmp b fewMates.out;if grep -q 'capped 1' mate.log;then exit 1;fi
./fourGeneralAudit a b fixed >audit;cmp audit fewMitaudit.out
for f in hallExtendGeneral hallExtendScalarGeneral;do ./"$f" a <b >wins 2>nodes;test ! -s wins;cmp nodes prefix-counts.txt;done
