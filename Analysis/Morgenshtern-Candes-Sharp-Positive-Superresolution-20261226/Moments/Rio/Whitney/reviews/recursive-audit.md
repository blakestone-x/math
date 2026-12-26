# Independent test of the proposed scalar Whitney extension

I attempted to break the Bellman induction, in particular its factorial dependence, infimum over potentially discontinuously chosen corrections, and subunit terminal exponents. The proposed argument passes with the estimates below. These details are an independent reconstruction from the statement in paper.tex and the short proof outline, before seeing the proof sources.

## Quantitative induction

Use a generic exponent \(q>0\), including arbitrarily small last exponents. Set \(R=q+1,\ u_a(x)=(1+|x-a|^2)^{1/2},\ w_a=u_a^q,\ M_q=A^{q+1}/\Gamma(q+1)\) with large absolute \(A\). A stable induction target on the unit scale is
\[
 |G-P_a|\le M_q w_a,\quad
 -M_q R^2 w_a I\ \le D^2(G-P_a)\le M_q R^2 w_a I. \tag{I}
\]
The Hessian inequalities here are distributional quadratic form inequalities. One can take \(G\in C^{1,1}_{\rm loc}\) and consequently \(|D(G-P_a)|\le C R M_q w_a\) by Taylor on a line of length \(1/R\). I use an extra factor \(A\) in \(A^{q+1}\) since the induction can terminate at \(q\) arbitrarily close to zero, where \(C^q\) would not absorb a fixed absolute loss. At the final exponent \(p>2\) this only enlarges the absolute base.

For \(j=0,1,2\) (zero differences when \(j\) exceeds the polynomial degree), Taylor expansion about \(a\) gives
\[
 \|D^j(P_b-P_a)(x)\|
 \le \frac{C^{q+1} R^j}{\Gamma(q+1)}(w_a+w_b)(x).
\]
Indeed a Taylor summand indexed by \(i=j,\ldots,\lceil q\rceil-1\) has numerator \(|a-b|^{q-i}|x-a|^{i-j}\le 2^q\max(w_a,w_b)\), and the factorial ratio \(\Gamma(q+1)/(\Gamma(q-i+1)(i-j)!)\) is at most \(R^j\binom{\lceil q\rceil-j}{i-j}\). Furthermore
\[
 |\nabla\log w_a|\le q,\qquad
 \|D^2w_a\|\le C R^2 w_a.
\]
Thus \(w_a(x+e)\le e^{q|e|}w_a(x)\) and \(\operatorname{Av}_{\pm}w_a(x\pm hv)\le(1+C_*R^2h^2) w_a(x)\) for every unit \(v,\ h\le1/R\). The shift estimate with the quadratic, rather than linear, error is important.

Take \(U=\inf_b(P_b+D^{q+1}w_b/\Gamma(q+1))\) with a fixed \(D\ge 2C\). The penalty dominates the negative part from the Taylor comparison, uniformly also for \(q\downarrow0\). Thus the absolute value error is at most \(C_1^{q+1} w_a/\Gamma(q+1)\). At an optimizing index \(b\), comparison with the term \(a\) gives \(w_b(x)\le 3w_a(x)\). Existence follows from coercivity relative to \(P_a\) and continuity of the coefficients on \(E\) (the Taylor comparison at fixed \(x\) before applying rough bounds shows continuity as \(a,b\) tend to the same point). The same estimates hold with a limiting argument for near minimizers. For every \(|e|\le1/R\), apply the same index at \(x\pm e\) to obtain
\[
 \Delta_e(U-P_a)(x)\le C_1^{q+1} R^2 w_a(x)|e|^2/\Gamma(q+1), \qquad
 \Delta_e T(x)=T(x+e)+T(x-e)-2T(x).
\]
Uniform local upper bounds on the gradients of the active terms give local continuity. No dimension dependence or differentiation of the optimizing index is involved. For \(0<q\le1\), using \(D^{q+1}\) rather than \(D^q\) avoids any concern over a weak penalty at the end of the induction.

