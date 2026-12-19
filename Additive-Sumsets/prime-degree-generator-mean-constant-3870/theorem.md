# The second-order mean for four-mark monomial curves at prime degrees

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) be the number of minimal defining equations of the projective monomial curve on a uniform primitive pair \(0<p<q<b\). Along **prime** degrees \(b\), there is a finite constant \(C_{\rm pr}\) such that
\[
 \mathbb E G_b=\frac{12}{\pi^2}\log b+C_{\rm pr}+o(1).
\]
The constant is specified below by absolutely convergent integrals and sums in terms of the exact limiting distribution and explicit arithmetic slices. This strengthens the all-degree leading equivalent of [3850](../exact-finite-degree-mean-3850/theorem.md); it does not assert a second term for all composite degrees or a numerical value for \(C_{\rm pr}\).

## The prime cusp and its integer lines

Write \(x=p/b,y=q/b\), \(\Gamma=\{v\in\mathbb Z^2:p v_1+qv_2=0\bmod b\}\), and \(r=\|v\|/\sqrt b\) for the shortest primitive lattice vector \(v\) up to sign. Use the strict split count \(B_b\), angular length \(\ell\) and \(K_v=\ell(\theta_v;x,y)/\|v\|^2\) of [3844](../finite-degree-logarithmic-mean-3844/theorem.md), now with \(v\) in unscaled integer coordinates. At prime \(b\), every shortest vector is a primitive ambient vector: its ambient primitive direction has residue order \(1\) or \(b\), and order \(b\) is incompatible with the uniform reduced bound \(\|v\|\ll\sqrt b\) at large \(b\). There are no order-one axes at interior weights. If \(\|v\|<\sqrt b\), two independent vectors this short cannot both be in \(\Gamma\), by their determinant, so every such order-one direction is selected uniquely up to sign.

For a primitive unoriented direction \(v\), set \(\Phi_v(h)=\int_{v\cdot(x,y)=h,\ 0<x<y<1}K_v\,d\lambda\), using the primitive line measure of [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md). Define \(w(v)=\int_{\mathbb R}\Phi_v(h)\,dh=\int_{0<x<y<1}K_v\,dx\,dy\); the change of coordinates has determinant one. By simultaneous reflection of weights and coordinates, representatives may be evaluated at \((A,\pm B)\) with \(A\ge B\ge1\). When summing via such normalized directions use multiplicity two for \(A>B\) and one for \(A=B=1\) in each sign. Put \(D=A+B\). Direct line integration yields
\[
\begin{aligned}
 \Phi_+(h)&=\begin{cases}
 h/[2B^2D(D-h)],&0<h\le B,\\
 (D-h)/[2A^2Dh],& B<h<D,\\
 0,&\text{otherwise},
 \end{cases}\\
 \Phi_-(h)&=\begin{cases}
 (B+h)/(A^2B^2),&-B<h<0,\\
 0,&\text{otherwise}.
 \end{cases}
\end{aligned}
\]
For the plus sign, on \(Ax+By=h\) the measure is \(dy/A\), \(K_v=(y-x)/[h(D-h)]\), and the allowed \(y\) runs from \(h/D\) to \(\min(h/B,1)\). For the minus sign, on \(Ax-By=h<0\) it runs from \(-h/B\) to \(1\) and \(K_v=1/(AB)\). The \(h=0\) level is excluded by the strict sign, including when its intersection with the triangle has positive length.

Write \(D_v=\sum_{h\in\mathbb Z}\Phi_v(h)-w(v)\). The plus slice is unimodal with peak \(1/(2ABD)\). For a bounded variation compactly supported function, comparison on each unit interval with its left endpoint gives a quadrature error at most total variation, so \(|D_v|\le1/(ABD)\) there. The minus slice gives \(D_v=-1/(2A^2B)\) exactly. Thus \(\sum_v|D_v|<\infty\), by summing \(1/(A^2B)\), including multiplicities. The continuous averages are
\[
 w_+=\frac{\log(D/A)}{2B^2}+\frac{\log(D/B)}{2A^2}-\frac1{2AB},
 \qquad
 w_-=\frac1{2A^2}.
\]

