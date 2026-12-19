# A universal generator tail and a Dickman transition near degree scale

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) be the minimal number of equations for a uniformly chosen primitive four-mark projective monomial curve of degree \(b\). If \(T=T_b\) with \(T/\sqrt b\to\infty\) and \(\log(b/T)/\log\log b\to\infty\), then along **all** integer degrees
\[
 T\,\Pr(G_b>T)\ \longrightarrow\ \frac{12}{\pi^2}.
\]
In particular this holds for \(T=b^\alpha\) with any fixed \(1/2<\alpha<1\), and more generally just above the square-root scale if \(T\) is separated from degree scale by more than any fixed power of \(\log b\). Along prime degrees the conclusion needs only \(T/\sqrt b\to\infty\) and \(T/b\to0\). The proof does not exchange the finite-degree and limiting-law tails. At a threshold proportional to \(b\), the law is genuinely arithmetic, as shown in [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md). This dependence already occurs at \(T=b/(\log b)^K\): along primorial degrees the limit is multiplied by the Dickman probability \(\Pr(\mathcal D<K/2)\), strictly between zero and one. Below the square-root scale this proof does not provide uniformity.

## A uniform real-level estimate

Use the directionwise strict-split function \(K_v(x,y)\) of [3844](../finite-degree-logarithmic-mean-3844/theorem.md), as in 3858. For \(g\ge1\) and \(u>0\) define
\[
 F_g(u)=\sum_{v}\frac1{\varphi(g)}\sum_{(h,g)=1}
   \int_{\substack{0<x<y<1\\v\cdot(x,y)=h/g}}\mathbf1_{\{K_v>u\}}\,d\lambda .
\]
Here \(v=(a,c)\) is primitive unoriented with \(ac\ne0\); \(\lambda\) is the primitive tangent coordinate as in 3858. We prove
\[
 \sup_{g\ge1}\left|uF_g(u)-1/\zeta(2)\right|\longrightarrow0
 \quad(u\downarrow0),\qquad
 \sup_{u>0,\ g\ge1}uF_g(u)<\infty. \tag{1}
\]

Normalize the two absolute coordinates to \(A\ge B\ge1\) by the same weight reflection as in 3844. There are at most four unoriented directions per such pair. Put \(X=1/u\); only \(AB\le X\) counts. For each direction consider its slice-length function \(W_v(H)\) in the level variable \(H=v\cdot(x,y)\). For equal signs let \(D=A+B\). On \(0<H<D\) its exact form is
\[
 W_v(H)=\frac1B
 \left[\min\left(\frac{H}{D},\frac{H-uB H(D-H)}{D}\right)
             -\max\left(0,\frac{H-B}{A}\right)\right]_+;
\]
it vanishes outside. This is the interval for \(x\) after substituting \(y=(H-Ax)/B\) and imposing the strict-split test. It comprises a bounded number of monotone quadratic or linear pieces and is at most \(1/A\): one unit of \(y\)-range has \(x\)-length at most \(B/A\). Thus its total variation is \(O(1/A)\). The opposite-sign slice is zero unless \(AB<X\), and on \(-B<H<0\) equals \((B+H)/(AB)\); it has the same variation bound including its jump at the sign wall. All constants are absolute. The normalized coprime count in any interval of level length \(L\) is \(L+O(\tau(g)/\varphi(g))\), by inclusion-exclusion. Partial summation against this bounded-variation slice gives
\[
 \frac1{\varphi(g)}\sum_{(h,g)=1}W_v(h/g)
   =\operatorname{area}\{0<x<y<1:K_v(x,y)>u\}
          +O(1/A).
\]
Indeed \(\tau(g)/\varphi(g)\) is uniformly bounded and the linear coordinates \((H,\lambda)\) have determinant magnitude one (choose an integral \(w\) with \(v\cdot w=1\) and primitive tangent \(e=(-c,a)\)). Point discontinuities, including the sign wall, obey the same bound by taking one-sided values or isolating each of the finitely many breakpoints.

