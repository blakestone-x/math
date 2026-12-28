#!/usr/bin/env bash
# Column one is the program name and column two its expected transcript.
set -euo pipefail
cd -- "$(dirname -- "$0")"
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C
while read -r program transcript; do
    printf 'Checking %s\n' "$program"
    python3 "$program" | diff -u "$transcript" -
done <<'PROGRAMS'
check.py checks.txt
trace_check.py trace_checks.txt
sets_check.py sets_checks.txt
block_check.py block_checks.txt
degree_check.py degree_checks.txt
PROGRAMS
printf 'All standard-library transcripts agree. The SciPy sweep is separate.\n'
