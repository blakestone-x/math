#!/bin/sh
set -eu
: "${LEAN:=lean}"
cd "$(dirname "$0")"
"$LEAN" --version
if grep -En '(^|[[:space:]])(sorry|admit|axiom)[[:space:]]' Rectangle.lean; then
  exit 1
fi
sha256sum Rectangle.lean
"$LEAN" Rectangle.lean
