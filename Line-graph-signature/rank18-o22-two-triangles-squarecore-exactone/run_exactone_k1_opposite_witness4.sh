#!/bin/bash
set -euo pipefail
if [[ $# != 3 ]]; then echo "usage: $0 cores.txt frozen-opposite-count-dir fresh-output-dir" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c - >&2
mkdir "$3"
for j in 0 8 16 24; do
 case "$j" in
   0) d=caae3e92b248f9ab4d4253d9014be825b24e327450daba6d2d0d18c6a0f95c02; w=e635f1e1bf7e592e9fc57e94b3efb7f32347e9bc8165005360a60aed5d31fd05 ;;
   8) d=71c700be4b2cd52ef3a8baaf5f01ad9e48a5db2d12759e76c800cd6752e29ce5; w=d6795c9b80da905555dc2bf5f52f3fb6dea5770afd5667b48b338e34421d4a56 ;;
   16) d=71faa747e2db78201aa7496a3360ae61b3b2efc246a407108bccac8df2d33bf0; w=d6b6234a22e8be4afb1246755c05e618554ba18de2d561ce1a9f23fe6d9beae1 ;;
   24) d=a02b2cb80af2a04ea2759ac06e12c56d99047083ff7f6213fba594f347134960; w=5961a955b96751406bf4d00cb2039cfd62f02b934bf4a675c2016c816f66f8c0 ;;
 esac
 p="$2/opposite32-$j-hex-final.txt"
 printf '%s  %s\n' "$d" "$p" | sha256sum -c - >&2
 (ulimit -Sv 184320 -t 40; timeout 50s ./verify_o22_t2_squarecore_exactone_k1_opposite_witness4 "$j" "$1" "$p" > "$3/opposite32-$j-witness-final.txt")
 printf '%s  %s\n' "$w" "$3/opposite32-$j-witness-final.txt" | sha256sum -c - >&2
 cat "$3/opposite32-$j-witness-final.txt"
done
