# From depth two: one possible higher integer exponent per prime and depth

Fix \(2\le a<p\), odd prime \(p\), and **one** depth \(q\ge2\). Across **all branches**, there is at most one integer \(m\ge2\) at which the full-row transfer can vanish. In particular this includes the previously uncovered depth two, without a multiplier or prime cutoff. It does not assert there is a root.

The earlier [third-depth theorem](resonance-third-depth.md) gives at most one pair \((q,m)\) for the union of all \(q\ge3\); consequently there are at most **two** pairs for all \(q\ge2\) combined (one at depth two and one at a later depth). By [depth non-repetition](depth-nonrepetition.md), two such pairs, if they exist, must have different exponents. No uniqueness assertion is made for all depths including depth one.

Set \(U=p^{q-1}, P=pU,\ A=aU,\ n=A-1,\ W=A/m\). By [805](uniform-integer-depth-two-805.md), [807](odd-signs-parity.md) and [809](tilted-entropy-ceiling.md), a higher root requires odd multiplier, signed local parity and the **same real sign vector** determined by \(a,p\) on every candidate branch. Let \(j\) be its last equal adjacent pair, \(k=a-2j,\ t=k/a,\ R=e^{-D(t)},\ D(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2\). Without such a pair there is no candidate. Put \(G_z=\cos(\pi/(2z))\) and
\[
               F(z)=Az\log(R/G_z)-\tfrac12\log(A/z).
\]
An actual \(m\) has \(G_m<R,\ mt<\pi/2\) and by [811](resonance-third-depth.md)
\[
                         -\log25<F(m)<\log5000.                      \tag{1}
\]
For \(a\le301\) [814](second-depth-301.md) already excludes every higher integer. For all remaining \(a\), a candidate \(m\ge16\) must in fact satisfy the **narrow absolute window**
\[
                             0.9<F(m)<1.4.                           \tag{2}
\]

## The statistic decreases by more than one unit per step

For \(2\le z<\pi a/(2k)\), let \(x=\pi/(2z)\). Differentiation gives \(F'(z)=A(\log R-\log\cos x-x\tan x)+1/(2z)\). The entropy series gives \(\log R\le-t^2/2\), and convexity of tangent gives \(-\log\cos x=\int_0^x\tan u\,du\le x\tan x/2\). As \(\tan x\ge x\),
\[
 F'(z)\le -Uk^2/(2a)-\pi^2 A/(8z^2)+1/(2z)<-k^2 .
\]
Indeed the last two terms increase in \(z\) up to the displayed endpoint, since \(z<\pi^2A/2\). At the endpoint the right side is \(-Uk^2/a+k/(\pi a)<-k^2\) as odd \(a,p\) give \(U\ge p\ge a+2\). Thus (2) can contain at most one integer input. If \(a>301\), \(A>90000\) and on the smaller range \(2\le z\le16\) the same derivative bound is \(<-12\). Should a candidate \(m\le15\) exist, it alone could satisfy even the coarse window (1) among integers \(m\ge2\), since \(\log(125000)<12\) and a unit step starting at or below 15 loses more than 12 (when an admissible next integer exists). This also separates the two ranges at 15/16. It remains to justify (2).

## All estimates for (2)

Assume \(a>301,\ m\ge16\) is a root. Then \(p\ge307,\ W>p/2>150\), and \(n>90000,\ n/m>149\). Write \(G=G_m\), and let \(x_U\) be the peak normalized binomial probability, \(c\) the outer tip at \(jU-1\). Use \(J_T\) for the absolute ordinary globally alternating normalized \(m\)-th moment.

**Rate and tip.** By (1) and \(G<R\),
\[
 0<m^2\log(R/G)<(\log5000+\tfrac12\log W)/W<0.08.
\]
The upper majorant decreases from 150; \(\log5000<9,\log150<6\). As \(m^2(-\log G)\ge\pi^2/8>1.23\), \(m^2D(t)>1.15\). We also have \(t<\pi/(2m)<0.1\), and \(D(t)\le(1/2+t^2/[12(1-t^2)])t^2<0.501t^2\). Hence \(1.5<mt<\pi/2\), and \(1.5<m\operatorname{atanh}t<1.6\) by \(\operatorname{atanh}t/t\le1/(1-t^2)\).

Set \(K=tA\), an odd integer, and \(f(u)=\operatorname{atanh}(u/A)\). The exact ratio gives \(-\log(c/x_U)=2\sum_{s=1,3,\ldots,K} f(s)\). Apply the composite midpoint rule on \([0,K+1]\) with spacing 2: the absolute error is \(\le (K+1)\sup|f''|/6\le1/(6A)\), since \((K+1)/A<0.11,\ |f''|\le1/A^2\). On the final unit interval the integral differs from \(f(K)\) by at most \(1/A\) since \(|f'|\le2/A\). The integral through \(K\) equals \(-A\log R\). Therefore, with \(E=\log(x_U^m R^{mA}/c^m)\),
\[
 |E-m\operatorname{atanh}t|\le 7/(6W)<0.01,\qquad 1.49<E<1.61.     \tag{3}
\]

**The signed correction.** Within the last left block at width \(U\) the reverse adjacent ratio is at most \(j/(a-j)\), so its odd alternating sum is at least \((1-e^{-2m\operatorname{atanh}t})c^m>(1-e^{-3})c^m>0.95c^m\), and at most \(c^m\). Its child correction is \(<0.001c^m\), since [the consecutive-width tip bound](uniform-integer-depth-two-805.md) gives \((c_{P,j}/c)^m\le e^{-m(P-U)/(2a)}\). All preceding outer differences together have modulus \(\le c^m/(e^{2m}-1)<0.001c^m\) before the reflection/phase factor 4. At a root the ordinary parent-minus-child gap equals the signed sum of these corrected outer blocks, and its last nonzero coefficient has magnitude **4** (real signs, paired reflection). Finally \(J_P/J_U\le G^{ma(P-U)}<0.001\) by [the pointwise Fourier ratio](depth-nonrepetition.md). The possible centered sign between the ordinary moments is irrelevant. Combining the bounds gives
\[
                            3.7c^m<J_U<4.1c^m.                       \tag{4}
\]

**The Gaussian factor.** We bound the parent quantity directly:
\[
           2.4<\frac{J_U}{x_U^m G^{mA}\sqrt W}<2.9 .                \tag{5}
\]
In the two-lift lower proof of [the explicit saddle](no-common-bisection.md), with \(m\ge16,\ n>90000,\ n/m>149\), the expected Taylor penalty is at most \((7\pi/(3\sqrt n)+2m/n)/5<0.008\) and the cube tail at most \((8/5)\sqrt n\,e^{-n/32}<0.001\). Each of the two lifts retains more than 0.99 of its Gaussian weight. As \(x_U\le\sqrt{2/(\pi n)}\), the lower bound in (5) follows from \(1.98\,G^{-1}\sqrt{\pi n/(2A)}>2.4\).

For the upper bound [811's tangent Gaussian calculation](resonance-third-depth.md) sums the principal \(+\pi,-\pi\) lifts and the other odd lifts. Relative to the peak of one main lift the total is bounded by \(2\sum_{s\ge0}\exp[-s(s+1)\pi^2n/(2m)]<2.01\). Wallis gives \((\sqrt{2/(\pi n)}/x_U)^m\le e^{m/(2n)}<1.004\). For \(u=\pi/(2m)<0.1\), \(-\log\cos u\le u^2/(2-u^2)\); thus \(G^{-m}<1.09\) (in particular \(m(-\log G)<0.079\) using \(\pi<22/7\)). Finally \(\sqrt{\pi n/(2A)}<1.26\). Multiplying \(2.01\cdot1.004\cdot1.09\cdot1.26<2.9\) proves the upper side.

Combining (3)–(5) gives
\[
        2.4e^{1.49}/4.1 < e^{F(m)} < 2.9e^{1.61}/3.7 .
\]
The lower endpoint exceeds \(e^{0.9}\), since \(e^{0.59}>41/24\); the upper is less than \(e^{1.4}\), since \(e^{0.21}<100/79<37/29\). This proves (2). It gives a direct test without asserting that any integer actually hits the interval or that a surviving test is a root.

[Exact arithmetic checks of the strict numerical comparisons and the backward-block bound](verify-depth-two-one-exponent.cjs) / [output](depth-two-one-exponent.out).