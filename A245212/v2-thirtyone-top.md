# Dyadic exponent thirty-one: the entire \(p=b=31\) row

**Theorem.** There is no \(2147483648\cdot31^{31}q^cr^d\) in [A245212](https://oeis.org/A245212) with distinct primes \(31<q<r\) and \(c,d\ge1\). This proves only the specified top row.

Write \(m=2^{31}31^{31}\), \(H=\sum_{e\mid m}e\tau(e), S=\sigma(m), W=2m\tau(m)\), \(\Delta=W-H\), \(\lambda=H/W,\nu=S/W\), and \(C=c+1,D=d+1,F=CD\). Exact arithmetic gives \(\lambda>0.98\), \(v_2(H,S,W)=(4,9,42)\), and \(W=2^{42}31^{31}\). The ordinary [top-prime product floor](top-prime-spacing.md) is \(F\ge931\). The exact valuation test by factorizing \(931\le F\le955\) raises it to \(F\ge955\); the checker asserts that the earlier 24 products fail. In particular, the unfiltered \(q\)-cap 1,727,148,947 drops to 70,428,861 by the necessary comparison \((HF+S)q^2>WF(q-1)^2\). For \(q\ge3686424\), the least integer with \(\lambda L_q^2\le(1+\lambda)/2\), that comparison gives \(F\le1860\).

## Whole-row envelopes

The mixed crossing \(W/\Delta\) is in \((921606,921607)\); its adjacent primes are 921601 below and 921611 above. Put \(Q=2^{19}\). For \(37\le q\le Q\) the positive mixed bound \(C<Hq/[(q-1)(W-\Delta q)]\) is maximized at an endpoint since its denominator after division by \(q\) is positive and concave. Its floor is at most 2. The mutual-prime-ray bound then gives \(D\le3+\lceil\log_{37}(6(H+S))\rceil\), contradicting even \(F\ge931\).

For the remaining positive band \(Q<q\le921601\) the positive and mutual ray bounds give \(C\le171327,D\le171340\). In the medium negative band \(921611\le q\le3686423\), let \(\gamma=\lambda L_q\), \(R=1+\lfloor2\gamma/(1-\gamma)\rfloor\). At \(r\le R\), the [uniform last-two-prime bound](uniform-last-two.md) yields \(R\le367625012103\), \(k=16\), \(C\le42,D\le28,F\le672\), excluding this branch. At \(r>R\), the [late upper bounds from the earlier top row](v2-twentythree-top.md) give \(D\le3720,F\le741952326,C\le370976163,r\ge2457616\). The exceptional \(r\mid W\) cannot arise. Together with the high product cap these yield the global \(C_+=370976163,D_+=171340\).

## Two-integer fringe and the medium cap

Apply the [uniform fringe criterion](uniform-two-integer-fringe.md) with \(Q=524288,u=15,F_-=955,C_+,D_+\) and \(v_2(H,S,W)=(4,9,42)\), as certified by the three integer comparisons after clearing the positive denominators. Every solution satisfies
\[
 \lceil q_*\rceil\le q\le\lceil q_*+2\rceil-1,\qquad
 q_*=\frac{\lambda c/C+\nu/(CD)}{1-\lambda-\nu/(CD)}.
\]
The [parity-guarded large-\(c\) bound](v2-nineteen-top-envelope.md) applies: if the frozen gap were zero, \(\nu_2(D)=\nu_2(S)+\nu_2(q-1)-\nu_2(H)\ge6\), so the retained-ray argument is available with \(d\ge3\). In the positive band this bound gives \(C\le197,D\le209\) and then excludes every \(q_*\le q_{\max}=921601\), because \(q_{\max}\Delta<H\), \(209H<(q_{\max}+1)S\). In the medium band it gives \(C\le174\); also \(D\le930\), since \(931H\Delta\ge SW\) implies \(q_*\le H/\Delta\) at \(D\ge931\), contradicting \(q_*>q-2>H/\Delta\).

## Exact replay and parity filter

Run [the checker](verify_v2_thirtyone_top.js) with `medium` and `high`. The medium exponent envelope is \(C\le174,D\le930\), and the high envelope is \(955\le CD\le1860\). Apply the affine pattern interval of the fringe, test primality using primes through 9,000, and then use the [known-\(q\) valuations](v2-twentyfour-parity.md) before recovery. The last-base ceiling is recovered exactly; none of the 91 odd ordered ceilings passes \(r\mid H(mq^c)+\sigma(mq^c)\).

| Selector | \(q\) band | Exponent patterns | Fringe integers | Prime tuples after sign | Parity rejections | Odd ordered last ceilings | Congruence survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
| Medium | 921611–3686423 | 155,164 | 310,327 | 22,630 | 22,270 | 90 | 0 |
| High | 3686424–70428861 | 1,515 | 3,030 | 206 | 203 | 1 | 0 |
