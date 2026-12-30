#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LEAN_COMMIT=714601baf118066cbf3f282361339c6d06665b2a
MATHLIB_COMMIT=a090f46da78e9af11fee348cd7ee47bf8dd219d2
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to the pinned Mathlib checkout}"
MATHLIB_ROOT="$(cd -- "$MATHLIB_ROOT" && pwd)"
LEAN_BIN="${LEAN_BIN:-lean}"
LEAN_BIN="$(command -v -- "$LEAN_BIN")"
if [[ "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" != "$MATHLIB_COMMIT" ]]; then
  echo "Wrong Mathlib commit. Required: $MATHLIB_COMMIT" >&2
  exit 1
fi
if ! "$LEAN_BIN" --version | grep -F "version 4.30.0-rc1," | grep -Fq "$LEAN_COMMIT"; then
  echo "Wrong Lean toolchain. Required: 4.30.0-rc1, $LEAN_COMMIT" >&2
  exit 1
fi
MATHLIB_DEPS="${MATHLIB_DEPS:-$MATHLIB_ROOT/.lake/packages}"
MATHLIB_LIB="$MATHLIB_ROOT/.lake/build/lib/lean"
[[ -f "$MATHLIB_LIB/Mathlib/Tactic.olean" ]] || {
  echo "Prepare the pinned Mathlib dependencies and cache using the normal Lake workflow first." >&2
  exit 1
}

# A fresh, unique directory. No stale project .olean can substitute for a source.
BUILD="$(mktemp -d "${TMPDIR:-/tmp}/switching-walk-build.XXXXXXXX")"
mkdir -p "$BUILD/logs"
git -C "$MATHLIB_ROOT" diff --quiet HEAD -- || {
  echo "Tracked Mathlib sources are modified." >&2
  exit 1
}
DEPS_PATHS="$(python3 - "$MATHLIB_ROOT" "$MATHLIB_DEPS" <<'PY'
from pathlib import Path
import json, subprocess, sys
root, deps = map(Path, sys.argv[1:])
paths = []
for pkg in json.loads((root / "lake-manifest.json").read_text())["packages"]:
    path = deps / pkg["name"]
    actual = subprocess.check_output(["git", "-C", str(path), "rev-parse", "HEAD"], text=True).strip()
    if actual != pkg["rev"]:
        raise SystemExit(f"Wrong dependency revision: {pkg['name']}: {actual}; expected {pkg['rev']}")
    subprocess.run(["git", "-C", str(path), "diff", "--quiet", "HEAD", "--"], check=True)
    lib = path / ".lake/build/lib/lean"
    if lib.is_dir():
        paths.append(str(lib))
print(":".join(paths))
PY
)"
LEAN_PATH="$BUILD:$MATHLIB_LIB${DEPS_PATHS:+:$DEPS_PATHS}"
export LEAN_PATH

modules=(Full Peak Graph Iso IsoLower IsoPre OddGraph OddBlock OddEarly OddTerminal OddBase OddFinish OddLarge OddIso OddDynamics OddFinal)
checkers=(Check CheckPeak CheckGraph CheckIso CheckIsoLower CheckIsoPre CheckOddGraph CheckOddBlock CheckOddEarly CheckOddTerminal CheckOddBase CheckOddFinish CheckOddLarge CheckOddIso CheckOddDynamics CheckOddFinal)

cd "$ROOT"
for mod in "${modules[@]}"; do
  printf 'Compiling %s\n' "$mod"
  "$LEAN_BIN" -j1 -o "$BUILD/$mod.olean" "$mod.lean" 2>&1 |
    tee "$BUILD/logs/$mod.log"
done
for checker in "${checkers[@]}"; do
  printf 'Independent import check: %s\n' "$checker"
  "$LEAN_BIN" -j1 "$checker.lean" 2>&1 | tee "$BUILD/logs/$checker.log"
done

# Per-module source and importer checks: exact theorem names, exact count,
# and no axioms outside the Lean standard foundation.
python3 - "$BUILD/logs" <<'PY'
from pathlib import Path
import re, sys

logdir = Path(sys.argv[1])
modules = "Full Peak Graph Iso IsoLower IsoPre OddGraph OddBlock OddEarly OddTerminal OddBase OddFinish OddLarge OddIso OddDynamics OddFinal".split()
checks = "Check CheckPeak CheckGraph CheckIso CheckIsoLower CheckIsoPre CheckOddGraph CheckOddBlock CheckOddEarly CheckOddTerminal CheckOddBase CheckOddFinish CheckOddLarge CheckOddIso CheckOddDynamics CheckOddFinal".split()
counts = [51, 51, 103, 7, 18, 8, 42, 18, 16, 24, 10, 27, 9, 7, 6, 9]
allowed = {"propext", "Classical.choice", "Quot.sound"}

def check(name, expected):
    reports = {}
    for line in (logdir / (name + ".log")).read_text().splitlines():
        if "warning:" in line or "error:" in line:
            raise SystemExit(f"{name}: diagnostic: {line}")
        m = re.fullmatch(r"'(.+)' depends on axioms: \[(.*)\]", line)
        n = re.fullmatch(r"'(.+)' does not depend on any axioms", line)
        if m:
            theorem, items = m.groups()
            axioms = {item.strip() for item in items.split(",") if item.strip()}
        elif n:
            theorem = n.group(1)
            axioms = set()
        else:
            continue
        if theorem in reports:
            raise SystemExit(f"{name}: duplicate theorem report: {theorem}")
        if axioms - allowed:
            raise SystemExit(f"{name}: disallowed axioms: {theorem}: {axioms-allowed}")
        reports[theorem] = axioms
    if len(reports) != expected:
        raise SystemExit(f"{name}: got {len(reports)} reports, expected {expected}")
    return reports

for mod, imp, count in zip(modules, checks, counts):
    source, imported = check(mod, count), check(imp, count)
    if source != imported:
        raise SystemExit(f"{mod}/{imp}: source and importer reports differ")
    print(f"{mod:14} {count:3} declarations; same {count:3} independent import reports")

assert sum(counts) == 406
print("PASS: 406 declarations, 812 matching standard-or-fewer axiom reports.")
PY

printf 'Fresh build and logs: %s\n' "$BUILD"
