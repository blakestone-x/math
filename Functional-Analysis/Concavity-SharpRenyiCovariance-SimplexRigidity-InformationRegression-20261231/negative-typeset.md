# Sharp Rényi entropy-covariance inequalities for negative integer concavity
## A perspective-simplex transfer theorem, conditional on the sharp simplex isotropic inequality

Let n≥1 and m≥n+3 be integers. Write M=m−2, k=M−n≥1, and α₀=M/m=1−2/m. Let f be a probability density on Rⁿ of full-dimensional support, with φ=f^(−1/m) convex on its positive support, extended to +∞ off the support. We use the convex representative on the support interior, with closed lower semicontinuous extension; changes on its boundary do not change f as a density. Put Σ=Cov_f X, A=∫ f^(1−2/m)=E_f φ², and
\[
R=\inf_{a\in\mathbb R,v\in\mathbb R^n} E_f(\phi(X)-a-v\cdot X)^2.
\]
Let the reference Pareto density be
\[
f_* (x)=c_* (1+x_1+\cdots+x_n)^{-m}{\bf1}_{x_i\ge0},\qquad c_*=(m-1)!/(m-n-1)!.
\]
For q∈[α₀,∞] use differential Rényi entropy h_q=(1−q)⁻¹log∫f^q and its limits at 1 and ∞. Define
\[
C_{n,m}^-(q)=h_q(f_*)-\tfrac12\log\det\Sigma_*.
\]

**Theorem.** Assume in dimension M the sharp simplex covariance inequality
\[
\det\operatorname{Cov}(U_K)\le D_M |K|^2,\qquad
D_M=\frac{(M!)^2}{(M+1)^{M+1}(M+2)^M},
\]
for compact convex bodies K, with equality precisely for simplices. Then for all f above and all q∈[α₀,∞],
\[
h_q(f)-\tfrac12\log\det\Sigma\ge
C_{n,m}^-(q)+\tfrac12\log\left(1+\frac{m(m-2)R}{A}\right).
\tag{1}
\]
In particular the constant without the nonnegative affine-residual term is sharp. If k≥2, its equality cases at every q≥α₀ are exactly the invertible affine images of f_*. The same is true for k=1 and q>α₀. At k=1,q=α₀ there are additional exactly classified equality cases: φ is affine on its support, and the closed perspective lift defined below is an (n+1)-simplex. Equivalently that support is the convex hull of j affinely independent finite points plus the cone of n+1−j linearly independent directions, with the homogenized vectors independent as specified below, and φ affine positive on the hull and strictly increasing along each recession direction. This includes uniform simplex densities when j=n+1 and the Pareto cone when j=1.

This is a conditional downstream theorem, not an independent proof of the simplex isotropic inequality. The input is the exact covariance theorem stated in OpenAI's December research release family 101, manuscript Theorem 1.1, in the general non-symmetric convex-body setting; primary manuscript: https://github.com/openai/math/blob/main/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf . No formal verification of that theorem is asserted here. The normalized Rényi moment comparison used below is due to Fradelizi, Li and Madiman, arXiv:1512.01490v2, Theorem 3.1-ter and Corollary 7.1. A centered positive-power section-lift covariance identity was already established by Fradelizi and Marín Sola, arXiv:2406.07406v1, Lemma 5.1 and Proposition 5.2. Here the negative-power case instead uses a projective perspective lift. The moment propagation relies on the cited classical comparison, not a new Berwald theorem.

## 1. Integrability and compactness

Because f is a full-dimensional density with convex positive support and φ positive there, there is an interior ball B(x₀,r) on which φ≤C₀<∞. If inf φ=0, choose x_i in the domain with ε_i=φ(x_i)↓0. For ε_i≤1/2, the convex combination (1−ε_i)x_i+ε_i B(x₀,r) contains a ball of radius ε_i r, and convexity bounds φ there by (1−ε_i)ε_i+ε_i C₀≤(1+C₀)ε_i. The f-mass of that ball is at least a fixed positive constant times ε_i^(n−m), tending to infinity, contradiction. Consequently φ is bounded below by a strictly positive constant, also on the finite part of the closed representative.

