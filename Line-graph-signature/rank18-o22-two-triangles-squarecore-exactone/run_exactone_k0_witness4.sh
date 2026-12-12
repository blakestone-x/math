#!/bin/bash
set -euo pipefail
if [[ $# != 3 ]]; then echo "usage: $0 cores.txt frozen-k0-count-dir fresh-output-dir" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c - >&2
mkdir "$3"
for j in 0 8 16 24; do
 case "$j" in
   0) d=00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa; w=4ddb5398eda972874d7f59da389149623745f3c87363b5f9622e8f26cc3445e4 ;;
   8) d=325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330; w=540034a715692da200ba354f2a2e1288ff6e18369c7c24b3387970123cdbc4c2 ;;
   16) d=53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0; w=f041df22b09e7d0a04a745eaa5963f7b74367f12ce90fb5af086168ec31001db ;;
   24) d=849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08; w=b39ecf12d52c85052818790de341382eb0975c51a8de921d5f2655f6a0102f6e ;;
 esac
 p="$2/k0-32-$j-hex-final.txt"
 printf '%s  %s\n' "$d" "$p" | sha256sum -c - >&2
 (ulimit -Sv 184320 -t 40; timeout 50s ./verify_o22_t2_squarecore_exactone_k0_witness4 "$j" "$1" "$p" > "$3/k0-32-$j-witness-final.txt")
 printf '%s  %s\n' "$w" "$3/k0-32-$j-witness-final.txt" | sha256sum -c - >&2
 cat "$3/k0-32-$j-witness-final.txt"
done
