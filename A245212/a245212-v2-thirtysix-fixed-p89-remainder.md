# A245212 at \(v_2=36\): exact fixed \(p=89\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 52 fixed negative-mixed ordered supports with smallest prime \(89\), other than the already proved support \((89,101,157)\), gives a positive-exponent solution \(2^{36}89^b q^c r^d\) of \(H(n)+\sigma(n)=2U(n)\). Together with the earlier [single-support pilot](a245212-v2-thirtysix-fixed-p83-p89-pilots.md), this excludes the 53 fixed smallest-prime-89 supports of the \(A=37\) partition. No other smallest prime is covered or run here. The [preflight](a245212-v2-thirtysix-fixed-p83-p89-preflight.md) establishes that the smallest-prime-89 strip has no positive-mixed or negative-near prime pair. This note uses no resonant or prescribed-family computation.

The terminal mode is only p89-remainder. It regenerates the ordered raw support using \(G p q^2>At(p-1)(q-1)^2\) and the greatest last integer allowed by \(G p q r>At(p-1)(q-1)(r-1)\), and checks its strict nominal counterpart and the conditioned small vertices. Here \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The generator's last-prime list for \(q=101\) **physically omits \(r=157\) before any \(r\)-specific calculation**, including the raw final inequality, gap and all window/terminal computations. There is no empty or synthetic pilot row. Its literal frozen bounds input also contains only the other 52 rows. The source compares exact support order and every resulting bounds row with those immutable bytes.

## Window ownership and exact terminal logic

The first axis below its certified cap owns the tuple; earlier axes meet their caps. The same least-index rule applies to the remaining two axes after fixing the first exponent. The ray must meet the final axis's exact raised floor before any terminal power. The [previous terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md) spells out this disjoint owner scheme, the last-base identity, and sign, size and divisibility obstructions.

In brief, with fixed \(H',S',D'\) and last base \(v\), the normalized integer equation is \(H'H_v+S'S_v=A D'U_v\). Set \(w=v-1,\ Z=wS'-H'\) and \(\Theta=A D'w-vH'\). The coefficients cannot both vanish for an admissible solution. With nonzero same-sign coefficients the only possible shifted exponent \(B\) is the integer floor of \(vZ/(w\Theta)\), since the ratio differs from a true solution's \(B\) by \(B/(v^B-1)\). Put \(Y=v^{B-1}\). Ownership, \(B\ge2\), then \(B-1<\ell(|Z|)\), then \(Y\mid Z\) are necessary gates. A ray passing them is tested by both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta .
\]
The check requires \(\mathrm{scaled}=w^2\mathrm{direct}\), not merely agreement of the two zero/nonzero flags; a mismatch or a verified witness halts. No ray in this exact continuation reached the two residual computations. All 52 rows are exhaustively accounted for in the prospective-slot checks, including six that have zero slots by the arithmetic bounds.

## Receipts and exact cover

The unmodified p89 preflight has 53 rows, 2,153 first slots, 21 H-only cuts, 3,160 windows, and 55,138 prospective slots. The separate pilot has exactly 1 support, 25 first slots, 0 H-only cuts, 7 windows and 83 slots. After physically omitting that support, the source asserts the exact totals 52 supports, 2,128 first slots, 21 H-only cuts, 3,153 windows and 55,055 prospective/entered slots. No previous pilot receipt is regenerated in this computation.

