# The Eulerian square: a square-root window on the negative-log side

Let \(P_n\) be the ordinary Eulerian matrix square row and \(u=-\log(-x)\) for a negative real root \(x\). The previous [moving-edge result](moving-small-edge.md) reached \(u=3\sqrt n\) but only to \(-\epsilon\sqrt{\log n}\) on the other side, because the reciprocal factorial polynomial can have factors nearly canceling the real part of a pole. This note bounds their aggregate effect by a variance.

**Theorem.** There is an absolute \(c>0\) such that throughout the real window \(-c\sqrt n\le u\le3\sqrt n\), for all sufficiently large \(n\), the sum of the magnitudes of the nonleading Eulerian poles is less than the sum of the magnitudes of the two leading poles. At every integer multiple of the two-pole phase \(\pi\), the sign of \(P_n(-e^{-u})\) is its two-pole sign. As a consequence:
* \(P_n\) has \(n-O(\sqrt n)\) simple negative real roots.
* Uniformly in every real interval \(I\), the number of such roots in \(u\)-coordinates is
\[
 n\int_I\frac{du}{u^2+\pi^2}+O(n/\log n).
\]

The unproved large-modulus region is still nonempty: the [moving large-modulus edge](moving-large-edge.md) begins at distance on the order of \(\sqrt{n\log n}\) in negative \(u\). No claim of full real-rootedness is made.

## 1. The local density bound

Use \(H_n(z)=\sum_{j=0}^{n-1}b_j z^j\), \(b_j=(n-j)!A(n,j+1)\), from [the square-rate paper](square-rate.tex). Its zeros are \(-\alpha\), \(\alpha>0\), by the real-rootedness proved there. Under the positive coefficient tilt
\[
 \mathbb P_t(J=j)=b_j t^j/H_n(t),
\]
logarithmic differentiation of the factorization gives
\[
 \mathbb E_t J=\sum_\alpha \frac{t}{t+\alpha},
 \qquad
 \operatorname{Var}_t J=\sum_\alpha\frac{t\alpha}{(t+\alpha)^2}. \tag{1}
\]
Fix any positive \(\epsilon\). Uniformly for \(\epsilon\sqrt{\log n}\le v\le c\sqrt n\) and
\[
 t=\frac{v}{1+e^v}\quad\text{or}\quad t=\frac{\sqrt{v^2+\pi^2}}{1+e^v},
\]
we will prove
\[
 \mathbb E_tJ=O\big(n/(v+\log n)\big),\qquad
 \operatorname{Var}_tJ\le 2n/v^2. \tag{2}
\]
Consequently the number of factors with \(|-v+(1+e^v)\alpha|\le v/2\) is at most \(9n/v^2\): use \(t=v/(1+e^v)\), then \(\alpha/t\in[1/2,3/2]\) makes each summand of the variance at least \(2/9\).

Here are details of the uniform discrete saddle estimate. Put \(L=\log(n/t)\), so \(L\ge v\) for all sufficiently large \(n\), \(L\asymp v+\log n\), \(L-\log n\to\infty\) uniformly, and \(L\le 2c\sqrt n\) eventually. The upper envelope for the weights, by the increasing-run injection, is
\[
 U_j=(n-j)!(j+1)^n t^j,\qquad B_j=b_jt^j\le U_j.
\]
Its logarithmic successive ratio, continuously extended for \(x\le n/2\), is
\[
 D(x)=-L-\log(1-x/n)+n\log(1+1/(x+1)),\qquad
 D'(x)=\frac1{n-x}-\frac{n}{(x+1)(x+2)}.
\]
The derivative is negative on \([0,n/2]\) for large \(n\). At \(x=n/(2L)\) the ratio is positive and at \(x=2n/L\) it is negative, by expanding the logarithms. Let \(\xi\) be its unique zero there, and set \(\mu=\xi+1/2\), \(\sigma=(\xi+1)/\sqrt n\). From \(D(\xi)=0\) one gets \(n/(\xi+1)=L+O(1)\), since \(n/(\xi+1)^2=O(1)\) and \(\xi/n=o(1)\). Thus \(\sigma=(1+o(1))\sqrt n/L\). In particular \(\sigma\) is bounded below by an arbitrarily large absolute constant when the upper-limit constant \(c\) is chosen small enough.

