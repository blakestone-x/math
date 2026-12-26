# Why the bare Appendix A.1/A.2 assumptions do not suffice for a collisionless kinetic operator-norm gap

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `5ae40318eb3682352e30264fce36e7ebaee85e1847a4459f828826a6fc97a702`. No external peer review or settled priority. For strict source speed support, the stated lower bound is chosen conservatively; the actual annulus law is unchanged.
Exact scope companion for Lods–Mokhtar-Kharroubi Appendix A.6, 26 December 2026. Independently internally audited counterexample to the literal reading without diffuse regularity/weak compactness, not an accepted erratum and not a counterexample to the intended regular-kernel theorem.

## 1. Source wording and distinction
Original B. Lods and M. Mokhtar-Kharroubi, J. Evolution Equations 22 (2022), 25, arXiv:2105.09662v2, DOI10.1007/s00028-022-00777-8. Appendix A Definition A.1 assumes a mixture H=αR+(1−α)K, K stochastic diffuse satisfying Assumptions1.2, R a flux-preserving bi-measurable velocity bijection preserving speed, with C¹ diffeomorphism as specified. A.2 is cβ=(1+osc β)^2−β_max²<1. Proposition A.4 restates only A.1/A.2, while its proof imports weak compactness and Fourier estimates from the preceding argument. Conjecture A.6 uses the assumptions of A.4 and asks operator-norm exponential convergence. The preceding Theorem4.12 used Assumptions4.3 for the diffuse isotropic K; section4 separately assumed the weak compactness conclusion of Thm3.7. Our positive companion theorem establishes precisely the natural regular-kernel interpretation, with full C¹ geometry and only β_min>0. This short result shows that one must not drop the kernel regularity altogether.

**Theorem.** If only the literal A.1/A.2 assumptions (plus original phase Assumptions1.1) are imposed, operator-norm convergence can fail maximally, even on the unit ball, with compact velocities bounded away from zero, constant accommodation β=1/2, bounce-back reflection, and an everywhere a.e. strictly positive isotropic diffuse kernel. There is a unique normalized invariant density Ψ and its rank-one mass projection P, yet
  ||U_H(t)−P||_{B(L¹)}=2     for every finite t≥0.
Consequently no norm-exponential convergence, nor even norm convergence, holds in this bare class. We will explicitly identify the missing regularity/weak-compactness assumption violated by the example.

## 2. Concrete model
Let d≥2, Ω={x∈R^d: |x|<1}, V={v:1≤|v|≤2}, and m the Lebesgue measure restricted to V. These satisfy source Assumptions1.1: compact support, absolute continuity and radial symmetry, speed lower bound r₀=1/2 (the actual speeds are at least 1). Define a disjoint radial partition of [1,2) by I_i=[2−2^{−(i−1)},2−2^{−i}) for i≥1, so I₁=[1,3/2), I₂=[3/2,7/4), and so on; values at endpoints and |v|=2 have zero radial measure. Let V_i={v:|v|∈I_i}. At every boundary point y, normalized inward/outward fluxes for these bands have common total
  m_i^∂=∫_{v∈V_i,v·n(y)<0}|v·n(y)|dv
         = c_d∫_{I_i} ρ^d dρ,
a positive number independent of y, with c_d=∫_{σ·e<0}|σ·e|dσ>0. Also set m_i=Leb(V_i). Because 1≤ρ≤2, the ratio m_i/m_i^∂ is bounded above and below independently of i.

Choose probability π_i=2^{−i} and holding escape ε_i=2^{−i}. Define
 q_i=(π_i ε_i)/(Σ_j π_j ε_j)=3·4^{−i},
 P_{ij}=(1−ε_i)1_{i=j}+ε_i q_j.
This is a strictly positive infinite stochastic matrix. Its stationary distribution is π, verified directly:
 Σ_i π_i P_{ij}=π_j(1−ε_j)+q_j Σ_iπ_i ε_i=π_j.
For outgoing speed s∈I_i and incoming speed r∈I_j, set
  k(y,r,s)=P_{ij}/m_j^∂.
The kernel is independent of y and both direction arguments, positive a.e. in all speeds, and measurable. Its integral in inward velocity against |v·n(y)|m(dv) equals Σ_j P_{ij}=1 for every outgoing w outside null endpoints. Assign the remaining null values a normalized positive diffuse distribution if desired. Therefore this is the literal stochastic isotropic K of Assumptions1.2/A.1. Operationally it draws destination band according to P, then speed and direction according to that band's normalized inward flux measure. Direction always has the same cosine law and is independent of speed, so every K draw has a fixed positive probability of a direction whose inward-normal cosine is ≥1/2.

Take bounce-back R with v↦−v, which preserves flux and speed and is a C¹ diffeomorphism on Γ fibers, exactly source ExampleA.2(b). Take β=α=1/2 constants. Thus H=(R+K)/2, and cβ=(1+0)^2−(1/2)^2=3/4<1. The example lies strictly inside the literal source mixing coefficient condition.

## 3. Unique invariant density
Define h(v)=π_i/m_i^∂ for v∈V_i and let
  Ψ(x,v)=h(v)/( |Ω| Σ_i π_i m_i/m_i^∂).
This is independent of x, positive a.e., and normalized in X. Its flux trace is integrable since Σπ_i=1 and the boundary has finite area. Free transport derivative zero. Bounce-back R preserves h, and K h at inward speed r∈I_j equals
  Σ_i (π_i/m_i^∂) · m_i^∂ · (P_{ij}/m_j^∂)
 = π_j/m_j^∂ = h(r).
