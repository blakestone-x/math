# A245212 at \(v_2=36\): fixed high-prime arithmetic bounds and the analytic \(p=107\) pilot

**Scope.** The input consists of the 31 fixed negative-mixed triples with \(p\in\{97,101,103,107\}\) in the companion \(A=37\) support partition: 20, 7, 3 and 1 respectively. The exact pilot excludes only \((p,q,r)=(107,109,113)\) for all exponents \(b,c,d\ge1\). The other 30 triples receive arithmetic bounds only, with no terminal tests. This is not a classification at \(v_2=36\), nor does it cover any other first prime. The normalized target for \(n=2^{36}p^bq^cr^d\) is \(F=A=37\), with \(t=2^{37}\), \(G=36t+1\), \(J=t-1\) and \(F=(G/t)h_p h_q h_r+(J/t)s_p s_q s_r\), as in the companion partition. No constants for \(A=36\) enter.

## Exact supports, axes and first cutoff

Put \(B_0=37(p-1)\), \(D_0=(p-37)q-B_0\), \(N_0=B_0(q-1)\). For the four first primes the negative mixed integer tests retain no positive pair and no negative-near pair. The exact last cap is \(R_0=\lfloor(N_0-1)/D_0\rfloor<5000\). The four strict small-vertex tests (all ones and one infinite exponent with the other two equal to one) are verified at the least negative mixed \((p,q_0,r_0)\) and extend by coordinatewise monotonicity. The least \((q_0,r_0)\) for \(p=97,101,103,107\) are \((101,103),(103,107),(107,109),(109,113)\). The checker regenerates all 31 prime triples by sieve and repeats the exact raw/nominal floor and gap comparisons. In particular, the numerator of the all-infinite excess is
\[
 g=N-AtW=t(N_0-D_0r)+pqr>0,\quad N=Gpqr,\quad W=(p-1)(q-1)(r-1).
\]

For axis \(v\), a necessary condition for \(B=e+1\) is \(B>(N/((v-1)g))(1-v^{-B})\): fix \(e\) on that axis and use the strict lower vertex of the other two-face (affine interpolation of the all-one and one-infinite vertices). Every other vertex is bounded from above by its H-only both-infinite limit. The lower vertex is strict and has positive interpolation weight at finite exponents, so the limit has to exceed \(A\). Let \(m_v=\lfloor N/((v-1)g)\rfloor\). Every \(2\le B\le m_v-1\) fails and \(B\ge m_v+1\) passes. At \(B=m_v\ge2\) the exact condition is \(v^{m_v}[N-(v-1)g m_v]<N\). This bracket is positive odd here, hence when \(m_v\ge\operatorname{bitlength}N\) no power is needed. Write \(F_v\) for the derived minimum **unshifted** exponent.

For each support define
\[
 D_1=tW(r-1),\quad D_2=D_1(r-1),\quad D_3=tW^2,\qquad
 K_1=\left\lceil\frac{160D_1}{p-1}\right\rceil,\quad
 K_2=\left\lceil\frac{80D_2K_1}{p-1}\right\rceil .
\]
The checker finds the least positive \(a_0\le80\) with \(G a_0^2>J(r-1)\) and \(p^{a_0+1}>16D_3K_1K_2(a_0+1)^3\). The companion fixed-top theorem applies with these per-support constants, so some \(e_i<a_0\) is necessary. Specifically, after freezing the reciprocals and processing the shifted exponents \(n\le m\le l\), the first one-axis and two-axis H-only approximate gaps from \(A\) have magnitude at least \(1/(D_1 n)\) and \(1/(D_2 nm)\); the all-frozen H-plus-sigma gap has magnitude at least \(1/(D_3 nml)\), all by oddness of the H numerator versus even cleared competing terms. The H coefficient here is at most \((G/t)(97/96)^3<40\) and the sigma coefficient is at most \((97/96)^3<2\). Restoring the reciprocals changes any of these expressions by \(<8p^{-n}/n\). The first exact gap is positive by the axis test. The second is positive under the assumed \(e_i\ge a_0\), because the final slope in \(s_v\) is negative by \(G e_i e_j>J(r-1)\) and \(H_i/S_i>e_i\). The two exact gap comparisons imply \(m\le K_1n,\ l\le K_2n^2\). The third gap then beats the reciprocal error, contradiction. This uses only the freshly computed \(A=37\) data.