## The iteration

For \(q>2\), use (I) at exponent \(q-2\) on the field \(D_v^2P_b\), separately for each unit \(v\). These fields satisfy all Whitney assumptions with exponent \(q-2\) exactly. Denote the resulting functions by \(H_v\), and put \(H_v=0\) if \(q\le2\). Let \(R_{a,v}=H_v-D_v^2P_a\). They satisfy
\[
 |R_{a,v}|\le A^{-2}R^2 M_q w_a,\qquad
 \|D^2 R_{a,v}\|\le A^{-2}R^4 M_q w_a .
\]
The factor \(q(q-1)=\Gamma(q+1)/\Gamma(q-1)\) is paid once. For \(|e|\le1/R\) this implies a two-sided bound \(C A^{-2}R^4 M_q w_a(x)|e|^2\) on \(\Delta_e R_{a,v}(x+t h v)\) for \(|t|\le1\), with \(C\) absolute. Local Lipschitz norms of all \(H_v\) are bounded on compacts uniformly in \(v\): use the induction's first derivative bound against fixed \(D_v^2P_a\). No dependence continuously or measurably on \(v\) is necessary. The infimum below is over functions equicontinuous in \(x\), and there is no integration in \(v\).

Set \(\lambda=L R^2,\ L\ge 2C_*+2,\ \rho=\lambda h^2<1/2\). Let \(\mathcal A_{h,v}F(x)\) be the mean of \(F(x\pm hv)\), and write \(I_{h,v}H(x)=\int_{-1}^1(1-|t|)H(x+thv)\,dt\). Use
\[
 \mathcal T F=\rho U+(1-\rho)\inf_{|v|=1}
              \big(\mathcal A_{h,v} F-\tfrac12h^2 I_{h,v}H_v\big).
\]
Subtracting \(P_a\) replaces \(U,F,H_v\) by \(U-P_a,F-P_a,R_{a,v}\) since the second-difference Taylor formula has the exact mass-one triangular weight and the factor \(1/2\). To see contraction, use \(\sup|F-P_a|/w_a\) for one fixed \(a\). The factor
\((1-\rho)(1+C_*R^2h^2)\le1-\rho/2\)
holds uniformly. Weighted continuous functions form a Banach space. Continuity after applying \(\mathcal T\) follows from equicontinuity in \(x\) on each compact, using that all shifts lie in a common compact neighborhood.

Start with \(U\). Both bounds
\[
 |F-P_a|\le \eta M_q w_a,\qquad
 \Delta_e(F-P_a)(x)\le \eta M_q R^2 w_a(x)|e|^2\qquad (|e|\le 1/R)
\]
are invariant for all \(a\) simultaneously, with \(\eta>0\) a sufficiently small absolute constant chosen below. For each inequality the normalized bound after one iteration is at most
\[
 (1-\rho/2)\eta+\rho(C_1/A)^{q+1}+C A^{-2}R^2 h^2.
\]
For the second inequality choose the same near-minimizing direction at \(x+e\) and \(x-e\) as at \(x\), then send the optimization error to zero. In both inequalities choose \(A\) after \(L,\eta\). The number of iterations and the depth of the recursion therefore introduce no additional losses. In particular, a naive estimate with \(R^2\) at each induction level would lose the advertised factorial dependence.

For the fixed point \(F_h\), the infimum is at most the value at any given \(v\). Rearranging gives
\[
 \Delta_{hv}(F_h-P_a)
 \ \ge\ \frac{2\rho}{1-\rho}(F_h-U)+h^2 I_{h,v}R_{a,v}
 \ \ge\ -(8L\eta+C A^{-2})M_q R^2 w_a h^2.
\]
The term \(8L\eta\) is why it helps to prove the stronger invariant with small \(\eta\). Choose \(\eta\le1/(32L)\), then \(A\) sufficiently large for (I), independent of \(q,d\). This also verifies the lower-bound sign.

