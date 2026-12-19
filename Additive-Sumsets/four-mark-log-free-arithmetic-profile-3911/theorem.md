# Log-free geometric error in the four-mark arithmetic tail

December 19, 2026 UTC. Independently internally audited.

Let \(G_b\) count the minimal homogeneous binomial equations of a uniformly sampled primitive ordered four-mark projective monomial curve of integer degree \(b\), as in [3893](../four-mark-quantitative-averaged-local-law-3893/theorem.md) and [3903](../four-mark-sharp-power-window-threshold-3903/theorem.md). For \(T\to\infty\), \(T/b\to0\),
\[
T\Pr(G_b>T)=\frac{12}{\pi^2}
+O_\varepsilon\!\left(\frac{\log(2T)}T+
\sqrt{T/b}\sum_{g\mid b} gW_b(g)+b^{-1/2+\varepsilon}\right),
\quad W_b(g)=\frac{\varphi(g)\varphi(b/g)}{gb\prod_{p\mid b}(1-p^{-2})}.
\]
In particular \(\sum gW_b(g)\le\tau(b)\), and it is at most two at primes. Thus at the critical scale \(T\asymp b^{1/3}\), \(H=o(T)\) and \(H/(\log b+\tau(b))\to\infty\) suffice for \(\Pr(T<G_b\le T+H)\sim12H/(\pi^2T^2)\). At primes and any fixed \(\theta>1/3\), \(T\asymp b^\theta\), the condition \(H/b^{(3\theta-1)/2}\to\infty\), \(H=o(T)\) suffices, with no extra logarithm. The divisor-sensitive sufficient condition uses \(\sum gW_b(g)\) in place of \(\tau(b)\). No singleton law or optimal critical width is asserted.

## Uniform level model

Use \(Q_g(u)=uF_g(u)\), the arithmetic direction-and-level profile in [3859](../universal-mesoscopic-generator-tail-3859/theorem.md), and let \(X=1/u\), \(R=\sqrt X\). We prove
\(Q_g(u)=1/\zeta(2)+O(X^{-1/2})\) for \(X\ge1\), uniformly in \(g\). The level-to-weight-area error is already \(O(R)\) before multiplication by \(u\), by the \(O(1/A)\) variation bound of 3859 and \(\sum_{A\ge B\ge1,AB\le X}A^{-1}=O(R)\) (sum separately at \(A\le R\) and \(A>R\)). Only the geometric primitive-direction error needs improvement.

### Same signs

For weights \(x<y\) put \(w=Ax+By,\ v=y-x,\ S=A+B\); the Jacobian from \((w,v)\) to \((x,y)\) is \(1/S\). The conditions are \(0<w<S\) and \(0<v<\min(w/B,(S-w)/A)\); the score cut is \(v>w(S-w)/X\). Split at \(w=B\), and in the second integral substitute \(S-w\). The area equals \(F(a,c)\) for \(a=A/R,c=B/R\), where
\[
F(a,c)=\frac{aJ(a)+cJ(c)}{a+c},\qquad J(r)=\int_0^1 z(1-r(a+c)+r^2z)_+\,dz.
\]
This covers the whole positive quadrant for the actual (unsorted) absolute coordinate pair; no extra same-sign reflections are counted. The function \(F\) is decreasing in each variable from the original pointwise score condition, is bounded by \(1/2\), and vanishes when \(ac\ge1\) since \(K_v\le 1/(AB)\) (or by both positive parts). By symmetry, put \(c=as\), Jacobian \(a\), and integrate the first of the two terms twice. The result is
\[
\int F=\tfrac12\int_0^1 z\int_0^\infty\frac{ds\,dz}{(1+s)(1+s-z)}=\tfrac12.
\]
On the axis, \(F(a,0)=1/2-a^2/6\) for \(a\le1\) and \(1/(2a^2)-1/(6a^4)\) for \(a\ge1\). Hence the axis integral is \(8/9\). The row integral \(I(a)=\int_0^\infty F(a,c)\,dc\) is decreasing and \(I(a)\le1/(2a)\).

