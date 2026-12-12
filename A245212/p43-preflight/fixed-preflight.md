# A245212 exact v2=36: p43 fixed and negative-near support envelopes

**Scope.** Candidate-free partition and certified exponent-window bounds for the integers with exactly three distinct odd primes and smallest prime 43. This note models the fixed and negative-near branches only. It does not test a terminal candidate, trial residual, or equality. The positive branch has its own arithmetic proof.

## Exact support partition and fresh bounds

Let A=37, t=2^37, G=36t+1, J=t−1. Write U(v^e)=(e+1)v^e, \(h_v=H(v^e)/U(v^e)\), \(s_v=\sigma(v^e)/U(v^e)\), \(L_v=v/(v-1)\). Then \(h_v=L_v-s_v/(v-1)\). The normalized target is \((G/t)\prod h_v+(J/t)\prod s_v=A\). The four strict all-one and one-infinite corner margins at the smallest negative ordered support \((43,263,269)\) are exactly 1055187565259703709, 6776839905583097, 623844755645911237, 626509971831639739 after clearing the corresponding positive denominators. The corner value is coordinatewise decreasing with prime, from the elementary \(h_v(1)=1+1/(2v),\,s_v(1)=(1+1/v)/2\), and \(L_v\) expressions. Hence the four strict bounds hold throughout this negative support region. If the all-infinite H-only limit were at most A, all remaining two-infinite corners would be at most A. The finite expression is separately affine in the three s_v, with positive interpolation weight at the all-one corner. It would be strictly below A, so the all-infinite limit must be strictly above A for any valid support.

The exact ordered second bound \(Gp q^2>At(p-1)(q-1)^2\) therefore ends at q509, first excluded q521; monotonicity in q prevents any resumption. In the positive-mixed pairs this bound is automatically satisfied. For p=43, set B=37(p−1)=1554, \(\delta=p-37=6\), \(D_0=\delta q-B,\ N_0=B(q-1)\). Along the candidate strip the strict raw mixed sign \(Gp q-At(p-1)(q-1)\) matches minus the sign of \(D_0\). The exact nominal \(q\delta<2(B+1), B(2q-1)\ge\delta q^2\) reproduces the raw second interval, using the checked \(p(B+1)<\delta t\). The raw negative bound is
\[
  R=\left\lfloor\frac{At(p-1)(q-1)-1}{At(p-1)(q-1)-Gp q}\right\rfloor.
\]
The checker independently tests strict nominal \(r D_0<N_0\), with \(tD_0-pq>0\), \((N_0+1)pq<t D_0\), then compares the raw primes and nominal prime lists **in order**. The raw upper values are 16,964, 6,941, and 5,827 for the three negative-near pairs q263, q269, q271. Every other negative q has R<5,000. A sieve through 16,964 is sufficient. An independent Python trial-prime calculation reproduced these exact original ordered support hashes and the q521 exclusion as well.

| Arithmetic branch | Exact prime supports | First slices / H-only | Windows / prospective slots |
|:---|---:|---:|---:|
| Fixed (R<5,000) | 3,684 | 229,145 / 1,815 | 310,718 / 10,907,703 |
| q263, R≤16,964 | 1,900 | 131,101 / 405 | 130,746 / 7,906,684 |
| q269, R≤6,941 | 833 | 56,024 / 309 | 67,102 / 3,205,449 |
| q271, R≤5,827 | 707 | 46,996 / 278 | 57,654 / 2,624,223 |

There are separately 41 positive-mixed pairs: 36 ordinary and 5 positive-near q233/239/241/251/257. There is no other support class here.

## Fixed model lemmas and two candidate-free safeguard improvements

The existing A=37 uniform fixed-top, axis, pair-top and harmonic cut proofs are reused only after fresh hypotheses. The source checks \((G/t)(43/42)^3<40\) and \((43/42)^3<2\). Replacing the exact local ratios by their frozen reciprocals costs less than \(3\cdot40/(42n)+3\cdot2/(4n)<8/n\) times \(43^{-n}\), with shifted minimum n; in a two-free-pair case use the same inequality with two terms and product at least \(2n\), and the least retained prime if larger. All constants in the top and pair inequalities use the **actual** prime tuple, so enlarging the last cap to 16,964 did not import the old 4,999 or 10,455 bound. Fresh per-tuple top cutoffs at most 80 are verified and the exact axis floor comparisons use oddness of the boundary numerator; a huge symbolic floor never forces that prime power. The branch-wide cap is 20,000 actual exponents, and a proposed harmonic alternative is simply not adopted if it would introduce a nonempty axis range with an out-of-cap prospective exponent; the already proved earlier cap remains valid.

