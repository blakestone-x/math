# Matrix information-regression remainder in the sharp log-concave Rényi covariance bounds

## 1. The theorem

Assume the sharp Shannon entropy-covariance theorem in all finite dimensions from OpenAI family 101 (*A sharp entropy bound and the simplex inequality for isotropic constants*, October 5, 2026), Theorem 1.2: a log-concave full-dimensional density g on Rᵈ satisfies
\[
h(g)\ge d+\tfrac12\log\det\operatorname{Cov}(g),
\tag{S}
\]
with equality exactly for invertible affine images of the law of d independent unit exponentials. Its high-order Rényi consequence (by the already established normalized-moment theorem of Fradelizi–Li–Madiman, arXiv:1512.01490v2 Theorem 3.1 and Corollary 7.1) is
\[
h_q(g)\ge d\,b(q)+\tfrac12\log\det\operatorname{Cov}(g),
\qquad b(q)=\frac{\log q}{q-1},\quad 1\le q\le\infty,
\tag{SR}
\]
with b(1)=1,b(∞)=0 and the same equality cases. Indeed h_q(g)−d b(q) is nondecreasing on [1,∞], so equality at q>1 forces Shannon equality; independent exponentials attain every order.

Let f be any full-dimensional log-concave probability density in Rⁿ, X∼f, Σ=Cov X, and V=−log f. On the convex positive interior C° suppose there is a finite convex decomposition V=Σ_{i=1}^r V_i, each V_i finite convex there. No differentiability required. Write W=(V₁(X),…,Vᵣ(X)) and
\[
\mathcal R=\operatorname{Cov}(W)-\operatorname{Cov}(W,X)\Sigma^{-1}\operatorname{Cov}(X,W)\succeq0.
\]
This is the covariance matrix of the vector of residuals after the optimal affine least-squares predictions from X. Then for all 1≤q≤∞,
\[
\boxed{\quad h_q(f)-\tfrac12\log\det\Sigma
\ge n b(q)+\tfrac12\log\det(I_r+\mathcal R).\quad}
\tag{1}
\]
The constant and the full determinant remainder are attained, with the following precise enhanced equality description: equality in (1) holds precisely when the closed multi-epigraph
\[
E=\overline{\{(x,t):x\in C^\circ,\ t_i\ge V_i(x)\}}
\subset\mathbb R^{n+r}
\tag{2}
\]
is a translated full-dimensional simplicial cone, and the linear form Σ t_i is strictly positive on each nonzero recession ray. The positivity condition is automatic for such a cone by the unit normalization of f.

In particular r=1 gives the sharp scalar inequality
\[
h_q(f)-\tfrac12\log\det\Sigma\ge n b(q)
+\tfrac12\log(1+ R_f),\quad
R_f=\inf_{a,v}E_f[(-\log f(X)-a-v\cdot X)^2].
\tag{3}
\]
There is a concrete full classification of its enhanced equality cases, identical for every q≥1: densities proportional to
\[
\exp[-p_S(x-x_0)],
\]
where S is any full-dimensional n-simplex containing 0 (possibly on its boundary) and p_S(x)=inf{λ≥0:x∈λS}, with infimum over the empty set equal to +∞. The enhanced equality class includes both one-sided product exponentials and symmetric Laplace in dimension one; it is strictly larger than the equality class of the ordinary entropy-covariance lower bound. Without its residual term, equality in (3) occurs exactly for the affine-exponential family from (S). For any q≥1, a deficit ≤δ above the ordinary sharp entropy-covariance bound implies R_f≤exp(2δ)−1. Uniform convex-body densities have R_f=0, so this is not a complete metric stability theorem.

The matrix form can be strictly stronger than the scalar form when the potential has a nontrivial convex decomposition. For independent coordinates the separate coordinate potentials have diagonal residual covariance, yielding the product of scalar remainder factors instead of one plus their sum. No assumption of independence is required in (1).

## 2. Integrability

Use the usual upper semicontinuous representative of f, and V finite convex on the support interior, extended +∞ outside its closure with the closed representative at the boundary. The support boundary is null. Standard convexity gives a lower bound V(x)≥b||x||−C for some b>0,C finite on the interior: choose a compact interior ball on which V is bounded above. Convex midpoint balls rule out inf V=−∞ by integrability of e^(−V). Any sublevel containing that ball must be bounded, since an unbounded convex set with interior has infinite volume. Convexity along rays from the interior to a radius beyond that bounded sublevel gives linear growth just as in the standard exponential bound for log-concave densities. Consequently Σ positive definite finite, V has finite second moment because V²e^(−V) is bounded by a constant times e^(−V/2) away from its bounded negative part, and all relevant exponential tails are integrable.

Each convex V_i on the nonempty open convex support has an affine minorant \(\ell_i\) by an interior supporting hyperplane. The sum hypothesis gives
\[
\ell_i(x)\le V_i(x)\le V(x)-\sum_{j\ne i}\ell_j(x).
\]
Thus |V_i(x)|≤|V(x)|+C_i(1+||x||) with suitable constants. All W second moments finite. The closure in (2) does not change the interior support slices since V_i are continuous there; any new slices in the base boundary have zero (n+r)-dimensional volume. The set E is convex and full-dimensional by continuity of V_i on an interior ball and existence of t with all inequalities strict.

## 3. Exponential height lift and exact determinant

