# A245212 at \(v_2=36\): exact fixed \(p=71\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 719 remaining fixed negative-mixed ordered supports with smallest prime \(71\) can yield a positive-exponent solution of \(H(n)+\sigma(n)=2U(n)\) at \(v_2(n)=36\). The separately proved [single support \((71,79,1823)\)](a245212-v2-thirtysix-fixed-p71-pilot.md) completes the 720 fixed p71 supports. The ordinary positive-mixed pair \((71,73)\) is **outside this theorem** and outside these executions. It was excluded by the [separate exact ordinary-positive proof](p71-q73-terminal/README.md).

## Exact authorized scope, owner windows, and signed checks

The [p71 fixed arithmetic preflight](a245212-v2-thirtysix-fixed-p71-preflight.md) provides the canonical 720-support order and all finite window bounds for \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). This remainder uses exactly the independently prepared nineteen disjoint original ordinal intervals below. Their frozen selector-list SHA-256 is f9d120a54bb4cb704e2c2abacdf09cb2a609267ad37439cd8996580118c1986f. The extraction helper authenticates the original nine arithmetic block files and writes only the selected rows after physically dropping original index 258. The dropped support is never inserted as a blank row, nor evaluated as part of an arithmetic or terminal loop. The terminal runner authenticates the exact bounded input length and SHA-256, then checks ordering, scope, and omission **before any \(r\)-specific operation**. An unknown selector cannot reach these checks. On authorized rows only, it verifies the raw and nominal support inequalities, primality, the strict small vertices, and every frozen arithmetic bounds row.

The first axis with exponent below its certified cap owns the solution tuple, with earlier-axis floors raised to the corresponding caps; use the same first-below-cap assignment for the remaining pair. The last floor is also raised if the last axis lies earlier than the second fixed axis in that remaining pair. The data for each owner window include its first exponent, second interval, last raised floor and both bit ceilings. The entire owner-plan digest is verified **before the first terminal ray** in a selector. Each second window verifies that the sum of all gate counts equals its width and hashes its record with the exact gate differences. The principal receipt carries separate digests for support, owner plan, rays, windows, gates, full per-support receipts and compact receipt rows.

After freezing both first factors, let \(H',S',D'\) be the normalized integer prefix at final prime \(v\). Write \(w=v-1,\ Z=wS'-H'\), and \(\Theta=A D'w-vH'\). The [earlier terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md) excludes simultaneous zero coefficients at a solution. Same-sign nonzero coefficients give the unique possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\); require \(B\ge2\), the exact owner floor, then \(B-1<\ell(|Z|)\) as implied by \(Y=v^{B-1}\mid Z\). Test this divisibility exactly. If it succeeds, compute both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta .
\]
The source requires \(\mathrm{scaled}=w^2\mathrm{direct}\) and stops on any disagreement or verified witness. No ray reaches this final dual gate in the present run. This is a statement about where the rays were eliminated, not a claim that direct-comparison tests were run on an actual candidate.

## Exact results

| Selector | Original half-open range | Supports | Second windows | Entered slots | Owner floor | Bit obstruction | Exact nondivisibility |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 71-1 | [0,80) | 80 | 2607 | 17955 | 652 | 1405 | 15898 |
| 71-2 | [80,131) | 51 | 3929 | 54168 | 937 | 5049 | 48182 |
| 71-3 | [131,153) | 22 | 2576 | 52569 | 485 | 5175 | 46909 |
| 71-4 | [153,168) | 15 | 2190 | 52734 | 507 | 5092 | 47135 |
| 71-5 | [168,180) | 12 | 1527 | 52851 | 314 | 5168 | 47369 |
| 71-6 | [180,192) | 12 | 1226 | 53693 | 203 | 6585 | 46905 |
| 71-7 | [192,206) | 14 | 1113 | 54156 | 165 | 6478 | 47513 |
| 71-8 | [206,220) | 14 | 965 | 52443 | 110 | 6365 | 45968 |
| 71-9 | [220,238) | 18 | 1007 | 54619 | 33 | 9208 | 45378 |
| 71-10 | [238,318) | 79 | 955 | 19611 | 140 | 6874 | 12597 |
| 71-11 | [318,383) | 65 | 4053 | 52952 | 800 | 4510 | 47642 |
| 71-12 | [383,397) | 14 | 1873 | 51009 | 364 | 4604 | 46041 |
| 71-13 | [397,452) | 55 | 1728 | 54948 | 273 | 8617 | 46058 |
| 71-14 | [452,490) | 38 | 2980 | 54806 | 524 | 4695 | 49587 |
| 71-15 | [490,543) | 53 | 2645 | 54619 | 424 | 6290 | 47905 |
| 71-16 | [543,609) | 66 | 3404 | 51798 | 593 | 4865 | 46340 |
| 71-17 | [609,662) | 53 | 2960 | 51643 | 526 | 5081 | 46036 |
| 71-18 | [662,705) | 43 | 2860 | 51848 | 481 | 5131 | 46236 |
| 71-19 | [705,720) | 15 | 964 | 22676 | 129 | 2409 | 20138 |
| **Remainder total** | | **719** | **41,562** | **911,098** | **7,660** | **103,601** | **799,837** |