For completeness derive a second-term rectangular Riemann estimate. Put \(q=1-r(a+c)\); the three formulas for \(J\) on \(q\ge0,\ -r^2<q<0,\ q\le-r^2\) are respectively \(q/2+r^2/3,\ q/2+r^2/3-q^3/(6r^4),0\). They join with first derivatives matching: at \(q=-r^2\) the middle branch and its \(q,r\) derivatives vanish, and at \(q=0\) the difference is cubic. On \([0,M]^2\), \(M\ge2\), the nonpolynomial cut can only occur for \(r\ge(2M)^{-1}\); \(a+c\) is bounded below there as well. Near \(a+c=0\) both branches are polynomial and \((a^3+c^3)/(a+c)=a^2-ac+c^2\), so \(F\) has a uniform Hessian bound there. Differentiating the three rational formulas on their regions therefore gives a bound \(CM^K\) on the two pure second derivatives for some fixed \(K\) (e.g. \(K=20\) suffices); the first derivatives are continuous. Along each row or column the derivative is consequently Lipschitz with that bound, using the finite partition of the line by the two algebraic cut conditions. The composite trapezoid bound applies, including rows or columns that coincide with a cut.

Take \(M=\lfloor R^{1+\delta}\rfloor/R\) with \(0<\delta<1/(2K+4)\) and \(R\) large. In the compact square the two-dimensional product trapezoid sum differs from \(R^2\int_{\rm box}F\) by \(O(M^{K+2})\): apply the one-dimensional error \(O(M^{K+1}/R^2)\) in each direction to the normalized trapezoid sums. To turn the trapezoid sum into the sum over \(1\le A,B\le RM\), remove half the lower and left edges, and add half the upper and right, with corner correction \(O(1)\). On each edge the unnormalized sum differs from \(R\) times its integral by \(O(1)\) by monotonicity and boundedness. The right and upper edge integrals, and the two omitted axis integrals on \(a>M\), are \(O(1/M)\).

On the tail \(A>RM\), for each row the discrepancy from \(R I(A/R)\) is at most \(F(A/R,0)\) by monotonicity, and the sum of these discrepancies is \(O(R/M)\). Summing the decreasing row integrals differs from \(R^2\int_M^\infty I(a)\,da\) by at most \(R I(M)=O(R/M)\). The other tail is symmetric; they are disjoint on the support. Combining estimates,
\[
\sum_{A,B\ge1}F(A/R,B/R)=R^2/2-(8/9)R+O(R^{1-\eta})
\]
for a fixed \(\eta>0\).

### Opposite signs

With normalized \(A\ge B\ge1\) the triangle area is \(B/(2A)\) for \(AB<X\). There are two reflected orientations except at the primitive diagonal \((1,1)\), so use the unprimitive sum \(S(X)=\sum_{A\ge B\ge1,AB\le X}B/A\), then correct the primitive diagonal by \(O(1)\). Write \(H_j=\sum_{k\le j}1/k\), \(H_0=0\). Then
\[
S(X)=\sum_{B\le R}B(H_{\lfloor X/B\rfloor}-H_{B-1})
=X/2+R/2+\sum_{B\le R}\frac{B^2}{X}(1/2-\{X/B\})+O(\log(2X)).
\]
Indeed use \(H_{\lfloor z\rfloor}=\log z+\gamma+(1/2-\{z\})/z+O(z^{-2})\) and \(H_{B-1}=\log B+\gamma-1/(2B)+O(B^{-2})\), including \(B=1\) with a larger absolute constant. The main sum \(\sum B\log(X/B^2)\) differs from \(\int_0^R x\log(X/x^2)\,dx=X/2\) by \(O(\log(2X))\). On \([1,\lfloor R\rfloor]\) use the unit trapezoid error bounded by the integral of \(2/x\), and on the first and last fractional pieces use direct bounds and endpoint values \(O(\log(2X))\).

