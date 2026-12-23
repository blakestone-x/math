#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
BASE_DIR="${BASE_DIR:-../Riis-Lean-Actual-Root-Windows12-13-Universal-Transfer-1036}"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
mkdir -p .verified/sources .verified/objects
cat "$BASE_DIR"/Riis-Actual-Root-12-13-sources.tar.gz.part-000 "$BASE_DIR"/Riis-Actual-Root-12-13-sources.tar.gz.part-001 > .verified/Riis-Actual-Root-12-13-sources.tar.gz
(cd .verified; sha256sum -c ../base-archive-SHA256SUMS)
tar -xzf .verified/Riis-Actual-Root-12-13-sources.tar.gz -C .verified/sources
tar -xzf root-lower-delta-sources.tar.gz -C .verified/sources
(cd .verified/sources; sha256sum -c ../../source-SHA256SUMS)
lake exe cache get
export LEAN_PATH="$PWD/.verified/objects:$(lake env printenv LEAN_PATH)"
while IFS= read -r m; do
 echo "BEGIN $m"
 lean -j1 -s 131072 --root="$PWD/.verified/sources" -o "$PWD/.verified/objects/$m.olean" "$PWD/.verified/sources/$m.lean"
 echo "PASS $m"
done < build-order.txt