The remainder also has exactly 29,833 first slices and 283 H-only cuts; every other terminal gate and both signed-comparison counts are zero. The complete p71 fixed union adds only the independently proved pilot's three bit obstructions. It has 720 supports, 911,101 slots, 7,660 owner-floor exits, 103,604 bit obstructions, 799,837 exact nondivisibility exits, and no survivors.

Final monitored maxima across the nineteen separate invocations are 62,648 KiB peak RSS and 1.752 seconds internal elapsed time. The largest actual power exponent is 1,846, largest observed \(|Z|\) length 2,248 bits, and largest last trial power length 17,975 bits. The checker enforces actual materialized \(<20000\) exponents throughout, including the local multiply-by-base guard, and each approved selector is below 55,000 prospective slots. No other first prime or positive-pair terminal calculation was performed.

## Replay and receipts

First regenerate the nine canonical original p71 review blocks (or use their previously verified files):

    for b in $(seq 1 9); do
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p71_preflight.js 71 block "$b" > "block71-$b.ndjson"
    done

The only allowed terminal commands are the matching separate input/selector pairs for \(j=1,\ldots,19\), one process at a time:

    python3 build_v2_thirtysix_fixed_p71_remainder_bounds.py "$j" . > "bounds71-$j.ndjson"
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p71_remainder.js "71-$j" < "bounds71-$j.ndjson"

Each invocation independently applies 44 seconds internally, the command's 45 seconds/64 MiB old heap, and 150 MiB measured peak RSS. The helper was tested against every one of the nineteen input hashes.

On the final run, each raw stdout was durably saved as its own JSON receipt before moving on to the next selector. The stored ordered outputs were reread to verify exact uniqueness, gate column/row sums, omitted pilot and whole-domain counts (719 unique, ordered supports and 911,098 entered slots). The compact canonical manifest removes rows, timing and RSS from each output and keeps a line per selector in order. Full receipt rows remain present in the raw outputs and can be independently regenerated. The table records the input, immutable pre-ray owner plan, and full terminal digest for each selector; other digests are in the compact manifest.