The uniform local upper second differences at all small scales and uniform local boundedness imply compact equicontinuity. On each small ball subtract a fixed quadratic giving midpoint concavity, and use the slope bounds for a bounded concave function on an interior concentric ball. Take a locally uniformly converging subsequence as \(h\downarrow0\). One must not pass to a limit of divided pointwise differences by mere uniform convergence. Test instead against a compactly supported smooth nonnegative function, moving the difference onto the test by translation. The one available lower step \(h v\) then suffices, in every direction. The upper inequality passes the same way. This proves (I) for the limit simultaneously for all \(a,v\), since the subsequence was chosen solely for local uniform convergence. Mollification on larger compact sets gives local Hessian bounds on the mollifications in operator norm (symmetric Hessians), and uniform values yield local gradient bounds. Local compactness gives \(C^{1,1}_{\rm loc}\) regularity. A line step of length \(1/R\) against \(P_a\), using comparability of \(w_a\) along the step, gives the stated first derivative estimate.

## Final extension estimates

Rescale (I) on the field \(t^{-p}P_a(t\cdot)\) over \(t^{-1}E\), then multiply back by \(t^p\). For \(|x-a|\le C_2 t\), where \(C_2\) is any fixed absolute number, the errors at orders \(0,1,2\) are bounded by \(C^p t^{p-j}/\Gamma(p+1)\). The rough Hessian bound at order two suffices. Dependence of these choices on \(t\) can be arbitrary because only dyadic scales enter.

For convolution use the compact probability kernel of Rio/cutoff.tex, mollified by a compact smooth probability and rescaled by a fixed factor to give radius one. This preliminary mollification is essential if one wants smoothness of all orders off the closed set, whereas the original compact polynomial kernel has only finitely many differentiability orders. The \(j\)-th mixed derivative \(L^1\) bound \((C B)^j\), \(1\le j\le m+1\), persists. A signed sum of \(m+1\) dilations of this same kernel at \(r_i=1/2+i/(2m)\), \(0\le i\le m\), with Lagrange coefficients for evaluation at zero, reproduces all polynomials of degree \(m\). Indeed convolution against each such polynomial is a polynomial of the dilation parameter, with value at zero equal to the original polynomial. Sum of absolute weights is at most \((4m)^m/m!\le(4e)^m\). The construction has no factor depending on dimension besides \(B\).

Convolving the rough function at scale \(t\) with this signed kernel dilated by \(t\) gives \(G_t\) with
\[
 \|D^j(G_t-P_a)(x)\|\le
 \frac{C^p B^{(j-2)_+} t^{p-j}}{\Gamma(p+1)}\quad (0\le j\le m+1,\ |x-a|\le 4t).
\]
For \(j\ge2\), two derivatives fall on the rough approximation, and only \(j-2\) hit the kernel. Bounds on two directional derivatives suffice by the Hessian operator norm. The reproducing identity applies before differentiating.

Take \(H_t=1\) when \(\operatorname{dist}(\cdot,E)\le t\), zero for distances \(\ge2t\), using the Rio cutoff with \(h=t\) and \(A=\{\operatorname{dist}\le t\}\). Let \(\psi_t=H_{2t}-H_t\). This is nonnegative with support including derivative supports in \(t\le\operatorname{dist}\le4t\). The sum over dyadic \(t\) is one on the complement of \(E\) and locally finite there. For \(f=\sum_t\psi_tG_t\) off \(E\), choose \(a\) nearest to \(x\) and \(\delta=\operatorname{dist}(x,E)\). Differentiating after subtracting \(P_a\) yields
\[
 \|D^j(f-P_a)(x)\|\le \frac{C^p B^{(j-2)_+} \delta^{p-j}}{\Gamma(p+1)}
            \quad(0\le j\le m+1).\tag{II}
\]
The product bound uses \((l-2)_++(j-l-2)_+\le(j-2)_+\) and \(\sum_l\binom jl=2^j\). For arbitrary \(a\in E\) and \(0\le j\le m\), (II) holds with \(|x-a|\) replacing \(\delta\), by Taylor comparison with the nearest polynomial. Here the ratio \(R^j\) from Taylor is bounded by \(C^p B^{(j-2)_+}\) since \(p^2\le C^p\). The same estimate holds on \(E\) for \(F_j(x)=D^jP_x(x)\). Consequently the extended derivatives are continuous on \(E\) and, for \(j<m\), their difference from \(D^jP_a\) at \(x\to a\) is \(O(|x-a|^{p-j})=o(|x-a|)\). This proves the claimed Taylor jets and \(C^m\) regularity, including the integer endpoint.

