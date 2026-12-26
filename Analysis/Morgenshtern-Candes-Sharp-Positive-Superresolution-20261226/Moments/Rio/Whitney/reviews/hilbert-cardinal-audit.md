# Independent audit of scalar second-order extension on arbitrary Hilbert spaces

26 December 2026. The first section records an independent analysis before opening the proposed transfinite proof.

## Independent challenge and route to proof

The most serious obstacles to removing separability are accumulation at limit ordinals, the possibility of Hessian constants increasing at every step in a transfinite induction, and the countability of the error budget in patching. I tested the following route around all three. It supports the main assertion on first principles, subject to the detailed audit below.

For a scalar function with gradient Lipschitz constant one on a ball at the origin, choose an increasing continuous resolution of closed subspaces invariant under the gradient on that ball. At each successor step add a coordinate and close under the gradients of the dense subsets of the resulting subspace by countably many enlargements. Continuity gives invariance on the closure. Up to index \(\xi\) the density can be kept at most \(\max(\aleph_0,|\xi|)\), which is strictly smaller than the ambient uncountable initial cardinal even for a singular cardinal. Let \(P_i\) be the projections, \(Q_i=I-P_i\), and \(s_i=\|Q_i x\|^2\). The value error upon projecting the input onto the next subspace is at most \(s_{i+1}/2\) by Taylor at the projected point and invariance. The gradient error is at most \(\sqrt{s_{i+1}}\). The exact factor \(1/2\) is useful below.

