#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
deps="${LEAN_DEPS:-$here/.lake/packages}"
lean_bin="${LEAN_BIN:-lean}"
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
obj="$(mktemp -d "${TMPDIR:-/tmp}/signed-ray-lean-root-1709.XXXXXX")"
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
cp "$here/Full.lean" "$here/Check.lean" "$here/Nonzero.lean" "$here/NonzeroCheck.lean" "$obj/"
cd "$obj"
"$lean_bin" -j1 --root="$obj" -o Full.olean Full.lean 2>&1 | tee Full.log
echo EXIT0 Full
"$lean_bin" -j1 --root="$obj" Check.lean 2>&1 | tee Check.log
if [[ ! -f "$deps/mathlib/.lake/build/lib/lean/Mathlib/Data/Nat/Choose/Lucas.olean" ]]; then
  "$lean_bin" -j1 --root="$deps/mathlib" -o "$deps/mathlib/.lake/build/lib/lean/Mathlib/Data/Nat/Choose/Lucas.olean" "$deps/mathlib/Mathlib/Data/Nat/Choose/Lucas.lean"
fi
"$lean_bin" -j1 --root="$obj" -o Nonzero.olean Nonzero.lean 2>&1 | tee Nonzero.log
echo EXIT0 Nonzero
"$lean_bin" -j1 --root="$obj" NonzeroCheck.lean 2>&1 | tee NonzeroCheck.log
echo "PASS proof module and standalone importer; logs and objects $obj"
