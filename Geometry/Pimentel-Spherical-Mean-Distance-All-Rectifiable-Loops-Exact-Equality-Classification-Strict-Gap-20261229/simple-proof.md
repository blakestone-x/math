# Pimentel spherical mean distance Q15: all minimizers at distinguished lengths, strict gap at every other length

Frozen Dec29 2026. Primary João Víctor Moreira Pimentel, *The mean distance to a simple closed curve on the sphere*, arXiv:2609.09638v1 Sep9, 2026, https://arxiv.org/html/2609.09638v1. Section 6 Question 15 (lines307–310) explicitly asks classification of all minimizers at distinguished lengths L_n, and exact J(L) at other lengths. Source Proposition 13 already classifies equality under additional thickness assumption via Gerlach–von der Mosel; their original rope classification and source tube bounds are essential antecedents. New result removes thickness assumption by scalar coarea and robust alternating crossings; compactness yields strict infimum gap at every non-distinguished L, not merely nonattainment. No exact value of J at other lengths or general existence assertion. Own exact source GitHub ID0; prior agent direct live WRS13749 exact ID0, sphere filling7 unrelated, conventional historical/24mo/rolling90d result only source, older Gerlach classification and EmergentMind open question, no exact equality-to-thickness proof found, no author linked repo. Provisional gate clear. Two independent mathematical HARD PASS audits completed.

## 1. Definitions and main statement

Let S² be the unit sphere with geodesic distance d and usual surface area. For a nonempty compact trace Γ, write d(x,Γ)=min_{y∈Γ} d(x,y),
  A_Γ(r)=Area{x:d(x,Γ)≤r}, R_Γ=max_x d(x,Γ),
  Jcal(Γ)=(4π)^−1 ∫_{S²} d(x,Γ) dA(x).
For L>0 define J(L)=inf Jcal(Γ) over rectifiable simple closed curves of length L, as in source. For L≥2π let θ=arcsin(2π/L)∈(0,π/2],
  j(L)=θ−tan(θ/2).
For n≥1 define θ_n=π/(2n), L_n=2π/sinθ_n. Source Proposition6 yields A_Γ(r)≤2L sin r for r∈[0,θ] for simple curves of length L≥2π, Corollary7 Jcal≥j(L), Proposition8 equality implies A_Γ(r)=2L sin r for all r∈[0,θ] and R_Γ=θ. Lemma11 exhibits sphere-filling ropes β^{n,k}, with 0≤k<n and gcd(k,n)=1 (k=0 allowed precisely n=1), and establishes length L_n and Jcal=j(L_n). Source Proposition13: if a rectifiable simple closed Γ of length L≥2π has Jcal=j(L) and thickness Δ(Γ)≥sinθ, then L=L_n and Γ is congruent to β^{n,k}. Thickness in source §5 is inf of radii of Euclidean circumcircles through all triples of distinct trace points. This theorem relies on Gerlach–von der Mosel's classification of sphere-filling thick ropes.

THEOREM. For every L≥2π, J(L)=j(L) if and only if L=L_n for some positive integer n. At L=L_n, all minimizers (with no regularity beyond rectifiable simplicity) are exactly the β^{n,k} up to congruence. In fact the source lower bound is separated from the infimum by a strict positive gap J(L)−j(L)>0 at every fixed non-distinguished L≥2π. This is qualitative; it does not compute that gap or the exact value J(L) there. All near-minimizing sequences at a distinguished length have subsequences converging in Hausdorff metric to one of those congruence classes, and their arclength parametrizations admit uniformly convergent subsequences to a length-L simple parametrization (no rate). No general existence result at non-distinguished lengths is asserted.

The key new geometric statement is valid initially for closed Lipschitz parametrizations, not necessarily simple. We prove it next.

## 2. Scalar coarea crossing count identity

Let γ:R/L₀Z→S² be any closed Lipschitz parametrization, with L₀>0 a parameter period. It has finite parametrized length ℓ=∫_0^{L₀}|γ'(t)|dt (Euclidean speed equals spherical speed). Its compact trace is Γ. For x∈S² put f_x(t)=⟨x,γ(t)⟩. For a∈(−1,1), denote N_x(a)=# {t∈R/L₀Z : f_x(t)=a}, counted with parameter multiplicity, possibly infinite. For a.e. pairs (x,a) under surface area × Lebesgue, this count is finite and every preimage is a differentiability point of f_x with nonzero derivative. Indeed one-dimensional area/coarea formula for Lipschitz f_x gives ∫_−1^1 N_x(a)da=∫|f_x'|dt<∞, and the nondifferentiability set contributes zero image measure by the Lipschitz null-set property; the zero-derivative set has zero image measure again by area formula restricted to that set. Fubini gives these facts for a.e. pair. The circle can be parametrized on [0,L₀) since the repeated endpoint affects only a null set of levels for each x. Standard coarea measurability applies; for the count directly, {N_x(a)≥k} is a countable union of compact-projection conditions requiring k roots mutually separated by at least 1/m in the parameter circle, so measurable.