Choose a level L>φ(x₀) large enough that the sublevel {φ≤L} has interior. This sublevel is bounded: otherwise a convex set with an interior ball and arbitrarily distant points has infinite volume, as seen by the cones with that ball as base and distant apex (or their disjoint fixed-scale slices); integrating f≥L^(−m) would contradict normalization. Take a radius T larger than the maximal distance of this sublevel from x₀. For any domain point x with ||x−x₀||>T, the point on its segment from x₀ at distance T has φ>L. Convexity therefore gives
\[
\phi(x)\ge \phi(x_0)+(L-\phi(x_0))\|x-x_0\|/T.
\]
With the positive infimum, this proves φ(x)≥b(1+||x||) everywhere in its finite domain for some b>0, after adjusting b. In particular A finite, Σ finite positive definite, and the residual finite by Cauchy–Schwarz. For any q>n/m, ∫f^q finite; locally in this open interval the same holds with any fixed log-power of f by the lower bound and growth estimate. The essential supremum of f is positive and finite.

Define the lift in Rⁿ×Rᵏ by
\[
K=\overline{\{(z,y):y_i\ge0,\quad t=\textstyle\sum_i y_i>0,\quad t\phi(z/t)\le1\}}.
\tag{2}
\]
Convexity is the standard convex-perspective inequality: for a convex combination with positive resulting t, the ratio z/t is the combination of the original ratios with weights proportional to their t. Closure preserves convexity. Since t≤1/inf φ and ||z||≤1/b on the generating set, K is compact. It has nonempty interior by using a compact interior ball of the support, positive barycentric y coordinates and an interval of strictly small t. At t>0 the defining condition is closed by lower semicontinuity, so closure adds only points with t=0; these form a null set. This validates all changes of variables below.

## 2. Exact covariance and residual formula

Write z=t x and y=t u with u in the standard simplex Δ_{k−1}={u_i≥0,Σu_i=1}. Use du as Lebesgue measure in its first k−1 coordinates (a unit mass if k=1). The Jacobian is t^n t^{k−1}=t^{M−1}, the simplex coordinate volume is 1/(k−1)!, and t ranges from 0 to 1/φ(x). Thus
\[
|K|=\frac1{M(k-1)!}\int\phi(x)^{-M}dx=\frac A{M(k-1)!}.
\tag{3}
\]
For a uniform point (Z,Y) of K, put T=ΣY_i. Introduce
\[
H=E_f[(X,1)(X,1)^\top],\quad w=E_f[(X,1)\phi(X)],\quad c=\frac{M}{m A},\quad b_1=\frac{M}{(m-1)A}.
\]
Here H is positive definite, det H=det Σ by the Schur complement, and least squares gives R=A−wᵀH⁻¹w. Direct integration of t powers yields
\[
E(Z,T)=b_1w,\qquad E[(Z,T)(Z,T)^\top]=cH.
\]
The rank-one determinant lemma implies
\[
\det\operatorname{Cov}(Z,T)
=c^{n+1}\det\Sigma\left(1-\frac{b_1^2}{c}w^\top H^{-1}w\right)
=c^{n+1}\det\Sigma\frac{1+MmR/A}{(m-1)^2},
\tag{4}
\]
using Mm=(m−1)²−1.

The simplex variable u is independent of (Z,T), is Dirichlet(1,…,1), has mean 1/k, and its covariance on the orthogonal complement of the all-ones vector equals [k(k+1)]⁻¹ times identity. These constants follow by integrating monomials over the standard simplex (Euclidean dimension k−1): E u_i²=2/[k(k+1)], E u_i u_j=1/[k(k+1)] for i≠j. Therefore η=Y−(T/k)1 has mean zero, is uncorrelated with (Z,T), and covariance c/[k(k+1)]I on 1⊥, because ET²=c. The remaining coordinate of Y in the all-ones direction is T/√k. Orthogonal coordinates and (4) give
\[
\det\operatorname{Cov}(U_K)=
\frac{c^M\det\Sigma(1+MmR/A)}{k^k(k+1)^{k-1}(m-1)^2}.
\tag{5}
\]
The formula includes k=1 with no orthogonal complement.

Apply the assumed simplex inequality to (3),(5), then simplify:
\[
\det\Sigma(1+MmR/A)\le C_{\rm lift} A^m,
\qquad C_{\rm lift}=
\frac{D_M m^M k^k(k+1)^{k-1}(m-1)^2}{M^{M+2}((k-1)!)^2}.
\tag{6}
\]
Since h_{α₀}(f)=(m/2)log A, this gives the anchor inequality with constant −(1/2)log C_lift.

## 3. The sharp anchor and explicit order dependence

