#!/usr/bin/env bash
# Run from the pinned Lean environment, e.g. from ../lean with
# lake env bash ../submission/recheck.sh
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../lean"
# Keep the temporary module path set by the project's own replay. The
# project's EXIT trap deletes those build products when this shell exits.
export here
bash -s <<'LEAN_RECHECK'
source ./replay.sh
lean --trust=0 -DwarningAsError=true "$here/Statement.lean" > "$build/statement.txt"
diff -u "$here/statement.txt" "$build/statement.txt"
cat "$build/statement.txt"
echo 'Expanded proper-divisor equivalence and order-eight control checked.'
lean --trust=0 -DwarningAsError=true "$here/More.lean" > "$build/more.txt"
diff -u "$here/more.txt" "$build/more.txt"
cat "$build/more.txt"
echo "Questions 2 and 3 and the spectrum arithmetic checked."
LEAN_RECHECK
