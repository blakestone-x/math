#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
mkdir -p .verified/sources .verified/objects
cat Riis-Actual-Root-12-13-sources.tar.gz.part-* > .verified/Riis-Actual-Root-12-13-sources.tar.gz
(cd .verified; sha256sum -c ../archive-SHA256SUMS)
tar -xzf .verified/Riis-Actual-Root-12-13-sources.tar.gz -C .verified/sources
(cd .verified/sources; sha256sum -c ../../source-SHA256SUMS)
lake exe cache get
export LEAN_PATH="$PWD/.verified/objects:$(lake env printenv LEAN_PATH)"
while read -r m; do
 lean -j1 -s 131072 --root="$PWD/.verified/sources" -o "$PWD/.verified/objects/$m.olean" "$PWD/.verified/sources/$m.lean"
done < build-order.txt