At \(j=m\) the comparison polynomial derivative is constant. For \(h=|x-y|\) and \(\delta\le2h\) compare both points to one polynomial nearest \(x\), using (II) with arbitrary \(a\). Otherwise \(h<\delta/2\), and comparing values to the same polynomial gives bound \(C^p B^{m-2}\delta^\alpha/\Gamma(p+1)\). Integrating (II) at order \(m+1\) along the segment gives bound \(C^p B^{m-1} h\delta^{\alpha-1}/\Gamma(p+1)\). The minimum is bounded by the geometric product with weights \(1-\alpha,\alpha\), yielding \(C^p B^{p-2} h^\alpha/\Gamma(p+1)\), with no blowup as \(\alpha\downarrow0\) or \(\alpha\uparrow1\). In the first, far case \(B^{m-2}\le B^{p-2}\). No nearest-point uniqueness is needed.

## Lower bound and scope

Use the Rio lower product witnesses of two finitely supported probabilities \(\mu,\nu\) agreeing on moments through \(m\), with mutual support distance \(D>0\) and \(D^p/\zeta_p(\mu,\nu)\ge c^p B^{p-2}\). The product argument gives this separation ratio directly by testing restrictions to a single block and telescoping; for \(d<p\) use the line witness. Assign constants \(D^p/\Gamma(p+1)\) and zero at the two supports, with every positive derivative zero. The assumptions follow immediately. Pairing the extension with the probabilities proves \(L(d,p)\ge c^p B^{p-2}/\Gamma(p+1)\). In the line case the lower product proof gives \(\Gamma(p+1)/C^p\), sufficient since \(p^{p-2}\le C^p\Gamma(p+1)\).

The least possible bound can safely be defined as an infimum. If attainment is desired, anchor at one prescribed jet to bound the derivatives on compact sets and take locally uniform limits through order \(m\) of a minimizing sequence. This observation need not assert off-set smoothness for a minimizing extension. The constructed upper bound itself is smooth off \(E\).

I see no reliance on a matrix-valued extension theorem, no hidden factor in the number of directions, and no iteration of dimension-dependent smoothing. The potentially dangerous points are the terminal small exponent, exact triangular mass, the new \(L\) factor in the fixed-point lower bound, and passing the single-scale lower difference to distributions. All are resolved by the estimates above.

## Source audit following the independent derivation

The full manuscript bellman.tex (8880 bytes) uses a recurrence \(M(q)=C_4(C_2^{q+1}+M(q-2))\) instead of my fixed large base with \(\eta\). This is valid and simpler. With \(N=2C_2^{q+1}+2 e M(q-2)\), the invariant upper estimates need \(\theta N/2\) to dominate \(\theta C_2^{q+1}+e h^2 l^2 M(q-2)\). They do since \(\theta=4 C_1 l^2 h^2\). The lower step consumes an absolute multiple of \(l^2 N\) precisely once per pass and only in the Hessian bound. The triangular integral's factor \(1/2\) is correctly included within \(J_{h,v}\). The independent distributional infimum argument in the manuscript works, including the weight localization at the cap \(30\), since \(3 e^2<30\). No attainment of the directional infimum, measurable choice, or continuity of \(H_v\) in \(v\) is used. The weighted fixed-point limit is continuous by local uniform convergence of the iterates. Testing the lower bound against a nonnegative function of compact support places the divided difference on that test and recovers the required one-half. The distinction between \(M(q)\) and the Hessian constant \(l^2M(q)\) closes the induction.

