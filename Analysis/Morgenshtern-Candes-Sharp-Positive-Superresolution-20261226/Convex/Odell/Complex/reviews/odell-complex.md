# Further complex isometry results

## Negative even with a strictly convex real-analytic norm off zero

Let \(D_n\) be the set of n-th roots of unity and choose N large so that \(\delta_n=4(\log n)/n<1\) for \(n\ge N\) and
\[
 \sum_{n\ge N} n(n^{-8}+4^{-n})<1/2 .
\]
On \(X=\mathbb C^2\oplus c_0(\{(n,z):n\ge N,\ z\in D_n\})\) use the Minkowski functional of the closed absolutely convex set
\[
 \left\{(a,b,y)\colon
 F(a,b,y):=\sum_{n\ge N}\sum_{z\in D_n}
       \left(|a+zb-\delta_n y_{n,z}|^{2n}
               +|y_{n,z}/2|^{2n}\right)\le1\right\}.
\]
This set contains a neighborhood of zero, by a geometric majorant. It is bounded since its second terms imply \(\|y\|_\infty\le2\), and necessarily \(|a|+|b|<1\). Indeed, if \(|a|+|b|\ge1\), choose \(z_n\) within angle \(\pi/n\) of a maximizing phase. Then \(|a+z_nb|\ge1-C/n^2\) and \(\delta_n|y_{n,z_n}|=o(\log n/n)\). The corresponding terms are bounded below by \(n^{-o(1)}\) and cannot sum. Hence this gauge is an equivalent complex norm on a space isomorphic to \(c_0\).

On the open cylinder \(|a|+|b|<1\), F is real analytic. At each point, all sufficiently late scalar arguments have modulus bounded strictly below 1 uniformly. Write each term as the n-th power of the product of a real-linear complex scalar and its conjugate. Their separate complexifications on the complexification of the underlying real space retain a common bound below 1 in a small complex neighborhood, since the linear maps have uniformly bounded norms. Thus the holomorphic series converges locally uniformly. Every unit point has \(F=1\) by continuity there, and the radial derivative is positive, so the analytic implicit function theorem gives a real-analytic norm away from zero. Strict convexity follows since the scalar arguments separate points and every scalar power is strictly convex.

Projection to \((a,b)\) is a metric quotient onto complex ℓ₁². Its norm is at most one by the cylinder property. For \(|a|+|b|<1\), take \(y_{n,z}=a+zb\) up to a finite cutoff M and zero later. The initial terms cost at most \(\sum_{n\ge N}n(n^{-8}+4^{-n})\) since \((1-\delta_n)^{2n}\le n^{-8}\). The tail costs at most \(\sum_{n>M}n(|a|+|b|)^{2n}\to0\). Thus every open unit point has a unit ball lift. Quotients of subquotients remain subquotients isometrically by taking preimages of the kernels. The obstruction for ℓ₁² therefore excludes an isometric subquotient of **every** complex C(K) with K countable compact. This X is strictly convex and smooth simultaneously, with Szlenk index ω. It is not reflexive.

In fact this construction realizes any finite-dimensional complex Z as a metric quotient of an analytically and strictly convexly renormed \(c_0\). Take \(1/n^2\)-nets in \(B_{Z^*}\) of cardinal \(O_Z(n^{4\dim_\mathbb C Z})\), replace \(a+zb\) by the indexed evaluations on Z, and replace 4 in \(\delta_n\) by \(4\dim_\mathbb C Z+4\). The same estimates give the result.

## A positive case with quantitative curvature

Suppose \(X\) is a finite-dimensional complex normed space with
\[
  1-\Re b(x)\ \ge\ c\|x-x_b\|^2
  \qquad(b\in S_{X^*},\ x\in B_X),
\]
where \(x_b\) is the unique unit vector with \(b(x_b)=1\), and \(c>0\) is uniform. The condition covers complex Hilbert spaces in finite dimensions. Then X is an isometric subquotient of complex \(c_0\). Here is a construction.

Write \(\phi(z)=z/|z|\) away from zero and set \(\phi(0)=0\). For sufficiently small \(\epsilon>0\) there is a finite list \(V_\epsilon\subset 2B_{X^*}\) such that each \(b\in S_{X^*}\) has probability weights \(\lambda_v\) supported on \(\|v-b\|\le\epsilon\), with
\[
             \sum_v\lambda_v\, u_v=b,\qquad u_v=\frac{v}{v(x_b)}.
\]
Indeed use an \(\epsilon/100\)-net on \(2B_{X^*}\). For every \(w\in X^*,\,w(x_b)=0,\,\|w\|\le\epsilon/4\), approximate \(b+w\) by a v from the net. Then \(\|v-b\|<\epsilon\), and \(\|u_v-b-w\|<\epsilon/8\). The finite list of \(u_v-b\) lies in the indicated tangent space and its convex hull contains 0 by real linear separation there.