The normalization and moments of the reference Pareto are elementary. For p>n, repeated integration of (1+Σx_i)^(−p) over the positive orthant gives Γ(p−n)/Γ(p). Hence ∫ f_*^q=c_*^q Γ(mq−n)/Γ(mq), and
\[
h_q(f_*)=\frac{q\log c_*+\log\Gamma(mq-n)-\log\Gamma(mq)}{1-q}.
\]
At 1 interpret this by differentiation, and h_∞(f_*)=−log c_*. The law of X_* is also the law of (E₁/G,…,Eₙ/G) with independent unit exponentials E_i and independent G of the Gamma(m−n,1) law: changing variables E_i=Gx_i and integrating G proves this exact density. Since E G⁻¹=1/(k+1), E G⁻²=1/[k(k+1)], the covariance is
\[
\Sigma_*=\frac{I}{k(k+1)}+\frac{11^\top}{k(k+1)^2},\qquad
\det\Sigma_*=\frac{m-1}{k^n(k+1)^{n+1}}.
\]
The reference φ_*=c_*^(−1/m)(1+Σx_i) is affine, so R=0, and its lift is precisely the simplex z_i≥0, y_i≥0, c_*^(−1/m)(t+Σz_i)≤1. Every inequality in (6) is thus equality for f_*, proving C⁻_{n,m}(α₀)=−(1/2)log C_lift. The expression above gives the exact sharp α-dependent constant at all orders; it is not a moment-independent lower bound.

For a general f in the theorem, the negative-s normalized-moment theorem of Fradelizi–Li–Madiman (s=−1/m) says that
\[
\xi(q)=\log\frac{\int f^q}{\int f_*^q}
\]
is concave on q>n/m; both integrals are 1 at q=1. The difference h_q(f)−h_q(f_*) is minus the secant slope of ξ from 1. It is nondecreasing in q, including the Shannon value (derivative at 1) and the ∞ limit. Thus its value for q≥α₀ is at least its value at α₀. Combining (6) and the reference equality gives (1) at all claimed orders, including ∞. All entropy limits here are legitimate by the preceding integrability bounds and the usual L^q norm limit to the essential supremum.

## 4. Equality classification at the anchor

Equality in (1) without the residual term at α₀ implies both R=0 and K simplex, and these conditions also suffice. If R=0, the minimizer of the least-squares problem exists (H positive definite), and φ agrees almost everywhere under f with an affine function a+\(\ell\)(x). Continuity on the support interior gives exact equality there, and closed extension gives the affine representative on the closed convex support C, extended by +∞ off C. The positive infimum and growth established above hold on C.

For t>0, the lift is described by the linear inequality h(z,y)=a t+\(\ell\)(z)≤1 and (z,t) in the perspective cone of C, with y≥0. At t=0 every lift point z is a recession direction of C (or zero): if t_i→0, t_ix_i→z with x_i∈C, then for any x∈C, λ≥0, the points (1−λt_i)x+λt_i x_i belong to C for large i and converge to x+λz. The converse description holds by taking z_i=t_i x₀+z, for a fixed x₀∈C and t_i↓0, using scaling down slightly first if h=1. For any nonzero recession direction v, φ(x₀+λv)=φ(x₀)+λ\(\ell\)(v) and φ≥b(1+||·||) force \(\ell\)(v)>0. It follows that h is positive at every nonzero K point including t=0. The origin is an extreme point, and every other extreme point lies on h=1: otherwise extension along its own ray to h=1 writes it as a nontrivial combination with the origin. Here every positive-ray extension up to h=1 stays in K by the perspective description and closure.

If K is an M-simplex, it has exactly M nonzero vertices. The linear projection to (z,t) has full dimension n+1. Its projected nonzero vertices span R^{n+1} (none can project to zero, since t=0 forces all y=0); hence at least n+1 distinct nonzero projections. For a positive-t projection (z,t), its fiber in K is the full simplex {y≥0:Σy_i=t}. A vertex above such a projection must have all t in one coordinate of y, as a non-vertex of its fiber cannot be a vertex of K. If one of these points is a vertex, permutation symmetry of K gives all k of them as distinct vertices. A zero-t projection contributes just one. Let j≥1 be the number of distinct positive-t projections and l the number of zero-t projections of vertices. Then
\[
kj+l\le n+k,\qquad j+l\ge n+1.
\]
For k≥2 this forces j=1, l=n; indeed (k−1)j≤k−1. The n+1 distinct nonzero projections, (z₀,t₀) and (v_i,0) for i=1,…,n, are linearly independent. The projected cone generated by K is their conic hull. Its t=1 section is exactly C, because any x∈C gives a point (t x,t) of K for sufficiently small positive t, and conversely projected points with t>0 have ratios in C. Consequently C=z₀/t₀+cone(v₁,…,vₙ); the v_i form a basis. On this translated simplicial cone φ is affine, with intercept φ(z₀/t₀)>0 and positive slope in each v_i. Rescaling the basis vectors by the ratio of intercept to slope identifies f, after normalization, with an invertible affine image of the reference Pareto. Conversely such affine changes preserve R/A, entropy-covariance difference and the simplex structure of K (the lift transformation is linear in (z,y), since translation of x sends z to z+T times that translation, and any normalization factor rescales K homothetically).