For any bounded nonnegative measurable test ψ on (−1,1), scalar area formula and Tonelli give
 ∫_−1^1 ψ(a) ∫_{S²}N_x(a) dA(x) da
 = ∫_0^{L₀} ∫_{S²} ψ(⟨x,γ(t)⟩)|⟨x,γ'(t)⟩| dA(x) dt.
At every differentiability t, γ'(t) is orthogonal to γ(t). If its speed b=|γ'|>0, write orthonormal basis γ(t),e₁=γ'/b,e₂ tangent; if b=0 the integrand is zero. Use sphere coordinates x=aγ+√(1−a²)(cosφ e₁+sinφ e₂), a∈(−1,1), 0≤φ<2π. Area element is da dφ, and |⟨x,γ'⟩|=b√(1−a²)|cosφ|. Integrating in φ yields 4b√(1−a²), and integrating in t gives
  ∫_{S²} N_x(a) dA(x)=4ℓ√(1−a²)     for a.e. a∈(−1,1).
Equivalently
  ∫_{S²} N_x(cos r) dA(x)=4ℓ sin r      for a.e. r∈(0,π).
A change of variable a=cos r preserves local null sets on (0,π).

For a regular pair (x,r) as above, every root changes sign: differentiability with nonzero derivative yields opposite signs on the two sides for sufficiently small parameter displacement. Finite roots on the circle then alternate between entries and exits. If the curve has at least one strict interior point and one strict exterior point for the ball B(x,r), there are at least two roots, and if there are four cyclically ordered points alternating strict interior/exterior, at least four roots by continuity along four disjoint parameter arcs. If the ball misses the trace, N=0 except possible nonregular tangencies; these are negligible for a.e. (x,r). We only need these elementary count inequalities, not any smooth normal map.

## 3. Equality in tube bound forces the absence of alternating crossings

Lemma: let L≥2π, θ=arcsin(2π/L), and γ be a closed Lipschitz parametrization of length ℓ≤L. Assume R_Γ≤θ and
  A_Γ(r)=2L sin r for a.e. r∈(0,θ).
Then ℓ=L. Moreover for every x∈S² and every r∈(0,θ), there are no four distinct parameters in cyclic order with images alternately strictly inside B(x,r), strictly outside the closed ball, strictly inside, and strictly outside.

Proof: for any x and r<θ, Γ cannot be contained in the closed ball Bbar(x,r). Otherwise antipodal point −x would have distance at least π−r>θ to Γ, contradicting R_Γ≤θ (since θ≤π/2). Thus for any such ball a strict exterior parameter exists. Surface-area level sets {x:d(x,Γ)=r} are null for a.e. r simply because these disjoint level sets have finite total measure; at most countably many have positive area. For a.e. radius r with coarea regularity and this level-null property, almost every x in its tube has a strict inside and a strict outside point, so N_x(cos r)≥2. Consequently
  2 A_Γ(r) ≤ ∫_{S²}N_x(cos r)dA(x)=4ℓ sin r≤4L sin r.
By assumed equality a.e. radius, all inequalities are equalities, forcing ℓ=L and N_x(cos r)=2 a.e. in the tube, N=0 outside, for a.e. r∈(0,θ). Thus for a.e. (x,r) in S²×(0,θ) four alternating strict points are impossible.

If there were such four parameters for any fixed x₀,r₀ with 0<r₀<θ, strict inequalities would persist at the same four parameters on a nonempty open neighborhood of x₀,r₀ in the product S²×(0,θ) by continuity of distance. Such a neighborhood has strictly positive surface-area × dr measure. For a.e. pair therein the crossing count is ≥4, contradicting the equality conclusion. This proves the all-x, all-r alternating exclusion, without a differentiability assumption on γ beyond Lipschitz. Note we only prohibit robust strict alternation, not make an unsupported claim that every open-ball intersection is connected if a boundary level degeneracy occurs.

## 4. Direct thickness bound

Under the lemma assumptions, suppose additionally γ is simple (or prove simplicity in next section). Suppose by contradiction three distinct trace points a,b,c have Euclidean circumradius ρ<sinθ. Three distinct points of S² cannot be collinear; their affine plane cuts S² in exactly their circumcircle. Choose the unit normal x of this plane with positive dot value on the plane (positive exists because circumradius<sinθ≤1 excludes a plane through the origin). Specifically ⟨x,a⟩=⟨x,b⟩=⟨x,c⟩=√(1−ρ²)=cos r, where r=arcsinρ has 0<r<θ. Thus
  a=cos r x+sin r u_a, b=cos r x+sin r u_b, c=cos r x+sin r u_c
with distinct unit tangent azimuth vectors u_a,u_b,u_c perpendicular to x.

By R_Γ≤θ there exists a trace point w strictly outside Bbar(x,r) by the antipodal argument above. It differs from the three points. Use cyclic parameter order to label the triple so that w lies on the arc between a and b not containing c. Then parameters occur in order a,w,b,c. This relabeling is always possible because the three points divide the parameter circle into three arcs; w lies in their union of interiors.

Tilt the center away from c along its azimuth: for small δ>0 let x_δ=cosδ x−sinδ u_c. Its inner products with the three points are
  ⟨x_δ,p⟩=cosδ cos r−sinδ sin r⟨u_c,u_p⟩, p∈{a,b,c}.
