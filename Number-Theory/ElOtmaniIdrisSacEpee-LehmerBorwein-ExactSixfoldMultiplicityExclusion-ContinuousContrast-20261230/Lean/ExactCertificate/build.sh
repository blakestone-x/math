#!/usr/bin/env bash
set -euo pipefail
LEAN_BIN="${LEAN_BIN:-$(command -v lean)}"
src="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"$LEAN_BIN" --version | tee "$tmp/version"
grep -q 'version 4.30.0-rc1.*commit 714601baf118066cbf3f282361339c6d06665b2a' "$tmp/version"
cd "$src"
unset LEAN_PATH
"$LEAN_BIN" -j1 -o "$tmp/LehmerCert.olean" LehmerCert.lean | tee "$tmp/source.log"
LEAN_PATH="$tmp" "$LEAN_BIN" -j1 CheckLehmerCert.lean | tee "$tmp/check.log"
for log in "$tmp/source.log" "$tmp/check.log"; do
  test "$(grep -Ec 'depends on axioms:|does not depend on any axioms' "$log")" = 31
  if grep -Eqi 'warning:|error:|sorry|admit' "$log"; then exit 1; fi
  if grep -E 'depends on axioms:' "$log" | grep -Ev 'depends on axioms: \[((propext|Classical.choice|Quot.sound)(, )?)+\]$'; then exit 1; fi
done
diff <(sort "$tmp/source.log") <(sort "$tmp/check.log")
echo "PASS: 31 declarations, 62 matching reports, Lean core only"