1. **Symbolic high-floor ratio.** When a remaining minimum exponent e is at least 1,024, replace its exact h-ratio by the strict lower rational
\[
 h_v(e)>\frac{v((v-1)(e+1)-1)}{(v-1)^2(e+1)}.
\]
This follows from \(s_v=L_v(1-v^{-(e+1)})/(e+1)\), and uses no \(v^e\). An H-only monotone retirement at the lower rational is safe. If the ratio is needed to justify a lower pair-axis floor, use the strict \(H(v^e)/\sigma(v^e)>e\); checking \(H_{\rm prefix} e\ge S_{\rm prefix}(v_{\rm other}-1)\) suffices even on the non-strict boundary. This never pretends the rounded rational is the exact h-ratio. It reduces the maximum actual arithmetic exponent to 1,025 in all four outputs; the larger unshifted axis floors (max 4,567,312) are symbolic only. In q263 the comparison without the stronger symbolic threshold required an actual exponent 19,428 but gave the **same** scope/window counts. The 1,024 threshold improves portability while preserving a rigorous envelope.

2. **Whole owner-ray retirement.** Assign first and second ranges by the usual first-failing rules and raise lower-index owner floors. Before adding a prospective second window, get the certified last coefficient bit upper bound \(U_Z\) from its second endpoint. At a solution the known last base's prime power \(v^d\) must divide nonzero \(Z\); hence \(d<\ell(|Z|)\le U_Z\). If the exact original last owner's lower floor is already at least \(U_Z\), the **whole owner window** is impossible, with no \(Z\), last exponent, or candidate test being computed. This prunes 2,389 / 2,209 / 974 / 837 whole windows and 126,389 / 240,961 / 84,815 / 71,362 slots respectively. Only first slices are iterated; all second widths are computed arithmetically.

| Branch | Max symbolic axis floor | Max fixed-window coefficient / last-power bit caps | Zero prospective supports | Suggested later exact pilot (not run) |
|:---|---:|---:|---:|:---|
| Fixed | 923,562 | 6,203 / 74,424 | 190 | (43,283,2887), ordinal 1248, 1 slot |
| q263 | 4,567,312 | 9,443 / 122,746 | 288 | (43,263,14173), ordinal 1611, 1 slot |
| q269 | 47,230 | 7,234 / 94,029 | 66 | (43,269,6329), ordinal 766, 1 slot |
| q271 | 1,616,692 | 6,977 / 83,712 | 57 | (43,271,5351), ordinal 649, 50 slots |

The prospective last exponent is less than its coefficient bit upper bound, hence always <20,000. No individual terminal ray is decoded by this arithmetic.

## Frozen artifact replays

    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js fixed
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative263
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative269
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative271

Optional "block N" selects one exact bounded review block (at most 80 supports, after validating the entire arithmetic manifest). There are 47 / 24 / 11 / 9 such blocks. Source SHA 4df0368be33e24d36c16683fcd3045d0b3ec9091c9c18397cfbf53dd435bbe0b. The four ordered compact manifest SHAs are:
- fixed: accb420a91277289f4d5fa994b0c8d841fab67f3fa530edec397267224718158; all-row SHA 80ca1775091fa6c9f495f86ab875d4eca19ea19ac436271d3e56c41a18f2e9bf.
- negative263: 2bf696689a8e3af31029666a45cc3f27a07b4790a0f438b7c3e7903a2b97248b; all-row SHA 829cf1115339985b88724250aee1f35f5023c4c03b6cb2e99bd277d545385828.
- negative269: e77fa8c6644367b824689d50625711d38b0ab40619aa18184cf511ed982472af; all-row SHA 9c83dbc9932f445e0b3234efe726a18b735e594c05ec12d4c7689c489e9c567e.
- negative271: 68c919080e0f1394eb6cb2ef03fb809a385f9b45a6ab0bfa5c79be8782c849cd; all-row SHA 455e109d2a8c1156549d8c9b86cd3c3c7a5685f067dbfbf25ca2a7c7aada6e9b.

Internal time <44s, peak RSS ≤150MiB, strict actual powers <20,000. The optimized arithmetic executions took 26.447s/99,128 KiB, 24.213s/100,760 KiB, 6.951s/81,568 KiB, 6.596s/82,472 KiB before adding only the immutable checksum pins. No terminal search was performed.