| \(q,r\), with \(p=89\) | Slots | Owner floor | Bit obstruction | Nondivisibility | Per-support terminal SHA-256 |
|:---|---:|---:|---:|---:|:---|
| 97, 101 | 134 | 6 | 9 | 119 | fb9f89910561c93db93a2adc48cdd12581a8a9824409f7e2f1d6f813f9646f54 |
| 97, 103 | 136 | 8 | 12 | 116 | be69ffaf750904c5389136006c8e02af07f820b3743216c2d7b61b6dd427039d |
| 97, 107 | 154 | 7 | 12 | 135 | a58b786bce0ace225e1a1ae8a75211d7bb59b3a373225f3ed925a65201077000 |
| 97, 109 | 172 | 4 | 11 | 157 | a4506b4620e66a0eb2beb569350bac1ded46ba7b5f25adc321e569f4f2e7ce79 |
| 97, 113 | 190 | 7 | 13 | 170 | a8468b93990c5b216d338e59ffb898ad7e87ec83c6bbee940cfc62bb65c6fa83 |
| 97, 127 | 354 | 11 | 23 | 320 | da41df1f1502fe69eb366802e6c2c1926fc50365cf65bf70bd69be261b5882eb |
| 97, 131 | 419 | 7 | 30 | 382 | 8cd68bb52c199025d229a46fde6b2b6981e01da4f350b6d6a0329bd21b079cf0 |
| 97, 137 | 571 | 9 | 43 | 519 | d56c5a08fb859d97d5edef48ba3d99f8c2a798e90376076ecbd45823b3f35e21 |
| 97, 139 | 638 | 7 | 46 | 585 | 33bc71e79b72a2ce3fb04a8f69511ef1e5f543af53301ec449d88bbdd92f09e1 |
| 97, 149 | 1230 | 16 | 92 | 1122 | 5bdce74367cdbc9f8287210522de32952efe9ec2d4454719f5d136ba08a5d1f8 |
| 97, 151 | 1434 | 20 | 105 | 1309 | 9c35de19ddd5c7d7995dc6b9fef1c8a811f3338a76b3820fb07191c1b4bd4533 |
| 97, 157 | 2493 | 28 | 188 | 2277 | e0117a4bbb11c07cd0b9bb62dc55dba47070c49273f680c62a08c0728fe20fb7 |
| 97, 163 | 3421 | 11 | 375 | 3035 | deafe16c8a84ba4489596f4da68e1d727f5cb0ef8ffa9ad794e17acaf289a6e6 |
| 97, 167 | 514 | 0 | 157 | 357 | a1b94593769dd3f7273fee435dfc33d4e279ce021498f185e8e546f36fcd96a3 |
| 97, 173 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 101, 103 | 155 | 7 | 8 | 140 | 25416f75a61a7c4595287d83fa9d5c3a19fcbd49b2331faa9f4008b13d14217f |
| 101, 107 | 186 | 4 | 11 | 171 | e97ec256b1eefa21d60b256b9a6c64817ae8465e881e399142fa7193555a87de |
| 101, 109 | 209 | 6 | 13 | 190 | dd253fbc5b1ab09341f3ad416ac0d5d1aed42642c466956c95705b85cb291d22 |
| 101, 113 | 246 | 11 | 20 | 215 | 54603adc4032132d0b2ecc220fbe90b0e075921a05004e51c2a1d838504ea21b |
| 101, 127 | 499 | 11 | 33 | 455 | 0991163de4ff2fe8a8c8c4ea57019967ce449ab511049d2b9d21400c0e2841ab |
| 101, 131 | 623 | 9 | 42 | 572 | 87f32d2817d7bea11ebe6683870970c5e44460a18e69ef6d8d8ff204fea794ff |
| 101, 137 | 936 | 12 | 65 | 859 | 34eceb3d7546e24ae9cb9d9cf1ceaab8b0e51017e0416088b67de506d167d6fa |
| 101, 139 | 1094 | 8 | 76 | 1010 | a0766d7d4cdce8122c81cc630dcbbf4ce9d47055ba92ca0cfaf22c8960bf3e3a |
| 101, 149 | 3041 | 28 | 228 | 2785 | 1b9f01aa120c099bcf29bc748cc881e83c3c73a6c4e5724fbfb6e660f6606b1b |
| 101, 151 | 3598 | 23 | 301 | 3274 | 612125eb1c60fe31659220ca423af7b80ae1f1dc67efed5f501e3eca4d968128 |
| 101, 163 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 103, 107 | 215 | 8 | 16 | 191 | c814f006a1bab8c81581eb1c063a536753f49e223c0e3042d50fa1a1e181f0ec |
| 103, 109 | 223 | 7 | 16 | 200 | 84e32a9866213865ed1717a564146e7006da58e69f41307dc6d90cdeb8e5e94e |
| 103, 113 | 272 | 4 | 23 | 245 | 0fb105d477d78fc66a28ead54d7fc403728ded7f42c72595eef89075a6b9091b |
| 103, 127 | 596 | 13 | 43 | 540 | 6d05df7c1bbc4abfda39a31a40b2b07f63c4abb05e95d9f8ff300f05c6abbc73 |
| 103, 131 | 779 | 12 | 57 | 710 | 8943bfc27374a37c8cfe99b2121e953410613602f439312b8b34f4f6365928c7 |
| 103, 137 | 1256 | 14 | 89 | 1153 | 6f2acdeb5e3753296cf599bce1c5836d13fd040204018e37f1d1c5b440acbb1c |
| 103, 139 | 1524 | 11 | 118 | 1395 | 1d1a299892e4c205faff3196e73e8901880031cd40163de40f589123eb7b3378 |
| 103, 149 | 3006 | 6 | 410 | 2590 | 1846dafc7458f5cd2200f135320837b3c4a506396b09d3a498143a10152523d5 |
| 103, 151 | 885 | 0 | 228 | 657 | 031d4b70abb7bc11da82f1a943460b5efda49fd657e5d21b618f9b98bb05a358 |
| 103, 157 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 107, 109 | 287 | 5 | 18 | 264 | 6840a8bc79960d98b24f034b441354dcb4726183203423db27bb1d5d12b30e95 |
| 107, 113 | 349 | 9 | 24 | 316 | abdcc2509f231d43d5f59fc78fa47c5730e44abfc40cf62c9646e4efa9ccf11b |
| 107, 127 | 921 | 14 | 69 | 838 | bdbbb11cd8d63295f2d2279e1c6cb90d9011cd6122067bdac979f259239fff51 |
| 107, 131 | 1332 | 10 | 97 | 1225 | db54d7beadeaa3040ab6ee4aa6c27da14c9de9dd75e465984b617892bb7e9a2f |
| 107, 137 | 2793 | 11 | 209 | 2573 | d2075c9860ef99de04e3e2e3762a6146a2c4dd47caabec099cbce54710a7578b |
| 107, 139 | 3556 | 22 | 290 | 3244 | 2b91f4906fce43d49d2542c2591d846da4f5d7ac397be1df4a30e8ec3a7ecf46 |
| 107, 149 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 109, 113 | 398 | 8 | 27 | 363 | aef2bd0a452cd579aaac56bf20c17724c61957ab854e8b8552ec3d285e01369e |
| 109, 127 | 1180 | 12 | 87 | 1081 | c6f5c2ef375c65bf4bc8152a4d89748b0d6f64c130d291ca0955c203ec4690d1 |
| 109, 131 | 1869 | 22 | 142 | 1705 | 63646b11eedb1a6d148ae75223f700960309cbe7ad5ca5abe47dc4055450f57b |
| 109, 137 | 3607 | 18 | 374 | 3215 | 4b0b7d0211412acd6c94fd7df50edd155b8f101c082fc3e4f1e2245dfed40e12 |
| 109, 139 | 1644 | 0 | 331 | 1313 | 4db0af3f97584fed3cc2ccb86bc08bafb03654a884e166dd29c94824ff61482f |
| 113, 127 | 2277 | 20 | 165 | 2092 | bd9e25c6d3fa4d4941fe5d993a2ef9f79390cf57bd54c00974abf806d5ad7d8a |
| 113, 131 | 3639 | 12 | 357 | 3270 | 7009eda02fcafe45916b2a8bb795f9b1727c09e11a26df8495e8c2cefa83528a |
| 113, 137 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 113, 139 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| **Remainder** | **55,055** | **498** | **5,103** | **49,454** | — |

