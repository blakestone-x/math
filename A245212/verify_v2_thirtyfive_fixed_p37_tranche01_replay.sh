#!/usr/bin/env bash
# A245212 fixed p37, tranche 01: blocks 1–8 except the frozen 8/8 pilot.
set -euo pipefail
if [ "$#" -ne 0 ]; then echo 'this driver only covers tranche 01' >&2; exit 2; fi
here=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
pre="$here/verify_v2_thirtyfive_fixed_p37_preflight.js"
exact="$here/verify_v2_thirtyfive_fixed_p37_tranche01.js"
block_dir="${P37_BLOCK_DIR:-$here}"
counts=(0 7 9 12 7 9 11 10 8)
pins=(unused 2f5492b09502654ae7fa2c0311033d6e7e712b326a265bbd33e80dce1d91ff56 40d25130b90d11e2c5b62b29502fdefed596d5fdba15092a6f6f84ca825d00b6 7d1463c4d2a8eb75db8d91de9df66e2a5f456c2aba365a3121a60ee66f26642d a6af68e04585c1d349a495667819cc5a456090bdd26ed6b0ac930f75caa2976b 3511c0ec02faf94cd516c7b2f8c3fcf47afc23f4e41112028a8e798bc2770a51 13731dbbbb1164c4cf0823cc27dadb1cf23d244360d82f56aa83f99799072557 a695e05982833c3679631d37889c48328f98c0f6fc662580d7cc99ba7f38b739 67044df7096cd068ab2ab9d4cac5d51816e6643934d9fc0b95cb89937a9d9218)
for b in $(seq 1 8); do
  path="$block_dir/v2-thirtyfive-fixed-p37-block$b.json"
  if [ -f "$path" ]; then
    file_sha=$(sha256sum < "$path"); file_sha="${file_sha%% *}"
    [ "$file_sha" = "${pins[b]}" ] || { echo "immutable block file checksum failed: $b" >&2; exit 1; }
    row=$(cat -- "$path")
  else
    row=$(timeout -k 1 20 node --max-old-space-size=64 "$pre" block "$b")
  fi
  sha=$(printf '%s\n' "$row" | sha256sum); sha="${sha%% *}"
  [ "$sha" = "${pins[b]}" ] || { echo "immutable block checksum failed: $b" >&2; exit 1; }
  printf 'BLOCK %s %s\n' "$b" "$sha"
  for j in $(seq 1 "${counts[b]}"); do
    if [ "$b:$j" = 8:8 ]; then continue; fi
    time P37_BLOCK_DATA="$row" timeout -k 1 45 node --max-old-space-size=64 "$exact" "$b" "$j"
  done
done
