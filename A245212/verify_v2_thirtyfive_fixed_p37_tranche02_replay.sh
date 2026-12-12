#!/usr/bin/env bash
# A245212 fixed p37, tranche 02: exact disjoint blocks 9–24 only.
set -euo pipefail
if [ "$#" -ne 0 ]; then echo 'this driver only covers tranche 02' >&2; exit 2; fi
here=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
pre="$here/verify_v2_thirtyfive_fixed_p37_preflight.js"
exact="$here/verify_v2_thirtyfive_fixed_p37_tranche02.js"
block_dir="${P37_BLOCK_DIR:-$here}"
counts=(10 11 8 8 10 11 11 9 9 9 10 10 10 10 10 10)
pins=(47d949ade0181ad1210fff97212fe1826682b1f2cf4b9f2482944115e0a0bc5c 3bf5a986916b17a03d988e6cabd3c55d5cc384be4503db3b5e91c59022553ac5 f1f680a65b34ebbc6d7a9b58dcd55fb5580b56f0eda8201a23231f5c7277d5e6 4a21d0340eb54642ff7a58a193ef9b6b991c617e6000da5077e4fdaaf81b077c be90f83650fd2a9feaac3940155ff978393c7e3f2efc841f20dc08357f6bcb8b a6fd9587e619bf43184ddfbba63064ac6c04f8cdc7caff467183fc91cb2bdc18 282d0aba92eaf8a8023684fa2d7b199da5801800aa1874b2c489ff882a498a10 d5471e3ee8fd7340de69d20b340e969463865b286fe6810b423507a306a39511 1e24734a17483588a2271f47eae0cb87b0aeffb4db9f542458914adf1f4e3466 fa741f6d8a3cefe03a598ab1aa089d359db2deb67c435b707f5089ff661ea8f7 2ca22c805062f6c6f3281ab3ba56ab543c510ecab6f4e5e178895664863f2f11 93175208e221bf64b8dda43f50cf1126aa575dbc4266c3d31be72902fcbdee07 78442b0076cd10196a4acb4d3d0f1c3ea80458187404921d3c188499fd6974a4 ca959d094a1d690b600996785a927bbbdeda621bd7c7c0a70cff0438f9619100 c382282de9b63ec505f742006bb47a86b20f5c9860466f35856ddc777375ae4b fc8464e741c6dc4cabadcade9b0d4093020d2810effdb7d7a2cbf18c1db66e50)
for b in $(seq 9 24); do
  path="$block_dir/v2-thirtyfive-fixed-p37-block$b.json"
  if [ -f "$path" ]; then
    file_sha=$(sha256sum < "$path"); file_sha="${file_sha%% *}"
    [ "$file_sha" = "${pins[b-9]}" ] || { echo "immutable block file checksum failed: $b" >&2; exit 1; }
    row=$(cat -- "$path")
  else
    row=$(timeout -k 1 20 node --max-old-space-size=64 "$pre" block "$b")
  fi
  sha=$(printf '%s\n' "$row" | sha256sum); sha="${sha%% *}"
  [ "$sha" = "${pins[b-9]}" ] || { echo "immutable block checksum failed: $b" >&2; exit 1; }
  printf 'BLOCK %s %s\n' "$b" "$sha"
  for j in $(seq 1 "${counts[b-9]}"); do
    time P37_BLOCK_DATA="$row" timeout -k 1 45 node --max-old-space-size=64 "$exact" "$b" "$j"
  done
done
