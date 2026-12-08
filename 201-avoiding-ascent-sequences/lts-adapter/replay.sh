#!/usr/bin/env bash
# Local stand-alone replay of the exact Left to Solve theorem type.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
src="$(cd -- "$here/.." && pwd)"
: "${MATHLIB_LEAN_PATH:?Set MATHLIB_LEAN_PATH to the matching mathlib checkout Lean path}"
upstream="${1:?Pass the absolute path of the upstream Lean statement}"
expected=a9540f4cb2fde6930c9b3472a31cb94572088a93
if [[ "$(git hash-object "$upstream")" != "$expected" ]]; then
  printf 'Upstream statement does not match %s\n' "$expected" >&2; exit 1
fi
lean_bin="${LEAN_BIN:-lean}"
version="$("$lean_bin" --version)"
printf '%s\n' "$version"
case "$version" in
  *'version 4.24.0,'*) profile=4.24.0 ;;
  *'version 4.33.1,'*) profile=4.33.1 ;;
  *) printf '%s\n' 'Use Lean 4.24.0 or Lean 4.33.1.' >&2; exit 2 ;;
esac
work="$(mktemp -d "${TMPDIR:-/tmp}/a202062-lts.XXXXXX")"
mkdir -p "$work/solver" "$work/build/OMAStatements"
cp -- "$src/"*.lean "$src/check_lean.sh" "$work/solver/"
if [[ "$profile" == 4.33.1 ]]; then
  (cd "$work/solver" && patch -s -p1 < "$here/lean-4.33.1-compat.patch")
fi
proof="${A202062_PROOF_CACHE:-}"
if [[ -z "$proof" ]]; then
  LEAN_PATH='' TMPDIR="$work" LEAN_BIN="$lean_bin" bash "$work/solver/check_lean.sh" | tee "$work/solver.log"
  proof="$(sed -n 's/^Compiled cache: //p' "$work/solver.log" | tail -1)"
fi
test -f "$proof/CountingRecurrence.olean"
build="$work/build"
export LEAN_PATH="$build:$proof:$MATHLIB_LEAN_PATH"
cd "$here"
sed '1s/^import Mathlib$/import Mathlib.Data.Set.Card/' "$upstream" > "$build/UpstreamMinimal.lean"
(cd "$build"; "$lean_bin" -j1 -o OMAStatements/S_arxiv_2109_09928.olean UpstreamMinimal.lean)
embedding=ListEmbedding.lean
if [[ "$profile" == 4.33.1 ]]; then
  embedding=for-lean-4.33.1/ListEmbedding.lean
fi
"$lean_bin" -j1 -o "$build/ListEmbedding.olean" "$embedding"
for mod in Chronological CanonicalCount StatementShape FinalSolution; do
  "$lean_bin" -j1 -o "$build/$mod.olean" "$mod.lean"
done
