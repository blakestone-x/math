#!/usr/bin/env bash
set -euo pipefail
for f in t4tau3sym t4tau3scram t4tau3filter seamRole seamShard; do g++ -std=c++17 -O3 -march=native "$f.cpp" -o "$f"; done
python3 execstat.py ./t4tau3sym > primary.raw
python3 execstat.py ./t4tau3scram > audit.raw
cmp primary.raw audit.raw
./t4tau3filter <primary.raw > retained.txt
sha256sum primary.raw retained.txt
mkdir -p replay; cd replay
../seamShard 32 <../retained.txt
for f in shard.*; do ../seamRole < "$f"; done | tee role.log
awk '{for(i=2;i<=NF;i+=2)a[i]+=$i}END{for(i=2;i<=NF;i+=2)printf "%s %.0f ",$(i-1),a[i];print ""}' role.log
