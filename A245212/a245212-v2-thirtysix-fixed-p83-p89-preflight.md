# A245212 at \(v_2=36\): arithmetic-only fixed supports with \(p=83,89\)

**Scope.** This is the exact arithmetic preflight for the 110 fixed negative-mixed supports with smallest prime 83 and the 53 with smallest prime 89 in Batch 319's \(A=37\) support partition. It establishes reproducible first-/second-window and terminal slot/bit ceilings. No terminal loops, divisibility or equality evaluations occur. This is not an exclusion of the full two bands. The other prime selectors, including the earlier \(p\ge97\) replays, are not run.

## Independent exact support regeneration

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The normalized value is
\[
 (G/t) h_p h_q h_r+(J/t)s_p s_q s_r,\qquad
 L_v=\frac v{v-1},\quad h_v=L_v-\frac{s_v}{v-1}.
\]
A sieve through 4,999 supplies the permitted primes. The companion [support partition](v2-thirtysix-supports.md) checked the conditional small-vertex criterion; this source does so independently at the least negative-mixed \((p,q_0,r_0)\), namely \((83,89,97)\) and \((89,97,101)\). The all-one-exponent vertex and each of the three one-infinite/two-one vertices are strictly below \(A\) at these minima and remain so by coordinatewise monotonicity. Thus any negative-mixed solution needs a strict all-infinite vertex \(>A\); the same condition is automatic in the positive mixed branch.

The independent raw generator does **not** derive its supports from the nominal floor. At \(p,q\), set \(H_0=Gp q\) and \(D_*=At(p-1)(q-1)\). Continue with the second prime only if \(H_0q>D_*(q-1)\), and use \(H_0>D_*\) for the raw positive mixed sign. This second-prime cutoff is an initial interval because \((G/t)L_pL_q^2\) decreases strictly. The last admitted \(q\) is 131 or 113, respectively. No raw mixed equality occurs. In the negative case \(D_*>H_0\), the exact raw support test is \(H_0r>D_*(r-1)\). It is decreasing in \(r\) after dividing by \(r-1\), so the raw generator retains ordered primes from \(q+1\) up to the first failure; its integer cap is \(\lfloor(D_*-1)/(D_*-H_0)\rfloor<5000\) on every visited negative pair. Any raw near or positive pair would be isolated as residual, not planned.

Separately regenerate the nominal list using
\[
 B_0=37(p-1),\quad \delta=p-37,\quad D_0=\delta q-B_0,\quad N_0=B_0(q-1),\qquad
 q\delta<2(B_0+1),\quad B_0(2q-1)\ge\delta q^2,\quad
 R_0=\lfloor(N_0-1)/D_0\rfloor.
\]
The support count and exact ordered triples from the two independent tests agree. The 110 and 53 support counts match Batch 319. **Residual prime pairs:** zero positive mixed and zero negative-near at each of \(p=83,89\); no such branch was evaluated beyond these support tests. This does not concern positive or near pairs at any other prime.

## Per-support guards and resource forecast

The axis, three-axis and pair bounds are those proved in the [earlier high fixed preflight](a245212-v2-thirtysix-fixed-high.md), recomputed with the exact \((p,q,r)\) and the present \(A,G,J,t\). In particular, with \(W=(p-1)(q-1)(r-1)\), \(N=Gpqr\), the native and nominal top gaps satisfy \(g=N-AtW=t(N_0-D_0r)+pqr>0\). The axis lower floor tests use \(m_v=\lfloor N/((v-1)g)\rfloor\) and the unique boundary bracket \(N-(v-1)g m_v\). A positive boundary bracket with \(m_v\ge\ell(N)\) is rejected symbolically without exponentiating. The computed maximal H and sigma coefficients satisfy \( (G/t)(83/82)^3<40\) and \((83/82)^3<2\), permitting exactly the same reciprocal-error proof. No constants for \(A=36\) enter.

Each candidate belongs to the first axis below its chosen exclusive cap and must meet earlier caps. The first windows use the exact reciprocal/top and harmonic cuts; slices that already have H-only value at least \(A\) at the two raised floors are cut. The pair caps use the fixed-first-axis reciprocal-gap and possible harmonic cuts. A strengthened pair axis floor is used only if the required slope is strictly negative at the corresponding already-proved minimum. Assign the first remaining axis below its pair cap and raise earlier-axis floors. Counting widths of the resulting disjoint second windows provides the entire forecast. No second-exponent loop is needed.

