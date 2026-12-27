#!/usr/bin/env bash
set -euo pipefail
: "${LEAN_BIN:?Set LEAN_BIN to the absolute official Lean 4.30.0-rc1 binary}"
"$LEAN_BIN" --version | grep -F 'commit 714601baf118066cbf3f282361339c6d06665b2a'
export PATH="$(dirname "$LEAN_BIN"):$PATH"
work="${1:-$(mktemp -d)}"
mkdir -p "$work"
work="$(cd "$work" && pwd)"
proof="$work/proof"
mathlib="$work/mathlib"
test ! -e "$proof"
test ! -e "$mathlib"
git init "$proof"
git -C "$proof" remote add origin https://github.com/blakestone-x/math.git
git -C "$proof" sparse-checkout init --cone
folder=Graph-Theory/Wehrmann-Koster-Cylinder-Efficient-Total-Domination-20261228/Actual-Path-Cycle-ETD-Lean
git -C "$proof" sparse-checkout set "$folder"
git -C "$proof" -c protocol.version=2 fetch --depth 1 --filter=blob:none origin 8269c526bd0ecf079c8bc5f31c6f72893c4dd341
git -C "$proof" checkout --detach FETCH_HEAD
test "$(git -C "$proof" rev-parse HEAD)" = 8269c526bd0ecf079c8bc5f31c6f72893c4dd341
git init "$mathlib"
git -C "$mathlib" remote add origin https://github.com/leanprover-community/mathlib4.git
git -C "$mathlib" fetch --depth 1 origin a090f46da78e9af11fee348cd7ee47bf8dd219d2
git -C "$mathlib" checkout --detach FETCH_HEAD
test "$(git -C "$mathlib" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
export MATHLIB_CACHE_DIR="$work/new-mathlib-cache"
export XDG_CACHE_HOME="$work/new-xdg-cache"
test ! -e "$MATHLIB_CACHE_DIR"
test ! -e "$XDG_CACHE_HOME"
(
  cd "$mathlib"
  lake exe cache get Mathlib.Data.ZMod.Basic Mathlib.Data.Nat.Prime.Basic Mathlib.Tactic Mathlib.Combinatorics.SimpleGraph.Prod Mathlib.Combinatorics.SimpleGraph.Circulant Mathlib.Algebra.BigOperators.Group.Finset.Basic
) 2>&1 | tee "$work/cache-get.log"
mkdir "$work/dep-links"
ln -s "$mathlib" "$work/dep-links/mathlib"
for name in Cli LeanSearchClient Qq aesop batteries importGraph plausible proofwidgets; do
  ln -s "$mathlib/.lake/packages/$name" "$work/dep-links/$name"
done
export CYLINDER_ETD_DEPS="$work/dep-links"
unset LEAN_PATH
(
  cd "$proof/$folder"
  bash ./build.sh
) 2>&1 | tee "$work/public-build.log"
test -z "$(git -C "$proof" status --porcelain)"
test -z "$(git -C "$mathlib" status --porcelain)"
echo "PASS cold public checkout; evidence at $work"
sha256sum "$work/cache-get.log" "$work/public-build.log"
