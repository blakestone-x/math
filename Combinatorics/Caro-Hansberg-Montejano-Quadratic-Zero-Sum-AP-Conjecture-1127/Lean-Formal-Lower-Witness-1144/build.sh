#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
sha256sum -c SHA256SUMS
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
lake exe cache get
mkdir -p .verified
export LEAN_PATH="$PWD/.verified:$(lake env printenv LEAN_PATH)"
for m in CHMQuadraticZeroSumAPFormal CHMQuadraticZeroSumAPDivisibleFormal; do
  lean -j1 -s 131072 --root="$PWD" -o "$PWD/.verified/$m.olean" "$PWD/$m.lean"
done
