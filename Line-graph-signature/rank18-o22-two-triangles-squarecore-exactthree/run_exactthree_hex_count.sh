#!/bin/bash
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 cores.txt exactthree-pilot-count-final.txt" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c -
printf '%s  %s\n' 6acb46b76db1ecfe0036f0bc93f16994c5381cd109cb59d93d603853436c7e95 "$2" | sha256sum -c -
(ulimit -Sv 100000 -t 15; timeout 20s ./manifest_o22_t2_squarecore_exactthree_prehex "$1" > exactthree-prehex-rows-final.txt)
echo '49ce3a4dbb3a22c5f0d46f00791ff593634f4664807ca684cbdd6581543d113f  exactthree-prehex-rows-final.txt' | sha256sum -c -
(ulimit -Sv 100000 -t 15; timeout 20s ./count_o22_t2_squarecore_exactthree_hex "$1" exactthree-prehex-rows-final.txt "$2" > exactthree-hex-manifest-final.txt)
echo '5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270  exactthree-hex-manifest-final.txt' | sha256sum -c -
