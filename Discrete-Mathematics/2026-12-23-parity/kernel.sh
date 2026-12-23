#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# Recheck an existing build. Pass the build directory when more than
# one version is present. By default choose the most recent one.
out=${1:-}
if [[ -z "$out" ]]; then
    for f in .replay/build.*/ComparisonStrong.olean; do
        if [[ -f "$f" && ( -z "$out" || "$f" -nt "$out/ComparisonStrong.olean" ) ]]; then
            out=$(dirname "$f")
        fi
    done
fi
[[ -n "$out" && -f .replay/path ]] || { echo 'First run ./verify.sh' >&2; exit 1; }
out=$(cd "$out" && pwd)
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
export LEAN_PATH="$out:$(cat .replay/path)"
mapfile -t modules < <(awk '/^Checking / { print $2 }' verification.txt | sed 's@.*/@@;s/\.lean$//')
[[ ${#modules[@]} == 42 ]]
for mod in "${modules[@]}"; do
    [[ -f "$out/$mod.olean" ]]
done
lean --run Replay.lean "${modules[@]}"