A harmonic alternative chooses positive integer exclusive caps \(E_i\) satisfying
\[
 \sum_i\frac1{(v_i-1)(E_i+1)}\le\frac{g}{N}.
\]
Indeed if all \(e_i\ge E_i\), the H part alone is at least \(A\) by the product lower bound \(1-\sum_i 1/((v_i-1)(E_i+1))\), and sigma is positive. Among this and the uniform cap choose the least summed width from the floors. For three axes the checker tries all positive integer shares totaling 12 and verifies the harmonic inequality by cross multiplication. It assigns each candidate to the first index \(i\) with \(F_i\le e_i<E_i\), raising the earlier axes' floors to their caps. These first windows are disjoint and cover every possible exponent tuple. A first slice with H-only value already at least \(A\) at the remaining floors is discarded by monotonicity.

## Remaining pair bounds, second windows, and resource caps

After an actual first exponent is known, write the residual function in variables \(u<v\) as \((H h_u h_v+S s_u s_v)/D_*\), where \(H=G H_{\rm fixed}\), \(S=J S_{\rm fixed}\), \(D_*=t U_{\rm fixed}\). Put \(W'=(u-1)(v-1)\), \(N'=Huv,\ D'=D_*W',\ g'=N'-A D'>0\). Define
\[
 M_1=D'(v-1),\quad M_2=D'W',\quad K=\lceil80M_1/(u-1)\rceil.
\]
Take \(b_0\ge1+\lfloor 2S(v-1)/H\rfloor\) and at least each integral ratio \(N'/(g'(w-1))\) for \(w=u,v\), and increase until \(u^{b_0+1}>16 M_2 K(b_0+1)\). This is bounded in source before each actual power. The pole condition excludes a zero one-axis approximate gap at a shifted exponent \(n\ge b_0+1\); its magnitude is at least \(1/(M_1 n)\). The exact H-only value with the other exponent infinite is above \(A\) at a solution, because the latter sigma slope is negative by \(H H_i/S_i>H b_0>S(v-1)\). The restored reciprocal error is at most \(8u^{-n}/n\), so the smaller gap is at least \(1/(2M_1n)\) and equality would give \(m\le K n\). The all-frozen pair gap, if nonzero, is at least \(1/(M_2 n m)\), again too large to restore equality. If it is zero, the exact value is strictly greater than the all-frozen value: the derivative in each reciprocal, after dividing by \(L_uL_v/(D_* B_i)\), is at least \(H(1-1/((v_j-1)B_j))/(v_i-1)-S/B_j>0\) by the lower bound on \(b_0\). Hence both exponents cannot be at least \(b_0\).

In a first slice the checker strengthens a particular second floor by its pair axis test only after verifying the needed negative slope in the other axis at the already-proved minimum. This is safe since \(H_i/S_i\) increases with exponent. For an even pair-axis numerator the boundary bracket can be zero; the checker then admits the boundary exponent rather than applying the positive-bracket shortcut. The pair cut is compared to the two-dimensional harmonic alternatives based on \(N',g'\), with denominator-16 weights and a single anchored axis when available. Assigning the first failing pair cap, and raising the other minimum when its prior cap has been met, produces disjoint second windows. Preflight computes the width of such windows without looping over any second or terminal exponent.

