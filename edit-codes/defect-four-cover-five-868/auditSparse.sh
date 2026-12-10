#!/usr/bin/env bash
set -euo pipefail
d=$1
while read -r m;do
 [ ! -s "$d/W.$m" ] && { while [ ! -s "$d/W.$m" ];do sleep 1;done; }
 [ ! -e "$d/ok.$m" ] || continue
 python3 execstat.py ./greyAuditPairs "$m" >"$d/AH.$m" 2>"$d/AHL.$m"
 cmp <(LC_ALL=C sort "$d/AH.$m") <(LC_ALL=C sort "$d/H.$m")
 python3 execstat.py ./phaseScalar <"$d/D.$m" >"$d/check.tmp" 2>"$d/APL.$m"
 inhash=$(cut -d' ' -f1 "$d/sum.$m")
 echo "$inhash  $d/check.tmp" | sha256sum -c - >"$d/AP.$m"
 python3 execstat.py ./markedSeamAudit "$m" <"$d/check.tmp" >"$d/AS.$m" 2>"$d/ASL.$m"
 python3 - "$d" "$m" <<'PY'
import sys,re,pathlib
d=pathlib.Path(sys.argv[1]);m=sys.argv[2];a=[int(x) for x in re.findall(r'\b\d+\b',(d/('AS.'+m)).read_text())];b=[int(x) for x in re.findall(r'\b\d+\b',(d/('S.'+m)).read_text().splitlines()[-1])];assert a==[b[0],*b[3:]]
PY
 touch "$d/ok.$m"
done <"$d/graphs"