When k=1 there is no extra permutation restriction. The n+1 nonzero vertices w_i=(z_i,t_i) on h=1 are linearly independent. Divide them into j≥1 with t_i>0 and l=n+1−j with t_i=0. The t=1 section of their conic hull gives
\[
C=\operatorname{conv}\{z_i/t_i:t_i>0\}
+\operatorname{cone}\{z_i:t_i=0\}.
\]
The vectors (z_i/t_i,1) from the first group and (z_i,0) from the second are independent. Equivalently the first j points are affinely independent, and their difference vectors together with the l recession generators are a basis of Rⁿ. φ is affine, positive on the finite hull, with strictly positive slopes along recession generators. Conversely any such C and affine φ (normalized to a probability via multiplication by a positive constant) give a simplicial pointed perspective cone with these n+1 independent rays. Its truncation at h=1 is a simplex. This proves the stated complete exceptional anchor equality family.

## 5. Strictly higher orders remove the exceptional family

Suppose equality without the residual term holds at q>α₀. Equation (6) and monotonicity imply equality at α₀. For k≥2 the result already follows. Let k=1 and use the preceding simplex description. If j=1 it is the reference affine Pareto family; we show no j>1 can occur.

Equality of the normalized entropy differences at α₀ and q implies that the concave ξ has constant secant slope from 1 on a nontrivial interval. For q<1, this follows by writing the closer endpoint as an interior convex combination of α₀ and 1; for q>1, equality of the left and right secants forces affinity on [α₀,q]. For q=1 use the endpoint derivative and concavity. When q=∞ monotonicity forces equality at every intervening finite order. The function ξ is real analytic on q>n/m: ∫ f^q extends holomorphically to the complex half-plane Re q>n/m (domination uniformly on compact subsets follows from the polynomial decay bound and bounded supremum), is positive on its real axis, and thus its real logarithm is analytic; same for the reference. Hence ξ is affine throughout q>n/m. As ξ(1)=0, it follows in terms of p=mq that I_p(f)/I_p(f_*)=exp(β(p−m)), some real β, where I_p(f)=∫φ^(−p) for p>n.

Use the k=1 lift coordinate T. For r≥0 the same Jacobian as (3) yields
\[
\int_K T^r\,dz\,dt=I_{M+r}(f)/(M+r).
\]
Dividing by |K| and using the exponential ratio for the reference gives E T^r/E T_*^r=exp(βr). Both variables have compact support, so their nonnegative integer moments determine their distributions (polynomial approximation of continuous functions on a common compact interval). Thus T has the law of e^β T_*.

But the barycentric coordinates of a uniform point in the M-simplex K are Dirichlet(1,…,1), including the origin vertex. If j nonzero vertices have positive t_i then T is between the smallest and largest of those t_i times the sum of the corresponding j barycentric coordinates. This sum has Beta(j,M+1−j) distribution, whose lower tail near zero is bounded above and below by positive constants times ε^j (the second parameter is ≥1 due to the origin). For the reference lift j=1, so a scaled reference T_* has lower tail of order ε. Equality of laws forces j=1, finishing the classification.

## 6. Scope

The proof transfers the assumed sharp simplex covariance theorem to a negative integer-concavity Rényi family with m≥n+3 and q≥1−2/m. No statement is made here for noninteger negative parameters, smaller orders, or a first proof of the simplex theorem. The endpoint q=1−2/m and m=n+3 genuinely has more equality cases than the strictly higher orders. The positive integer-concavity analogue uses a different section lift and is a separate companion. Both use the established FLM normalized moment comparison. The exact source and antecedents must remain prominently credited in any publication.