Let \(j_0\) be a nearest integer to \(\mu\), hence a mode of \(U_j\) in \([0,n/2]\), and put \(K=U_{j_0}\exp((j_0-\mu)^2/(2\sigma^2))\). For every fixed \(A\), on \(|j-\mu|\le A\sigma\) we have
\[
 U_j/K=(1+o(1))e^{-(j-\mu)^2/(2\sigma^2)}. \tag{3}
\]
Indeed, \(D'(x)=-(1+o(1))/\sigma^2\) on that window, since \(\sigma/\xi=O(1/\sqrt n)\); sum \(D(k)\) between \(j_0,j\), using \(D(\xi)=0\) and \(\sum(k-\xi)=((j-\mu)^2-(j_0-\mu)^2)/2\). The resulting error is uniformly \(o(1)\) because the sum of \(|k-\xi|/\sigma^2\) is bounded on the window. Also \(n/(j+1)=L+O(1)\) there. By the explicit Eulerian formula the absolute relative error in replacing \(A(n,j+1)\) by \((j+1)^n\) is at most \((1+e^{-n/(j+1)})^{n+1}-1=o(1)\), using \(L-\log n\to\infty\). So (3) holds with \(B_j\) in place of \(U_j\).

For clarity, all tails needed for second moments can be bounded independently of that local approximation. On the range \(\mu/2\le j\le 2\mu\), \(D'(x)\le-1/(5\sigma^2)\) for \(x\) between \(j_0\) and \(j\), for large \(n\). Summing as before yields \(U_j/K\le 2\exp(-(j-\mu)^2/(10\sigma^2))\). For \(j\le n/2\) outside this range monotonicity of the ratios and the values at its two ends give \(U_j/K\le e^{-c_1n}\). For \(j>n/2\), the factorial ratio to the \(j_0\)-th weight is bounded by \((2e/n)^{j-j_0}\): the geometric mean of the largest \(j-j_0\) factors of \((n-j_0)!\) is at least \((n-j_0)/e\). Thus
\[
 U_j/U_{j_0}\le ((j+1)/(j_0+1))^n(2et/n)^{j-j_0}\le e^{-c_2 nL},
\]
since the positive log term is \(O(n\log L)\), while \(j-j_0\ge n/2-o(n)\). These last two bounds remain negligible after summing all terms with any fixed polynomial weight in \(j\).

Now normalize the zero-th and second centered moments by \(K\sigma\) and \(K\sigma^3\), respectively. In \(|j-\mu|\le A\sigma\), (3) compares them to the Riemann sums of \(e^{-z^2/2}\) and \(z^2e^{-z^2/2}\). The mesh is \(1/\sigma\); their discrepancies from the integrals on \([-A,A]\) are \(O(1/\sigma)\), uniformly in the offset of the lattice, by bounded variation. Outside the local window the preceding Gaussian envelope bounds the similarly normalized second moment by a quantity tending to zero as \(A\to\infty\), uniformly for \(\sigma\ge1\), by comparing its tail sum with an integral; the exponentially small pieces are negligible. Since the two whole-line Gaussian integrals are equal, first choose \(A\) large, then \(c\) sufficiently small, then \(n\) large. This yields
\[
 \mathbb E_t[(J-\mu)^2]\le (3/2)\sigma^2.
\]
It implies \(\mathbb E_t J=\mu+O(\sigma)\) and proves (2) by \(\sigma=(1+o(1))\sqrt n/L\) and \(L\ge v\).

## 2. Suppressing the poles despite the resonances

Let \(u=-v\) in the new regime, \(s=1+e^v\), and \(S_b^2=(v^2+b^2\pi^2)/(v^2+\pi^2)\) for positive odd \(b\ge3\). The [relative pole formula](moving-small-edge.md) for the magnitude of the \(b\)-th pole divided by that of the first is
\[
 R_b=S_b^{-2}\prod_\alpha
 \left[\frac{(-v+s\alpha)^2+b^2\pi^2}{(-v+s\alpha)^2+\pi^2}\cdot\frac1{S_b^2}\right]^{1/2}.
\]
Let \(t=v/s\), \(a=\alpha/t\), and denote the log contribution of one factor by
\[
 \zeta_b(a)=\frac12\log\frac{v^2(1-a)^2+b^2\pi^2}{v^2(1-a)^2+\pi^2}-\log S_b .
\]
It is nonpositive for \(a\ge2\). For \(0<a\le1/2\), the numerator \(v^2(1-a)^2+b^2\pi^2\) is at most \(v^2+b^2\pi^2\), while the denominator is at least \((1-a)^2(v^2+\pi^2)\); consequently \(\zeta_b(a)\le-\log(1-a)\le2a\). For \(1/2\le a\le2\), \(a/(1+a)^2\ge2/9\), and \(\zeta_b(a)\le\log(b/S_b)\). Since \(\log(b/S_b)\le\min(\log b,\tfrac12\log(1+v^2/\pi^2))\), and this minimum is at least 1 throughout the new regime for large \(n\), the aggregate positive log cost is at most
\[
 \frac92\min\!\left(\log b,\tfrac12\log(1+v^2/\pi^2)\right)\operatorname{Var}_t J.
 \tag{4}
\]
This is the density-controlled replacement for a worst-case amplitude bound.

By the mean bound in (2) at \(t'=|u+i\pi|/s\), the number of \(\alpha<4t'\) is at most \(5\mathbb E_{t'}J=o(n)\). Each of the remaining \(M=n-1-o(n)\) factors satisfies \(|-v+s\alpha|\ge3|u+i\pi|\), so contributes at most
\(-\tfrac49(b^2-1)\pi^2/(v^2+b^2\pi^2)\) to the log of the product, by the same estimate as in the moving-small-edge proof. As these factors are disjoint from the positive ones, (2) and (4) give
\[
 R_b\le S_b^{-2}
 \exp\!\left[-\frac{4M}{9}\frac{(b^2-1)\pi^2}{v^2+b^2\pi^2}
       +\frac{9n}{v^2}\min\!\left(\log b,\tfrac12\log(1+v^2/\pi^2)\right)\right].
 \tag{5}
\]
When \(b\pi\le v\), use \(M\ge0.95n\), \(\pi^2>9\), and \(9\log b\le(5/4)(b^2-1)\) for \(b\ge3\) (the ratio \(\log b/(b^2-1)\) decreases). Then the exponent is at most \(-\tfrac12(b^2-1)n/v^2\). Its summed bound over \(b\ge3\) is less than \(1/8\) for sufficiently small fixed \(c\), since \(v^2\le c^2n\). When \(b\pi>v\), the negative part in (5) is at least a positive constant times \(n\) in magnitude and the positive part is \(o(n)\) uniformly as \(v\to\infty\). Sum \(S_b^{-2}\) over these \(b\), using \(O(v+1)\) by integral comparison. This proves \(\sum_{b\ge3,\ b\ {\rm odd}}R_b<1/4\) for large \(n\). The previous [moving-small-edge result](moving-small-edge.md) provides the same sign dominance for the rest of the window, by choosing its fixed \(\epsilon>0\) as the lower-limit constant in the present proof.

## 3. Root counts

The strictly increasing leading phase, from the [square-rate proof](square-rate.tex), is
\(\Theta(u)=-(n+1)\arg(u+i\pi)+\arg H_n((u+i\pi)/(1+e^{-u}))\). At its successive integer multiples of \(\pi\), pole dominance yields alternating signs and hence distinct sign-changing roots. At the positive endpoint \(3\sqrt n\), the argument of every factor in \(H_n\) lies between zero and \(\arg(u+i\pi)=O(1/\sqrt n)\); thus \(\arg H_n=O(\sqrt n)\). At the negative endpoint \(-c\sqrt n\), sum the factor arguments using \(\arg(1-\rho+\rho e^{i\phi})=O(\rho)\) for \(0\le\rho\le1\), \(0<\phi<\pi\) (separate \(\rho\le1/4\) from the rest). Here \(\sum\rho=\mathbb E_{t'}J=O(\sqrt n)\) by (2). Since the phase from the two endpoints of \(\arg(u+i\pi)\) covers \(\pi-O(1/\sqrt n)\), the total root lower bound is \(n-O(\sqrt n)\). The degree bound implies at most \(O(\sqrt n)\) nonsimple roots among the sign-changing ones, which proves the first assertion.

Throughout the whole window, \(\arg H_n=O(n/\log n)\) by the more general positive tilt bound for \(t'=|u+i\pi|/(1+e^{-u})=O(\sqrt n)\) from the moving-small-edge note. Hence in any subinterval the phase supplies a lower count \(n\int du/(u^2+\pi^2)-O(n/\log n)\). The omitted Cauchy tails have mass \(O(1/\sqrt n)\) and the possible nonsimple sign-changing roots cost \(O(\sqrt n)\). This gives the stated uniform lower bound for simple roots on arbitrary intervals; apply it to the at most two complementary intervals for the upper bound.

## Independent finite checks

The [exact interval checker](verify_negative_window.js) bounds the positive-tilt variance at 18 enclosed inputs: degrees 512, 1024, and 1536, each at v = 4, 8, 12, 16, 24, and 32. These are finite checks of the variance step, separate from the asymptotic proof above.