For a hypothetical known second exponent \(e\) and remaining base \(v\), put \(w=v-1\), \(Z=wS'-H'\), \(\Theta=A D'w-vH'\) with \(S',H',D'\) now incorporating both fixed local factors. The two coefficients cannot both be zero. If \(\Theta=0\), prime \(v>A\) divides a shifted exponent of a fixed base, so that shifted exponent is at least \(v\). The local formula \(H_i/S_i>B_i-1/(v_i-1)\) then yields \(H'/S'>v-1\), so \(Z\ne0\). A possible last shifted exponent \(B\ge2\) with nonzero same-sign coefficients is unique:
\[
 (v Y-1)Z=w B Y\Theta,\quad Y=v^{B-1},\qquad
 B=\left\lfloor\frac{vZ}{w\Theta}\right\rfloor .
\]
The rational expression minus \(B\) is \(B/(v^B-1)\in(0,1)\); also \(Y\mid Z\). These give one prospective ray per second slot and \(B-1<\operatorname{bitlength}|Z|\). The source bounds the latter bit length without creating the second factor, using \(S_u(e)<2u^e,\ H_u(e)\le(e+1)S_u(e)\) and the largest allowed \(e\), since \(|Z|\le\max(wS',H')\). The largest possible terminal ordinary exponent in this preflight is at most 1,201, strictly below 20,000; the largest bit bound on its power is 9,008. In bounds mode no \(\Theta,Z\), no divisibility, and neither form of terminal equality is evaluated.

## Frozen per-support arithmetic rows

Nominal columns are \(R_0\) and \(N_0-D_0r\). The last two columns give prospective nonempty second windows / slots and bit bounds for \(Z\) / last power. A zero predicted slot count is an arithmetic outcome, not a terminal invocation. The source emits each exact \(D_0,N_0,R_0,N_0-D_0r\), native gap, symbolic and actual axis floors, \(a_0\), selected caps and workload row in order.

| \(p,q,r\) | Nominal \(R_0\) / slack | Floors | Exclusive first caps | First slots / H-only cuts | Second windows / slots | \(Z\) / power bits |
|:---|:---|:---|:---|:---|:---|:---|
| 97, 101, 103 | 141 / 96876 | 3, 3, 3 | 11, 14, 8 | 24 / 0 | 41 / 264 | 267 / 1862 |
| 97, 101, 107 | 141 / 86844 | 4, 4, 4 | 13, 13, 12 | 26 / 1 | 44 / 318 | 287 / 2002 |
| 97, 101, 109 | 141 / 81828 | 4, 4, 4 | 14, 14, 13 | 29 / 1 | 43 / 363 | 301 / 2100 |
| 97, 101, 113 | 141 / 71796 | 5, 5, 4 | 17, 16, 14 | 33 / 0 | 54 / 473 | 331 / 2310 |
| 97, 101, 127 | 141 / 36684 | 12, 12, 9 | 38, 36, 29 | 70 / 1 | 108 / 1718 | 629 / 4396 |
| 97, 101, 131 | 141 / 26652 | 18, 17, 13 | 45, 45, 45 | 87 / 0 | 143 / 3089 | 849 / 6776 |
| 97, 101, 137 | 141 / 11604 | 43, 41, 30 | 45, 45, 45 | 21 / 0 | 0 / 0 | 0 / 0 |
| 97, 101, 139 | 141 / 6588 | 77, 74, 53 | 45, 45, 45 | 0 / 0 | 0 / 0 | 0 / 0 |
| 97, 103, 107 | 137 / 81108 | 4, 4, 4 | 14, 13, 13 | 28 / 0 | 48 / 371 | 301 / 2100 |
| 97, 103, 109 | 137 / 75852 | 5, 5, 4 | 16, 15, 14 | 31 / 1 | 50 / 422 | 309 / 2156 |
| 97, 103, 113 | 137 / 65340 | 6, 6, 5 | 19, 18, 16 | 36 / 1 | 59 / 561 | 351 / 2450 |
| 97, 103, 127 | 137 / 28548 | 16, 15, 12 | 45, 45, 45 | 92 / 3 | 140 / 2728 | 775 / 5418 |
| 97, 103, 131 | 137 / 18036 | 27, 25, 20 | 45, 45, 45 | 63 / 0 | 71 / 2460 | 1202 / 9008 |
| 97, 103, 137 | 137 / 2268 | 226, 213, 159 | 45, 45, 45 | 0 / 0 | 0 / 0 | 0 / 0 |
| 97, 107, 109 | 131 / 63900 | 6, 6, 5 | 19, 18, 17 | 37 / 1 | 59 / 588 | 365 / 2548 |
| 97, 107, 113 | 131 / 52428 | 8, 7, 7 | 25, 22, 21 | 46 / 1 | 73 / 859 | 435 / 3038 |
| 97, 107, 127 | 131 / 12276 | 40, 36, 30 | 45, 45, 45 | 29 / 0 | 0 / 0 | 0 / 0 |
| 97, 107, 131 | 131 / 804 | 634, 574, 468 | 45, 45, 45 | 0 / 0 | 0 / 0 | 0 / 0 |
| 97, 109, 113 | 128 / 45972 | 9, 8, 8 | 29, 25, 25 | 54 / 1 | 84 / 1098 | 471 / 3290 |
| 97, 109, 127 | 128 / 4140 | 121, 108, 92 | 45, 45, 45 | 0 / 0 | 0 / 0 | 0 / 0 |
| 101, 103, 107 | 130 / 67956 | 5, 5, 5 | 17, 17, 16 | 35 / 1 | 54 / 511 | 330 / 2303 |
| 101, 103, 109 | 130 / 62172 | 6, 6, 6 | 19, 19, 18 | 38 / 1 | 63 / 611 | 364 / 2541 |
| 101, 103, 113 | 130 / 50604 | 8, 8, 7 | 25, 24, 22 | 48 / 1 | 74 / 915 | 441 / 3080 |
| 101, 103, 127 | 130 / 10116 | 47, 46, 37 | 44, 44, 44 | 7 / 0 | 0 / 0 | 0 / 0 |
| 101, 107, 109 | 124 / 49068 | 8, 8, 8 | 25, 24, 24 | 49 / 1 | 78 / 963 | 435 / 3038 |
| 101, 107, 113 | 124 / 36476 | 12, 11, 10 | 36, 34, 32 | 69 / 2 | 108 / 1680 | 581 / 4060 |
| 101, 109, 113 | 121 / 29412 | 15, 14, 13 | 45, 42, 40 | 85 / 1 | 133 / 2487 | 694 / 4851 |
| 103, 107, 109 | 121 / 41652 | 10, 9, 9 | 30, 29, 28 | 59 / 1 | 95 / 1304 | 498 / 3479 |
| 103, 107, 113 | 121 / 28500 | 15, 14, 14 | 44, 44, 44 | 89 / 2 | 139 / 2642 | 713 / 4984 |
| 103, 109, 113 | 119 / 21132 | 21, 20, 19 | 44, 44, 44 | 72 / 0 | 101 / 3307 | 950 / 6643 |
| 107, 109, 113 | 114 / 4572 | 97, 96, 92 | 44, 44, 44 | 0 / 0 | 0 / 0 | 0 / 0 |

| First prime | Supports | Zero first slices (supports) | First slots | H-only cuts | Second windows | Prospective slots | Max pair cap before harmonic |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 97 | 20 | 4 | 706 | 11 | 1,017 | 15,312 | 116 |
| 101 | 7 | 0 | 331 | 7 | 510 | 7,167 | 111 |
| 103 | 3 | 0 | 220 | 3 | 335 | 7,253 | 109 |
| 107 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| Total | **31** | **5** | **1,257** | **21** | **1,862** | **29,732** | **116** |

The largest prospective slot count per support is 3,307, and the greatest number of windows per support is 143 (different supports). The largest actual exponent formed for arithmetic across the 31 bounds rows was 348, including multiplication by the base. No prospective terminal power was materialized.

## Exact analytic pilot and frozen replay

The single pilot has \((p,q,r)=(107,109,113)\), \((D_0,N_0,R_0,N_0-D_0r)=(3708,423576,114,4572)\), \(g=628370896591903\). Its complementary shifted floors are \(m=(97,96,92)\), exactly the minimum **unshifted** floors \(F\) here because each boundary fails. They all exceed the per-support \(a_0=44\). Thus every candidate is excluded by the axis and top lemmas and there is no first or second slice. The pilot independently regenerates just this support and asserts zero terminal rows, divisibility checks, original identity comparisons, scaled-ray comparisons and survivors. The two equality forms, had there been any admissible terminal candidate, would be \(H(n)+\sigma(n)=2U(n)\) and the scaled relation \((vY-1)Z=wBY\Theta\) above. Neither is reached. The frozen pilot fails closed if any first or second slice unexpectedly appears; it does not silently try another case. Largest actual pilot power exponent: 45.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_high.js bounds
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_high.js pilot

The process uses a 44-second internal guard, external 45-second timeout, 64 MiB old heap and a 150 MiB process peak RSS guard; all actual exponent operations are strictly below 20,000. Observed wall / peak RSS: bounds 0.169 s / 46,976 KiB; pilot 0.073 s / 35,072 KiB. These observations are advisory, not claimed deterministic.

- Source SHA-256, final newline included: a3484f709dde02f9a63d814b8dcfe41966e361099b669dfef877d791b91caca2.
- All 31 rows, ordered NDJSON SHA-256: 9facd53af9a007ac05cc9082e389dbbbdb9a830acc5337740baed8f92b176508.
- Single pilot row NDJSON SHA-256: c9997b396746d029f4579f330e50e975e4aa632d025e2976a54285bd94c1273f.

Both modes assert their entire ordered row digest and aggregate counters. The terminal scope is only the vacuous \(p=107\) pilot; all smaller first primes in this note are bounds-only.
