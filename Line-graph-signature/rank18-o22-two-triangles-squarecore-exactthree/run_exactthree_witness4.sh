#!/bin/bash
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 cores.txt exactthree-hex-manifest-final.txt" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c -
printf '%s  %s\n' 5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270 "$2" | sha256sum -c -
for j in 0 8 16 24; do
 (ulimit -Sv 130000 -t 45; timeout 55s ./verify_o22_t2_squarecore_exactthree_witness4 "$j" "$1" "$2" > "exactthree-witness-block-$j-final.txt")
done
sha256sum -c <<'HASHES'
92dd294ce27dcb71acf6c0b664eec0ecf182b039093ba702475fb8eeace99d6c  exactthree-witness-block-0-final.txt
b82e73c60f7a402ec393ad0a2d47c0e0c686de274ce96f38ca666de6a0f5fbcc  exactthree-witness-block-8-final.txt
ee06571cbaa63167a34d026504f2346717d3adc038d166d077e25d0c44a8b66c  exactthree-witness-block-16-final.txt
cf3732a2657f004c51c6c03be5c77bf76114c348a70d2ec82b68eedf3570b7fe  exactthree-witness-block-24-final.txt
HASHES
