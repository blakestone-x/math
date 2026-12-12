# A245212 at \(v_2=36\): arithmetic-only fixed \(p=59\) preflight

**Scope.** Exact support census and arithmetic resource bounds for **1,284 fixed negative-mixed supports** with smallest prime 59 in the \(A=37\) partition. The eight positive-mixed pairs are classified by exact signs and constant doubled-exponent threshold tests only. No nonfixed exponent windows, terminal candidate recovery, congruence or equality is evaluated, and no smaller or other first prime is investigated.

## Independent raw/nominal census and residual classes

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\) and local ratios \(h_v=L_v-s_v/(v-1),\ L_v=v/(v-1)\). The four strict small-vertex comparisons hold at the least negative-mixed ordered support \((59,101,103)\), hence by coordinatewise monotonicity throughout the negative-mixed ordered strip. The all-infinite H-only limit must therefore be strictly above \(A\) at a possible solution.

The exact raw second-prime condition is \(G p q^2>At(p-1)(q-1)^2\), giving an initial admitted interval through \(q=193\). The raw mixed sign is the sign of \(Gp q-At(p-1)(q-1)\). In the negative branch retain exactly \(r>q\) prime with \(Gpqr>At(p-1)(q-1)(r-1)\). Separately regenerate all prime supports using \(B_0=A(p-1)=2146,\ \delta=p-A=22,\ D_0=\delta q-B_0,\ N_0=B_0(q-1)\), nominal tests \(q\delta<2(B_0+1),\ B_0(2q-1)\ge\delta q^2\), and last bound \(R_0=\lfloor(N_0-1)/D_0\rfloor\). The raw and nominal ordered support streams agree exactly.

There is no negative-near pair, because all negative-mixed last bounds are strictly below 5,000. For each positive pair below the checker verifies the first doubled \(E_0\) with \((G/t)h_p(E_0)h_q(E_0)>A\); \(E_0\le64\) means ordinary, and \(E_0>64\) means positive-near.

| \(p,q\) | Nominal \(D_0\) | First doubled \(E_0\) | Class |
|:---|---:|---:|:---|
| (59,61) | −804 | 8 | ordinary positive |
| (59,67) | −672 | 8 | ordinary positive |
| (59,71) | −584 | 8 | ordinary positive |
| (59,73) | −540 | 8 | ordinary positive |
| (59,79) | −408 | 16 | ordinary positive |
| (59,83) | −320 | 16 | ordinary positive |
| (59,89) | −188 | 32 | ordinary positive |
| (59,97) | −12 | 512 | positive-near |

These rows never enter the fixed exponent-window generator.

## Fixed arithmetic and prospective resource bounds

Use the [A37 fixed high analytic bounds](a245212-v2-thirtysix-fixed-high.md) with \(N=Gpqr,\ W=(p-1)(q-1)(r-1)\) and exact native gap \(g=N-AtW=t(N_0-D_0r)+pqr>0\). Fresh constants satisfy \((G/t)(59/58)^3<40,\ (59/58)^3<2\). The symbolic axis floor \(m=\lfloor N/((v-1)g)\rfloor\) has at most one boundary comparison. For a positive integer boundary bracket and \(m\ge\ell(N)\), the comparison fails without computing that power. Accordingly the symbolic floor 52,092 does not violate the strict actual exponent limit; the largest exponent actually materialized here was just 2,376. The guard precedes the multiply-by-base local formula as well as every exponentiation.

Assign each possible tuple to the first axis below its certified cap, raising the earlier floors, and apply the same first-failing rule to the remaining pair. The preflight iterates first slices only and sums certified second-window widths. Each prospective slot would give at most one possible last exponent by the [fixed last-base identity](v2-thirtysix-fixed-high.md); the quantities here only bound its bit size via whole-window estimates and \(v^{B-1}\mid Z\) at a possible solution. No \(Z\), terminal trial power or last exponent is formed.

| Fixed arithmetic resource | Exact bound |
|:---|---:|
| Supports | 1,284 |
| First slots / H-only cuts | 59,215 / 519 |
| Nonempty second windows / prospective slots | 80,433 / 2,033,554 |
| Zero first slices / zero prospective slots (supports) | 29 / 104 |
| Max windows / slots per support | 161 / 5,306 |
| Max pair cap / selected second exclusive cap | 241 / 444 |
| Max symbolic axis floor / actual arithmetic exponent | 52,092 / 2,376 |
| Max prospective coefficient / power bits | 3,082 / 33,891 |
| Max prospective ordinary last exponent | 3,081 |

The 33,891 value is a **bit length**, not an exponent. No prospective ordinary last exponent reaches 20,000. The large arithmetic blocks are not terminal work allocations; block 3 forecasts 322,254 slots and would need subdivision under a small selector budget.

The smallest nonempty future single-support scope is \((59,101,2477)\), original zero-based row **340** (block 5), with 49 first slices, 0 H-only cuts, 1 nonempty second window and 3 prospective slots. Its exact bit ceilings are 2,348 for the coefficient and 14,082 for a last trial power. This pilot was **not** tested here.

