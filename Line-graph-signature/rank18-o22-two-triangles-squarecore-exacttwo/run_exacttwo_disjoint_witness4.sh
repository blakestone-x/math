#!/bin/bash
set -euo pipefail
if [[ $# != 3 ]]; then echo "usage: $0 cores.txt frozen-disjoint-count-dir fresh-output-dir" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c - >&2
mkdir "$3"
for j in 0 32 64 96; do
 case "$j" in
   0) d=e257ce25bdb92307b2d8c71fe7843a2e08b480772acde52edf1ffd75729536a0; w=d27e264d93dcbd5d7469c842c3c093398aea6420d700b2a0f3810271106dc9d3 ;;
   32) d=ae9f338029c95c64c3d7afa2043c22eaf194296f5b496e27cf3f9a6a965ecd57; w=8ad783d9536d63524737b275d811ae9c66954479e99d620099141bc5df52e246 ;;
   64) d=11107f9422b28e6c82bf3e8d520de932b63ef4caf0539f39c8cc1a385ee0e778; w=5b77598b56a5502b06743ef35dbc6efe1ba081bae9227d49fad270e273966c8b ;;
   96) d=29aa539831f1440f8c6100e522b53c975321181e42730e5358d6adeababa089f; w=d760bae882dbbddc77c175e712d4266528d1d70ab04c1347ea9ed78c8fef75ea ;;
 esac
 p="$2/disjoint128-$j-hex-final.txt"
 printf '%s  %s\n' "$d" "$p" | sha256sum -c - >&2
 (ulimit -Sv 158720 -t 60; timeout 70s ./verify_o22_t2_squarecore_exacttwo_disjoint_witness4 "$j" "$1" "$p" > "$3/disjoint128-$j-witness-final.txt")
 printf '%s  %s\n' "$w" "$3/disjoint128-$j-witness-final.txt" | sha256sum -c - >&2
 cat "$3/disjoint128-$j-witness-final.txt"
done
