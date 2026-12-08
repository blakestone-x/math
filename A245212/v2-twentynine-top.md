# Dyadic exponent twenty-nine: the whole \(p=b=29\) top row

**Theorem.** There is no \(536870912\cdot29^{29}q^cr^d\) in [A245212](https://oeis.org/A245212) for distinct odd primes \(29<q<r\) and \(c,d\ge1\). This is a complete exclusion only of the specified top row.

Put \(m=2^{29}29^{29}\), \(H=H(m)=\sum_{d\mid m}d\tau(d)\), \(S=\sigma(m)\), \(W=2U(m)=2m\tau(m)\), \(\Delta=W-H\), \(\lambda=H/W,\nu=S/W\), \(C=c+1,D=d+1,F=CD\). The [top-prefix spacing lemma](top-prime-spacing.md) explains \(F\ge813\). The exact data are \(\lambda>0.98\), \(v_2(H,S,W)=(0,1,32)\), and \(W=2^{32}\cdot225\cdot29^{29}\). The [strict ordered product bound](v2-eleven-high.md) gives \(q\le1,168,837,731\); this deliberately uses only \(F\ge813\), not the stronger \(F\ge814\) from the parity screen. For \(q\ge2,822,462\), the least integer such that \(\lambda L_q^2\le(1+\lambda)/2\), that same bound gives \(F\le1624\). These bounds use relations
\[
 (HF+S)q^2>WF(q-1)^2,\qquad
 F<\frac{S q^2}{W(q-1)^2-Hq^2}\quad\text{when the latter denominator is positive}.
\]
No prime scan to the upper cap is needed.

## Uniform whole-row exponent envelopes

The mixed crossing \(W/\Delta\) lies strictly between 705,615 and 705,616, with adjacent primes 705,613 and 705,631. Write \(Q=2^{19}\). In the positive-gap range \(31\le q\le Q\), the positive-gap bound \(C<Hq/[(q-1)(W-\Delta q)]\) has its largest value at an endpoint (its denominator after dividing by \(q\) is concave). Its integer floor is at most 3, and even a mutual-ray estimate with minimum base 31 then forces \(CD<813\). Explicitly \(D\le4+\lceil\log_{31}(8(H+S))\rceil=42\) is more than enough. Thus a solution must have \(q>Q\).

For the remaining positive band \(Q<q\le705613\), the positive bound and mutual-prime-ray bound give \(C\le236049,D\le236061\). For the medium negative band \(705631\le q\le2822461\), let \(\gamma=\lambda L_q\) and \(R=1+\lfloor2\gamma/(1-\gamma)\rfloor\). At \(r\le R\), the [uniform last-two-prime bounds](uniform-last-two.md) give \(R\le66339697907\), logarithmic cutoff \(k=15\), \(C\le38,D\le27,CD\le570\), excluding this branch. At \(r>R\), the [late bounds used for the prior top row](v2-twentythree-top.md) give \(D\le3248,CD\le152686822,C\le76343411,r\ge1881642\). The exceptional \(r\mid W\) is impossible. Combining these estimates with the high product cap yields the whole-row envelopes \(C_+=76343411,\ D_+=236061\).

## Two-integer fringe and tighter medium cut

Apply the [uniform two-integer criterion](uniform-two-integer-fringe.md) at \(Q=524288,u=14,C_+,D_+,F_-=813\). Each of its three estimates is verified by clearing the positive powers of \(Q\) in the checker. Its valuation, divisor and retained-sign hypotheses also hold. With
\[
 q_*=\frac{\lambda c/C+\nu/(CD)}{1-\lambda-\nu/(CD)}
\]
this restricts \(q\) to at most two consecutive integers for every admissible ordered \((C,D)\).

The [parity-guarded large-\(c\) cutoff](v2-nineteen-top-envelope.md) remains valid with the present valuations. The frozen gap \(\Delta D-S(q-1)=0\) would give \(v_2(D)=1+v_2(q-1)\ge2\). Thus \(d\ge3\) and the same prime-ray obstruction for large \(q^c\) applies. The exact positive power cutoff gives \(C\le173,D\le184\) (using the mutual ray for the latter). But on the positive band \(q_{\max}=705613\) satisfies \(q_{\max}\Delta<H\) and \(184H<(q_{\max}+1)S\), so the affine test \(q_*\le q_{\max}\) is impossible. For the medium late band the same cutoff gives \(C\le166\). The affine identity
\[
 q_*-H/\Delta=\frac{SW-H\Delta D}{\Delta(\Delta CD-S)}
\]
gives \(D\le812\) there: \(813 H\Delta\ge SW\), and the fringe requires \(q_*>q-2\ge705629>H/\Delta\).

## Exact verification

Run [the checker](verify_v2_twentynine_top.js) under Node.js 18+ with `medium` and `high`. The medium exponent envelope is \(C\le166,D\le812\); the high envelope is \(813\le CD\le1624\). In each band, intersect the exact affine pattern intervals of the uniform criterion before computing the fringe. Use trial primes through 35,000, then the exact last-base ceiling. For every odd ordered last-base ceiling \(r\) the necessary divisibility \(r\mid H(mq^c)+\sigma(mq^c)\) fails, so no terminal equality is even reached.

| Selector | \(q\) band | Ordered patterns | Fringe integers | Prime tuples after sign | Ordered odd last ceilings | Congruence survivors |
|---|---:|---:|---:|---:|---:|---:|
| Medium | 705631–2822461 | 128,888 | 257,764 | 19,140 | 4,991 | 0 |
| High | 2822462–1168837731 | 1,409 | 2,818 | 161 | 58 | 0 |