All other gates, including both equality-form tests and witnesses, were zero. Observed largest coefficient length, tested last exponent, and tested last power length are 1,199 bits, 1,093, and 7,080 bits, respectively, all below the frozen prospective p89 ceilings. Each per-support digest hashes the complete stream of ray/gate records; the selector digest hashes its ordered support receipts (full bounds, exact gate statistics and per-support hash).

The disjoint union with the earlier pilot gives 53 supports and 55,138 slots for complete fixed \(p=89\) coverage: 498 owner-floor exits, 5,162 bit obstructions, and 49,478 exact nondivisibility exits, with no equality candidate or witness. These are sums of the two independent scopes, not a re-execution or a synthetic pilot row embedded in this file.

## Replay

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p89_remainder.js 89-remainder

The source rejects all other selectors. Current guard is 44 seconds internally, strict materialized exponents \(<20000\), and 150 MiB peak process RSS; the command includes external 45 seconds and 64 MiB old heap. The asserted final run took 0.763 s with RSS 55,452 KiB and largest actual exponent 1,093. The deterministic hashes ignore timing/RSS.

- Source SHA-256 with final newline: d51e01711cb65e17ed1b3cb8987f2f7bfe11d6a110b34cc56e684de7f5432ea2.
- Ordered support digest (decimal \(p,q,r\) records): 451ea4f8ac6e98cc3c6bbdb66f4f943d44ee80c0c84f310078869c12514cf720.
- Selector receipt digest: dd90911dd3f7b0feced401013bc37526f8fb109b3a4c69ec205fb25535e44fb2.
- One-line canonical receipt SHA-256 with final newline: a19e7ac972f32a09411c74c226801ee88e6b12252b1e4445955d2fe370bd8929.

No p83, p37 or other fixed, mixed or near selector was run.

The leading source comments inherited from the prior template are not the scope; its only accepted selector is `89-remainder`. The canonical receipt is stored in two consecutive byte sections. Concatenate `a245212-v2-thirtysix-fixed-p89-remainder-receipt.part01` and `a245212-v2-thirtysix-fixed-p89-remainder-receipt.part02` in that order to reproduce the pinned NDJSON.