Fix \(0<\eta<1\) and first restrict to \(B\ge\eta A\). The sum of the errors over all \(A\le\sqrt{X/\eta}\) is \(O(\sqrt{X/\eta})\), since there are at most \(A\) eligible \(B\)'s for each \(A\). For the excluded sector \(B<\eta A\), the following bounds hold for both the arithmetic slices and their real integrals. For equal signs \(K_v\le1/(AH)\); the contributing levels have \(H<X/A\), their normalized number is \(O(X/A+1)\), and each slice length is at most \(1/A\). Also the total is \(O(1)\), since the total level range is \(D\le2A\). For opposite signs the level range is \(B\) and each slice at most \(1/A\), giving \(O(B/A)\); on \(AB\le X\) these satisfy the same bound \(O(\min(1,X/A^2+1/A))\). Sum over \(B\le\min(\eta A,X/A)\) in three ranges: \(A\le\sqrt X\), \(\sqrt X<A\le\sqrt{X/\eta}\), and \(A>\sqrt{X/\eta}\). Respectively the bounds are \(O(\eta X)\), \(O(\eta X\log(1/\eta)+\sqrt{\eta X})\), and \(O(\eta X+\sqrt{\eta X})\). The few boundary/rounded indices fit the same estimates for \(X\ge1\). This proves that, after division by \(X\), the excluded sector has vanishing upper bound as \(\eta\downarrow0\), uniformly in \(g\).

On the retained sector use the primitive-vector Riemann sum for the rescaled vector \(v/\sqrt X\). For clarity, choose the angular representative in \([0,\pi)\); primitive vectors have density \(1/\zeta(2)\) there. This follows by Möbius inversion of the lattice count, first for bounded Riemann regions and then bounded Riemann integrable tests; the inversion tail is \(O(R^2\sum_{d>M}d^{-2})\) for an integer radius of order \(R\), using nonzero points only. The relevant integrand is the triangle area for which the radial coordinate satisfies \(r^2<\ell(\theta;x,y)\), where \(K_v=\ell(\theta;x,y)/\|v\|^2\) from [3841](../sharp-conditional-generator-tail-3841/theorem.md); its support is bounded on this angular sector by \(AB\le X\). Riemann integrability follows by excluding the origin and the angular/weight sign walls, and because the threshold boundary \(r^2=\ell\) is null in the product with radial measure. Equivalently the box approximation or dominated integration in the weights gives the same Riemann sum. Polar integration gives \(1/(2\zeta(2))\) times the angle/triangle integral of \(\ell\) (restricted to the sector). After \(\eta\downarrow0\), that integral is 2 by 3841, giving the first limit in (1). The same sector bounds with fixed \(\eta\), together with the bounded support and slice bounds, give the global supremum in (1); \(u>1\) has no directions.

## Transferring the real-level limit to the degree ensemble

Write \(t=T/b\), and \(S_b(t)\) for the arithmetic section sum of 3858. With \(P_b\) as there, define
\[
 W_b(g)=\frac{\varphi(g)\varphi(b/g)}{g b P_b}\qquad(g\mid b).
\]
These sum to 1 by the prime-power calculation of [3843](../finite-degree-logarithmic-generator-lower-bound-3843/theorem.md). The exact identification of coefficients is
\[
 t S_b(t)=2\sum_{g\mid b}W_b(g)\,\bigl[g^2t F_g(g^2t)\bigr].
\]
The mean of \(\log g\) under \(W_b\) is \(O(\log\log b)\). Indeed the local exponent at a prime \(p\mid b\) has mean \(O(1/p)\) uniformly in its multiplicity by 3843. For primes at most \(M=\max(2,\lfloor\log b\rfloor)\), the sum of \((\log p)/p\) is at most \(2\log M\): count their first powers in \(M!\), using \(\lfloor M/p\rfloor\ge M/(2p)\). The primes \(p\mid b\) above \(M\) contribute at most \((\log b)/M\). Thus under the stated hypothesis, Markov's inequality shows that the \(W_b\)-mass with \(g>t^{-1/4}\) tends to zero. On the other terms \(g^2t\le\sqrt t\), so apply (1) uniformly, and use the uniform bound there on the discarded terms. It follows that \(t S_b(t)\to2/\zeta(2)\). For primes one only needs \(t\to0\) since \(W_b(1)=b/(b+1)\to1\).

The two thresholds \(t\pm C/\sqrt b\) in the 3858 bracket have ratio to \(t\) tending to one and satisfy the same hypotheses. Thus both arithmetic bounds, multiplied by \(t\), tend to \(2/\zeta(2)\). The additive error after that multiplication is \(O(\tau(b)/(bt))=o(1)\) since \(\tau(b)\le2\sqrt b\) and \(t\sqrt b\to\infty\). This proves the asserted universal mesoscopic limit, including thresholds that pass individual flat levels. It does not give a rate or close the narrower gap at \(T\) of order \(\sqrt b\).