Since ⟨u_c,u_a⟩<1 and ⟨u_c,u_b⟩<1, both a,b have strictly larger inner product than c. Choose threshold z_δ strictly between ⟨x_δ,c⟩ and min(⟨x_δ,a⟩,⟨x_δ,b⟩), for example their midpoint, and radius r_δ=arccos z_δ. Then r_δ→r as δ↓0, hence in (0,θ) for sufficiently small δ. Points a,b are strictly inside B(x_δ,r_δ), c strictly outside closed ball. Since d(x,w)>r, w remains strictly outside by continuity for small δ. Thus a,w,b,c alternate strictly inside/outside, contradicting §3.

We conclude every triple circumradius ≥sinθ, so Δ(Γ)≥sinθ exactly in Pimentel's definition. This direct triple proof avoids invoking reach equivalence or regularity of arbitrary curves. It also shows why potential constant arcs on small circles cannot escape a strict-crossing argument: perturb the ball center and its radius to split the arc.

## 5. Full classification at equality and strict infimum gap

For an actual simple curve Γ of length L≥2π with Jcal=j(L), use source Proposition8 and arclength Lipschitz parametrization. The lemma applies with ℓ=L and gives §4 thickness. Source Proposition13 now applies without an extra assumption: L=L_n and Γ congruent to β^{n,k}. Conversely every β^{n,k} attains by source Lemma11. In particular this completely answers the first part of Question15, the classification at all distinguished lengths, and rules out *attainment* of j(L) at any other length.

To prove strict inequality of the infimum itself, suppose J(L)=j(L). Choose simple Γ_i length L with Jcal(Γ_i)→j(L). Parametrize each at unit speed on common circle R/LZ, so γ_i are 1-Lipschitz for the geodesic metric with values in compact S². Arzelà–Ascoli gives a uniformly convergent subsequence to a closed 1-Lipschitz γ. Its parametrized length ℓ≤L, and its compact trace Γ is the Hausdorff limit of Γ_i; uniform convergence in the sphere metric gives this directly. The distance functions converge uniformly by |d(x,Γ_i)−d(x,Γ)|≤d_H, hence Jcal(Γ)=j(L). No simplicity of the limit is assumed.

We pass the known tube bound of Γ_i to Γ: for any fixed 0≤r<θ and ε>0 with r+ε<θ, for all sufficiently large i,
  {d(x,Γ)≤r}⊂{d(x,Γ_i)≤r+ε}.
Taking areas, source Proposition6 for Γ_i yields A_Γ(r)≤2L sin(r+ε); let ε↓0 to obtain A_Γ(r)≤2L sin r for all r<θ. No continuity of A_Γ is needed here. Layer-cake remains valid for any compact Γ, so
  Jcal(Γ)−j(L)
   =(4π)^−1∫_0^θ(2L sin r−A_Γ(r))dr + ∫_θ^π(1−A_Γ(r)/(4π))dr.
Both integrands nonnegative, giving A_Γ(r)=2L sin r for a.e. r<θ, and A_Γ(r)=4π for a.e. r>θ. It follows R_Γ≤θ: otherwise some x has distance >θ, and by continuity a nonempty open neighborhood is uniformly farther than some radius s>θ, making the second integral strictly positive on a nontrivial interval of radii. Thus all hypotheses of §3 hold.

It gives ℓ=L. Since γ is 1-Lipschitz on a circle of length L, its speed is ≤1 a.e.; equality of length ℓ=L implies |γ'|=1 a.e. Hence γ has no constant nontrivial parameter subarc. We now prove injectivity on the parameter circle. If γ(t₁)=γ(t₂)=p for distinct parameters, both complementary parameter arcs from t₁ to t₂ have positive length and cannot be constant. Choose an image w₁≠p on one arc, w₂≠p on the other. Take 0<r<min(θ,d(p,w₁),d(p,w₂)). At center p the four cyclic parameters t₁,w₁,t₂,w₂ alternate strictly inside/outside B(p,r), contradiction to §3. Hence γ is injective on the circle, so it is a rectifiable simple closed curve of length L. The full equality classification from preceding paragraph now forces L=L_n. This proves the strict numerical gap at every fixed non-distinguished L, despite the lack of a general minimizer existence theorem, and gives the stated subsequential compactness of near-minimizers at any distinguished length (each subsequence approaching the infimum admits such a simple limit).

## 6. Scope and priority

This proof resolves Pimentel Question15's complete minimizer classification and strict separation from the candidate explicit lower bound at all other lengths, but does not compute J(L) for those other lengths or establish attainment there. For L≤2π the source already gives exact values and circles, and for L_n source already gives exact value and thick rope constructions; none is a new claim. The classification of thick sphere-filling ropes and their construction are Gerlach–von der Mosel's prior, used through Pimentel Proposition13. The crossing formula is elementary one-dimensional area/coarea (classical); new use is robust strict alternation, direct circumcircle perturbation and equality-limit simplicity, requiring no medial-axis regularity. Independent HARD PASS reviews and final direct source-specific priority screening completed, priority provisional.
