#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
LEAN_BIN="${LEAN_BIN:-lean}"
"$LEAN_BIN" --version | grep -q 'version 4.19.0'
mkdir -p unpack build
tar -xzf source.tar.gz -C unpack
(cd unpack && sha256sum -c source-sha256.txt)
export LEAN_PATH="$PWD/build"
while IFS= read -r module; do
  echo "BEGIN $module"
  "$LEAN_BIN" -j1 -s 131072 --root="$PWD/unpack" -o "$PWD/build/$module.olean" "$PWD/unpack/$module.lean"
  echo "PASS $module"
done < unpack/build-order.txt
