#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum FourierTriple.lean | cut -d' ' -f1)" = f1744f338f711c1edfe50592288f16e85037bc605a47fb520d08e3d2fe498ee8
test "$(sha256sum CheckFourierTriple.lean | cut -d' ' -f1)" = f8c371688bdac5f310ecf5f5fcd5fe28a2e3751682d7d7907006b1658c620bf9
test "$(sha256sum GaussBounds.lean | cut -d' ' -f1)" = d0171b2a10e4defa868ecb04bca2b71bc5f08cbf3aa1aa13ecef5414609b14a5
test "$(sha256sum CheckGaussBounds.lean | cut -d' ' -f1)" = b95fea6fe5c7a9302844bcdec600e5311a613cdac22b3bffc80fdf2370b7c091
test "$(sha256sum CosetDensity.lean | cut -d' ' -f1)" = b0c10ad760f8e11fc64c22574902e7be5188b2731ef6d0df8c598c882cd3d112
test "$(sha256sum CheckCosetDensity.lean | cut -d' ' -f1)" = f41917830969d54b11dcb13ce53c5f6550ccd3018bbcbbc87ea73148888da4c9
test "$(sha256sum AffineCompletion.lean | cut -d' ' -f1)" = 4da3111c9c6c69d2ba6f0adcb15d060e82cba514645e059a631abeeed79a83e7
test "$(sha256sum CheckAffineCompletion.lean | cut -d' ' -f1)" = ffa6bca838ca35c00a8e4835f746ac5038e0ed7f996292b5d8635d4b45c64e47
test "$(sha256sum Rainbow.lean | cut -d' ' -f1)" = 645a591e875008d51f1766e01c46397104b78cf9d11f5e973a3c5eb16be23a6f
test "$(sha256sum CheckRainbow.lean | cut -d' ' -f1)" = e11a90ce6bd5b11224b5601c2e8a80c5a542f756bafa49bce7d92c8df8abd0ee
test "$(sha256sum ProjectiveGlue.lean | cut -d' ' -f1)" = fd27c8d06444c4b2cfe01db60a2e0a9a7923ed73452334871aafd0bf10cb44b2
test "$(sha256sum CheckProjectiveGlue.lean | cut -d' ' -f1)" = 789b98172c394aa5adcb4df89cf4659491b6bf5235b489c046d7821a6f9ffb7a
test "$(sha256sum ProjectiveTiling.lean | cut -d' ' -f1)" = d6cc03ef4509fb570860d3ef5cada3260f49d36071239626043cba851f0926e5
test "$(sha256sum CheckProjectiveTiling.lean | cut -d' ' -f1)" = 09dfe2fed5a894b3b1f80432288b03ca9e4313578f8481ef18c786a9e5a5feda
test "$(sha256sum JacobiBranch.lean | cut -d' ' -f1)" = 103e8a092e069a22cd24b95dd47d20694540b4e0abe40ffc3d7992ddefc27db0
test "$(sha256sum CheckJacobiBranch.lean | cut -d' ' -f1)" = 916fd38a2b6dc6e62ce6273fd4bd2667313fa2ffb1f71e1d4d275d921cd98d20
test "$(sha256sum JacobiProjective.lean | cut -d' ' -f1)" = 4bfc0dfe24514c6ccfdeb3b06cc2a06df900653158e02b9d60b2272fe9eae123
test "$(sha256sum CheckJacobiProjective.lean | cut -d' ' -f1)" = 43f8853e7133dcd6e67d056342727208e3df9148c3872955a7c8753a57d4a396
test "$(sha256sum ArithmeticDefs.lean | cut -d' ' -f1)" = 3faba5350f49ba5a7cf3c057c72e06dceb94b7818d16d6190809298a9b042ded
test "$(sha256sum CheckArithmeticDefs.lean | cut -d' ' -f1)" = dc1f28db33bf58bb56a87898c53cbbcdb73de3c3e8fbbf17851d7ba7d7025a1f
test "$(sha256sum FastScreen.lean | cut -d' ' -f1)" = b2d99e2307d0933fac1b7d0b6b6f237430a8094220d737286f5573280344e45b
test "$(sha256sum CheckFastScreen.lean | cut -d' ' -f1)" = 6b2d2bb8e1e873cf6cfe9eb1e4858f77fb1c25143082949c6304dcf2ea37a09e
test "$(sha256sum LargeQ.lean | cut -d' ' -f1)" = d0ee195a6ae5dd241bade91a8a3d4a5837f7d21c5c0c10391d5693ea0fab6c5b
test "$(sha256sum CheckLargeQ.lean | cut -d' ' -f1)" = c3039ecee633acaf33aee7be840249ad8f6bcde19197bcadf0278ab69bce3f6f
test "$(sha256sum Conversion.lean | cut -d' ' -f1)" = 636f8df529396ee84a53ad8de191cf06d8871c9fb5e6dede8b047aeff3c7f107
test "$(sha256sum CheckConversion.lean | cut -d' ' -f1)" = c1fbe58bfcb54973f24853cc699b3d6985dd8890b3242b919d188d030fb4cafe
test "$(sha256sum ArithmeticGlue.lean | cut -d' ' -f1)" = e5b21dee40eb2c7e843b26fc6a09f8b8f48ab21e1399f430cc8c8ac291db3558
test "$(sha256sum CheckArithmeticGlue.lean | cut -d' ' -f1)" = b9d6f89fed62ca50a20b9a3cc9fc4ad1a39930879571c2151f1541774b8c4e3e
test "$(sha256sum ScreenedTheorem.lean | cut -d' ' -f1)" = 234743fd750d95ad29f07900ce466e9614c4612ce9b6b738381924d5044ccd05
test "$(sha256sum CheckScreenedTheorem.lean | cut -d' ' -f1)" = 66788a27e28b85789db09feb39308ad529e9c1adb8d2378ff25e6f27a2d7ac60
test "$(sha256sum HamiltonLarge.lean | cut -d' ' -f1)" = 4f7cb5880e27df2b6de945f0cd5e571fa6683eb55c4fb4751dc175843d55a2ea
test "$(sha256sum CheckHamiltonLarge.lean | cut -d' ' -f1)" = e4c73335a52323c692287c132dfac55d8dee13f69b8b9ed7c109e68934666a5b
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in FourierTriple GaussBounds CosetDensity AffineCompletion Rainbow ProjectiveGlue ProjectiveTiling JacobiBranch JacobiProjective ArithmeticDefs FastScreen LargeQ Conversion ArithmeticGlue ScreenedTheorem HamiltonLarge; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 137
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 137
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 137 source reports and 137 matching fresh-import reports; standard axioms only.')
PY
