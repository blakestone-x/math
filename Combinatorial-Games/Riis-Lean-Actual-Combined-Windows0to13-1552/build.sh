#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
# A completely new output directory is required to preclude stale research objects.
WORK=$(mktemp -d "$PWD/.verified.XXXXXXXX")
cat Riis-Combined0to13-All-Sources.tar.gz.part-* > "$WORK/sources.tar.gz"
printf '%s  %s\n' 7d80e914c807d84a23698bbc2c8bca479c78b90f7b3a4aa772c7f5d4c017572d "$WORK/sources.tar.gz" | sha256sum -c -
mkdir "$WORK/sources" "$WORK/objects" "$WORK/logs"
tar -xzf "$WORK/sources.tar.gz" -C "$WORK/sources"
(cd "$WORK/sources"; sha256sum -c "../../source-SHA256SUMS")
lake exe cache get
export LEAN_PATH="$WORK/objects:$(lake env printenv LEAN_PATH)"
while IFS= read -r m; do
  printf 'BEGIN %s\n' "$m"
  lean -j1 -s 131072 --root="$WORK/sources" -o "$WORK/objects/$m.olean" "$WORK/sources/$m.lean" 2>&1 | tee "$WORK/logs/$m.log"
  printf 'PASS %s\n' "$m"
done < build-order.txt
grep -F "'RiisCombined49Actual.combinedWindows0to13' depends on axioms: [propext, Classical.choice, Quot.sound]" "$WORK/logs/RiisCombined49ActualWindows0to13Formal.log"
