#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
sha256sum -c SHA256SUMS
# The exact lake manifest pins Mathlib and every transitive dependency.
lake exe cache get
mkdir -p .verified
export LEAN_PATH="$PWD/.verified:$(lake env printenv LEAN_PATH)"
lean -j1 -s 131072 -o .verified/RiisDyadicNumericFormal.olean RiisDyadicNumericFormal.lean
lean -j1 -s 131072 -o .verified/RiisDyadicRealBoundsAssemblyFormal.olean RiisDyadicRealBoundsAssemblyFormal.lean
