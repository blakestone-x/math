#!/usr/bin/env bash
# A245212 fixed p37, tranche 04: exact disjoint blocks 45–63 only.
set -euo pipefail
if [ "$#" -ne 0 ]; then echo 'this driver only covers tranche 04' >&2; exit 2; fi
here=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
pre="$here/verify_v2_thirtyfive_fixed_p37_preflight.js"
exact="$here/verify_v2_thirtyfive_fixed_p37_tranche04.js"
block_dir="${P37_BLOCK_DIR:-$here}"
counts=(11 11 10 11 11 12 12 12 12 11 12 13 12 13 13 13 13 10 1)
pins=(89f1039145487ad7c57f687bcc7803b094d6fd55d72697da2f5eb6d92b7e8a75 e647a4617a145618287f31790e89a18c26231748db82ec754598d808448699af 041b44b1ea0289c83761800bcf1905e5f2c15c94213f668971dc7dd6db99d8d7 6f78f0812ad262caab40b992001c5c8b63df875e13445ee2fb3532f534af4999 83c55e741e4856e959bc117e6272c7071770170a4ace76e88a92a4522af68106 c2ea4c43fd918cda38d47d6151af2e09455980461649b11081fa6d3b8ce15013 23448e347d937b746df5fdc752428cf93c44b5567a3b9e3f01d723dd3e4105c0 6a3181a2a8e04caba71ed4fe00b130f620d317cfd5dbc56cebf44e6fbd044300 c8928e51f068ec2ca8ddc6748d52644abb81dd3aa8ddcd20027ac4406776e2a6 d62806e453be1c655646d7883d151b1f59417ab9d250aa4d9549f85045bd0768 73c0419ab6211aca8f276c01bb88711c61a74f2dfebd94e7968e5f4388c760ce 02ed5e15f67e86e39cf833d94754b30ff633bbb52a631241f05cf19a2347c2e1 d1485bf4597ba4489b06caa36aacc9da42e3b6ef2a907d293f8da77b32aafb47 e52a87c3d9ad5898bc45899140fdbfe91dd5695245f74f63bcfe15e3547912af 03d2abb984aeeeeb17d5395a054479b34860f783e259a6919d2568fe1f86b026 2d0d95559e170a728ccc5ec6c4eda26a908bfcb214e20304f1b15d4e9feb90c6 f573f9715ed461ed863fd311c79282bb0b7e279632743413a5bb3c8becfdfe79 d2ba4f9afadb669c48fd251a25c1d57c91b03cddd6df2c31bfc59c0b9472f674 5cdba13b5769d003905ddc0c9bfadcd9aa29972536a5bb9b090a5200348aeee9)
for b in $(seq 45 63); do
  path="$block_dir/v2-thirtyfive-fixed-p37-block$b.json"
  if [ -f "$path" ]; then
    file_sha=$(sha256sum < "$path"); file_sha="${file_sha%% *}"
    [ "$file_sha" = "${pins[b-45]}" ] || { echo "immutable block file checksum failed: $b" >&2; exit 1; }
    row=$(cat -- "$path")
  else
    row=$(timeout -k 1 20 node --max-old-space-size=64 "$pre" block "$b")
  fi
  sha=$(printf '%s\n' "$row" | sha256sum); sha="${sha%% *}"
  [ "$sha" = "${pins[b-45]}" ] || { echo "immutable block checksum failed: $b" >&2; exit 1; }
  printf 'BLOCK %s %s\n' "$b" "$sha"
  for j in $(seq 1 "${counts[b-45]}"); do
    time P37_BLOCK_DATA="$row" timeout -k 1 45 node --max-old-space-size=64 "$exact" "$b" "$j"
  done
done