For a decreasing smooth scalar cutoff \(\eta\), take weights \(\phi_i=\eta(s_{i+1})-\eta(s_i)\), including the initial projection with its own weight. These need not be locally finite. However \((\phi_i)\) is an \(\ell_1\)-valued smooth map, using \(s_i-s_{i+1}=\|(P_{i+1}-P_i)x\|^2\) as an \(\ell_1\)-valued quadratic and expressing the remaining factor by averaging \(-\eta'\) as an \(\ell_\infty\)-valued map. For a family \(G_i\) with locally uniform value, gradient and Hessian bounds, the sum \(\sum_i\phi_iG_i\) is \(C^2\). The second derivatives of the individual \(G_i\) need no common modulus of continuity. The sum with two derivatives on \(G_i\) is operator-norm convergent by the fixed \(\ell_1\) weights, hence continuous by finite truncation at the base point and continuity of the weight map in \(\ell_1\). Terms with a derivative on the weight only use the uniformly continuous first derivatives and values in \(\ell_\infty\). Fréchet differentiation of the first derivative uses the same finite truncation of the fixed weights against uniformly bounded first-order remainders for the gradients.

An additive constant loss on the Hessian at every inductive stage would be fatal. Instead I considered a logarithmic transition of length \(A\) for the weights, between \(0<a<b\), \(A=\log(b/a)\gg1\), with \(w=-\eta'\) essentially \(1/(As)\) on the inner range and smoothly cut off at the ends. Then \(|w^{(j)}(s)|\le C/[A\max(a,s)^{1+j}]\) for \(j=0,1,2\), and \(\int|(sw(s))'|\,ds\le C/A\). Use approximants on the projected spaces at additional uniform value and derivative errors arbitrarily small compared to \(a,\sqrt a\).

In a fixed unit direction \(e\), put \(x_i=(P_{i+1}-P_i)x,\ e_i=(P_{i+1}-P_i)e,\ B_i=\langle Q_ix,e\rangle,\ C_i=\|Q_i e\|^2,\ \Delta_i=s_i-s_{i+1}\). The delicate part of the second derivative of the weight is \(2(w(s_i)C_i-w(s_{i+1})C_{i+1})\). After multiplication by the sharp value error \(s_{i+1}/2\), the term from \(C_i-C_{i+1}=\|e_i\|^2\) sums to \(O(1/A)\). The other term is at most
\[
 C_{i+1}\left(\phi_i+
     \int_{s_{i+1}}^{s_i}|(s w(s))'|\,ds\right)
\]
because \(s_{i+1}|w(s_i)-w(s_{i+1})|\le\int_{s_{i+1}}^{s_i}s|w'(s)|\,ds\). The main term just fills the missing Hessian direction left by \(\|P_{i+1}e\|^2=1-C_{i+1}\). Ignoring the projection gain here would cause constant blow-up.

The remaining first and second derivatives involving \(B_i\) should be small by the tail Hardy bound
\[
 \sum_{s_i>0}\Delta_i |B_i|^2/s_i^2\lesssim 1.
\]
For \(\Delta_i>0\), take \(\psi=\|e_i\|/\sqrt{\Delta_i}\) on \((s_{i+1},s_i]\). Then \(|B_i|\le\int_0^{s_i}\psi\), and \(\|\psi\|_2\le1\). To pass from sampled averages to the integral Hardy inequality use \(\int_0^{s_i}\psi\le\int_0^s\psi+\sqrt{\Delta_i}\|e_i\|\) on each interval. Thus \(\sum_i\Delta_i |B_i|^2/s_i^2\le 2\int_0^\infty(\int_0^s\psi/s)^2 ds+2\sum_i\|e_i\|^2\). With \(\sum_i\Delta_i/\max(s_i,a)\lesssim1+A\) over active intervals, Cauchy–Schwarz gives an \(O(A^{-1/2})\) cost for terms with one differentiated weight. A single interval jumping across either transition endpoint is handled by the same integral formulas or separately by the derivative bounds. These estimates suggest that a near-isometric smoothing bound, with any prescribed slack, is a reasonable inductive statement. They do not require that numerical slack to be fixed recursively at every level.

For patching over nonseparable \(\ell_2(\Gamma)\), well-order an open cover \((U_\gamma)\). At stage \(n\) take points with \(\operatorname{dist}(x,H\setminus U_\gamma)\ge4/n\) and \(\operatorname{dist}(x,H\setminus U_\beta)\le1/n\) at every earlier \(\beta\). Distinct such cores are \(3/n\)-separated by the 1-Lipschitz distance functions. Every point is covered at some stage by its first containing open set. Use cutoffs on neighborhoods of radius \(1/n\), then a countable sequence of products over stages. Only one index per stage can intervene locally and its derivatives admit stage-dependent bounds. The scalar residual can be smoothed to individually small prescribed tolerances summable over stages. This avoids assuming a countable cover or silently summing a fixed budget over uncountably many indices.

## Audit of the proposed proof

I checked lines 1–135 of the independent supplement `hilbert-cardinal.md` with SHA-256 `553f089e1a45e31e1d1fafb34c589c1150f352ed63066df8c3b4b37b30d8e6f0`, against the separable proof in the Whitney manuscript. The optional refinement of the constant lies outside this report.

**Verdict.** I find no gap in the main argument. It gives a scalar, twice continuously Fréchet differentiable extension in arbitrary Hilbert dimension under the local second-order Whitney condition. In particular the continuity of the Hessian is in operator norm. No uniform continuity of the Hessian is needed. The proof gives no higher regularity off the closed set at arbitrary density.

### Lines 7–25. Induction and invariant spaces

* The base case in the manuscript states a factor-two domain margin. Its proof works unchanged with \(0<r<R\). The initial compactness argument applies to the projected closed radius \(r\) ball in each finite-dimensional projection. The convolution radius can be chosen arbitrarily small below \(R-r\), and no derivative estimate worsens with the margin. Normalize the affine term before starting the induction. The normalized function and its gradient are bounded by \(r^2/2\) and \(r\) on the output ball.
* Invariance holds on the open input ball at every stage. At any countable closure or limit stage, an approximating sequence from earlier stages for a point in the open ball eventually stays in the ball. The continuity of the gradient then suffices. At a successor write \(\lambda=\max(\aleph_0,|\xi+1|)\). Use rational spans and at most \(\lambda\) gradients at each of countably many steps. At a limit the union of at most \(|\xi|\) dense sets of size at most \(\max(\aleph_0,|\xi|)\) has size at most that same cardinal. This explicit bound handles singular \(\kappa\). Every successor \(\xi+1\) used for a projected approximant is strictly below the initial ordinal of the uncountable \(\kappa\).
* Nested orthogonal projections onto closed subspaces converge strongly from below to the projection onto the closed union. One can first test this on the union and its orthogonal complement. Thus the orthogonal blocks exhaust the space. For every fixed \(x,v\), only countably many blocks act on either vector, the squared increments telescope, and the mixed increments are absolutely summable by Cauchy–Schwarz. No norm continuity of the resolution in the ordinal parameter is required.

### Lines 27–74. Derivative estimates

* The density integrates to one by \(u=\log(s/A)/M\), and \(s\rho'=-\rho+\psi'(u)/(M^2s)\). The exact coefficient one in (3) is valid. The intervals have disjoint interiors and total finite lengths below \(a_0\) equal to \(a_0\). The additional upper interval accounts for all remaining mass. Repeated endpoints are allowed. Signs and factors in the two derivatives follow from \(\Phi'=-\rho\), \(D_va=2b\), \(D_vb=c\).
* On a positive-length step, \(\int z^2\) contributes \(\langle B_\xi x,B_\xi v\rangle^2/\|B_\xi x\|^2\le\|B_\xi v\|^2\). Successor and limit endpoints are interpolated by the primitive \(b\) since each increment is exactly \(\langle B_\xi x,B_\xi v\rangle\). Repeated endpoints have identical \(b\) and can have different \(c\). The initial upper interval has constant \(b\). The primitive is locally absolutely continuous. Integration by parts on \([\epsilon,R']\) gives
\[
  \int_\epsilon^{R'} b^2/s^2
  = b(\epsilon)^2/\epsilon-b(R')^2/R'+2\int_\epsilon^{R'} bz/s .
\]
The first term tends to zero by absolute continuity of the integral of \(z^2\), and the nonpositive term can be discarded. Cauchy–Schwarz on the truncated interval and passage to the limit yield the stated bound \(4\).
* Replacing \(\sqrt{a_i^-}\) by \(\sqrt s\) inside the variation integral and \(a_i^-\) by \(s\) in the second one is legitimate. The first estimate uses \(\|s^{-1/2}\|_{L^2(A,B)}=\sqrt M\), the second uses \(\|b/s\|_2\le2\) and \(\|z\|_2\le1\). Intervals crossing either or both ends of the support are included in these estimates.
* In the \(c\) estimate the discrete increment costs at most \((C/M)\sum_\xi\|B_\xi v\|^2\) since \(a_i^-\le a_i^+\). In particular a zero-length step with \(B_\xi x=0\) and \(B_\xi v\ne0\) may have a nonzero second weight derivative. The estimate correctly keeps that contribution. The initial option only has the variation term. By (3) the variation part costs at most \(\sum_i w_i c_i^-+C M^{-2}\log(B/A)\). The unweighted bounds (5) follow by using \(1/\sqrt A\) and \(1/A\) in the integrands and \(\rho\le C/(MA)\) on the discrete increments. Dividing a weighted estimate by the lower endpoint of an interval would be invalid when it is zero. The integral proof avoids this.
* At the origin the initial option has all the weight and all derivatives of the weights vanish. If \(x\) has finite or countable block support and \(v\) is supported off those blocks, the discrete \(c\) term is the only new second-derivative effect. Both extreme tests therefore agree with (4)–(5).

### Lines 76–104. Closing the estimate

Invariance means that the restricted gradient of \(f\) at \(P_i^-x\), included into the full space, agrees with the full gradient there. It annihilates \(Q_i^- x\), where \(Q_i^-=I-P_i^-\). Taylor's inequality for a gradient with Lipschitz constant one then gives the sharp \(a_i^-/2\) and the gradient comparison gives \(\sqrt{a_i^-}\). The inequalities also hold for the initial zero approximant. The second derivative pulls back by two copies of the projection, giving the exact projection gain \(1-c_i^-\). Normalization and (6) give uniform bounds through order two for the projected approximants.

The cancellation of \(f,Df\) uses just the first and second derivatives of the identity \(\sum w_i=1\). It never differentiates \(Df\). The cross term has cost at most \(C/\sqrt M+C\tau/\sqrt A\). The part with \(4\delta_i(\rho' b^2)\) has cost \(C/M+C\tau/A\). The part with \(2\delta_i(\rho c)\) has cost
\[
    \sum_i w_i c_i^-+C/M+C\tau/A
\]
because \(2\cdot(1/2)=1\). Together with the pulled-back Hessians this gives (1) by \(C_0\ge1\). The scalar symmetric Hessian norm equals the supremum on unit diagonal arguments by real polarization. The gradient estimate follows from \(a_i^-\le\sqrt B\sqrt{a_i^-}\) on active steps. The order of choices \(M,B,A,\tau\) permits simultaneous control of all three errors. The assertion being inducted on is for every positive tolerance with the same \(C_0\). In particular one may choose a smaller tolerance in every subspace, even at cardinals admitting arbitrarily long finite chains of smaller cardinals.

### Lines 105–118. Differentiation of an uncountable sum

Factoring each weight as \(\|B_\xi x\|^2 h_\xi(x)\) is an exact integration of \(\rho\), including at zero increments. The \(h_\xi\) have common derivative bounds through order two for fixed parameters because the projections are contractions, \(r\) is finite, and the cutoff derivatives are bounded. Thus the functions \(k_\xi=h_\xi g_\xi\) satisfy the asserted bounds.

For each fixed pair of test vectors the diagonal bilinear series is absolutely convergent by Cauchy–Schwarz and bounded in norm by \(2\sup|k_\xi|\). Differences of the diagonal forms are bounded by \(2\sup_\xi|k_\xi(y)-k_\xi(x)|\), which tends to zero by the uniform gradient bound. The series need not converge in operator norm under finite truncation. For example, \(k_\xi=1\) gives a multiple of the identity. The proof explicitly avoids that false inference.

The remaining Hessian contributions are
\[
 2\langle B_\xi x,B_\xi v\rangle Dk_\xi(x)[w]
 +2\langle B_\xi x,B_\xi w\rangle Dk_\xi(x)[v]
 +\|B_\xi x\|^2D^2 k_\xi(x)[v,w].
\]
On any omitted family the first two terms cost at most \(C(\sum\|B_\xi x\|^2)^{1/2}\) in operator norm, and the third at most \(C\sum\|B_\xi x\|^2\). The same bounds apply to the value and gradient upon enlarging \(C\). Choose a finite retained set at \(x\), then the square root of the omitted mass at \(y\) is at most its value at \(x\) plus \(\|x-y\|\). This proves continuity without a common modulus for the Hessians.

On a finite-dimensional affine slice choose the anchor and an orthonormal basis of its directions. Only countably many blocks can act on these finitely many vectors. A common finite truncation on those vectors handles all compact subsets and all unit test directions in the slice, including the diagonal Hessian term. Consequently the restriction is twice classically differentiable with the claimed derivatives. For clarity, if the formal first and second derivatives are \(L(x)\), \(B(x)\), the line and two-direction restrictions give
\[
 \begin{split}
 g(x+h)-g(x)&=\int_0^1 L(x+th)[h]\,dt,\\
 (L(x+h)-L(x))[v]&=\int_0^1 B(x+th)[h,v]\,dt .
 \end{split}
\]
The norm continuity already proved makes the remainders after subtraction of \(L(x)[h]\) and \(B(x)[h,v]\) respectively \(o(\|h\|)\), uniformly for \(\|v\|\le1\) in the second line. This justifies the full Fréchet conclusion. Application to \(k_\xi=h_\xi\) alone is valid as well.

### Lines 120–135. Localization

* The fixed-scale construction and its planar test are independent of density. The Lasry–Lions cutoff argument uses a bounded \(C^{1,1}\) scalar function and fixed clipping. After rescaling by a gradient Lipschitz bound (handling affine data exactly), (1) suffices for the two derivative bounds. Patching width-one cutoffs with the shells \(Y_j-Y_{j-1}\) has bounded overlap and preserves both plateaus. The norm is smooth off the origin, has gradient norm one there, and Hessian norm at most \(1/\|x\|\). Each transition occurs at radius at least one. All products extend by zero across their outer defining ball. Rescaling handles other widths.
* Given an open cover of any open subset, least-index containment and distance to the complement give the core cover. For an earlier index \(\gamma\), its complement-distance is \(1\)-Lipschitz when the complement is nonempty. Therefore its own core and every later core at the same level are \(2/n\)-separated. If the complement is empty every later core is empty. Thickening by \(1/(8n)\) and clipping at width \(1/(4n)\) gives the required plateau and support. The \(1/n\) separation implies local finiteness within each level even without local compactness.
* Each \(Z_n\) is \(C^2\) with values in \([0,1]\). The product telescopes to one locally after some finite level since some \(Z_n=1\) on a neighborhood. At most one index per level contributes locally. The first derivative product bound uses \(\sum_{j\le n}j\le Cn^2\), and the second uses \(\sum_{j\le n}j^2+(\sum_{j\le n}j)^2\le Cn^4\). All supports lie a positive distance inside the corresponding cover members.
* For residual smoothing, a contributing anchor lies within \(6t\) of \(x\), hence within \(10t\) of any comparison site \(a\) in the \(4t\) ball. The original estimates with \(11t\) still apply. The weighted Hessian terms on the approximants cost \(C u_t(a)\) by comparability and the partition identity. Terms with a differentiated weight use the pointwise common value or gradient of \(F_t\) to subtract. Their total costs at orders one and two are at most \(C\sum_n n^4 2^{-n}t^{3-j}\), which fits \(Ct^{2-j}u_t(a)\) since \(t\le1\) and \(u_t(a)\ge t\). The individual errors are feasible because (1) permits arbitrary positive tolerance independent of its Hessian constant. The original dyadic gluing, nearby-site choice within twice the distance, and local jet estimate now apply unchanged. Final localization with the same partition preserves every jet by subtracting the common polynomial. No nearest-point selection, uncountable summation of a positive common tolerance, or global bound on the data is involved.

### Scope and literature

The separate separable audit covers the primary comparisons. Michal Johanis, arXiv:2507.09384, Problem 18 asks for the scalar \(\ell_2\) result. The argument above extends the domain category. Zhouzhe Wang, arXiv:2611.12181v1, uses well-orderings, projectional resolutions and transfinite induction in a related approximation setting. That paper's Theorem 8.9 and Remark 8.10 provide nonseparable Hilbert-pair Whitney extension and real analyticity off the data at order one. They do not prescribe arbitrary Hessians. The claim of interest here is the second-order scalar conclusion and the uniform second-derivative smoothing estimate. The general ordinal organization by itself has substantial precedent.

I have also compared the complete TeX transcription in `cardinal.tex` at SHA-256 `107f7e9959a4ce24aa33cae44d357867adbc6459b105897172644d5051369b8b` with the proof above. It agrees. The present audit concerns the main argument and makes no claim concerning the optional improvement of the approximation constant.
