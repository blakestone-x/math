#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
deps="${LX9_DEPS:-$here/.lake/packages}"
lean_bin="${LEAN_BIN:-lean}"
command -v "$lean_bin" >/dev/null
"$lean_bin" --version | grep -F 'version 4.30.0-rc1'
# Existing compiled pinned dependency cache may be shared. Local proof objects
# are always rebuilt in a new directory from the exact source files.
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
obj="$(mktemp -d "${TMPDIR:-/tmp}/lx9-lean-build.XXXXXX")"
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
modules=(LX9LinearCert LX9Base LX9Leaves0 LX9Leaves1 LX9Leaves2 LX9Leaves3 LX9Leaves4 LX9Leaves5 LX9Leaves6 LX9Leaves7 LX9CoverTree LX9Directions LX9Counterexample LX9MinimalSymmetricZorn LX9ExposedPoint LX9PairedCapLocal LX9OrdinaryMinimality)
for name in "${modules[@]}"; do
  cp "$here/$name.lean" "$obj/$name.lean"
done
cp "$here/Check.lean" "$obj/Check.lean"
cd "$obj"
echo "Fresh proof build directory $obj"
for name in "${modules[@]}"; do
  "$lean_bin" -j1 --root="$obj" -o "$name.olean" "$name.lean" 2>&1 | tee "$name.log"
  echo "EXIT0 $name"
done
"$lean_bin" -j1 --root="$obj" Check.lean 2>&1 | tee Check.log
echo "PASS all 17 proof modules and independent importer; logs and objects $obj"
