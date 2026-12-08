# A245212 at \(v_2=36\): arithmetic-only positive-near \((59,97)\) preflight

**Scope.** Any positive-exponent solution \(n=2^{36}59^b97^c r^d\) with prime \(r>97\) must lie in the exact disjoint exponent windows proved below. There is at most one possible last base in each retained slot. This is a finite **reduction**, not an exclusion: no \(r\) candidate is recovered, no candidate divisibility is tested, and no terminal equality is run. Only the ordered pair \((59,97)\) is addressed.

## Thin split and the exceptional prefix divisor

Fix \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). For odd prime \(v\), use \(h_v(e)=H(v^e)/U(v^e)\), \(s_v(e)=\sigma(v^e)/U(v^e)\), and \(L_v=v/(v-1)\). The native two-base mixed sign \((G/t)L_{59}L_{97}>37\) is strict. Its first doubled symmetric \(E\) with \((G/t)h_{59}(E)h_{97}(E)>37\) is 512. A fresh exact sharper H-only test gives
\[
 (G/t)h_{59}(511)h_{97}(423)>37.
\]
Since \(h_v\) increases with exponent and \(h_r>1\), one of those axis caps must fail. Thus split disjointly into \(b<511\), or \(b\ge511,\ c<423\). All exponents are positive. The sum 934 is optimal for this H-only criterion: pairs of positive integer caps whose sum is 933 all fail the strict test, and monotonicity then excludes any lower sum. This gives 510+422=932 fixed-prefix calls.

In either orientation let \(u,e\) be the fixed lower prime/exponent, \(v,f\) the other one, and \(H=G H(u^e),\ S=J\sigma(u^e),\ W=A t U(u^e),\ M=H+S,\ \gamma=H L_v\). Unlike some earlier near families, one cannot assert \(r\nmid W\) in all prefixes. The [exceptional nonvanishing lemma](v2-thirtysix-p59-q97-exception-lemma.md) covers it without enumerating \(r\): if \(r\mid W\), ordering \(r\ge101>A,u,v\) gives \(r\mid e+1\), so \(e\ge r-1\) and \(H/S> e\ge r-1\) by the strict local ratio. Both linear coefficients of the standard cleared two-tail expansion and its constant are then strictly positive; the doubly frozen integer coefficient \(I\) must be negative at a solution. The two mutual divisibility brackets are strictly negative as well. When \(r\nmid W\) the [usual uniform last-two theorem](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/uniform-last-two.md) applies. Thus these **two proof branches** justify the same exponent envelopes without making a separate last-prime search. The checker verifies the uniform implications' hypotheses \(A,u,v<101,\ G>J\) and exact \(H(u^e)>e\sigma(u^e)\); it does not factor \(e+1\) or test any \(r\mid W\) candidate.

Use \(C=f+1,D=d+1\). The [valuation-product floor](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-twentyfour-parity.md) gives \(D\ge\max(2,\lceil F_2/C\rceil)\) where \(F_2\) is the first product at or above \(\max(4,1+\lfloor S/(W-H)\rfloor)\) surviving that necessary parity test. This is a cap calculation independent of any last-prime candidate.

## Uniform finite exponent envelopes

The exact mixed gaps \(\gamma-W\) are nonzero in all 932 prefixes.

For negative gap every prefix verifies \(Sv\le2\gamma\). Since \(h_v=L_v(1-s_v/v)\), \(h_r<L_r\) and \(s_r<L_r/2\),
\[
 Hh_vh_r+Ss_vs_r<\gamma L_r+s_vL_r(S/2-\gamma/v)\le\gamma L_r.
\]
Thus \(r\le R=1+\lfloor\gamma/(W-\gamma)\rfloor\), and **no late negative branch** remains. Using the uniform theorem including the exceptional argument above, let
\[
 K=3+\ell(2M(v+R+1))+\ell(R),\qquad
 k=\min\{i\ge1:v^i>MR^2((K+1)(i+1)+2R+1)\}.
\]
Then \(\min(f,d)<k\). A common \(f\) cap is \(\lceil\log_v(2M(v+k+1)R^{k-1})\rceil\). For \(f<k\) use \(D\le k+\lceil\log_v(2M(R+k+1))\rceil\); for \(f\ge k\) use \(D\le k\). These follow from the theorem's mutual prime-ray inequalities. The largest numeric \(R\) is 294,757,782. It is a symbolic bound, not a prime sieve.

