#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
GADGET_ROOT="$(realpath "${GADGET_ROOT:-../LeanRootedRegularityGadget}")"
CORE_ROOT="$(realpath "${CORE_ROOT:-../LeanExactCoreReduction}")"
ATTACH_ROOT="$(realpath "${ATTACH_ROOT:-../LeanExactAttachment}")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
test "$(sha256sum "$GADGET_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 1b1b3eccf691a805d3922f1aceff760bbb514d8baf84175549aad483783605ff
test "$(sha256sum "$CORE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 750f383e9e4d2b3d6bc414c778d90865484912a21228fcfb73f27f0b60462419
test "$(sha256sum "$ATTACH_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 74a02d47a043a033453d58c428f4ad95567c70f6f7914bb7c74f0fca58093a85
for folder in "$GADGET_ROOT" "$CORE_ROOT" "$ATTACH_ROOT"; do
  (cd "$folder"; sha256sum -c SOURCE-SHA256.txt)
done
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for entry in Gadget Core Attachment; do
  case "$entry" in
    Gadget) folder="$GADGET_ROOT";;
    Core) folder="$CORE_ROOT";;
    Attachment) folder="$ATTACH_ROOT";;
  esac
  (cd "$folder"; "$LEAN_BIN" -j1 -o "$build/$entry.olean" "$entry.lean") | tee "$build/$entry.log"
  (cd "$folder"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/$entry-check.log"
  diff -u "$build/$entry.log" "$build/$entry-check.log"
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/Gadget.log" "$build/Core.log" "$build/Attachment.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in zip(sys.argv[1:],[18,51,37,35]):
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 106 dependency + 35 new source/fresh-import matching reports; standard axioms only.')
PY