For \(x\in B_X,\ |b(x)|\ge3/4\), put \(g=1-|b(x)|,\ \zeta=\phi(b(x))\). Since \(\|u_v-b\|\le3\epsilon\) and \((u_v-b)(x_b)=0\), one has
\[
 |(u_v-b)(x)|\le3\epsilon\,\|x-\zeta x_b\|\le 3\epsilon\sqrt{g/c}.
\]
On \(|z|\ge1/2\) the real second derivative of \(\phi\) is uniformly bounded. Taylor's formula around \(b(x)\), averaging and using the exact cancellation of first derivatives gives
\[
  \left|\sum_v\lambda_v\,\overline{\phi(v(x_b))}\,\phi(v(x))-\zeta\right|
       \le C c^{-1}\epsilon^2 g .
\]
The segment stays outside the half-radius disk for \(\epsilon\le1/16\), since the crude increment bound is \(3\epsilon\). The quadratic dependence on the distance from the norming set is the point of the barycentric choice. One nearby phase alone gives a square-root error in g.

Construct successive finite layers \(D_j\), coefficient rows \(c_{j,b}\in \ell_1(D_j)\) of norm 1, and outputs \(h_j(x)\in B_{\ell_\infty(D_j)}\), for \(x\in B_X\). Write \(H_j(b,x)=\sum_v c_{j,b}(v)h_j(x)(v)\) with the index of the chosen finite cell implicit, and set
\[
 r_0(b,x)=b(x),\qquad r_j(b,x)=2r_{j-1}(b,x)-H_j(b,x).
\]
At step j take \(\epsilon_j\le 2^{-j-10}\) so small that \(Cc^{-1}\epsilon_j^2\le1/16\). Partition \(S_{X^*}\) into finitely many sets with representatives \(b_0\) in each, such that on each cell
\[
  \|b-b_0\|\le2^{-j-6},\qquad
  \sup_{x\in B_X}|r_{j-1}(b,x)-r_{j-1}(b_0,x)|\le 2^{-j-8}.
\]
This is possible because the residual functions of x range through a bounded set in the fixed finite-dimensional span of the linear functions and earlier output functions. Measurability or continuity in b is unnecessary. Let \(D_j\) index cells and members v of \(V_{\epsilon_j}\). In the cell of b use \(c_{j,b}(v)=\lambda_v\overline{\phi(v(x_b))}\), zero elsewhere. For each cell and v define
\[
 h_j(x)(v)=
 \begin{cases}
 \phi(v(x)), & 1-|b_0(x)|\le 2^{-j-3},\\
 \operatorname{clip}(2r_{j-1}(b_0,x)),&\text{otherwise},
 \end{cases}
\]
where clipping means projection onto the closed complex disk.

For fixed b and x the first branch implies \(g\le (9/64)2^{-j}\), the second implies \(g>(7/64)2^{-j}\). Thus the first branch can only occur in an initial interval of indices. Throughout that interval
\[
   |r_j-\zeta(1-2^j g)|\le (2^j-1)g/16
\]
by the preceding cancellation bound. On entering the second branch at step j, the previous residual has absolute value at most \(1-3/64\). For \(j=1\) this follows directly from the lower bound on g. For later j the previous first-branch bound applies, with \(2^{j-1}g>7/128\).

On the second branch the convex average of the phase factors differs from 1 by at most \(2\epsilon_j\), because each \(v(x_b)\) is within \(\epsilon_j\) of 1. The representative comparison and nonexpansiveness of clipping give
\[
  |H_j(b,x)-\operatorname{clip}(2r_{j-1}(b,x))|\le 2^{-j-6}.
\]
Hence the gap grows by a factor at least \(3/2\) while the old residual has modulus above \(3/4\). The subsequent estimate \(|r_j|\le (2|r_{j-1}|-1)_++2^{-j-6}\) gives convergence to zero. For fixed \(\|x\|<1\), all first-branch durations are uniformly bounded by \(g\ge1-\|x\|\). Therefore the residuals decay uniformly in b. This controls **all coordinates** of the outputs on sufficiently late layers, since the second-branch formula then holds in every cell and uses the residual of its representative.

It follows that \(h(x)=(h_j(x))_j\in B_{c_0}\) for \(\|x\|<1\), and the contraction \(Rg(b)=\sum_{j\ge1}2^{-j}c_{j,b}(g_j)\) satisfies \(Rh(x)(b)=b(x)\). Taking the inverse image of the evaluation copy of X and quotienting by \(\ker R\) gives the claimed isometry, by exactly the open-ball argument.
