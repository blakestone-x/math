# Depth non-repetition for higher integer Franel roots

For the full-row transfer at eligible \(2\le a<p\), fix a prime \(p\), branch \(e\bmod p-1\), and an integer \(m\ge2\). **There is at most one depth \(q\ge1\) at which the branch can vanish at \(m\).** Among depths \(q\ge2\) the same exponent cannot repeat even across **different** branches. This does not forbid several exponents or branches at the one depth, or assert any higher root exists. The exclusion of \(0,1\) from this statement is essential.

The additional depth-one assertion used here is a quantitative spectral barrier. For an odd multiplier and signed local parity at any genuine depth-one higher root, normalize the central phase to 1, and let \(j\) be the last left mismatch from the centered global alternating reference (the case with no mismatch is impossible). With
\[
 R=\frac{a}{2j^{j/a}(a-j)^{(a-j)/a}},\qquad
 G=\cos(\pi/(2m)),\qquad \lambda=m\log(R/G),
\]
necessarily \(\lambda a>2/5\), also for complex cyclotomic phases. For a deeper root in the same branch the opposite inequality holds whenever \(a\ge36\).

## Depth one can never coincide with a later depth

Use the normalized ordinary alternating magnitude \(J_T\), normalized peak \(x_T\), and tip \(c_{T,i}\) of [the bisection proof](no-common-bisection.md). A useful elementary strengthening of monotonicity, valid at any two odd widths \(V\le X\) of an odd multiplier, is
\[
                J_X\le G^{ma(X-V)}J_V .
\]
In the \(m\)-fold convolution at \(\pi\), the integrands have common nonnegative base \(\prod_i\cos(\theta_i/2)\) on principal angles with sum an odd multiple of \(\pi\). Its pointwise maximum is \(\le G^m\) by concavity of log cosine on each lift; the exponent increases by \(a(X-V)\). This proves the displayed ratio without a lower saddle constant.

All multipliers through 35 are already completely classified by [the depth-one proofs](depth-one-13-35.md) and their [prefix](depth-one-2-12.md). At any depth-one candidate with \(a>35\), [808](linear-integer-ceiling.md) supplies \(m<a/2\). In signed parity \(s=e-m\bmod2=1\), assume \(a\) odd. If all phases match the centered alternating reference, the ordinary \(J_1,J_p\) have strictly different moduli by the ratio above, so equality is impossible. Otherwise the central phases cancel upon comparing the transfer against that reference. Each remaining left-block difference is \(c_{1,i}^m-A_i(p)\in[0,c_{1,i}^m]\): the increasing child block's odd alternating sum \(A_i(p)\) is in \([0,c_{p,i}^m]\), and \(c_{p,i}\le c_{1,i}\) by the [consecutive-width tip inequality](uniform-integer-depth-two-805.md). The paired coefficients have modulus \(\le4\), so at a root
\[
       (1-G^{ma(p-1)})J_1\le4\sum_{i=1}^j c_{1,i}^m.
\]
This uses the reverse triangle inequality also when the centered signs of the two ordinary moments differ. Since \(-\log G\ge \pi^2/(8m^2)\) and \(a/m>2\), \(G^{ma(p-1)}<e^{-2(p-1)}<1/100\).

We can therefore reuse the [parent-only barrier proof](parent-only-barrier.md) with the factor \(99/100\) on the left. In the finite range through 199 the [checker](verify-depth-nonrepetition.cjs) verifies the **stronger** integer inequality \(99J_{\rm raw}>400\sum_{i<j_0}h_i^m\) with \(i=0,\ldots,j_0-1,\ h_i=\binom{a-1}{i}\) and \(j_0\) the maximal conservative candidate for \(\lambda a\le2/5\). In the unbounded range \(a\ge201\), a putative \(\lambda a\le2/5\) forces \(mt>5/4\) for \(t=(a-2j)/a\); the explicit saddle from that proof gives
\[
 \frac{99J_1}{100c_{1,j}^m}>
 \begin{cases}
 (99/100)(6/5)(17/10)(9/4)>4.5,& m\ge8,\\
 (99/100)(1/2)\cdot6\cdot(9/4)>4.5,&m\le7 .
 \end{cases}
\]
Yet the correction sum divided by \(c_{1,j}^m\) is at most \(4/(1-e^{-2mt})<4.5\). This proves \(\lambda a>2/5\).