For positive gap, \(Hh_v<W\) gives \(F=\lfloor\gamma/[(v-1)(\gamma-W)]\rfloor-1\) as a conservative cap on \(f\). The first mutual divisibility and \(r>v\) give \(d\le f+1+\lceil\log_v(2M(f+1))\rceil\). With \(w=v-1,\ C_+=F+1,\ D_+=F+2+\lceil\log_v(2M(F+1))\rceil\), all positive prefixes satisfy the \(H>Sw\) hypothesis of the [signed positive-tail proof](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-eighteen-other.md), whose both-frozen nonvanishing is valid here by the exceptional extension. Put
\[
 E_+=D_+H+Sw,\quad N_+=(D_+-1) H v w C_+ + S v w,\quad
 R_+=2(N_++1)+1,\quad Z_*=8(Hv^2 C_++Swv R_+).
\]
The theorem gives the additional necessary
\[
 v^f\le\max(2E_+,8E_+R_+^2,8E_+Z_*).
\]
Briefly: when \(v^f>2E_+\), the positive frozen gap bounds \(r<R_+\). If \(r^d\ge Z_*\) and \(v^f\) exceeds both other errors, the both-frozen nonzero integer cannot be canceled by its two reciprocal errors. If \(r^d<Z_*\), use the single \(v\)-freeze; its signed correction is positive and too small to cancel an integer. This is the same proof as in the [A37 narrow positive preflight](../a245212-v2-thirtysix-p71-q73-preflight.md), with the nonvanishing justified for both prime-divisibility cases above.

The largest raw positive cap, **339,095**, is symbolic only. Finite logarithmic power comparisons shorten the positive \(f\) cap to at most 995 in the \(u=59\) orientation and 920 in the \(u=97\) orientation. The source never constructs a raw-cap power.

## Affine endpoints and new dyadic bit clipping (no last-base recovery)

For bounded \(f\), put \(P=H H(v^f),\ Q=S\sigma(v^f),\ W'=W U(v^f),\ \eta=W'-P\). Necessarily \(\eta>0\). Define \(g(D)=D\eta-Q\), \(N(D)=(D-1)P+Q\). Dividing the last local equation by \(r^d\) gives
\[
 g(D)=\sum_{j=1}^{d}\bigl(P(D-j)+Q\bigr)\,r^{-j}.
\]
The first coefficient is \(N(D)\), all are positive and nonincreasing, hence \(N/r\le g<N/(r-1)\) and \(r=\lceil N/g\rceil\). **The source does not evaluate that ceiling.** Its column is intersected by signed integer rounding with \(g>0,\ N>100g\) and additionally \(N\le Rg\) for a negative prefix. These are affine inequalities in \(D\).

The usual necessary last-power divisibility also has nonzero divisor numerator \(Z=(r-1)Q-P\) at every possible solution, **including after both fixed factors**. If \(Z=0\), the last local equation gives \(W'=rQ\), so \(r\mid W'=At(e+1)(f+1)u^e v^f\). The prime \(r>A,u,v\) then divides \(e+1\) or \(f+1\). That local ratio satisfies \(H(x^j)/\sigma(x^j)>j\ge r-1\), while the other local ratio and \(G/J\) exceed 1. Hence \(P/Q>r-1\), contradicting \(Z=0\).

