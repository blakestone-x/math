# Anisotropic lifted semigroup cap and an expanded arithmetic second-moment window

**Theorem.** In the all-degree model of [3998](../arithmetic-generator-cap-and-extreme-shell-removal-3998/theorem.md) and [3999](../arithmetic-linear-cap-for-short-numerators-3999/theorem.md), a nonzero native dual numerator v with |v_i|≤V gives, in every integer degree and over every field,
\[
G_b\ll_d b(1+V)^7.
\]
This improves the polynomial factor 23 in the published 3999 by using the special arithmetic strip of the lifted generators. In dimension d=5 and at q=2 the coupled estimate below removes, without any weight separation, the entire range R≥b^theta for theta>31/45≈0.68889. The simpler unconditional cap alone reaches theta>66/95. It still does not settle the lower intermediate scales or full moment convergence. On a fixed endpoint-separated window the stronger shell-sensitive cap controls theta>2/3. All geometry concerns generator counts in finite numerical semigroups; no independence or Haar disintegration is used.

## Anisotropic horizontal geometry and conductors

Use 3999's exact lifted data. For b>V≥1, let g=gcd(v_1,...,v_d,b)≤V, ℓ=b/g, and write p_i=c a_i−ℓ k_i with a_i=v_i/g, c invertible modulo ℓ. Include endpoint data (a_0,k_0)=(0,0) and (a_{d+1},k_{d+1})=(0,−g). The lifted integer columns e_i=(1,a_i,k_i) generate S and have rank three. In the real shear τ=K−(c/ℓ)A, their horizontal bounds are
\[
 |a_i|\le V/g,\qquad -g\le \tau(e_i)=-p_i/\ell\le0 .
\]
The shear preserves three-dimensional determinants. Hence every determinant of three columns is O(V), with constants uniform in c and ℓ. All coordinate magnitudes in original variables are O(V).

For the full rank-three semigroup choose independent generator columns B_i and let Δ=|det B|, a positive integer. The subgroup spanned by B has index at most Δ in gp(S). In that finite quotient each coset is reached by a directed generator walk of length ≤Δ−1 (the original generators generate as a monoid because the group is finite; follow a shortest walk). For any bounded rounding remainder z from flooring nonnegative generator coefficients, choose the representative p of its quotient class. Then z−p=B t with integer coefficients. The grade, A-coordinate, and sheared τ-coordinate of z−p are respectively O_d(Δ), O_d(Δ V/g), O_d(Δ g). Cramer's numerator after the shear is O_d(Δ V), so t=O_d(V). Adding the fixed offset h=⌈C_dV⌉∑B_i guarantees h+z∈S for every remainder, proving h+(cone(S)∩gp(S))⊂S. Importantly this conductor is a sum of O_d(V) original generators, a stronger formulation than an ambient coordinate bound.

The same generator-count bound holds for a conductor in each facet's own rank-two semigroup. Use two independent generators on the facet. If their A values differ, project to (H,A), where the minor is nonzero and the coset index is at most its absolute determinant Δ_F. The same finite-walk and Cramer argument gives coefficients O_d(V/g), since the coordinates of a replaced column are O_d(Δ_F) and O_d(Δ_F V/g). If the chosen independent generators have equal A=a_*, their span obeys A=a_*H, so all generators on that facet do too. Project instead to (H,K), and in the determinant subtract (c/ℓ)a_* times the grade row from the K row; this is allowed in evaluating Cramer's numerator and denominator. The horizontal bound g now gives coefficients O_d(g). Either is O_d(V). Projection is injective on the relevant real facet span, and index statements are made in the generated group, not a saturated ambient plane.

For a facet F fix a nonnegative primitive integral support form λ_F. Because λ_F(e_i) is the absolute determinant of e_i and two independent facet columns divided by a positive integer, every λ_F(e_i)=O(V). Consequently the interior subtraction threshold L0 is O_d(V²): if x has all facet slacks above L0 then x−e_i lies in S for every i by the full conductor. In an irreducible equal-grade pair x,y with the same actual projection, both must therefore be within L0 of some facet (otherwise subtract any generator used by the other). If both are near the same facet F, split either original representation into its off-face part (at most L0 terms, since nonzero integral slacks are at least one) and its on-face part. The off-face part has every facet slack O_d(V³). The F-conductor plus one fixed generator on F has slack O_d(V²) everywhere. Thus if both x and y have all other facet slacks above a common L1=O_d(V³), that chosen facet generator can be subtracted from both, as in 3999. In any irreducible pair there are therefore two distinct independent facet forms, one bounded by L0 and the other by L1, on points of the pair (possibly the same point).

## Relation count

