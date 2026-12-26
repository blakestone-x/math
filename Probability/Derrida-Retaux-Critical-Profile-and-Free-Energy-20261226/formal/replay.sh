#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
sha256sum DualBlock.lean Escape.lean Shear.lean
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
for mod in DualBlock Escape Shear; do
  echo "Checking $mod.lean"
  lean -DwarningAsError=true -o "$work/$mod.olean" "$mod.lean" | tee "$work/$mod.audit"
  test "$(grep -c 'depends on axioms:' "$work/$mod.audit")" -eq "$(grep -c '^#print axioms ' "$mod.lean")"
  if grep 'depends on axioms:' "$work/$mod.audit" | grep -vF -e "[propext]" -e '[propext, Classical.choice, Quot.sound]'; then
    echo "Unexpected axiom report" >&2
    exit 1
  fi
done
