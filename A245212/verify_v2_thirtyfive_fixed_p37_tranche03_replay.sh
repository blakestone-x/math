#!/usr/bin/env bash
# A245212 fixed p37, tranche 03: exact disjoint blocks 25–44 only.
set -euo pipefail
if [ "$#" -ne 0 ]; then echo 'this driver only covers tranche 03' >&2; exit 2; fi
here=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
pre="$here/verify_v2_thirtyfive_fixed_p37_preflight.js"
exact="$here/verify_v2_thirtyfive_fixed_p37_tranche03.js"
block_dir="${P37_BLOCK_DIR:-$here}"
counts=(10 10 10 10 9 10 10 10 10 11 10 9 10 11 10 10 12 10 12 10)
pins=(1c3840c9cfa8c4489f08259d7883ce719c2dc33e6727c5d4dfc38002af4b41ef ccadefc56a7d50be4160ba99855290136212e0cb5e748621d4bce0c6b67ff406 e735272731085f30d62f0280911e16fce22adaa63553558190a192b8df4822e2 a1350d22fcb98f84474426511deb4bafef292af50a6be9d865aefec6c68205ac 962136c1f6d246edea3525263edce2625ecc7c1a503f5d35b29e883dca8e46da 7dd6bffeeb2265c43a416667429433e26e0f056312e73c5ce1388718914802a0 514f8263ae8ad9cf531085aa130a201d03e98aa950b74c9efb0806ffdf8448e3 e3958e783a271de6645e8c6502f87516e2c62c45682aa752ea13e1df5d2b2358 710cf9bd6ea4db0667b9a05c204601b98227964b8439a8594d207c1c0647ab64 be5986bce8d6e5ff1d74c1faeea0de461ba4cc6e49260f4903d6285f74e8e915 48b53ef0153536241f91172aae78358e176c75faf4d947429084611c3a15a3e1 28d1616c90ca8724226b584a0e8aec76d80ea4df803cc621c0f0fb0c845d4971 d6c448240698b0dac0b17caa27b0995bfc4e6629d4da1f197b8be310720850d6 6d3b544bc195edf0252aa5bb30cfd4793dd44c07b8a5af11e45c2e4e5e10dd9b 354f78340faa620eda5b5d46ceb6b22920ba6db0a6a0a85c8cf5095fba1d1ceb 5201153f03bd7cfbbdb8dd2f4c166d5d356078f4eb3008e26579b8de9a087010 3494dcecdf2891fa00b14c46f3b08b9ef89606bf3511cafa4b789864d29836f3 834871c3b36d15cad7246e03f61d8b456574dbc69898e3ff27ccd2dba0728bb9 020eccf3b11bd46385be1000775e4d43d52f79979261873558c1ed839bf5a0b2 bf8e5ba7dd1ee85125b3018a620ef54409920d79d67083e86cdeeb494c635149)
for b in $(seq 25 44); do
  path="$block_dir/v2-thirtyfive-fixed-p37-block$b.json"
  if [ -f "$path" ]; then
    file_sha=$(sha256sum < "$path"); file_sha="${file_sha%% *}"
    [ "$file_sha" = "${pins[b-25]}" ] || { echo "immutable block file checksum failed: $b" >&2; exit 1; }
    row=$(cat -- "$path")
  else
    row=$(timeout -k 1 20 node --max-old-space-size=64 "$pre" block "$b")
  fi
  sha=$(printf '%s\n' "$row" | sha256sum); sha="${sha%% *}"
  [ "$sha" = "${pins[b-25]}" ] || { echo "immutable block checksum failed: $b" >&2; exit 1; }
  printf 'BLOCK %s %s\n' "$b" "$sha"
  for j in $(seq 1 "${counts[b-25]}"); do
    time P37_BLOCK_DATA="$row" timeout -k 1 45 node --max-old-space-size=64 "$exact" "$b" "$j"
  done
done