| Selector | Authenticated input SHA-256 | Immutable owner-plan SHA-256 | Full terminal receipt digest |
|:---|:---|:---|:---|
| 71-1 | bc376f017313015555a15dec69c46327516aefc5873150da6c02e53d0910cc2f | a4ca71367b72e0e6cfbd2318930e76d1b8779e0a746ea7b22d3a6b886354dc0c | e960354d1358a75afb7240b93dfc851498a91e8fd799f019679f829ee52913bd |
| 71-2 | 2485c0844c2b871dbf244c287a621bb786eb441eb0f7b5bdaa79ffd91c6afa67 | 92a45c6339364889e6bb50cbef47dd57012e9a5e7da7878e38797b1b0383b655 | 585601bdf35a2fa33090e393c41c694ebedbd43cf304dc4f3605b4bfdd3ed289 |
| 71-3 | e1f0a969caf7c9fd52505630b9b0a320c81df30d0a8713d3412a71341d0f731d | 09c2c24947bb2ac6be2d0d0ad8e74ba89ccfb22e8674d57b51dd26c4bee4d94f | 41444f40753cda093e86298028f53e3f7be742483ca94d008a56cab25758070d |
| 71-4 | 3e23f96f9f0d5107edcfde0bb3acd0a51a08fc9e71b966878f698bf62fcc1bf5 | a17e7cac9dfcf7d85c759fd3a2105b98c35360b48f769f758b48a77fc4fb9e11 | cd980df301533fcad4609ec7cf3384f4d43f85e7471019952c2706156566e970 |
| 71-5 | 7381182212ffa7f88717fb4516bc575aaea31005e064cdd271bc560764954266 | c0357ccaac5035935b8a700cda330ed5e2be4e8432a76907e8727afb073a7028 | 51b83a285bfee2ac6142edaf25d71e5a01a5e8d43e8bc1ce2e0791e642dd2941 |
| 71-6 | 49b9cc6c4383c187feaa5111b9b0dc019ccd427c998ea9b8934aebc485792f36 | 530b583fc29cb65060922762ed32d374ee86064f3eb9da5426921e3d88eb5abc | 9434584de831dc91ead80a9cff1b999fd18568564f7872437dd109e0a78003b9 |
| 71-7 | 1a50d367ff21abeb6e0f9f1e2c67a41027152ee2222481557465ed4f492290e8 | 72634b4208ac756051ef483c08ab6f35973a809822d944a18a3d39e88375e4fc | f33567edfdfc6c7486c732ca296544d43268bfd10d4ec2d3ae85382dfef3325e |
| 71-8 | 1e0dc9ab70b08a43e909779db4c3be34ed54a810b802d4804d101aafd0c1a137 | f84fedc8d5ef42d14b8d5760871bc6d41ab7c1fc29b5d4c9c3a73ec5baca91ad | 1f2d24615f4aa743dd75a49a9c61895f15db0567a83a59d79021cc0cf92be2e1 |
| 71-9 | e7c5a0aa63477b3c5cbaaaf719297020e69159f3680de3a259f792d1e5b4a4df | 27ff7e62a42e2be782368afc2fd6bc6066286ecfff6c33d6950d594c3eac4256 | 1e07a2bb798382fbcf5d5c1619e3ae847273bc706aa49b5d00f7cbc34c808645 |
| 71-10 | d0f55ce05aad623fa91574f83c6ec43ddd292b195cae6ed2d7b6b0a4216d0c99 | 930e536b3af95cb3a95416c7cb5e6bf332939ae1a8f1c7471edcfbd139ffbe26 | 45a56b0766fadc4caa77a9ca1e861f13448f4a016048891dfb2c5a34bad627f2 |
| 71-11 | cd2ff0cb11c8c81d3cf34ec1ac61b31efb0415065a2da8ad825078eb38058ea4 | 2a074d4e67f978b0b3ea13417dd9ac7e408a7bfb5356921514fe956173161a52 | e101f41cd4cbc9115aa2f35c9d01cd75f0c96c27ad90ffe2f033427dd7817255 |
| 71-12 | 1f6317a49a11e9260878796f216e6634b0c8a4cb823180cbb9a420715655d80f | 3a5f9b497bbfc232dac0883f0d0fd00d10d57a83a971387cccff0767225e871a | 7a1c2fc742e71c6e64f5463515d30ac45df479894ca76732f4471f3ff3e18f69 |
| 71-13 | d7802727789db2e519570ab16e860311200acbc2cfb5f512641af8f185c78e4d | abb5717d91c183c06196cd90f3ae66de42bb48b438b1c87c0168ed21a4d6cd4b | 48190f5fbafd35d83b01f8fd2c1cc48cb2c1cedc960730c85a60b378ac7969e2 |
| 71-14 | a6f4bfe8a052099f6b8923475215366a4b7f52c4519cf3f828893eb19587530e | 6ed3e5607ea0f6f8d0be6006f211eba5c23c7cc44e4d627bb1f50f3aa0e47c7a | 127546d9ddf3c29530d98cac1242a72de63e39462d48379e17cafe39bc0101b8 |
| 71-15 | a2f6d49e2d09950c693f25d4b973d0a53da1e2898c450a503ab67399c0aca32b | 0e7bd578d623c382b4367959f9284f9ca2ccbf6df8124527a3691c2bf3528c62 | 1f206dbb7f1335e81f90f8f55dbd0b675aa255da053a162710f1e06e6710ff0e |
| 71-16 | a551ec4eef7d453fe2d0b74b25c3cd03382bea784035f59dbcd5aeddefb3bb34 | 44e10c10d00448044904f6bb6ddb21fc8b8b405a9149e8cf93385762f00b8df6 | 73eaef2aca9f270e9927df6d2a4d46a084776d00b8d98f64b586c8414a1d3c37 |
| 71-17 | 5681f7bca62e436db7baa131236c107851749da5e4b6f0fc5ad65af7e2efebd6 | b5ac1ed62486486f22b95fe30c2ee1efc93050e910e255720eadd434fe0fb197 | 63abddc36f099ddb43a3f06f0429e95f63569bdcf079751b38a6f72a738a4c01 |
| 71-18 | 8b10352ae96313d7a7fb8171104a4c706d77085c18e6d7305bf74d0e9eb7d6da | 560e4ed425d96b1e3be636e16c5f85bc621c0b1d9f391bfbcee4aad20d4e5646 | e1b668e3c610a2d2a44ff112584ebaa9895e09d86c0ed6da966f29a2c6b60e44 |
| 71-19 | 731dd05e151f05349b657b624ae8ad6866a53b52d91810e6496ac5378154c8f3 | de39189717f874c3ba8c76ed0b32a0449247ce01ae7e9dc11d0e37e44c8a53c9 | 14e944591cb9bfc9af149e09f00a4896422f8c37697ab0ced156eda539db27f1 |

- Exact terminal source SHA-256, with final newline: 57a8dee741d4c73e53e7cbe5c65462691c9d953213516ad4ff5c76e9e766f02b.
- Bounds helper source SHA-256, with final newline: fcc7b0bec0c1d8fedb311ac164ddfe11cfcb5b78acc30f162a1c4e96bd188adc.
- Canonical nineteen-line compact manifest: 20,579 bytes with final newline; SHA-256 ba2f104eb82d7df777f7e084848d4202482a00cef20ac54a5c48671ce0f9ba0e.

