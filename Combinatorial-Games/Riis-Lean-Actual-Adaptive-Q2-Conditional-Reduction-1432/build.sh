#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
BASE="${RIIS_MEDIUM_BASE:-../Riis-Lean-Actual-Adaptive-Medium-Scale-Gap40-85-1400}"
BASE="$(cd -- "$BASE" && pwd)"
(cd "$BASE"; printf '%s\n' 'e4551e4e69c909050b496758157484ba09f0249bf2e9f5f6bd1e6a25e6fdda25  SHA256SUMS' 'd042c2216fd99c2144c04e06103a6842339d26144af16c51acbacdc0e07af52c  Riis-Adaptive-Medium-Sources.tar.gz.part-000' 'c50cb70e11e506a9c794923ad012bf48049a91921cfd2f7a074c49ba72876fa9  Riis-Adaptive-Medium-Sources.tar.gz.part-001' | sha256sum -c -)
mkdir -p .verified/sources .verified/objects
cat "$BASE/Riis-Adaptive-Medium-Sources.tar.gz.part-000" "$BASE/Riis-Adaptive-Medium-Sources.tar.gz.part-001" > .verified/Riis-Adaptive-Medium-Sources.tar.gz
(cd .verified; printf '%s\n' '60f8bb6bb1f40f0423b69c81216948a2ea6b65f00d1146a6a257917199343e06  Riis-Adaptive-Medium-Sources.tar.gz' | sha256sum -c -)
tar -xzf .verified/Riis-Adaptive-Medium-Sources.tar.gz -C .verified/sources
tar -xzf Riis-Adaptive-Q2-Reduction-Delta.tar.gz -C .verified/sources
(cd .verified/sources; sha256sum -c ../../source-SHA256SUMS)
lake exe cache get
export LEAN_PATH="$PWD/.verified/objects:$(lake env printenv LEAN_PATH)"
while IFS= read -r m; do
  printf 'BEGIN %s\n' "$m"
  lean -j1 -s 131072 --root="$PWD/.verified/sources" -o "$PWD/.verified/objects/$m.olean" "$PWD/.verified/sources/$m.lean" 2>&1 | tee ".verified/$m.log"
  printf 'PASS %s\n' "$m"
done < build-order.txt
grep -F "'RiisAdaptiveQ2Reduction.no_triangle_of_raw_matveev' depends on axioms: [propext, Classical.choice, Quot.sound]" .verified/RiisAdaptiveQ2RawMatveevFormal.log
