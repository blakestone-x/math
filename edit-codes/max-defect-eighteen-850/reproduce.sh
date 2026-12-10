#!/usr/bin/env bash
set -euo pipefail
for f in endpoint endpointAudit seamRoleWitness seamShard; do g++ -O3 -std=c++17 -march=native "$f.cpp" -o "$f"; done
python3 execstat.py ./endpoint > primary.raw
python3 execstat.py ./endpointAudit > audit.raw
grep '^HALF:' primary.raw > halves
grep '^HALF:' audit.raw | cmp - halves
sha256sum halves
mkdir -p replay; cd replay
../seamShard 32 < ../halves
for f in shard.*; do ../seamRoleWitness < "$f"; done > witness.log
awk '/^halfsets /{for(i=2;i<=NF;i+=2)a[i]+=$i; for(i=1;i<=NF;i+=2)h[i]=$i}END{for(i=2;i<=14;i+=2)printf "%s %.0f ",h[i-1],a[i];print ""}' witness.log
python3 ../checkEndpointSurvivors.py < witness.log
