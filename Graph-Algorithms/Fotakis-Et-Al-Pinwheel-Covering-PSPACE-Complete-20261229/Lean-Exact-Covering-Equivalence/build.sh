#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
deps="${CLONECHAIN_DEPS:-$here/.lake/packages}"
lean_bin="${LEAN_BIN:-lean}"
command -v "$lean_bin" >/dev/null
"$lean_bin" --version | grep -F 'commit 714601baf118066cbf3f282361339c6d06665b2a'
packages=(
  'Cli f7d0ca7c926cdde0562af20394dd25d028b839a5'
  'LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843'
  'Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057'
  'aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21'
  'batteries bf597c77bf9b8e66720d724928207f5911533113'
  'importGraph 4411c5f89c797401c609b3a946c8874569e69731'
  'mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2'
  'plausible 264309b5c0c10e569025a53ab6440a45c03133e4'
  'proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf'
)
obj="$(mktemp -d "${TMPDIR:-/tmp}/daily-equivalence-build.XXXXXX")"
lp="$obj"
for spec in "${packages[@]}"; do
  read -r name expected <<<"$spec"
  path="$deps/$name"
  actual="$(git -C "$path" rev-parse HEAD)"
  [[ "$actual" == "$expected" ]] || { echo "Wrong dependency pin $name: $actual"; exit 1; }
  lib="$path/.lake/build/lib/lean"
  [[ -d "$lib" ]] && lp="$lp:$lib"
done
export LEAN_PATH="$lp"
core="${PINWHEEL_CORE_SRC:-$here/../pinwheel-0018}"
dyadic="${PINWHEEL_DYADIC_SRC:-$here/../pinwheel-0026}"
core_modules=(Rank Cut Saturation Clock FullDays Average Endpoints)
dyadic_modules=(Dyadic Word Density Periodic Output Quota Frequencies)
reverse="${PINWHEEL_REVERSE_SRC:-$here/../pinwheel-0036}"
reverse_modules=(GapData Tiling ActualFrequency Extract ActualDeviation GoodActual Brackets Visits WindowVisits Profile Assembly DayRanks Reverse Periodize Combined)
for name in "${core_modules[@]}"; do cp "$core/$name.lean" "$obj/$name.lean"; done
for name in "${dyadic_modules[@]}"; do cp "$dyadic/$name.lean" "$obj/$name.lean"; done
for name in "${reverse_modules[@]}"; do cp "$reverse/$name.lean" "$obj/$name.lean"; done
# Fresh build all three independently frozen predecessor packages before current proof.
cd "$obj"
for name in "${core_modules[@]}" "${dyadic_modules[@]}" "${reverse_modules[@]}"; do
  "$lean_bin" -j1 --root="$obj" -o "$name.olean" "$name.lean" > "$name.dependency.log" 2>&1 || { cat "$name.dependency.log"; exit 1; }
  if grep -E 'warning:|error:' "$name.dependency.log"; then exit 1; fi
  echo "DEPENDENCY EXIT0 $name"
done
modules=(Extend FiniteExtension Forward Equivalence)
for name in "${modules[@]}"; do
  cp "$here/$name.lean" "$obj/$name.lean"
done
cp "$here/CheckEquivalence.lean" "$obj/CheckEquivalence.lean"
cd "$obj"
echo "Fresh proof build directory $obj"
for name in "${modules[@]}"; do
  "$lean_bin" -j1 --root="$obj" -o "$name.olean" "$name.lean" 2>&1 | tee "$name.log"
  echo "EXIT0 $name"
done
"$lean_bin" -j1 --root="$obj" CheckEquivalence.lean 2>&1 | tee Check.log
echo "PASS proof module and standalone importer; logs and objects $obj"
