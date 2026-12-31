#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum DujellaRegular.lean | cut -d' ' -f1)" = 2175f55628135aeba78f104b5a0840cf6e7a1a30d724e95a1db228d5c66fe970
test "$(sha256sum CheckDujellaRegular.lean | cut -d' ' -f1)" = 19c6f8ed75efb7e502c76f44320658cf102a1d05da6568a9e4fa6adec64501ed
test "$(sha256sum DujellaZ.lean | cut -d' ' -f1)" = 0b42da4eee1dcb9550004455d7a75180cfb5d254fc6a356574899b2a60ca09b1
test "$(sha256sum CheckDujellaZ.lean | cut -d' ' -f1)" = 13a09fc0819a3c7205061c3fba64284e853ae152d3cb99be0da2333fd8da4544
test "$(sha256sum DujellaJoin.lean | cut -d' ' -f1)" = bb139bdb9bf3cac04e1aadf6cb3083e5acf10d2d739db8c2d255ff2d619e6556
test "$(sha256sum CheckDujellaJoin.lean | cut -d' ' -f1)" = 401ca4e5d73895a51682e1d1049f299bff87060e07de4556319f61b8d0409860
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
# Some minimal pinned caches omit only this Mathlib module. Compile it
# from the pinned source into a temporary overlay, not the dependency tree.
base="$MATHLIB_ROOT/.lake/build/lib/lean"
if [ ! -f "$base/Mathlib/NumberTheory/Zsqrtd/Basic.olean" ]; then
    overlay="$build/overlay"
    mkdir -p "$overlay/Mathlib/NumberTheory/Zsqrtd"
    for item in "$base"/Mathlib/*; do
        [ "$(basename "$item")" = NumberTheory ] || ln -s "$item" "$overlay/Mathlib/"
    done
    for item in "$base"/Mathlib/NumberTheory/*; do
        [ "$(basename "$item")" = Zsqrtd ] || ln -s "$item" "$overlay/Mathlib/NumberTheory/"
    done
    if [ -d "$base/Mathlib/NumberTheory/Zsqrtd" ]; then
        for item in "$base"/Mathlib/NumberTheory/Zsqrtd/*; do
            [ ! -e "$item" ] || ln -s "$item" "$overlay/Mathlib/NumberTheory/Zsqrtd/"
        done
    fi
    (cd "$MATHLIB_ROOT"; "$LEAN_BIN" -j1 -o "$overlay/Mathlib/NumberTheory/Zsqrtd/Basic.olean" Mathlib/NumberTheory/Zsqrtd/Basic.lean)
    export LEAN_PATH="$overlay:$LEAN_PATH"
fi
for module in DujellaRegular DujellaZ DujellaJoin; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 67
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 67
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 67 source reports and 67 matching fresh-import reports; standard axioms only.')
PY