Assume all actual generators have degree bounded by H_*≤2b; the endpoint-module presentation in 3998 always gives H_*=2b. For a cross-triple pair of degree ≤H_* its difference is m(0,ℓ,c), and
\[
 |m|\le 2H_* (V/g)/\ell=2H_*V/b .
\]
Fix m and the two distinct facet forms and which point supplies which slack. After y=x+m(0,ℓ,c), the possible pairs of integer levels on x number O_d(V^5), since the first has width O(V²) and the second O(V³), irrespective of the affine translations. Each level pair defines a line; all bounded coordinates of x are O_d(H_*V), so 1-separated integer points number O_d(H_*V) on the line. There are O_d(1) facet and label choices. Thus irreducible cross-triple pairs number O_d(H_*V^6(1+H_*V/b)). Including one binomial per pair suffices by the degree-reduction induction of 3999.

The lifted same-triple ideal requires O_d(V^4) generator binomials. Use 3999's signed-orthant cone argument: a primitive extreme ray of a signed kernel cone has support at most four; its cofactors are O(V). At rank three the bound is the sheared three-column determinant; at rank two select a height row and either horizontal coordinate (original entries O(V)); rank one is immediate. Subtracting a primitive ray from a conformally indecomposable integer point when its coefficient is at least one proves the lifted generating degree O_d(V). At each grade up to O_d(V), A ranges over O_d(V·V/g) integer values and for each A the sheared horizontal range has O_d(Vg) possible integer K's, so there are O_d(V^4) triples total. Each triple fiber needs at most d+1 component-tree links (distinct components have disjoint variable supports). This construction is valid over every field.

With H_*=2b this yields G_b≪_d bV^7. If b≤V the earlier quadratic cap suffices. At a shell t≤R<2t, transference gives V=O_d(1+b^(1−1/d)/t) and 3998's uniform first-moment bound for a marked dual gives probability O_d(t^-d). Since t≤C_d b^(1−1/d), summing shells gives
\[
\mathbb E[G_b^q; R\ge b^\theta]\ll_{d,q} b^{q+7q(1-1/d)-\theta(d+7q)}
\]
for q>0 and 0<theta<1−1/d. In d=5,q=2 this is b^{66/5−19theta}, hence decays when theta>66/95.

If the endpoint margin η≥η0>0, the endpoint-minimal rounds of 3998 give degree O_d(η0^-1 b^(1/d)R) to each Apéry representative, and adjacent least-common-multiple transitions have at most twice that degree. Thus H_*=O_{d,η0}(b^(1/d)t) and 1+H_*V/b=O_{d,η0}(1). The lifted term O(V^4) is subsumed by H_*V^6. The resulting moment bound is
\[
\mathbb E[G_b^q;R\ge b^\theta,\eta\ge\eta_0]
\ll_{d,q,\eta_0} b^{q(6-5/d)-\theta(d+5q)}.
\]
At d=5,q=2 this decays for theta>2/3. Both estimates are partial and do not identify the behavior of most intermediate shells.


## Coupled endpoint-margin refinement with no separation assumption

On a shell t≤R<2t choose a common uniform numerator bound V≈1+b^(1−1/d)/t, increasing its implied constant by a factor depending only on d. The largest possible t is O_d(b^(1−1/d)), so b^(1/d)t≈b/V. Use the degree bound H_*≪_d min(b,b/(η V)), combining the unconditional prefix argument with endpoint balancing; this determination does not require that η be bounded below. The same deterministic relation count therefore gives
\[
G_b\ll_d bV^7\min\{1,(\eta V)^{-2}\}.
\]
For ηV≤1 use the unconditional cap; for ηV>1, use H_*≪b/(ηV) and 1+H_*V/b≪1/η (since η≤1/2). The lifted O(V^4) term is always smaller than the resulting bound. In 3998's notation the exact-order joint estimate is P(R≥t,η≤s)≪_d (σ(b)/b)s t^{-d}. Apply it to η≤1/V and to dyadic bands 2^j/V<η≤2^(j+1)/V. Since q>1/2, the ensuing geometric sum with ratio 2^(1−2q) gives
\[
 \mathbb E[G_b^q;t\le R<2t]\ll_{d,q} (\sigma(b)/b)b^q V^{7q-1}t^{-d}.
\]
Together with the unconditional moment bound above, this yields in particular, for q≥1 and theta in the earlier range,
\[
 \mathbb E[G_b^q;R\ge b^\theta]\ll_{d,q}
 (\sigma(b)/b)b^{q+(7q-1)(1-1/d)-\theta(d+7q-1)} .
\]
In d=5 at q=2 the exponent is 62/5−18theta, so the all-weight second moment tends to zero above every theta>31/45. This statement uses the same all-degree model as 3998, including composite b; the mild divisor factor satisfies σ(b)/b≤1+log b.


Independent cold audit reconstructed the sheared minor estimates, the integral rank-two and rank-three quotient arguments, both slack thresholds, and the divisor-weighted endpoint integration. In the shell application the chosen V is below b for all sufficiently large b; the finitely many small degrees are absorbed in the constants. The proof does not imply bounded or convergent total arithmetic second moments.
