# Global actual ellipsoidal limits and geometric rates for intersection-body iterations

This companion strengthens the global attraction theorem of *All periodic points and global convergence of intersection-body iterations by alternating Hölder maximization* ([immutable parent](https://github.com/blakestone-x/math/blob/6f377c8d3eed13eb19cfc25c598113d577999f9d/Geometry/FishNazarovRyaboginZvavitch-IntersectionBodyAllPeriods-GlobalDynamics-AllOrders-AlternatingHolder-20270102/proof.md)). We give an elementary C⁰ argument, using covariance gauge and compactness of the two-step Funk kernel, to upgrade top-order Banach–Mazur convergence to convergence in the original coordinates of the actual volume-normalized even/odd iterates, with a geometric rate. The same argument without affine normalization gives geometric radial rates for lower-order operators. The cited recent Spektor (arXiv:2607.09412v1) identifies the degree-two neutral spectrum and normal attraction in a Sobolev neighborhood; those local spectral observations are prior. Here global entrance to a near-ball gauge comes from the companion, and the new elementary C⁰ implementation controls the accumulation of affine coordinate changes and yields actual global even/odd limits for symmetric convex bodies.

## 1. Exact statements

Use the probability-normalized Funk transform R and the iterates
\[
 T_i r=\frac{R(r^i)}{\|R(r^i)\|_{i+1}},\qquad \|r\|_{i+1}=1
\]
of the companion paper, where n≥3 and i=1,...,n−1. A normalized top-order convex body has volume ω_n, the volume of the unit ball B, not volume one. For an origin-symmetric convex body K normalized to volume ω_n, write K_j for its actual successive volume-ω_n-normalized intersection bodies, so there are no affine coordinate changes in their definition.

**Theorem 1.** Let K be any origin-symmetric full-dimensional convex body in dimension n≥3, volume-normalized as above. There exists a centered ellipsoid E of volume ω_n with
\[
 K_{2j}\longrightarrow E,\qquad K_{2j+1}\longrightarrow E^\circ
\]
in Hausdorff distance, and indeed in the uniform norm of radial functions. For every fixed \gamma with 3/(n+1)<\gamma<1, both errors are O_{K,n,\gamma}(\gamma^{2j}). Here E^\circ is the usual polar and has volume ω_n as well. If instead the sequence is normalized to volume one, the odd limiting ellipsoid is ω_n^{-2/n} times the polar of the volume-one even limit. The constants may depend on the starting body, and neither the entering time nor the prefactor is claimed dimension-uniform. The statement holds after starting from any finite iterate that is a symmetric convex body; initial parity merely exchanges the limiting ellipsoid pair.

**Theorem 2.** For every lower order 1≤i<n−1, every positive continuous normalized initial radial function r_0 and every \gamma with i/(n−1)<\gamma<1, the actual normalized iterates satisfy
\[
 \|T_i^j r_0-1\|_\infty=O_{r_0,n,i,\gamma}(\gamma^j).
\]
The exponential factors are upper bounds at arbitrarily small slack above the spectral radius; an exact attained asymptotic coefficient is not asserted.

## 2. Compact linearization and an adapted norm

The companion proves that R² has kernel c_n(1−(u·v)²)^−1/2 with respect to spherical probability measure. This is integrable in v, and the L¹ norm of the difference between the kernels at u and at a nearby u' tends uniformly to zero as u'→u. Indeed the kernels are rotations of one fixed L¹ function, and rotations are continuous in L¹: approximate it by continuous functions on the compact sphere and use isometry of Haar measure. A rotation taking u to u' can be chosen arbitrarily close to identity for small angular separation. It follows that R² maps the C⁰ unit ball to an equicontinuous bounded family, hence is compact on C⁰ by Arzelà–Ascoli. We work on real continuous even functions, a closed Banach space.

For \|f\|_\infty≤η small, ordinary polynomial expansion and the smooth scalar L^{i+1} normalization near the positive constant function give, uniformly,
\[
 T_i(1+f)=1+i(Rf-\bar f)+O_{n,i}(\|f\|_\infty^2),
 \qquad
 T_i^2(1+f)=1+L_i f+O_{n,i}(\|f\|_\infty^2),
 \quad L_i=i^2(R^2-\mathsf P_0),                               \tag{1}
\]
where \bar f=\int f\,dσ and \mathsf P_0f is the constant \bar f. These are Fréchet expansions on a neighborhood in C⁰ (the formula defines T_i there even without exact normalization). For clarity, \|(1+g)\|_{i+1}=1+\bar g+O(\|g\|_\infty²) near zero; R is a C⁰ contraction and preserves the integral. Applying the expansion twice gives (1), since (R−P_0)^2=R²−P_0. In particular L_i is compact.

For lower orders restrict L_i to the closed mean-zero even subspace X. For the top order restrict it further to the subspace X orthogonal to degree-two harmonics, i.e. functions of zero integral and zero integral against every traceless quadratic form u^TQ u. Projection onto degrees zero and two is a bounded operator on C⁰ because these are finite-dimensional spaces with continuous basis functions. Both subspaces are invariant under L_i. From the exact Funk harmonic multipliers given in the companion, its spectral radius on the stated X is
\[
 \lambda=
 \begin{cases}
 (i/(n-1))^2,&i<n-1,\\
 (3/(n+1))^2,&i=n-1 .
 \end{cases}                                                   \tag{2}
\]
To justify that the Banach-space spectral radius is exactly the same as the harmonic calculation, complexify C⁰ if necessary. A nonzero spectral value of the compact operator is an eigenvalue, whose eigenfunction is also in L². The exact harmonic diagonalization on L² forces that spectral value to be an allowed harmonic multiplier; conversely every allowed harmonic eigenfunction is continuous. These multipliers decrease in absolute value as even degree increases, so the largest remaining squared multiplier is degree two for lower orders, degree four for the top order. This establishes (2).

Given β strictly between λ and 1, the spectral radius formula gives an equivalent norm on X by
\[
 \|g\|_*=\sum_{k=0}^{\infty}\beta^{-k}\|L_i^k g\|_\infty.
\]
Indeed the operator norms have exponential upper bound Cα^k for some α<β, and the zeroth term equals \|g\|_\infty. This norm satisfies \|L_i g\|_*≤β\|g\|_*. The estimates below therefore require no uniform convergence of unrestricted harmonic partial sums in C⁰.

## 3. Lower orders: geometric attraction in the original coordinates

The companion gives r_j→1 uniformly for every initial star body when i<n−1. The first iterate is even. Write f_j=r_j−1 and g_j=(1−P_0)f_j. Since \int r_j^{i+1}=1, expanding this scalar equation gives |\bar f_j|≤C\|f_j\|_\infty². For sufficiently large j, \|f_j\|_\infty≤2\|g_j\|_\infty, and \|f_j−g_j\|_\infty≤C\|g_j\|_\infty². Projecting (1) to X, where L_i commutes with the projection, yields
\[
 g_{j+2}=L_i g_j+e_j,\qquad
       \|e_j\|_\infty\le C\|g_j\|_\infty^2 .
\]
In the equivalent norm this becomes \|g_{j+2}\|_*≤β\|g_j\|_*+C'\|g_j\|_*². Given the γ of Theorem 2, choose λ<β<γ². For sufficiently large j the second term is at most (γ²−β)\|g_j\|_*; consequently each parity subsequence contracts by γ². Including the finitely many initial iterates in the prefactor and recovering f_j proves Theorem 2.

## 4. Top order: remove the two neutral affine modes exactly

### 4.1. Covariance gauge

For a centered symmetric convex body of volume ω_n define its covariance
\[
 C(K)=\frac1{|K|}\int_K x x^T dx
      =\frac{n}{n+2}\int_{S^{n-1}}r(u)^{n+2}uu^T\,dσ(u).
\]
It is positive definite. The determinant-one positive linear map
\[
 B(K)=(\det C(K))^{1/(2n)}C(K)^{-1/2}
\]
makes C(B(K)K) a scalar matrix. This follows by multiplying B C B, and \det B=1. Call a volume-ω_n body covariance-normalized if C is scalar. If r=1+f is close to one and covariance-normalized, the exact equations
\[
 \int (1+f)^n dσ=1,\qquad
 \int (1+f)^{n+2}(uu^T-I/n)dσ=0
\]
give, on expansion,
\[
 \|(\mathsf P_0+\mathsf P_2) f\|_\infty\le C_n\|f\|_\infty^2 .   \tag{3}
\]
Here P_2 denotes the L² orthogonal projection onto degree two; the traceless matrices u u^T−I/n span that harmonic subspace, and finite dimension makes the integral coefficient bounds equivalent to the sup bound on the projection. This removes dilation and ellipsoidal tangent modes to second order.

If K has volume ω_n and near-ball shape, its gauge correction is continuous in r in the uniform norm by the covariance formula and positive-matrix spectral calculus. In particular B(K)→I as r→1; the normalized corrected body also tends to B in the uniform radial norm, by the radial transformation formula
\[
 r_{AK}(u)=\frac{r_K(A^{-1}u/|A^{-1}u|)}{|A^{-1}u|}.
                                                                    \tag{4}
\]

Start sufficiently far along the even sequence K_{2j}. By the global Banach–Mazur convergence in the companion, some determinant-one linear image is as close as desired to B radially. To see the determinant normalization, if E⊂K⊂(1+ε)E for a centered ellipsoid E and |K|=ω_n, the linear map sending E to B has determinant in [1,(1+ε)^n]; rescaling it to determinant one still gives a radial sandwich tending to B. Apply its covariance correction, preserving determinant one. We can therefore begin at an even index 2j_0 with A_0 determinant one such that the covariance-normalized body Q_0=A_0K_{2j_0} has arbitrarily small \|r_{Q_0}−1\|_\infty. Shifting the index changes only the eventual prefactors.

### 4.2. One corrected two-step map

Let Q be covariance-normalized, r_Q=1+f and η=\|f\|_\infty small. Put Q'=T_{n-1}²Q, by which we mean the actual twice-iterated volume-ω_n normalized body. The intersection body of an origin-symmetric convex body is convex, so Q' remains in that class. Its radial perturbation f' satisfies (1) and \|f'\|_\infty≤C η; since L_{n−1} preserves degree two and kills constants, (3) implies
\[
 \|(\mathsf P_0+\mathsf P_2)f'\|_\infty\le C\eta^2 .
\]
Expanding the covariance expression for Q' therefore shows that the traceless part of its covariance is O(η²). The scalar part is close to 1/(n+2), so the determinant-one correction D=B(Q') satisfies \|D-I\|≤C η². For example, write C(Q')=t(I+H) where t=\operatorname{tr}(C)/n is bounded above and below and H traceless of norm O(η²); the scalar t cancels in B(Q'), and the determinant and inverse square-root maps are smooth near I. This estimate does not require differentiating the radial function with respect to A.

The radial functions of all convex bodies in a fixed sandwich aB⊂K⊂bB are uniformly Lipschitz on the sphere. Their gauges satisfy |p_K(x)−p_K(y)|≤|x−y|/a by subadditivity, and on the sphere p_K≥1/b; passing to the reciprocal gives Lipschitz constant b²/a. Here Q' belongs to a fixed sandwich about B because \|f'\|_\infty≤Cη. Formula (4) thus gives
\[
 \|r_{DQ'}-r_{Q'}\|_\infty\le C\|D-I\|\le C\eta².                \tag{5}
\]
The next gauge-normalized body Q_new=DQ' again satisfies (3). Define g=(1−P_0−P_2)f and g_new similarly. Equations (1), (3), and (5) yield
\[
 g_{\rm new}=L_{n-1}g+e,\qquad
 \|e\|_\infty\le C\|g\|_\infty²,\qquad
 \|f\|_\infty\le2\|g\|_\infty                                  \tag{6}
\]
throughout a sufficiently small neighborhood. The last estimate follows from (3) by absorbing Cη², and the same estimate holds at Q_new whenever it stays sufficiently near B. Equation (5) and (1) give the requisite rough bound \|r_{Q_new}−1\|_\infty≤Cη; thus a small enough starting threshold ensures this at the first and each successive step.

Choose λ<β<γ² with λ from (2), and the adapted norm. The nonlinear estimate (6) gives \|g_new\|_*≤γ²\|g\|_* whenever \|g\|_* is sufficiently small. More explicitly, choose this radius so that the quadratic error in the equivalent norm is at most (γ²−β)\|g\|_*, and also so that the rough bound just explained ensures the second-order low-mode estimate at the new shape. This can be done by reducing the radius once, since all constants are fixed by n and β. Induction from Q_0 in that radius gives geometric contraction
\[
 \|r_{Q_j}-1\|_\infty\le C\gamma^{2j},\qquad
 \|D_j-I\|\le C\gamma^{4j}.                                    \tag{7}
\]

### 4.3. Recover the original coordinates

On determinant-one linear images the normalized top-order map T=T_{n−1} satisfies T(AK)=A^{-T}T(K), by exact intersection-body equivariance and preservation of volume under both A and A^{-T}. Applying twice gives T²(AK)=A T²(K). Consequently if
\[
 A_{j+1}=D_j A_j,\qquad Q_j=A_j K_{2(j_0+j)},
\]
the corrected iteration of §4.2 is exactly consistent with these relations. From (7), \sum_j\|D_j-I\|<∞. The matrix products A_j converge to a determinant-one invertible matrix A_\infty: for large j, \|D_j\|≤1+\|D_j-I\| and \|D_j^{-1}\|≤1+2\|D_j-I\|, so products and inverse products are bounded; then \|A_{j+1}−A_j\|≤C\|D_j-I\| gives the Cauchy property. Their tail error is O(γ^{4j}), by summing the geometric bound. Equation (7) and the transformation rule (4) now give
\[
 K_{2(j_0+j)}=A_j^{-1}Q_j\longrightarrow A_\infty^{-1}B=:E,
\]
with uniform radial error O(γ^{2j}): the transformation of the difference r_{Q_j}−1 is bounded by the uniformly bounded matrix norms in (4), and the radial function of A_j^{-1}B varies Lipschitz-continuously in the matrices on a compact invertible neighborhood.

The normalized T map is locally Lipschitz in uniform radial norm on a fixed positive-radius sandwich by the power map, R contraction and positive continuous scalar normalization. Applying it to this convergence gives the same rate for odd iterates toward T(E)=A_\infty^T B=E^\circ, because T(B)=B and det A_\infty=1. This is Theorem 1 in the original physical coordinates. If the common volume is instead one, scale the entire sequence by s=ω_n^{-1/n}; projective homogeneity guarantees that these are the corresponding volume-one normalized iterates. The even ellipsoid becomes sE and the odd becomes s E^\circ = s² (sE)^\circ, proving the stated polar factor.

## 5. Prior and exact scope

The established spectral multipliers, degree-two flip and local neutral ellipsoidal manifold are already in S. Spektor, *Quantitative stability of the intersection body operator near the ball, and the dynamical origin of the two-dimensional degeneracy*, arXiv:2607.09412v1, Theorems 1.2–1.4 and Corollary 1.5, https://arxiv.org/html/2607.09412v1. That paper explicitly assumes a Sobolev neighborhood for local nonlinear attraction and leaves global higher periods open; we do not claim a new spectral calculation. The direct global entry result is the accompanying all-periods paper (parent pin forthcoming), which uses the prior Milman–Shabelman–Yehudayoff and Lin–Xiong two-cycle rigidity and the Busemann inequality. Fish–Nazarov–Ryabogin–Zvavitch 2011 establishes local attraction in Banach–Mazur distance. Y. Lin and Z. Tang, arXiv:2611.23812v2 (15 December 2026), Theorems 1.1 and 1.2, already implies all classical finite periods via its critical bi-dual endpoint proportional to I²; this exact priority is credited in the parent. Their result does not assert global convergence of all normalized orbits. The present proof instead derives convergence of the actual even and odd volume-normalized convex iterates, with a limiting ellipsoid not reselected at each step, by controlling a summable sequence of covariance changes. The lower-order convergence rates apply to every continuous positive star-body initial shape, without convexity.

Current exact-source screen and all four independent cold mathematical reconstructions (director and three reviewers) found no gap in the 15,174-byte mathematical manuscript. Lin–Tang v2's exact finite-period antecedent was directly checked, and the fresh WRS 14,045 / AIRR 5,359 full-registry alias scans at 07:14 UTC on 2027-01-02 found no matching actual global even/odd shape convergence or rates. The canonical repository gate passed, apart from the explicitly credited parent. These checks are internal mathematical reconstructions, not external peer review or formal proof certification.