The smooth.tex proof uses the mollified seed and exact Lagrange spacing from the reconstruction. I verified the coefficient of the leading monomial in \(P_j\) by comparing the highest pure \(x_1\) power of \(\partial_1^j w_l\) and \(P_jw_{l-j}\). The integration-by-parts term is purely constant after \(j\) derivatives. The mixed estimate from polarization, support plateaus including all derivatives, and dilation factors independent of dimension all check. In the radius-one argument \(1+(4+1)^2=26\) as required.

The glue.tex proof uses \(\{\rho\ge t\}\) at width \(t/4\), so its relevant scales satisfy \(3t/4\le\rho\le2t\). Each local estimate may then use sites at distance up to \(2\rho\), and the cutoff derivative estimates absorb \(4^j\). The continuity step can use qualitative \(C_{p,d}\) as stated, because the quantitative \(J_m\) bound is subsequently reproved directly with two nearest sites. In particular the segment argument only needs a nearest site locally and does not differentiate the nearest-point selection. The absorption \(\Gamma(p+1)\le C^p B^{m-2}\) holds by Stirling and \(p^{p-m+2}\le p^3\), which is harmless after increasing \(C\). The treatment of \(\alpha=1\) is valid.

## A simplification eliminating recursion entirely

There is a shorter argument. Only the **upper** Hessian of the signed correction is ever used in the invariant. Its sign in the iteration is negative. Apply the already proved one-sided infimum estimate at exponent \(q-2\) on the field \(-\partial_v^2 P_a\), if \(q>2\), and write \(-H_v\) for this upper obstacle. Set \(H_v=0\) for \(0<q\le2\). For the residual \(R_v=H_v-\partial_v^2P_a\), the existing lemma then yields
\[
 |R_v|\le \frac{C_2^{q-1}l^2}{G_q} w_a,\qquad
 D^2(-R_v)\le\frac{C_2^{q-1}l^2}{G_q}w_a I.
\]
The second inequality is precisely what is needed for the **upper** bound under \(-J_{h,v}R_v\). The lower Hessian argument only uses the absolute value of \(R_v\). Thus correction functions need be continuous and locally semiconvex only. No inductive argument is necessary. The iteration in the draft works with \(M(q-2)\) replaced by \(C_2^{q-1}\); even the distinction between the value and upper Hessian budgets may be omitted at a cost of an absolute exponential factor since one only ever performs a single stage. No singular constants at \(q=2\) are introduced.

A further version avoids the triangular integration as well. The polynomial comparison proof for orders \(j=0,1,2\) works identically for each \(j\le4\), with the factor \(l^4\) absorbed into the absolute exponential once. Define \(\delta_{h,v}=A_{h,v}-I\) and put
\[
 S_{h,v}(x)=\inf_{b\in E}\left\{-\delta_{h,v}P_b(x)/h^2+
                                          D^{q+1}w_b(x)/G_q\right\}.
\]
For \(0<h\le1/l\) the differences of the fields \(Q_b=-\delta_{h,v}P_b/h^2\), and their Hessian differences, obey the same polynomial comparison with \(C^{q+1}(w_a+w_b)/G_q\), by averaging derivatives of orders two and four on the shifted segment. The proof of the upper obstacle lemma uses only this comparison, so it gives the same absolute and one-sided upper Hessian bounds on \(S_{h,v}-Q_a\), uniformly in \(h,v\). Iterate with \(A_{h,v}f+h^2S_{h,v}\). Subtraction of any \(P_a\) remains exact. Both absolute and upper Hessian bounds are invariant with a common \(C^{q+1}/G_q\) since the residual is multiplied by \(h^2\). The lower step costs \(l^2\), absorbed once at the conclusion. This alternative likewise has no dependence on the dimension, but the preceding choice via \(-H_v\) requires fewer changes to the original proof.