The local cusp geometry and mean are from 3841–3844 and 3850. [Roberts's 2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) gives the finite-degree logarithmic-mean prediction and the underlying continued-fraction motivation, not this uniform moving-threshold statement. No priority or external verification is asserted.


## A sharp prime versus primorial contrast at polylogarithmic distance

Fix \(K>0\) and take \(T=b/(\log b)^K\). Along primes the limit above remains \(2/\zeta(2)\). Along primorials \(b=\prod_{p\le y}p\), the probability weights \(W_b\) select primes independently with inclusion probability \(1/(p+1)\). To see this, the \(g=p\) mass in the local two-point law of 3843 is \(1/(p+1)\); product structure follows from the defining totient factors. Consequently
\[
 D_y:=\frac{\log g}{\log y}
 \ \Longrightarrow\ \mathcal D,\qquad
 \mathbb E e^{-s\mathcal D}
  =\exp\left(\int_0^1 (e^{-s v}-1)\,\frac{dv}{v}\right).
\]
This is exactly a case of [Bhattacharjee–Goldstein's Dickman approximation theorem](https://arxiv.org/abs/1706.08192); it is not a new Dickman convergence theorem. Directly, expand the logarithm of the Bernoulli-product transform. The sum of quadratic errors and the error replacing \(1/(p+1)\) by \(1/p\) tend to zero by dominated convergence against a multiple of \(1/p^2\). The linear sum is integration of the continuous function \((e^{-s v}-1)/v\) (extended at zero) against
\((\log y)^{-1}\sum_{p\le y}(\log p)/p\,\delta_{\log p/\log y}\).
That measure converges to Lebesgue on \([0,1]\) by prime summation, giving the asserted transform.

The law \(\mathcal D\) is the sum of the points of a Poisson process of intensity \(dv/v\) on \((0,1]\); see [Caravenna–Sun–Zygouras](https://arxiv.org/abs/1805.01465). The sum is almost surely finite since its expectation is 1. It is atomless: conditional on at least one jump larger than \(\delta\), the finite sum of those jumps has a density, independently of the smaller jumps; the complementary probability is \(\delta\). Its CDF is strictly between zero and one at every positive finite argument. To see positivity, choose \(\delta\) much smaller than the argument, require no jump above \(\delta\), and use Markov's inequality for the smaller jumps of expected sum \(\delta\). To see it is less than one, the Poisson number of jumps in \((1/2,1]\) is unbounded.

By the prime number theorem \(\log b\sim y\), so \(t=(\log b)^{-K}=y^{-K+o(1)}\). On \(D_y<K/2-\delta\), \(t g^2\to0\) uniformly; (1) applies. On \(D_y>K/2+\delta\), \(t g^2>1\) eventually, so \(F_g(tg^2)=0\). The intermediate contribution is bounded by a constant times its \(W_b\)-mass, which tends to zero as \(\delta\downarrow0\) by weak convergence and continuity of the Dickman CDF. The same argument works for \(t\pm C/\sqrt b\) in 3858 because their ratios to \(t\) tend to one. Its additive error again vanishes after multiplying by \(t\). Therefore
\[
 \boxed{\displaystyle
 \lim_{b\ {\rm primorial}}
 \frac{b}{(\log b)^K}\Pr\!\left(G_b>\frac{b}{(\log b)^K}\right)
   =\frac{12}{\pi^2}\Pr(\mathcal D<K/2).}
\]
The corresponding prime-degree limit has no Dickman factor. For \(0<K\le2\) the Dickman factor simplifies to \(e^{-\gamma}K/2\), by the classical Dickman density \(e^{-\gamma}\rho(x)\) with \(\rho(x)=1\) for \(0<x<1\); see [Arratia–Barbour–Tavaré](https://www.columbia.edu/cu/simontavare/STpapers-pdf/ABT99a.pdf). This identifies why the all-degree logarithmic separation condition cannot simply be replaced by separation by one fixed power of \(\log b\).

Run **node check-order-weights.cjs** to check the exact divisor normalization, prime weight and independent primorial-product formulas. These finite checks do not certify the weak convergence or the tail limits; the arguments above do.