At any depth \(q\ge2\), a higher root must have odd multiplier and signed parity by [805](uniform-integer-depth-two-805.md). Its real signs have a last equal adjacent pair, exactly the last mismatch \(j\) from the centered reference, as in [807](odd-signs-parity.md). With \(U=p^{q-1}\), the upper two-sided bound in [811](resonance-third-depth.md) forces \(\lambda a<(9+\log U)/U<2/5\) because \(U\ge p\ge37\). At the same fixed \(a,p,e,m\) the phases and resulting \(j\) are identical at depth one and the deeper width, so both cannot be roots. In unsigned parity or even multipliers there is no deeper higher root in the first place.

## A fixed higher exponent cannot recur at any two deeper widths

For \(a\le301\) this follows from [the depth-two classification](second-depth-301.md). Otherwise odd \(a>301,\ p\ge307,\ m<2a\). Suppose there is a root at \(U=p^{q-1}\) with \(q\ge2\), and write \(W=aU/m\). Compare the global alternating transfer with the weighted transfer as before. The absolute outer differences are bounded by \(c_{U,i}^m\) individually since alternating child and parent blocks are between 0 and their tip powers, with \(c_{P,i}\le c_{U,i}\). Earlier tips decrease by a factor \(<e^{-2}\), hence
\[
             (99/100)J_U < 5c_{U,j}^m .
\]
Indeed \(J_P/J_U\le G^{ma(P-U)}<1/100\) by the same Fourier ratio (\(m<2a,\ P-U\ge306U\)). On the other hand, the two-lift bound (3) of [the bisection proof](no-common-bisection.md), with even row index \(n=aU-1\ge200,\ m\le n/2\), gives
\[
       \exp(\lambda aU)>
          (99/100)(2\alpha/5)\sqrt W,\quad
       \alpha=3/5\ (m\ge8),\quad\alpha=1/4\ (m\le7).
\]
Here \(G^{-1}\ge1,\sqrt{\pi n/(2m)}>\sqrt W\), and \(c_{U,j}/x_U\le R^{aU}\).

At any later hypothetical root width \(U'=rU\) with \(r\) a positive power of \(p\), [807](odd-signs-parity.md) gives the same real phase vector and same \(j\), **regardless of the branch**: real signs at a root are the 2-primary components \(h_i^{\operatorname{oddpart}(p-1)}\bmod p\). Thus \(G,R,\lambda\) agree, and [811](resonance-third-depth.md) gives \(\exp(\lambda aU')<5000\sqrt{rW}\). These inequalities cannot coexist. For \(m\ge8\) the lower base is \(>(23/100)\sqrt W\) and \(W>p/2\); at \(W=p/2\) this already exceeds 2. For \(m\le7\) the lower base is \(>(9/100)\sqrt W\), and \(W>40p\), again giving a base greater than 2 at that floor. In each case the ratio of the \(r\)-th power of the lower base to \(5000\sqrt{rW}\) is increasing in \(W\), and at its floor increases for integers \(r\ge p\). Already \(2^p>5000\sqrt{40}\,p\) at every \(p\ge307\). This contradiction proves the desired depth non-repetition.

Unlike the [one-pair theorem from depth three](resonance-third-depth.md), the present statement does not identify a unique possible exponent for the union of **all** depths. It says a fixed branch/exponent cannot recur, with branch independence for the deeper-depth part.

[Exact endpoint and parent-margin replay](depth-nonrepetition.out).