For \(r<1\) the continuous approximation to \(B_b\) is \(bK_v\). The primitive sorted ensemble at prime \(b\) has \((b-1)(b-2)/2\) pairs. On each line \(v\cdot(x,y)=h\), a grid of step \(1/b\) in \(\lambda\) includes every admissible prime pair on the line. The sum of \(K_v\) along it differs from \(b\Phi_v(h)\) by \(O(1/(AB))\) since the function is affine or constant on its single allowed interval, bounded by \(1/(AB)\), with at most the endpoint jumps. Summing the grid errors over \(O(A+B)\) lines per direction and all \(\|v\|<\sqrt b\), then normalizing, costs
\[
 O\left(b^{-1}\sum_{1\le B\le A\le\sqrt b}(A+B)/(AB)\right)=o(1).
\]
The normalization relative error \(O(1/b)\) times the sum of the main terms is also \(o(1)\) (the explicit expressions for \(w(v)\) and \(D_v\) give \(O(\log b)\) by summing \(O((1+\log(A/B))/A^2)\)). Consequently the expected continuous cusp count is \(2\sum_{\|v\|<\sqrt b}\bigl(w(v)+D_v\bigr)+o(1)\).

## The harmonic constant

Set \(f(\theta_v)=\|v\|^2w(v)\), a function only of direction. The weighted angular identity of 3844 gives \(\int_0^\pi f(\theta)\,d\theta=2\) with unnormalized triangle measure. Alternatively integrate the displayed \(w_\pm\) in the coordinate \(u=B/A\), with the two reflected sectors of each sign. The elementary formulas show \(f=O(1+|\log u|)\), \(df/du=O(1/u)\) on \(0<u\le1\), in each sector: in the plus formula the singular \(1/u\) term of \(\log(1+u)/(2u^2)\) cancels \(1/(2u)\). The minus formula is smooth.

For the nonprimitive disk sum of \(f\), first sum over \(B\le \min(A,\sqrt{R^2-A^2})\) at fixed \(A\). Comparing to its \(u\)-integral costs \(O(\log(2A))\) per row, using the integrable logarithmic singularity in the first cell and integrating \(|df/du|\) elsewhere; the last fractional cell has the same bound. The outer integrand \(A\int_0^{\min(1,\sqrt{R^2-A^2}/A)} f(u)\,du\) has variation \(O(R)\) since the first factor increases while the bounded nonnegative second factor decreases. The \(A=B\) reflection boundary can be counted once instead of twice at cost \(O(R)\). This proves the nonprimitive disk sum \(R^2+O(R\log(2R))\). Möbius inversion gives
\[
 M(R):=\sum_{\substack{v\ {\rm primitive,\ unoriented}\\v_1v_2\ne0,\ \|v\|\le R}} f(\theta_v)
       =R^2/\zeta(2)+O(R\log^2(2R)).
\]
Indeed the errors sum as \(R\sum_{j\le R}\log(2R/j)/j\), and the omitted tail of \(\sum\mu(j)j^{-2}\) costs \(O(R)\). Partial summation gives the convergent renormalization
\[
 H_*=\frac1{\zeta(2)}+2\int_1^\infty
       \frac{M(R)-R^2/\zeta(2)}{R^3}\,dR,\qquad
 \sum_{\|v\|\le R}w(v)=\frac{2}{\zeta(2)}\log R+H_*+o(1).
\]
The same formula holds for strict rather than weak cutoff: the single-radius weighted mass divided by \(R^2\) is \(O(\log^2(2R)/R)\) by the displayed bound for \(M(R)\) and its left limit. At \(R=\sqrt b\), the averaged continuous cusp count is therefore \((2/\zeta(2))\log b+2H_*+2\sum_v D_v+o(1)\).

## Convergence of the corrections

Use the generic joint Haar limit of [3835](../fixed-degree-monomial-curve-betti-law-3835/theorem.md). Write \(G,B,r,\ell\) for the limiting generator count, strict split count, shortest length and angular length. Off measure-zero shortest ties and sign or rounding walls, the reduced basis and finite label tests defining \(B\) are locally stable, as are the Betti counts. Thus \((G_b,B_b)\) converges in law, and the uniform \(L^s\) bound for \(G_b-B_b\), \(1<s<2\), from [3862](../composite-all-low-moving-generator-tails-3862/theorem.md) gives \(\mathbb E(G_b-B_b)\to\mathbb E(G-B)\).

