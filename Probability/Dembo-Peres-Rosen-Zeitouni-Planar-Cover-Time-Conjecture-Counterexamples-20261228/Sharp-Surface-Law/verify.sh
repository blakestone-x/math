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
snub_check.py snub_checks.txt
stability_check.py stability_checks.txt
weighted_check.py weighted_checks.txt
PROGRAMS
printf 'All standard-library transcripts agree.\n'