On each dyadic interval \(B\asymp M\le R\), including any truncated interval, the [Erdős–Turán discrepancy inequality](https://users.renyi.hu/~p_erdos/1948-02.pdf) applied to \(X/B\) bounds the unweighted sawtooth sum by \(O(M/L+\sum_{h\le L}|S_h|/h)\), by integrating interval discrepancy to get the sawtooth sum, including when a fractional part equals zero. Here \(|S_h|\ll\sqrt{hX/M}+M^{3/2}/\sqrt{hX}\) by the [van der Corput second derivative test](https://www.cambridge.org/core/books/van-der-corputs-method-of-exponential-sums/8902E3E7B86C7A91B2F321230E55B44B) since \(f''(B)=2hX/B^3\). For \(M\ge X^{1/3}\) take \(L=\max(1,\lfloor M/X^{1/3}\rfloor)\); this gives \(O(X^{1/3})\), using \(M^{3/2}/\sqrt X\le X^{1/4}\). Smaller intervals use the trivial bound \(M\). Partial summation gives a factor \(O(M^2/X)\) in each dyadic block, and the geometric sum of these factors is bounded. Thus \(S(X)=X/2+R/2+O(X^{1/3})\). Passing to \(AB<X\) costs at most \(\tau(X)=O_\epsilon(X^\epsilon)\) if \(X\) is integral, zero otherwise.

### Primitive inversion and level transfer

For each of the two geometric sums, apply Möbius inversion to its two-term expansion with \(R/d\) in place of \(R\), \(d\le R\). The tail of the quadratic coefficient beyond \(d=R\) costs \(O(R)\). The linear term costs \(O(R)\) because \(\sum_{d\le R}\mu(d)/d=O(1)\), by \(\sum_{d\le R}\mu(d)\lfloor R/d\rfloor=1\) and replacing floors by their arguments. The residual is \(O(\sum_{d\le R}(R/d)^{1-\eta})=O(R)\), reducing \(\eta\) to at most \(1/3\) if needed. Both area main terms are \(X/(2\zeta(2))\). Their sum, the \(O(1)\) diagonal correction and the unchanged \(O(R)\) level discrepancy prove the asserted \(Q_g\) estimate.

## Actual finite-degree survival transfer

Put \(t=T/b\). By [3859](../universal-mesoscopic-generator-tail-3859/theorem.md), \(t S_b(t)=2\mathbb E_{W_b}Q_g(g^2t)\), so the new profile error is \(O(\sqrt{t}\,\mathbb E_{W_b}g)\), including \(g^2t>1\) since then \(|Q_g-1/\zeta(2)|\le C\le Cg\sqrt t\). For \(p^\alpha\Vert b\), the local factor of \(gW_b(g)\) at exponent \(j\) is \(p/(p+1)\) for \(j=0,\alpha\) and \((p-1)/(p+1)\) for \(0<j<\alpha\), directly from the two totient factors. Summing over divisors therefore gives at most \(\prod_{p^\alpha\Vert b}(\alpha+1)=\tau(b)\).

The threshold shifts by \(O(1)\), finite-grid error \(O(\tau(b)/\sqrt b)\), and the companion remainder \(O(\log(2T)/T+b^{-1/2+o(1)})\), all after scaling by \(T\), are exactly those of 3893/3903. The lower-cap loss there remains \(O(\log(2T)/T+\mathbb E g/\sqrt b)\), using the actual level estimate before any power relaxation and capping its terms by constants for \(g^2t>1\).

The refined guard-bad area in 3903 remains \(O(X_g\log(2T)/T)\), where \(X_g=1/(g^2t')\) at the relevant shifted threshold \(t'\asymp t\). To bound its primitive directional sum **from above**, it suffices to use all positive integer directions, adding reflections as an upper bound. Thus no Möbius inversion is needed here. For each fixed weight, use the 3903 wedge row comparison before Möbius inversion: the error is at most \(C\sqrt{X_g}(1+D_x+D_y+D_xD_y)\) for same signs, with \(D_x=[x(1-x)]^{-1/2}\) and similarly \(D_y\); for opposite signs it is \(C\sqrt{X_g y/x}\). These are integrable over \(0<x<y<1\). The union of bad conditions uses only a bounded number of wedges; one can sum separately, retaining the same continuum upper bound. The per-direction level discrepancy stays \(O(1/A)\) by 3903's bounded-piece slice argument, and the finite grid discrepancy likewise stays \(O(\tau(b)/\sqrt b)\). Consequently the scaled guard loss is \(O(\log(2T)/T+\sqrt t\,\mathbb E g+\tau(b)/\sqrt b)\). No logarithm has been removed from the geometric bad area itself or from the companion term. Off these errors, \(G_b\) and the transverse-one strict-split count differ by \(O(1)\) by the exact refined sign guard. This proves the displayed survival estimate, using only the classic \(\tau(b)\ll_\varepsilon b^\varepsilon\) to absorb the grid term into \(b^{-1/2+\varepsilon}\), not to replace \(\mathbb E g\) in the first error term.

Subtract at \(T,T+H\). Relative to \(12H/(\pi^2 T^2)\), the resulting error is
\(O_\varepsilon((H/T)+[\log(2T)+T\sqrt{T/b}\,\mathbb E g+T b^{-1/2+\varepsilon}]/H)\).
For \(T\asymp b^{1/3}\) the last term in square brackets tends to zero if \(\varepsilon<1/6\). For fixed \(1/3<\theta<1\) it is little-o of \(b^{(3\theta-1)/2}\) upon choosing \(\varepsilon<\theta/2\). This proves both stated consequences.

Run `node check.cjs` to reproduce the exact rational slice-form and opposite-level checks. The finite checks do not certify asymptotic discrepancy bounds. This extends the repository's quantitative window estimates; the two classical discrepancy inputs are credited above. No external review or mathematical priority claim.
