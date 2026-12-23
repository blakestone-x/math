#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
mkdir -p .verified/sources .verified/objects
cat Riis-Adaptive-Medium-Sources.tar.gz.part-000 Riis-Adaptive-Medium-Sources.tar.gz.part-001 > .verified/Riis-Adaptive-Medium-Sources.tar.gz
(cd .verified; sha256sum -c ../archive-SHA256SUMS)
tar -xzf .verified/Riis-Adaptive-Medium-Sources.tar.gz -C .verified/sources
(cd .verified/sources; sha256sum -c ../../source-SHA256SUMS)
lake exe cache get
export LEAN_PATH="$PWD/.verified/objects:$(lake env printenv LEAN_PATH)"
while IFS= read -r m; do
  printf 'BEGIN %s\n' "$m"
  lean -j1 -s 131072 --root="$PWD/.verified/sources" -o "$PWD/.verified/objects/$m.olean" "$PWD/.verified/sources/$m.lean"
  printf 'PASS %s\n' "$m"
done < build-order.txt