## Canonical review blocks and exact replay

The source asserts the full compact manifest, including residual class thresholds, ordered raw and nominal support agreement, every row and block digest, and all resource totals. Each regenerated block is at most 80 supports and 19,500 UTF-8 bytes.

| Block | Original half-open rows | Windows / slots | Max \(Z\) / power bits | Canonical bytes | SHA-256 |
|---:|:---|---:|---:|---:|:---|
| 1 | [0,80) | 2593 / 17671 | 570 / 5690 | 18490 | 461da5d6d7b183a3921bbdeeefe840509fa303274bf562fc0fec211d0720465d |
| 2 | [80,160) | 6582 / 95639 | 1395 / 15334 | 19076 | 7ff5eadca6649180eb29ec00127cbd4dbf9936e3bd79ff7d64fc9aa3c7aea2df |
| 3 | [160,240) | 10412 / 322254 | 2985 / 32824 | 19500 | bb4bbda54e06e335d4b80b1b322cc0829ba5822474701dd254dfbe7ad1d99535 |
| 4 | [240,320) | 4850 / 289374 | 3082 / 33891 | 19451 | da9c94bd5ed44d58fcff45790452eb2b3fd49baeb3c1b635acda9ddcde685b08 |
| 5 | [320,400) | 509 / 9187 | 2348 / 14082 | 18846 | 1927c2c5b6834f0c9a8db8a70c3a6d450b363f76a8d643449c86f509d709d9f9 |
| 6 | [400,480) | 3676 / 33640 | 758 / 7340 | 18701 | eeee7cb31342192d2dd0f106e1e8f81b084e7c675465ee58e78aaec98ba0bd21 |
| 7 | [480,560) | 9292 / 233509 | 2359 / 25938 | 19446 | 7209ca689150be4b5a8c5d53bcdb82ffa97d323e4c1f471cad3477003c7a322e |
| 8 | [560,640) | 3061 / 170787 | 2705 / 29744 | 19288 | 053a41919236de0a853ec03ff9a77d574838ffb4330c02e70ab6c210c1c98cb6 |
| 9 | [640,720) | 3655 / 36658 | 893 / 8850 | 18725 | 2bc4d4236edab2f4b58aa5bd14cb2a55a5f109cddcbf62d47d06dad205a6b19b |
| 10 | [720,800) | 5741 / 186438 | 2227 / 22260 | 19219 | 7a235fc8554b18e9e1da133a1eada3598088a74053c0d45cb5a5f36e23fa5aa7 |
| 11 | [800,880) | 4790 / 65349 | 1295 / 12650 | 18777 | 93c9043e885e6d3ca51bada424d970ad4bac3cfdfbb11005a9a2f67bc440845a |
| 12 | [880,960) | 4082 / 117608 | 2101 / 21000 | 18862 | 1b93d8862c8f724a6f3ba8abf0bf979c0f5ef47728a2c72d81963aafb3455ac0 |
| 13 | [960,1040) | 5130 / 121442 | 2045 / 20440 | 18907 | 8a0a2f46c10326f34a392b34c785346cc63cbec02e9c0020a2db0931ac97736e |
| 14 | [1040,1120) | 4820 / 98178 | 1882 / 14427 | 18803 | 273bb9c90ce4393464a68286ad34edf607895b00f1df45b2fc1fce122d909b9e |
| 15 | [1120,1200) | 5192 / 99853 | 1849 / 13761 | 18863 | 3f3268635e00965520c4b8f659ab18557afa6816705502faf2abaa21147ce3b3 |
| 16 | [1200,1280) | 5860 / 127600 | 1767 / 12960 | 18954 | 036e54919474f669c9e9206f5e88d19107e28bd0fe4b1fc376ebeea7754d2d68 |
| 17 | [1280,1284) | 188 / 8367 | 1684 / 11736 | 1190 | 0f78d05e1901772b68bf2605770906a8f5bb73fc7ca4368bc237161d06bfbbaa |

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p59_preflight.js 59
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p59_preflight.js 59 block 5

The first command emits the compact manifest. The second emits the named exact block after full arithmetic validation; block 5 was separately emitted and reproduced its exact SHA-256. Each command applies 45 seconds/64 MiB Node old heap, and the source independently guards 44 seconds internally, 150 MiB process peak RSS and strict actual materialization \(<20{,}000\). Final observed wall/RSS: 4.385 s / 79,300 KiB. None of these observations asserts terminal performance.

- Source SHA-256 with final newline: b1ae61f629a1b3d7be1c2641f6701d4e552e7e62311e4b0fe5e4aa5da0a2298c.
- Ordered support digest: 8beaf4ae6741c7db85dbd87dbe0fd187236156a151e1f50a082ba4686d2cd133.
- Ordered arithmetic row digest: 13e608952b81790b3d857e8429e769a5f533365d134d3f50942478872a3c696f.
- Compact canonical manifest (5,887 bytes, final LF, no RSS/timings): SHA-256 a4d699212370d3e131603cc1cb19ecc0016ccc5da8b3f6a8028cb99c6ef4f3ce.

No other scope was opened.
