#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
echo 'Official Lean 4.37.1, core library plus exact predecessor source'
./lean-4.37.1-linux/bin/lean --version
./lean-4.37.1-linux/bin/lake --version
sha256sum lean-4.37.1-linux.tar.zst SpannerFault.lean SpannerProductFault.lean
if grep -nE '\b(sorry|admit|axiom)\b' SpannerFault.lean SpannerProductFault.lean; then echo 'Unexpected proof placeholder'; exit 1; else echo 'PASS no sorry/admit/axiom token'; fi
# Rebuild the only locally imported module from its exact source.
echo 'env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean -o SpannerFault.olean SpannerFault.lean'
env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean -o SpannerFault.olean SpannerFault.lean
echo 'exit 0'
echo 'LEAN_PATH="$PWD" ./lean-4.37.1-linux/bin/lean SpannerProductFault.lean'
LEAN_PATH="$PWD" ./lean-4.37.1-linux/bin/lean SpannerProductFault.lean
echo 'exit 0'
