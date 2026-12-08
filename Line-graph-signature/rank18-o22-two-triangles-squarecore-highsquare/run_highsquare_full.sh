#!/bin/bash
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 cores.txt highsquare-pilot-count-final.txt" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c -
printf '%s  %s\n' 031ad6a181625e9813ff541bc5e2821794cbd0965d00beb746bb6de21e565104 "$2" | sha256sum -c -
(ulimit -Sv 100000 -t 15; timeout 20s ./verify_o22_t2_squarecore_highsquare_full --count "$1" "$2" > highsquare-full-count-final.txt)
echo '043af3d577e568b4a059370c886d584da9ef97a95fa7761da07cf12fd8204930  highsquare-full-count-final.txt' | sha256sum -c -
(ulimit -Sv 100000 -t 15; timeout 20s ./verify_o22_t2_squarecore_highsquare_full --witness "$1" "$2" highsquare-full-count-final.txt > highsquare-full-witness-final.txt)
echo '10d08d746fbe401577acbbeacb6c10b83122646155605fe747cac63e09cd689f  highsquare-full-witness-final.txt' | sha256sum -c -