For any hypothetical second slot, the last coefficient is \(Z=(v-1)S'-H'\), after freezing the two preceding exponents. The standard last-base identity forces at most one final shifted exponent \(B\) and \(v^{B-1}\mid Z\); the formula and nonvanishing argument are in the linked preflight. Without forming \(Z\), the source bounds its bit size over each second window using \(S_u(e)<2u^e,\ H_u(e)\le(e+1)S_u(e)\), and \(|Z|\le\max((v-1)S',H')\). The largest possible last-exponent cap by this estimate is 1,364 for p83 and 1,280 for p89, both strictly below the 20,000 materialization guard. This is a prospective bound, not a trial or a claim that any terminal case survives.

| \(p\) | Supports | Zero first slots (supports) | Zero prospective slots (supports) | First slots | H-only cuts | Second windows | Prospective slots | Max per-support windows / slots | Max \(Z\) / power bits |
|---:|---:|---:|---:|---:|---:|---:|---:|:---|:---|
| 83 | 110 | 6 | 8 | 4,065 | 60 | 5,935 | 93,332 | 144 / 3,757 | 1,365 / 10,680 |
| 89 | 53 | 6 | 6 | 2,153 | 21 | 3,160 | 55,138 | 144 / 3,639 | 1,281 / 9,408 |
| **Union** | **163** | **12** | **14** | **6,218** | **81** | **9,095** | **148,470** | **144 / 3,757** | **1,365 / 10,680** |

The greatest pair top cut / selected second exclusive cap is 136/139 for p83, 125/128 for p89. The maximal symbolic axis floors 10,774 and 2,378 need not be materialized; the largest actual exponents, including local multiply-by-base operations, were 330 and 347. The source hard-guards actual power exponents strictly below 20,000, a 44-second internal wall check, and 150 MiB process RSS; independent CLI invocations use 45 seconds and 64 MiB Node old heap. It assembles and asserts the two exact support lists, each frozen first cut, per-row quotas, exact aggregate counters and complete row hashes. Unknown/other selectors are rejected.

**Potential future pilot, not executed or authorized by this preflight.** The smallest nonempty p83 workload is \((83,89,241)\), with 24 first slots, 4 windows, 22 prospective slots, \(|Z|\) cap 1,365 bits, and power cap 9,548 bits. The smallest nonempty p89 workload is \((89,101,157)\), with 25 first slots, 7 windows, 83 prospective slots, and the corresponding bit caps 1,238/8,659. Selection is by prospective slot count; a later narrow replay should retain the existing per-support quota and must not silently evaluate adjacent supports. No model of a separate terminal implementation was run.

## Exact replay

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p83_p89_preflight.js 83
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p83_p89_preflight.js 89

Final asserted execution observations were 0.317 s / 50,900 KiB and 0.203 s / 48,128 KiB. Timings and RSS are excluded from deterministic canonical receipts. Rows include exact support, raw/nominal derived data, roots of all window guards, and all caps. The support digest hashes ordered decimal p,q,r newline-terminated records, and the row digest hashes ordered newline-terminated JSON first/second arithmetic rows.

- Source SHA-256 with final newline: 7b07d675322c54f312c4d122d4daab8511acc9ea63944f24cd45ac7f938304f1.
- p83 support digest 684122e0d0ba42e18961a153c276cc22a204cf6b26201312fafbcb184510f6b4; row digest 2b9a94c5c03b687d5b29d51ed41afb61c8d1e8eb2d6bd6e3777501c68585b5ac; canonical one-line receipt SHA-256 fc514251e23d496f91066ab7dfcc7454a66ea7ab0617928b68a47da90653aa54.
- p89 support digest cd61ef9564b06e150fda9835219f5e72a733f2c7b4a267761aa29fb289249853; row digest 4cd9c4542468ee49654913680ba392a8688e0206a4ad95c307a34b9deed4df65; canonical one-line receipt SHA-256 82875b24a7300c450217356e00fd1f79aae2e7a98f4ca54e734262cfc97cd764.

The prospective qualification is essential: the checker iterates only first slices, counts second widths and computes bit ceilings. It includes no terminal divisibility/equality code and no result about the still-unchecked terminal cases.
