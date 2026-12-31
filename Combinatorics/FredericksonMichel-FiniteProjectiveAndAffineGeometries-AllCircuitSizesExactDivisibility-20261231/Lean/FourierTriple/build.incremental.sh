#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
: "${BASE_OLEAN_ROOT:?Set exact independently replayed 184 baseline artifacts directory}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
BASE_OLEAN_ROOT="$(realpath "$BASE_OLEAN_ROOT")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum RowPoly.lean | cut -d' ' -f1)" = f5041036faed954e0562109b68211088e41ccaf315f439093ca3401818116956
test "$(sha256sum ExtensionWitness.lean | cut -d' ' -f1)" = 2fdaeee20b15eb80c809fb1b89a474a9174fe1ffbe0ca5db767783a2c454f463
test "$(sha256sum RabinCore.lean | cut -d' ' -f1)" = 340c0b90f9a0b9fd5ee6fde4fcddc2ea7f7e9487a4b7a392aafeb708a4a2d4c3
test "$(sha256sum PrimeLabels.lean | cut -d' ' -f1)" = d02356b5f776bdbc9744b2d06b220a02089067c416897e181e71a0049fc0c11e
test "$(sha256sum NineLabels.lean | cut -d' ' -f1)" = d80da9b5e7aa7562c983642716539f4a250f50b270ccc9c01e183fbedb237f57
test "$(sha256sum SixImpossible.lean | cut -d' ' -f1)" = 28eef61cb37b8708b4b11dd30234d34ca2cbb048830e4572750762ee651fa258
test "$(sha256sum EightPrime.lean | cut -d' ' -f1)" = 80a2462fd7095de850a2ac18ade584417d20c6a73da7841148d33cee08497877
test "$(sha256sum Case4Q2K5.lean | cut -d' ' -f1)" = 9559e1c63a407c43f24ac0f5f99282ecc7135253134b47fe5ea2aa1aa9527c7b
test "$(sha256sum Case4Q2K5Witness.lean | cut -d' ' -f1)" = d10c4c32fc628d6c0be113d5f720391cb568f2a029cbf955c3d2ff75b34a5e39
test "$(sha256sum Case4Q3K5.lean | cut -d' ' -f1)" = 058353e222d24caf6b777413de92fa8d0bc1381d22079e3d1d6064438e84d100
test "$(sha256sum Case4Q3K5Witness.lean | cut -d' ' -f1)" = d26f6a37239657cb55bd05cc2f49e55edbc5dd21585b9ef782975cb691fa22ef
test "$(sha256sum Case4Q4K5.lean | cut -d' ' -f1)" = 0adfe3cf0034bbb221de7ff8ae3216261deaf2e5ff1acedb866be95003a5f038
test "$(sha256sum Case4Q4K5Witness.lean | cut -d' ' -f1)" = 591177749b5990cd4ee77a6cf3377d4f4de4e8a90cc67d71e9d7ece4f485e01a
test "$(sha256sum Case6Q2K7.lean | cut -d' ' -f1)" = 902d91337e2f9dc4418442b6e130a4972fef4119927878ff2ad03979d28b915d
test "$(sha256sum Case6Q2K7Witness.lean | cut -d' ' -f1)" = ba6e70f40bea77b20fdd11a0e205ce02d86b99d0b32a84db2aabe97236255a1f
test "$(sha256sum Case6Q3K7.lean | cut -d' ' -f1)" = 1add39efa20f407a5a03283d708284b293d57346f5fa3f7763ae3a84a256b69d
test "$(sha256sum Case6Q3K7Witness.lean | cut -d' ' -f1)" = a62e16acf2436b76fdbcc3293ae378c7a44ed8e40358a25ee79f7efc5bf839aa
test "$(sha256sum Case6Q4K7.lean | cut -d' ' -f1)" = 6329808a5487957ddc55a901cfcb94228fcc7c8bc590817abf051903b5b9e6b0
test "$(sha256sum Case6Q4K7Compact.lean | cut -d' ' -f1)" = 35bb7926cc64b264df2363447903db1f73e6055e1a1a07b986d627dc7925f33b
test "$(sha256sum Case6Q5K7.lean | cut -d' ' -f1)" = 887ef3286fd7baef9b0c2b35fc340d17f0e3fae187ab445efaa05d71a7468ef4
test "$(sha256sum Case6Q5K7Witness.lean | cut -d' ' -f1)" = 5da468480659dc970d005d897398f16703eb55fce89a350bb2703570eef7addd
test "$(sha256sum Case8Q8K9.lean | cut -d' ' -f1)" = ce74a47db301c988b65cfbd42bf792b42a5be1624d0dce55c2426a899d6312a3
test "$(sha256sum Case8Q8K9Compact.lean | cut -d' ' -f1)" = 21426e141b5ff12917d8cb8edb4f14952f53cede88d7b4fc5433c4919a213ceb
test "$(sha256sum Case10Q2K11.lean | cut -d' ' -f1)" = 649c30bf853df7fc74b194d2d5735c0f6cf4ba36c931b1c8bfe00487a32d4c50
test "$(sha256sum Case10Q2K11Compact.lean | cut -d' ' -f1)" = b2fce4fd165e518eae8c5ecfbe0c6e7bc1874ec4dbc10a951d8c9969d4d21ba8
test "$(sha256sum Case10Q3K11.lean | cut -d' ' -f1)" = c02c0f842818778e9ebe9f4524bde7eb5513a7d9da0667c5cdfff8f4406ed529
test "$(sha256sum Case10Q3K11Compact.lean | cut -d' ' -f1)" = 40d6be84cda4788520f2d01277a397e810841aec5fc26bb06bc2adce5ba89f1d
test "$(sha256sum Case10Q4K11.lean | cut -d' ' -f1)" = f2a437d4ed33b8228fda0c17ddf610d296ecd9de9518087cc43f6ecddf9fa9f5
test "$(sha256sum Case10Q4K11Compact.lean | cut -d' ' -f1)" = 82f534aeeb5cb1a3cf09803d6d350e028747a189237a531576b80cc4eccefbc2
test "$(sha256sum Case10Q5K11.lean | cut -d' ' -f1)" = 01e652d2634c162893045cd1757dddd3ef437aac15828b388061d318fe5fdf90
test "$(sha256sum Case10Q5K11Compact.lean | cut -d' ' -f1)" = 358b5314a021b5794d346b5b0dea0ed3b9c7bbac836e3788e5c20d003d1ac20e
test "$(sha256sum Case12Q2K13.lean | cut -d' ' -f1)" = 75e402c6090f4dba3e3fdcf3f3071f7c42b3f46096fdff3e8c04a7bea45a0e50
test "$(sha256sum Case12Q2K13Compact.lean | cut -d' ' -f1)" = e3f579e3156fa0fac18477f266fe6216e6d98c3b3af0f0e0c76f4d00b0497009
test "$(sha256sum Case12Q3K13.lean | cut -d' ' -f1)" = 5e276ee48e22aa0305bfa6ec878ea594cad98e339cf0d2a710c822d4f89bd35c
test "$(sha256sum Case12Q3K13Compact.lean | cut -d' ' -f1)" = b15f7cec0d606f5ac9e0a4cea804fa3fb20d7254bec71ff2ad787f3d29f978ce
test "$(sha256sum Case16Q2K17.lean | cut -d' ' -f1)" = cd9903704640984783c6c3d713310f3ab2c739e575025373dde5e1326ffc45ac
test "$(sha256sum Case16Q2K17Compact.lean | cut -d' ' -f1)" = 21cc68f4ec25d8ea89654621f7ddfe4271c7e8b0c078d4012841f13811c1113d
test "$(sha256sum Case18Q2K19.lean | cut -d' ' -f1)" = b088f545cd29a0e235fab6706140f746cb5df895015a5c0e4ba93b38655804fe
test "$(sha256sum Case18Q2K19Compact.lean | cut -d' ' -f1)" = f85d7a34b5a780b80446917e1f7f1863733131df2b9dcdd64f3917475db6b005
test "$(sha256sum Case22Q2K23.lean | cut -d' ' -f1)" = 2aad524fdec4f846801cb1b5942b73734fa424a9cba309ee55379e7f045d5779
test "$(sha256sum Case22Q2K23Compact.lean | cut -d' ' -f1)" = a8164a7e059355e2c1811fde5a1e3a38caddc9a9893bfda5902e208ba36497db
test "$(sha256sum AllHamilton.lean | cut -d' ' -f1)" = 2922611f426e029c66688e4b8c8b8bd9cda9ea82fe26a2dd566367d413a5976d
test "$(sha256sum CheckHamiltonAll.lean | cut -d' ' -f1)" = 0c081593035371ebaa0cef6ac1f4ecb9f23fa86b7a241a6efe82c8abb1a538db
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$BASE_OLEAN_ROOT:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in RowPoly ExtensionWitness RabinCore PrimeLabels NineLabels SixImpossible EightPrime Case4Q2K5 Case4Q2K5Witness Case4Q3K5 Case4Q3K5Witness Case4Q4K5 Case4Q4K5Witness Case6Q2K7 Case6Q2K7Witness Case6Q3K7 Case6Q3K7Witness Case6Q4K7 Case6Q4K7Compact Case6Q5K7 Case6Q5K7Witness Case8Q8K9 Case8Q8K9Compact Case10Q2K11 Case10Q2K11Compact Case10Q3K11 Case10Q3K11Compact Case10Q4K11 Case10Q4K11Compact Case10Q5K11 Case10Q5K11Compact Case12Q2K13 Case12Q2K13Compact Case12Q3K13 Case12Q3K13Compact Case16Q2K17 Case16Q2K17Compact Case18Q2K19 Case18Q2K19Compact Case22Q2K23 Case22Q2K23Compact AllHamilton; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 CheckHamiltonAll.lean | tee -a "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 45
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 45
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY2'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 45 new source reports and 45 matching fresh-import reports; standard axioms only.')
PY2
