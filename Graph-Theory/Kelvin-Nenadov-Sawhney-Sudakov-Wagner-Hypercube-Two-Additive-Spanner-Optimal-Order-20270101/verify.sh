#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
echo 'Official Lean 4.37.1 binary distribution (Linux x86_64)'
./lean-4.37.1-linux/bin/lean --version
./lean-4.37.1-linux/bin/lake --version
sha256sum lean-4.37.1-linux.tar.zst SpannerLines.lean SpannerFault.lean
echo 'Clean source scan:'
if grep -nE '\b(sorry|admit|axiom)\b' SpannerLines.lean SpannerFault.lean; then echo 'Unexpected proof placeholder'; exit 1; else echo 'PASS no sorry/admit/axiom token'; fi
echo 'env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean SpannerLines.lean'
env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean SpannerLines.lean
echo 'exit 0'
echo 'env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean SpannerFault.lean'
env -u LEAN_PATH ./lean-4.37.1-linux/bin/lean SpannerFault.lean
echo 'exit 0'
