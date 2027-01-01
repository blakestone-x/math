#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
LEAN=./lean-4.37.1-linux/bin/lean
echo "== pinned compiler =="
$LEAN --version
echo "== source SHA256 =="
sha256sum SpannerSyndrome.lean
echo "== source check and axioms =="
env -u LEAN_PATH "$LEAN" SpannerSyndrome.lean
echo "== forbidden proof placeholders =="
if grep -nE '\b(sorry|admit|axiom)\b' SpannerSyndrome.lean; then
  echo "Unexpected proof placeholder or custom axiom"
  exit 1
fi
echo "PASS: source compiled, axiom reports above; no placeholders/custom axioms"
