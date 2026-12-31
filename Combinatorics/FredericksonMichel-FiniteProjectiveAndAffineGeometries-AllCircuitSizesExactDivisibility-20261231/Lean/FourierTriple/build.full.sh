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
test "$(sha256sum CertificateCore.lean | cut -d' ' -f1)" = 2517b5aa145898ad12b531c542107a4a0ecf1f07dd8cdfd50d39f09ee4a41e60
test "$(sha256sum CertMod.lean | cut -d' ' -f1)" = 012ffe255ddd77c2020ce99239e0a7cd7fbb6e6a171c0d105a01823a539801dc
test "$(sha256sum HomPartition.lean | cut -d' ' -f1)" = fcef83aa95048a128328094f4e54bcf4bceeb08c4eb0965c2a38d9f1a2299ade
test "$(sha256sum TransferCore.lean | cut -d' ' -f1)" = c8b473c63c4be878786aa8e2d61ff6c3afb8cafb3fd50bc131107980484b38e0
test "$(sha256sum PowerLabels.lean | cut -d' ' -f1)" = 99b72e3629371f8c089704f8163d7c144c95ec83de1015311a41f5450c4f155e
test "$(sha256sum IndependenceCert.lean | cut -d' ' -f1)" = 4254974ff532b268ce6e08fadf77ccccf31b0755c07a03b900fd94f618570603
test "$(sha256sum PrimeWitness.lean | cut -d' ' -f1)" = 38dc3a762c95221e26d50373493fffc72e47fc404cf05383a1e4d0edbf35c8d1
test "$(sha256sum LabelCert.lean | cut -d' ' -f1)" = 3c7b8a87ca07ab7b86d1b508c5db9d0e8a23352eb9d9621c1cad43144be31905
test "$(sha256sum Q4Witness.lean | cut -d' ' -f1)" = 26d6791bf631c0b491a5fdeb6e01690eab0fb13a632b14845cbb0192eef0d790
test "$(sha256sum SmallPrime.lean | cut -d' ' -f1)" = 699e96145a766e11c6f0c3df5ad59ba5774da9af59df1bbf4a9859cf3d57e9ca
test "$(sha256sum SharpTriple.lean | cut -d' ' -f1)" = 641f276e1ad92617da5523ba4d5268300d52f54889cdc757ffd688aec1dcbc26
test "$(sha256sum SharpGlue.lean | cut -d' ' -f1)" = 2639368de15530d82398bc4b56365c056539aa7ab12df9cd8bfad537ff59257d
test "$(sha256sum SharpPartition.lean | cut -d' ' -f1)" = 98f55fc7dc330e96df94167cb3693283ab252b615ca2442282a3de107366f424
test "$(sha256sum Case16Q3K16Analytic.lean | cut -d' ' -f1)" = b6861fc9582b26568e9a382d8b98b36bb5c5079e623586f8b167e4e4dc72ea49
test "$(sha256sum HamiltonSmall.lean | cut -d' ' -f1)" = f0bec89c2f2d9b11ae7083f812208ec08c77fb8f743a68d41267252adaa66239
test "$(sha256sum HamiltonScreen.lean | cut -d' ' -f1)" = 594b568c397b5fa7fe49ce687667fa6cc99cf497fedb9b91498da9e0818d3525
test "$(sha256sum HamiltonConvert.lean | cut -d' ' -f1)" = 529e2d7cf30b49b3152f6b07cff8578ad8376c31fb7e37302b001cabafb3e8e6
test "$(sha256sum HamiltonCovered.lean | cut -d' ' -f1)" = 5a19ac6db4804384aed15fe37b7df287d01cfc84a972a04bd694a12cc495c7dd
test "$(sha256sum Case3Q4K3.lean | cut -d' ' -f1)" = 3231958d5dc9708bffede89845e115b21e98a418bb24538901025fae8e96f182
test "$(sha256sum Case3Q4K3Witness.lean | cut -d' ' -f1)" = 8e84efdbc449cbda9b097e3273bea42280d904c8ef1a2141c5866519b14eac32
test "$(sha256sum Case4Q2K3.lean | cut -d' ' -f1)" = 73c6a0fcebf4583448fec56098ed9e74e34a6a46a5302c135c3ce0a3acccb14b
test "$(sha256sum Case4Q2K3Witness.lean | cut -d' ' -f1)" = 2e41c5ba6762176d4fc673fcaed98d37f7f1b55d673d0ffd911b2251ab1a0287
test "$(sha256sum Case4Q3K4.lean | cut -d' ' -f1)" = 018bed0ab28913d6a420aecf77da83dac939898999b435792b134091b9c86848
test "$(sha256sum Case4Q3K4Witness.lean | cut -d' ' -f1)" = 7427f3cc1a9183555e2b359c1e8beaa93ee95aad4dc894334ed948ceb4719242
test "$(sha256sum Case4Q5K4.lean | cut -d' ' -f1)" = b0b70d1a1f0dbcbd4dbcc6670ebca318f817cbfbb71721f0d50fe4e37d59024c
test "$(sha256sum Case4Q5K4Witness.lean | cut -d' ' -f1)" = 904117f39824d25ddb26294569bbf1e6e398403addd586fda5b80e3d9ff00c2d
test "$(sha256sum Case6Q2K3.lean | cut -d' ' -f1)" = a9bdee0427356c11fd0ebdf7e3a01985ff6eb851a643c80b9a91fec12201acd1
test "$(sha256sum Case6Q2K3Witness.lean | cut -d' ' -f1)" = b075acb3fc5dc80aeda4d9531ff00cf6ca1f9d99d148cbf189a71a5cb63a8766
test "$(sha256sum Case8Q2K5.lean | cut -d' ' -f1)" = 48ff34af7b4d4106f61d3bc355b83c692122bed51baf52df113ef852002aa8fa
test "$(sha256sum Case8Q2K5Witness.lean | cut -d' ' -f1)" = d132c8f31c9ef5f74e1e99bcf13714172c865dacdb95473215d11a9cd619976b
test "$(sha256sum Case8Q3K8.lean | cut -d' ' -f1)" = aed48527a597e8ec2e0599bc0264f0a0822f4b929a95c56ad9ddd56f49edb25b
test "$(sha256sum Case8Q3K8Witness.lean | cut -d' ' -f1)" = 7f17843a759d89955a54c6be5011d0c9737fa6ed4a3afdd9287d558c945e0f9b
test "$(sha256sum Case9Q2K7.lean | cut -d' ' -f1)" = 2386b28ef22ad86acffcc6995611e62041a9407f8e7a9aeda681a2570901c17b
test "$(sha256sum Case9Q2K7Witness.lean | cut -d' ' -f1)" = 9f71764d3baced249744117b6212b6d5b4a5b21f9ddd18c39a17b0e6805128cd
test "$(sha256sum Case12Q2K7.lean | cut -d' ' -f1)" = 76fa129ef0d3854371d1fa8ee07d49b0754e68b60fa2c52006fbc937c83e9da1
test "$(sha256sum Case12Q2K7Witness.lean | cut -d' ' -f1)" = c7d59aec74403d8ebde108f83f66b7c65b452d1c1ff37ffebf99f1e14a6c0565
test "$(sha256sum Case12Q2K9.lean | cut -d' ' -f1)" = 0b3a08d5fab6b2efa43459e54198c216e411c9a9f7cdd8208369270113803163
test "$(sha256sum Case12Q2K9Witness.lean | cut -d' ' -f1)" = ec904fbcb37bf78ea3c110dca325180745a66542fc928264f67e812caef12773
test "$(sha256sum Case16Q2K15.lean | cut -d' ' -f1)" = ae20bb6fa7a58f5b7480f24c2d6692b5629129515494cc0fd461a5cdf0971cb9
test "$(sha256sum Case16Q2K15Structured.lean | cut -d' ' -f1)" = 196ebed94ccfeef68c2342c088c7a04ac649e93257b3639ebf5c819388a8a6c2
test "$(sha256sum AllNonHamilton.lean | cut -d' ' -f1)" = e2373a4c54e2ff5328a03a9bb2ae36591c71111c3c4be4cd2ec8974fa528ad02
test "$(sha256sum AllSizesCombined.lean | cut -d' ' -f1)" = 01bb0c3d1c2f03c038c1e137b77571289ef16a194c37e640c8d5d65b6f222aa1
test "$(sha256sum CheckFinite.lean | cut -d' ' -f1)" = 4ec548a7046a621bb7da2a41c5e837c9d4986fbaa41c5ff7c3607657d9fb975b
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
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in FourierTriple GaussBounds CosetDensity AffineCompletion Rainbow ProjectiveGlue ProjectiveTiling JacobiBranch JacobiProjective ArithmeticDefs FastScreen LargeQ Conversion ArithmeticGlue ScreenedTheorem HamiltonLarge; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
for module in CertificateCore CertMod HomPartition TransferCore PowerLabels IndependenceCert PrimeWitness LabelCert Q4Witness SmallPrime SharpTriple SharpGlue SharpPartition Case16Q3K16Analytic HamiltonSmall HamiltonScreen HamiltonConvert HamiltonCovered Case3Q4K3 Case3Q4K3Witness Case4Q2K3 Case4Q2K3Witness Case4Q3K4 Case4Q3K4Witness Case4Q5K4 Case4Q5K4Witness Case6Q2K3 Case6Q2K3Witness Case8Q2K5 Case8Q2K5Witness Case8Q3K8 Case8Q3K8Witness Case9Q2K7 Case9Q2K7Witness Case12Q2K7 Case12Q2K7Witness Case12Q2K9 Case12Q2K9Witness Case16Q2K15 Case16Q2K15Structured AllNonHamilton AllSizesCombined; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 CheckFinite.lean | tee -a "$build/check.log"
for module in RowPoly ExtensionWitness RabinCore PrimeLabels NineLabels SixImpossible EightPrime Case4Q2K5 Case4Q2K5Witness Case4Q3K5 Case4Q3K5Witness Case4Q4K5 Case4Q4K5Witness Case6Q2K7 Case6Q2K7Witness Case6Q3K7 Case6Q3K7Witness Case6Q4K7 Case6Q4K7Compact Case6Q5K7 Case6Q5K7Witness Case8Q8K9 Case8Q8K9Compact Case10Q2K11 Case10Q2K11Compact Case10Q3K11 Case10Q3K11Compact Case10Q4K11 Case10Q4K11Compact Case10Q5K11 Case10Q5K11Compact Case12Q2K13 Case12Q2K13Compact Case12Q3K13 Case12Q3K13Compact Case16Q2K17 Case16Q2K17Compact Case18Q2K19 Case18Q2K19Compact Case22Q2K23 Case22Q2K23Compact AllHamilton; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 CheckHamiltonAll.lean | tee -a "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 229
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 229
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 229 source reports and 229 matching fresh-import reports; standard axioms only.')
PY
