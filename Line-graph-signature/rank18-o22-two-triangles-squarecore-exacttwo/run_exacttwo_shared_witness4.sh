#!/bin/bash
set -euo pipefail
if [[ $# != 3 ]]; then echo "usage: $0 cores.txt frozen-shared-count-dir fresh-output-dir" >&2; exit 2; fi
printf '%s  %s\n' 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 "$1" | sha256sum -c - >&2
mkdir "$3"
for j in 0 16 32 48; do
 case "$j" in
   0) d=da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30; w=2df60caadba4f59062e3a0bda821274dbb9bbf2db4651402d47b7313bfc73568 ;;
   16) d=9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165; w=48b38469b0e3890ce012c546bcc7ce93b8745125a724352b6e6c569f4e95f4cf ;;
   32) d=82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7; w=96b90933ae055473f363765a6dbccf9ed2f4eec33ed8c846b68b866163dfd51f ;;
   48) d=63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691; w=3821f43484966ef5bbecc9084f19a132cdf7f954432547e4a3760bf46486ab41 ;;
 esac
 p="$2/shared64-$j-hex-final.txt"
 printf '%s  %s\n' "$d" "$p" | sha256sum -c - >&2
 (ulimit -Sv 158720 -t 60; timeout 70s ./verify_o22_t2_squarecore_exacttwo_shared_witness4 "$j" "$1" "$p" > "$3/shared64-$j-witness-final.txt")
 printf '%s  %s\n' "$w" "$3/shared64-$j-witness-final.txt" | sha256sum -c - >&2
 cat "$3/shared64-$j-witness-final.txt"
done
