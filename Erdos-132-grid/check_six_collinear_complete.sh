#!/bin/sh
# Run the complete six-line-distance exclusion and hexagon orbit count.
# Python 3.11+ and SymPy 1.14. Run from the directory containing the checkers.
set -eu
PYTHON=${PYTHON:-python}
LOGS=${LOGS:-six-replay-logs}
mkdir -p "$LOGS"
run4 () {
  script=$1
  name=${script%.py}
  pids=""
  for j in 0 1 2 3; do
    "$PYTHON" "$script" "$j" 4 > "$LOGS/$name-$j.txt" 2>&1 &
    pids="$pids $!"
  done
  bad=0
  for pid in $pids; do
    wait "$pid" || bad=1
  done
  for j in 0 1 2 3; do
    tail -n 1 "$LOGS/$name-$j.txt"
  done
  test "$bad" -eq 0
}
run4 verify_six_guard_curves.py
"$PYTHON" verify_six_guard_curve_caps.py
run4 verify_six_isolated_projection.py
"$PYTHON" verify_six_isolated_caps.py
run4 verify_six_event_intersections.py
"$PYTHON" verify_six_event_multi_projection.py > "$LOGS/multi-projection.txt"
"$PYTHON" verify_six_event_single_projection.py
run4 verify_six_event_multi_fibers.py
run4 verify_six_event_single_fibers.py
"$PYTHON" verify_triangular_patch_subsets.py
