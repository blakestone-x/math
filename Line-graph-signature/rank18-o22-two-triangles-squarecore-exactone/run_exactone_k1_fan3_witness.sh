#!/bin/bash
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 cores.txt fan3-hex-receipt-final.txt" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c - >&2
printf '%s  %s\n' 3da7a8dd05264fac64122a4f1a30689f833a82b83ef93a2cdc0404d86f4a82da "$2" | sha256sum -c - >&2
(ulimit -Sv 184320 -t 40; timeout 50s ./verify_o22_t2_squarecore_exactone_k1_fan3_witness 0 "$1" "$2")