For an inclusive clipped interval \([D_l,D_h]\), the ratio \(N(D)/g(D)\) is monotone: its derivative has constant numerator \(P\eta-(P+\eta)Q\) and positive denominator \(g(D)^2\). At each endpoint take \(k=\ell(N)-\ell(g)\); comparison of \(N\) with \(2^k g\) gives \(k-1\) or \(k\) as the exact floor of the logarithm base two of this ratio, **without** forming the ratio or a last base. With endpoint floors \(k_l,k_h\), set \(L=\max(6,\min(k_l,k_h))\), \(U=\max(k_l,k_h)+2\), intersecting \(U\) with \(\ell(R)\) when \(R\) is known. Every possible \(r\) satisfies \(2^L\le r<2^U\) because of the ceiling formula and \(r\ge101\). Since \(Z\ne0\),
\[
 2^{dL}\le r^d\le|Z|<2^{\,\max(\ell(P),\,U+\ell(Q))}
\]
is necessary. Thus replace \(D_h\) by the smaller of its old value and \(1+\lfloor(\max(\ell(P),U+\ell(Q))-1)/L\rfloor\). Recompute the endpoint bounds if it shrinks. This monotone integer procedure either empties the column or terminates with an unchanged upper endpoint, without testing a candidate divisibility or equation. All nonempty columns converged in at most three passes. The final prospective \(r^d\) length is bounded by \(U(D_h-1)\).

## Exact arithmetic receipt and scale

| Frozen prime | Sign | Prefixes / nonempty | Columns | Broad slots / retained slots | Max \(f/d\) | Last base / power bit ceilings |
|---:|:---|:---|---:|:---|:---|:---|
| 59 | negative | 295 / 295 | 142,326 | 35,361,541 / 26,451,469 | 1479 / 297 | 19 / 5,377 |
| 59 | positive | 215 / 215 | 148,986 | 108,627,830 / 49,124,378 | 995 / 517 | 41 / 11,517 |
| 97 | negative | 177 / 62 | 11,389 | 2,221,073 / 2,221,073 | 1017 / 218 | 17 / 3,706 |
| 97 | positive | 245 / 245 | 44,635 | 42,439,284 / 15,676,760 | 920 / 425 | 39 / 9,603 |
| **Total** | | **932 / 817** | **347,336** | **188,649,728 / 93,473,680** | **1,479 / 517** | **41 / 11,517** |

The intermediate affine-only cover (before the dyadic endpoint improvement) had 188,643,077 slots. The remaining 93,473,680 are still a substantial prospective workload, **not an executed terminal search**. The largest per-prefix envelope is 403,032 slots; any later terminal policy with a small process budget will have to split columns within large prefixes, not simply use the 48-prefix review blocks. The smallest nonempty possible future scope is \(u=59,e=1\), 6 columns/10 slots, with coefficient-free last-base/power bit caps 7/140. It is not tested here. There were no mixed poles or late branches; the greatest actual materialized exponent anywhere in preflight, including the verification of cap optimality, was 1,480.

## Frozen proof artifacts and replay

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p59_q97_preflight.js
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p59_q97_preflight.js block 1
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p59_q97_preflight.js rows

Default emits the compact manifest; the optional block/rows modes emit previously hashed arithmetic prefix rows after exact validation. The 20 disjoint arithmetic review blocks have at most 48 prefix rows and 11,109 bytes each. The source pins the complete summary, exact ordered columns, exact prefix rows and every review record hash. It contains no terminal code. In addition to the command guards, actual materialized exponents are strictly below 20,000, internal wall limit 44 seconds, RSS 150 MiB. The final pinned arithmetic-only invocation took 13.989 s wall and 82,912 KiB peak RSS.

- Source SHA-256: 41c873f96bf7a5464a08ae51125d1331075ba71bb1b7d557a9c6b648df4fb272.
- Ordered exact affine/bit column digest, comma/newline records \(u,e,v,f,D_l,D_h,U,U(D_h-1)\): 3f130c4c6ef676b4e4d4bbd62e24704736d7c194df7e7c93cd88ca68c2ad672b.
- Ordered exact prefix arithmetic row digest: ac2f17b6aa7f6ec6f781bf3ba652e19d2203a594e9df8208f2952c83197e68a1.
- Canonical compact manifest: 5,729 bytes, no timing or RSS, final LF, SHA-256 1a0c1a3e3066e86ce0331a073bdd0643a891528ac1b8c9fe86dbd45c570c1b0a.