Define a density on Rⁿ×Rʳ by
\[
F(x,t)=\exp[-\textstyle\sum_{i=1}^r t_i]\,\mathbf 1_{E}(x,t).
\]
It is log-concave. For each x in the support interior, integrating coordinatewise in t gives e^(−Σ V_i(x))=f(x), proving normalization and the exact probabilistic representation
\[
(X,T)\sim F,\quad T_i=V_i(X)+Z_i,
\]
with Z_i independent unit exponentials, independent of X. The same integration at order q>0 shows
\[
\int F^q=q^{-r}\int f^q.
\]
Hence h_q(F)=h_q(f)+r b(q) for finite q>1; at q=1 this follows either by the limit or directly E Σ T_i=E V+r. At infinity the essential supremum equality follows by taking arbitrarily small positive heights above the graph on each positive-measure base near the essential supremum of f; equivalently take the L^q norm limit. Thus the relation holds also at ∞.

The joint covariance of (X,T) has diagonal X block Σ, off-diagonal block Cov(X,W), and T block Cov(W)+I_r. Its Schur complement is I_r+\(\mathcal R\), so
\[
\det\operatorname{Cov}(F)=\det\Sigma\det(I_r+\mathcal R).
\]
Apply (SR) in dimension n+r and subtract r b(q) to obtain (1). In the scalar case the residual formula is the standard least-squares identity, establishing (3) and its quantitative bound. This proof in particular needs no integer-concavity approximation. The alternative finite negative-power perspective-lift proof of the scalar result can be retained as a separate derivation if desired.

## 4. Equality including the scalar simplex-gauge characterization

Equality in (1) is precisely equality for F in (SR), hence F an affine exponential law. Its support must therefore be a translate of a full-dimensional simplicial cone (closure of the nonzero-density interior); both supports are closed convex sets with interior, so equality a.e. of densities implies equality of those closed sets. Conversely if E is such a cone write E=e₀+{Σ s_j w_j:s_j≥0} with n+r independent generators w_j. Finite mass of exp(−Σ t_i) on E implies that its linear exponent has strictly positive coefficients on all w_j, because its integral in independent coordinates is a product of nonnegative one-dimensional exponential integrals, each finite exactly for positive slope. In those coordinates and after positive coordinate rescaling, the normalized density is a product of unit exponentials. Consequently this condition is also sufficient, proving the matrix characterization.

When r=1, write the vertex e₀=(x₀,t₀), and scale each ray to height one, w_i=(u_i,1), i=1,…,n+1. Because the w_i are linearly independent, the u_i are affinely independent, so S=conv{u_i} is an n-simplex. The vertical direction (0,1) is a recession direction of every epigraph of the form (2); thus it is in the cone generated by (u_i,1), and its height-one section gives 0∈S. For a point (x₀+z,t₀+s), membership in E is exactly s≥0 and z∈sS, with height zero only at z=0. This is equivalent to s≥p_S(z): compactness of S makes the level-gauge equivalence closed, and 0∈S gives nested dilates. Projected finite gauge points include precisely the cone generated by S; the closed epigraph determines f almost everywhere. We obtain V(x)=t₀+p_S(x−x₀) on the interior finite domain. Conversely the closed epigraph of this shifted gauge is just the simplicial cone with generators (u_i,1), independent and of positive height. The density e^(−p_S) is integrable because p_S(x)≥||x||/max_{u∈S}||u||, and the simplex has interior so its integral positive. Choosing t₀ for normalization gives equality in the enhanced theorem. This proves the exact stated scalar family.

As a useful explicit example, the unit-scale symmetric Laplace density f(x)=e^(−|x|)/2 has S=[−1,1], Var X=2, and independent sign symmetry makes Cov(X,|X|)=0, while Var |X|=1. Thus R_f=1 and h_q(f)=log 2+b(q), yielding equality in (3) at every order, including ∞. Its nontrivial residual illustrates that the additive term is genuinely attained, not just a possibly loose correction that vanishes on all extremizers.

## 5. Attribution and scope

This is a downstream theorem conditional on the sharp log-concave Shannon bound (S), not a proof of that input or a first unenhanced entropy-covariance bound. Source: OpenAI, family 101, exact Theorem 1.2 in the October 5, 2026 primary manuscript https://github.com/openai/math/blob/main/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf . The scalar certificates in that research release are not a kernel replay of the full geometric headline.

Fradelizi, Li, Madiman, *Concentration of information content for convex measures*, EJP 25 (2020), arXiv:1512.01490v2, DOI 10.1214/20-EJP416, provide the exact normalized Rényi comparison; Fradelizi and Marín Sola, *Entropy, slicing problem and functional Mahler's conjecture*, arXiv:2406.07406v1 Proposition 5.2 and Remark 3.1, give a centered geometric lifting mechanism and explicitly discuss the sharp Shannon-to-maximum-density implication.

Dave Goel, *Rotated Cubes Attain Sharp Rates for Entropy Deficit Loss Under Projection and Entropy Gain Under Subgaussian Noise*, Hexagon:2612.10099v1, Theorem 5.1 proof pp. 8–9, https://hexagonmath.org/pdf/2612.10099v1 , directly uses the exponential epigraph height (of a sum of copies of V) with an independent exponential slack, and a Schur-complement regression calculation. We credit this exact lifting and covariance technique, not a first use of epigraphs or regression. The theorem here uses that mechanism and (S) for the explicit sharp all-order residual bound, its multi-potential matrix refinement, and the full scalar enhanced equality classification.

No claim is made for q<1. No general decomposition theorem for convex V into many components is needed: (1) holds for each finite given convex decomposition, including r=1.