On the cusp the bounded rounding difference \(B_b-bK_v\) converges in expectation after multiplication by \({\bf 1}_{r<1}\). Its limiting expectation is zero: for \(r<1\) the reduced basis has a full uniform shear interval of length 1 in Haar measure, and the average count of translates of integers in an interval is its length. On \(r\ge1\) the only potentially unbounded part is an angular neighborhood of the axes because \(\ell\le(A^2+B^2)/(AB)\) away from these axes. The annular form of the arithmetic near-axis estimate in 3850 gives \(O(\eta(1+\log(1/\eta)))+o(1)\) for the expectation on \(B/A<\eta\): in its proof the harmonic radial sum now has endpoints in constant ratio, hence is \(O(1)\), not \(O(\log b)\). The bounded rounding contribution there vanishes by weak convergence and then \(\eta\downarrow0\). The limiting annulus is integrable by the same angular integral, and bounded convergence away from the axes completes \(\mathbb E[B_b{\bf 1}_{r\ge1}]\to\mathbb E[B{\bf 1}_{r\ge1}]\). This proves the second-order limit.

For an explicit constant, put \(c=2/\zeta(2)\) and \(X={\bf 1}_{r<1}\ell/r^2\) in the Haar model. The integrable graphical correction is \(\mathbb E(G-X)\) by the shear identity. The [sharp local law](../sharp-local-generator-law-3866/theorem.md) implies
\(\Pr(G\ge k)-c/k=O(\log(2k)/k^2)\), hence
\[
 \lim_{N\to\infty}\big(\mathbb E\min(G,N)-c\log N\big)
 =c\gamma+\sum_{k\ge1}(\Pr(G\ge k)-c/k)
\]
over integer \(N\), with \(\gamma\) Euler's constant. Also, cusp integration with density \(r\,dr\,d\theta\,d\tau/\zeta(2)\) gives
\[
 \lim_{N\to\infty}\big(\mathbb E\min(X,N)-c\log N\big)
   =\frac1{2\zeta(2)}\int_0^\pi
       \mathbb E_{x,y}[\ell(1-\log\ell)]\,d\theta .
\]
Here \(0\log0=0\); the radial integral for \(\ell\le N\) is \(\ell(1+\log(N/\ell))/2\), and is \(N/2\) otherwise. In a sector with \(u=B/A\), \(\ell\ll1/u\) pointwise and its weight average is \(O(1+|\log u|)\) by \(w_\pm\). Thus \(\ell|\log\ell|\) is integrable over angles and weights. The difference of the two truncated expectations converges to \(\mathbb E(G-X)\) by domination by \(|G-X|\). Finally
\[
\begin{aligned}
 C_{\rm pr}={}&2H_*+2\sum_v D_v+c\gamma
  +\sum_{k\ge1}\bigl(\Pr(G\ge k)-c/k\bigr)\\
 &-\frac1{2\zeta(2)}\int_0^\pi
             \mathbb E_{x,y}[\ell(1-\log\ell)]\,d\theta .
\end{aligned}
\]
Each survival here is one minus a finite atom sum via 3856. This formula is absolutely convergent without needing a numerical estimation of the nonsplit expectation.

**Reproduction.** Run `node check-prime-mean-lines.cjs` for exact rational line geometry, slice variation and the opposite-sign quadrature correction, and exact cusp uniqueness at small prime degrees. Root replay covered 223,830 exact lines and 14,065 curves at small prime degrees; an independent replay checked 44,503 signed levels with a different fixture range. The proof and normalization were audited independently, including the equality of the strict-split count used in 3862 and the one used here. The checks do not replace the asymptotic estimates. Roberts's [2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) anticipated logarithmic leading growth; neither that conjecture nor the established all-degree leading equivalent determines the new constant term. The [Li–Roberts slides](https://www.math.unl.edu/~bharbourne1/slides/aggcaSS/roberts.pdf) discuss prime-degree estimates for surrounding Hilbert segments and the logarithmic heuristic; targeted research did not locate this renormalized constant for the actual minimal equations. No priority claim is made. No claim of external review or numerical evaluation.
