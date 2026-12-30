#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned Mathlib checkout}"
MATHLIB_ROOT="$(cd -- "$MATHLIB_ROOT" && pwd)"
LEAN_BIN="$(command -v "${LEAN_BIN:-lean}")"
[[ "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2 ]]
git -C "$MATHLIB_ROOT" diff --quiet HEAD --
"$LEAN_BIN" --version | grep -F '4.30.0-rc1' | grep -Fq '714601baf118066cbf3f282361339c6d06665b2a'
MATHLIB_DEPS="${MATHLIB_DEPS:-$MATHLIB_ROOT/.lake/packages}"
DEPS_PATHS="$(python3 - "$MATHLIB_ROOT" "$MATHLIB_DEPS" <<'PY'
import json, pathlib, subprocess, sys
root, deps = map(pathlib.Path, sys.argv[1:])
paths = []
for p in json.loads((root / "lake-manifest.json").read_text())["packages"]:
    d = deps / p["name"]
    actual = subprocess.check_output(["git","-C",str(d),"rev-parse","HEAD"], text=True).strip()
    if actual != p["rev"]: raise SystemExit("Wrong dependency revision: "+p["name"])
    subprocess.run(["git","-C",str(d),"diff","--quiet","HEAD","--"],check=True)
    paths.append(str(d / ".lake/build/lib/lean"))
print(":".join(paths))
PY
)"
BUILD="$(mktemp -d "${TMPDIR:-/tmp}/bandwidth-sorted-build.XXXXXXXX")"
export LEAN_PATH="$BUILD:$MATHLIB_ROOT/.lake/build/lib/lean:$DEPS_PATHS"
cd "$ROOT"
"$LEAN_BIN" -j1 -o "$BUILD/BandwidthSorted.olean" BandwidthSorted.lean 2>&1 | tee "$BUILD/source.log"
"$LEAN_BIN" -j1 Check.lean 2>&1 | tee "$BUILD/import.log"
python3 - "$BUILD/source.log" "$BUILD/import.log" <<'PY'
import re,sys,pathlib
allowed={"propext","Classical.choice","Quot.sound"}
def reports(p):
    s=pathlib.Path(p).read_text()
    if re.search(r"warning:|error:",s): raise SystemExit("Unexpected diagnostic")
    names={}
    for m in re.finditer(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",s,re.S):
        name=m.group(1)
        ax=set(x.strip() for x in (m.group(2) or "").split(",") if x.strip())
        if name in names or ax - allowed: raise SystemExit("Duplicate or disallowed: "+name)
        names[name]=ax
    if len(names)!=51: raise SystemExit(f"Expected 51 reports, found {len(names)}")
    return names
assert reports(sys.argv[1])==reports(sys.argv[2])
print("PASS: 51 declarations, 102 matching standard-or-fewer axiom reports.")
PY
