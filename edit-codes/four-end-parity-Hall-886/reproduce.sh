#!/usr/bin/env bash
set -euo pipefail
for p in fourEven fourEvenMate fourEvenAudit hallExtend hallExtendScalar;do g++ -O3 -std=c++17 "$p.cpp" -o "$p"; done
./fourEven > a; cmp a fourEven.out;./fourEvenMate <a > b 2>mate.log;cmp b fourEvenMate.out
if grep -q 'capped 1' mate.log;then echo capped >&2;exit 1;fi
./fourEvenAudit a b > structural;cmp structural fourEvenAudit.out
for chk in hallExtend hallExtendScalar;do ./"$chk" a <b >winners 2>nodes;test ! -s winners;cmp nodes prefix-counts.txt;done
python3 hallRuleCheck.py |cmp - hallRuleCheck.out
