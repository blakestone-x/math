# Independent review of the determinant obstruction and two tests

Reviewed determinant.tex SHA-256 prefix 8b5fe110a6b0 and two.tex prefix 003154207b03. I found no gap. I give independent derivations, endpoints, and extensions below.

## Statement-level challenge before reading the proof

Potential vulnerabilities were existence of extrema for a noncompact graph family, failure of a constraint qualification at the optimum, and mistaking a first-order tangent direction for a feasible perturbation of the Gram inequality. The lower bound on J is uniform by positivity of the Gram matrix of [P,C]. Under a bound on |det J| this controls J from above, and hence also Y. A definite real combination gives the additional quadratic-versus-linear estimate to remove the determinant cutoff. Even if the pencil is not definite there is no assertion that a maximum exists.

I independently derived the claimed signs as follows, using an equality-constrained extremum on the constant-defect-rank stratum for regular input metrics. Put \(D_0=J^*J,\ A=P^*C+Y,\ T_i'=J^*B_iJ,\ k=\sum T_i'u_i\). For the log determinant gradient the multipliers can be normalized to
\[
 \sum F_i H_i=A S,\qquad D_0 S-\sum T_i'H_i=I/2,
\]
where S annihilates the defect. If \(v\in\ker S\), the kernel condition says \(H_i v=\lambda u_i\); the other equation yields \(v=-2\lambda k\). In particular the nonzero defect has rank one and \(H_i k=-u_i/2\). This forces reality of \(U^*k\), which is a. For each real b of length two take \(v=-iUb\) and the unique y satisfying \(F_i^*y=T_i'v+i k b_i\). Compatibility uses precisely reality of a. Then \(S(D_0v-A^*y)=0\). Thus \((Jvk^*,y k^*)\) is tangent and even has first derivative of the defect supported on its range. In the constrained second variation the terms involving S vanish. The log determinant contributes \((a^T b)^2\), while the compression multipliers contribute \(-\sum a_i b^* T_i b\). This recovers the two signs. The regularity needed here follows by varying only the bottom corner of the Gram matrix, keeping all previous feasible points by varying downwards. The actual manuscript gives a stronger exact variation avoiding the second-order tangent issue.

## Written proof

* Lines 39–50. Locally \(R^*GR\ge c(I+Y^*Y)\). The sublevel bound on |det J| controls the largest singular value by the fixed positive lower bound on all the others. Definite may mean negative definite, which is handled by changing the sign of the combination. All the sets are closed and contain the reference point.
* Lines 52–67. Real trace duality is appropriate. If \(C_i=u_i z^*\) is Hermitian and \(u_i\ne0\), every nonzero z must span the complex line of \(u_i\). The two lines are distinct, giving surjectivity. Varying the metric bottom block translates D by an arbitrary Hermitian. Each fixed inertia/rank stratum is smooth with normal block supported on its kernel by Schur complement. Sard applied to the projection gives regular parameters despite noncompactness by a countable smooth atlas. There are only finitely many strata. For every small neighborhood the open set of positive metrics strictly below the original has positive measure.
* Lines 69–94. Restriction to the constant-inertia manifold near the extremizer is legitimate. For the scalar objective recorded there both choices of σ mean maximization. The signs of the Y and J derivatives give exactly (detstat). Since W is Hermitian and WD=0, a nonzero defect lies in ker W. Invertibility of Z implies that both h and γ are nonzero for nonzero x in that kernel, and the kernel has complex dimension one. Normalizing the common coefficient to one is valid even when it was nonreal, by rescaling x. Then \(u_i^* x\) is real by \(C_i x=u_i\). The two imaginary off-diagonal entries are forced separately.
* Lines 96–125. The equations for the two real parts have Jacobian \(-2\sigma I\) at the origin. The vector \(y\) is unique since \([F_1,F_2]^*\) is injective and its range has precisely one complex compatibility condition. The displayed condition reduces to \(\sum z_i (x^*u_i-u_i^*x)=0\). The cross terms in the two graph equations are as written. The quadratic term in \(J'^* B_i J'\) is exactly \((z^*T_i z)xx^*\), cancelled by \(-2\sigma\Re z_i\) on inserting the new y. The mixed metric term lies in ker W because \(Z^* w=\sigma U z\). Rank-one support of the old defect is essential here. For sufficiently small z its coefficient stays positive. The determinant factor is \(1+x^*J^{-1}w=1+\sigma a^Tz\), giving the identity and both signs on taking imaginary rays.
* Lines 127–137. The one-sided limit of metrics is essential. It retains every original feasible point, so every convergent subsequence of the chosen extrema has an extremal limit. A sequence of zero defects would give an excluded isometry by compactness. Each regular nonzero defect here has rank exactly one. The limiting rank is at most one, hence exactly one under the no-isometry assumption. No convergence of multipliers is required.
* Lines 139–169. The determinant bound actually gives the stated Frobenius estimate before replacing it by the operator norm. The identity with \(B_i^0\) is exact since \(P^* A_iP=0\). The off-diagonal bound is the triangle inequality followed by Cauchy–Schwarz. The kernel hypothesis itself forces injectivity of every nonzero complex linear combination of the two F's, because a failure gives a kernel generator with collinear components. The small-F illustration is feasible by congruence. It is possible to replace orthogonal frames by nearby nonorthogonal ones, then re-choose the congruence data, if desired.

## The lower example

For \(h=d-1\ge1\) the two displayed tests have the stated neutral 2h-plane and joint endpoint. The h normalized sums and one last vector are orthonormal and the mixed compressions vanish. \(H_1+tB_1\) is positive semidefinite and has rank at most h. Its kernel lies in \(\ker B_1=\mathbb C e_d\) since t>0, so \(H_1e_d=0\). The complementary Gram matrix has no mixed entries with \(e_d\). The last eigenvalue \(1-t\) and the lower bound \(t/2\) on the complement prove the contradiction. This includes d=2 and excludes exactly the open segment claimed.

For the converse with supports on two real lines, the projections of the zero plane onto each support are totally isotropic for the corresponding nondegenerate form. Their dimensions are at most the smaller inertia indices. The joint projection, with the common kernel added, is injective. Thus \(K\le z+p_1+p_2\) and \(\max(p_1,p_2)+z\ge d\). A single line may be handled by adjoining an empty second support. The neutral d-frame used for the one-test lift lies in the full kernel of the second test, so all added cross terms for that test vanish. The same reasoning covers any pair acting on orthogonal summands and, more generally, any real recombination with a neutral d-frame for one test lying in the kernel of the other.


## Stronger deductions

1. The defect can be stated to have rank **exactly one** at both selected extrema. This is closed in the present limiting argument because zero defect is excluded. In the input test the simultaneous sharper Frobenius bound available is
\[
 \left|\Im\, u_1^* B_\alpha^0 u_2\right|
 \le r\,\left\|F_\alpha(u_1u_2^*-u_2u_1^*)M^{1/2}\right\|_F
 \quad(\alpha\in\mathbb R^2)
\]
with coefficients combined linearly. Indeed the additional term is the imaginary Frobenius pairing of the displayed matrix with \(LM^{-1/2}\). One scalar violation suffices. This can be arbitrarily stronger than adding two norms since the two rank-one matrices can nearly cancel. Optimizing over real α amounts to a positive-semidefinite 2×2 Gram test.

2. The extremality obstruction extends to m≥2 complex tests when \(K=md-1\) and the sole kernel relation has components \(u_1,\dots,u_m\) spanning a complex space of dimension at least two. The adjoint-kernel argument still applies. The proof through (detstat) gives \(a_i=u_i^*J^*\sum B_j J u_j\) real. This no longer implies each T real. The same exact surface with z in \(\mathbb C^m\) then gives
\[
             aa^\top-\sum_i a_i\Re(T_i)\succeq0
\]
at the selected minimum, reversed at the selected maximum in the definite case. For an s-dimensional kernel and onto linearization in Y, the projection \(x\mapsto(C_i x)_i\) injects ker W into that kernel. This bounds the selected defects by s, including under the limiting argument.

3. More generally for compact feasible sets and a real C² objective \(f(J)\), with an invertible gradient \(2Z\) at a regular maximizer, let \(h=\sum B_iJ u_i,\ x=Z^{-1}h,\ V=Z^{-*}U\). The same proof gives \(a=U^*x\in\mathbb R^m\). Use \(w=Vz\) and \(-2\Re z_i=w^*B_iw\) in the exact path, replacing σ by +1 in the equations with x. Then
\[
 \sum a_i b^\top\Re(V^*B_iV)b \ \ge\
 \tfrac12 D^2 f(J)[i V b x^*,i V b x^*]\quad(b\in\mathbb R^m).
\]
For a linear objective the feasible surface also gives \(\sum a_i z^*V^* B_i V z\ge0\) on the entire connected component of zero in the displayed quadratic surface if no isometry exists in the metric. The reason is that the defect coefficient on the fixed line cannot cross zero. If f is linear and the V-compressions are real this reduces to ordinary matrix positivity. For general V one must take real parts in the infinitesimal criterion. Compactness of the feasible sets for nearby metrics follows in the definite case; the selected limiting maximum satisfies the stated second-order condition if the gradient stays nonsingular. For example \(f(J)=\mathrm{Tr}(J^*H J G)\) with H,G invertible Hermitians, has \(Z=HJG\), and the right side becomes \((x^*Gx)b^\top\Re(V^*H V)b\). There is no invertibility issue in this application.

4. If the m=2 pencil has a definite combination and **d=2**, choose output coordinates so the two endpoint matrices after real recombination are independent rank-one positive matrices. This is possible by diagonalizing the other form in a definite metric for a linearly independent pair. In the determinant test, \(T_1=\xi\xi^\top,\ T_2=\zeta\zeta^\top\) with real independent vectors. Write \(A=[\xi,\zeta]\). The signed test matrix factors as
\[
 A\begin{pmatrix}
   -\zeta_1\zeta_2 & \xi_1\zeta_2\\
    \xi_1\zeta_2 &-\xi_1\xi_2
  \end{pmatrix}A^\top .
\]
In particular \(\xi_1\zeta_2\det A\le0\) at both selected extrema, while the products \(\xi_1\xi_2,\zeta_1\zeta_2\) must be nonpositive at the minimum and nonnegative at the maximum. These algebraic signs alone are consistent; exchanging the row directions e.g. \(\xi=(1,\pm2),\ \zeta=(\pm2,1)\) realizes both strict sign possibilities. This does not exhibit a tuple meeting all the constrained feasibility conditions simultaneously.