Thus incoming density equals H applied to outgoing density exactly; Ψ is a positive generator-null density. The known primary irreducibility criterion Lods–Mokhtar-Kharroubi–Rudnicki, arXiv1812.05397v2, Remark4.5 and Proposition4.6, applies to partly diffuse operators with ||α||∞<1 and k>0 a.e. on inward/outward pairs. Their Theorem4.7, given this positive normalized stationary density, identifies the unique invariant density and ergodic projection Pf=(∫f)Ψ; it does not require the weak compactness of Theorem5.1. These exact hypothesis checks use the original source's own predecessor, whose result applies to the compact annulus speed setting. Alternatively the strictly positive diffuse branch makes the boundary process irreducible and the generator resolvent positivity improving by the characteristic formula. No new irreducibility theorem is claimed.

For completeness generation and honesty here can also be seen directly by the path model. On the unit sphere a chord emitted with inward cosine c=−σ·n(y)>0 has length 2c. Velocities ≤2; every successive scatter, independently choosing diffuse with probability 1/2, therefore has uniform conditional probability p>0 of duration≥1/2 (cosine c≥1/2). Conditional exponential moment bound yields no explosion as below. The source stochastic semigroup is the actual path transport; characteristic formula has generator domain containing Ψ as its boundary traces are integrable. No reliance on the source A.4 spectral proof.

## 4. Norm distance does not decrease
Initial probability density f_i≥0 of mass one can be any X-density supported on Ω×V_i. A deterministic reflection cannot change bands. Given any boundary hit while still in band i, the probability of leaving that band is at most ε_i (indeed at most β ε_i), by the construction of P. This conditional bound holds even if current state and past flight times are given.

For fixed calendar t, the number M(t) of boundary hits has a uniform finite expectation under every initial phase. To prove this, with θ>0 and τ full post-scattering flight duration, the probability p of τ≥1/2 yields E(e^{−θτ}|past)≤q:=1−p(1−e^{−θ/2})<1. Thus P(M(t)≥N)≤e^{θ t}q^{N−1}, uniformly, and E M(t)≤e^{θt}/(1−q)=C_t. Consequently the chance of at least one band exit by t starting in band i is at most ε_i C_t. Indeed at each potential collision k the event its time is ≤t and no previous exit is determined just before the scattering draw, so the conditional probability of exit at that step is bounded by ε_i. Sum these probabilities to bound first exit by ε_i E M(t). In particular
  ∫_{Ω×V_i} U_H(t) f_i ≥ 1−ε_i C_t.
The invariant density mass on Ω×V_i is
  μ_i= π_i m_i/m_i^∂ / Σ_j π_j m_j/m_j^∂ →0.
For any two probability densities the L¹ distance is twice total variation, hence at least twice their probability difference on any one measurable set. Since Pf_i=Ψ,
  ||U_H(t)f_i−Pf_i||_1 ≥ 2(1−ε_i C_t−μ_i) →2  as i→∞
for every fixed finite t. Since U_H(t) and P are both operators of norm one, the upper bound on difference is two. This proves exact equality and excludes all positive exponential norm-decay rates.

If one insists on source's generator spectral projection terminology P₀, rather than ergodic projection P, the claimed convergence is still impossible: any operator-norm limit of this stochastic semigroup would itself be stochastic, preserve mass, be a projection onto the fixed subspace, and by the uniqueness from §3 necessarily equal P. Moreover ||U_H(t)(I−P₀)||→0 for a zero spectral projection would imply U_H(t)→P₀ (on its finite semisimple null range as source asserts) and again force P. If zero is not an isolated generator point for this example, the asserted spectral-gap conclusion already fails. We do not need to analyze its full generator spectrum to disprove the bare norm-convergence claim.

## 5. Exactly where the intended regularity excludes this example
The radial K has disjoint shrinking bands I_i of increasing trap strength; output values on I_i for input in I_i are at least (1−ε_i)/m_i^∂→∞ and the corresponding band output mass ≥1−ε_i→1. Hence the family is not collectively weakly compact under source Definition3.6: for any M the set of output speeds with k>M captures nearly full mass for sufficiently large i. It also fails the smooth/differentiable requirements and uniform radial bounds of Assumptions4.3. In particular ϖ=1_{[1,2]} is not strictly positive on [1,∞) as required by 4.3. The source A.4 proof's use of weak compactness of the purely diffuse two-transition term is not supported by A.1/A.2 alone. Our affirmative companion assumes the intended regular hypotheses (4.3, and source weak compactness follows therefrom), retaining all positive accommodation coefficients b>0 and proving the exact operator-norm statement by the finite-run argument. This resolves the scope ambiguity: affirmative natural regular interpretation, negative literal bare statement. No disproof of the paper's fully diffuse regular Theorem4.12; no accepted erratum; no novelty claim about the general principle that a positive recurrent countable Markov chain can have arbitrarily slow mixing. The mathematical contribution here is embedding that obstruction in the exact source partly diffuse kinetic formulation while keeping all literal A.1/A.2 conditions, including strict kernel positivity and a unique invariant density.

## 6. Primary credit and prior
Primary Appendix A and earlier Remark4.5/Thm4.7 verified directly at https://arxiv.org/pdf/2105.09662 and https://arxiv.org/pdf/1812.05397. Current ordinary exact-source and author searches as recorded in positive companion did not find this particular bare-assumption counterexample; priority not settled. All claims require independent mathematical audit before release.
