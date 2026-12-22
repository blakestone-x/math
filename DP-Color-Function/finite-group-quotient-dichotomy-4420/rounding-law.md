# Exact irrational rounding law for the nonquasipolynomial DP-color example
Direct but substantive refinement of the internally audited construction [irrational optimizer](../irrational-optimizer-4415/theorem.md) (the same graph, no new topology). No claim about all DP-color graphs.

**Theorem.** For the constructed graph G, n=|V(G)|, with coefficient C>0 (C=1 in explicit tuning), there are real algebraic constants e_0=1,e_1,...,e_14 in Q(sqrt3) and a real algebraic phase shift theta in Q(sqrt3) such that along even q,
 q^{14} [ P_DP(G,q)/q^n − Σ_{j=0}^{14} e_j q^{-j} ]
 = 4 sqrt3 C dist(q/(2sqrt3)+theta, Z)^2 + O(1/q).
Consequently the normalized residual has cluster set [0,sqrt3 C] and converges in empirical distribution (along even q, or any fixed nonempty even arithmetic progression) to the law with CDF sqrt(y/(sqrt3 C)) for 0≤y≤sqrt3 C, and 0/1 outside that range. In particular no real constant coefficient at rank14 can complete the asymptotic expansion through that order, even on a fixed arithmetic progression of even q. The first irrational coefficient e_12 is b_12−2C/(3sqrt3) from the earlier theorem. This is more than nonquasipolynomiality: it is an explicit arithmetic oscillation in the large-q asymptotics.

## Proof
For the exact two-orbit action family from the prior theorem, the normalized proper count Z(t,r) is a fixed polynomial with rational coefficients by inclusion-exclusion: t=1/q and r=f/q; component common fixed fractions are linear rational polynomials in r. By the previous proof all ordinary minimizing covers at sufficiently large even q lie within this family, where feasible r∈{0,2/q,...,1}. The engineered expansion has variable part C t^{12}(r³−r) through rank12. Define
 H(t,r)=[Z(t,r)−Z(t,0)]/t^{12}.
The numerator is divisible by t^{12} as a polynomial in t,r, so H analytically extends to t=0, with H(0,r)=C(r³−r). Its unique minimum over [0,1] is r_0=1/sqrt3, with positive second derivative H_rr(0,r_0)=6Cr_0=2sqrt3 C.

By the analytic implicit-function theorem, there is an analytic function r_*(t)=r_0+a t+O(t²) satisfying H_r(t,r_*(t))=0 near t=0. It is the unique global minimizer for sufficiently small real t>0: uniform convergence to H(0,·) gives a positive gap outside any fixed small neighborhood of r_0, and H_rr remains strictly positive inside such a neighborhood. Choose an interval on which strict convexity holds. For sufficiently large q every discrete minimizer is within this interval (a nearest grid point to r_*(t) beats the gap). Because H is strictly decreasing left and increasing right of r_*, the discrete minimum occurs at one of the two grid points enclosing r_*; all other grid points in interval are worse. Both enclosing points lie within 2t of r_*.

Uniform Taylor expansion around r_* gives, for either enclosing grid point r,
 H(t,r)−H(t,r_*)=(1/2)H_rr(0,r_0)(r−r_*)²+O(t³).
Indeed H_rr(t,r_*)−H_rr(0,r_0)=O(t); bounded third derivative supplies cubic error. Taking min of the two values alters only O(t³), regardless of tie, hence the actual normalized proper count obeys
 Z_min(t)−Z(t,r_*(t))
 = t^{12}(1/2)H_rr(0,r_0)(2t)^2 dist(r_*(t)/(2t),Z)^2+O(t^{15})
 = 4 sqrt3 C t^{14} dist(q r_*(1/q)/2,Z)^2+O(t^{15}).
Since dist(·,Z) is 1-Lipschitz, bounded by1/2, its square also 1-Lipschitz. Substitute q r_*(1/q)/2=q/(2sqrt3)+a/2+O(1/q) to obtain displayed formula with theta=a/2 and O(1/q) residual after scaling.

The continuous envelope E(t)=Z(t,r_*(t)) is analytic. Its Taylor coefficients through rank14 are e_j; error O(t^{15}). They lie in Q(sqrt3): H has rational coefficients, r_0∈Q(sqrt3), and recursive comparison in H_r(t,r_*(t))=0 determines each new Taylor coefficient by dividing by nonzero H_rr(0,r_0) in this field. This also gives a∈Q(sqrt3), and substitution into rational polynomial Z gives e_j in field.

For q=2k, phase is k/sqrt3+theta. Irrational rotation is equidistributed modulo1; directly for every nonzero integer h its exponential mean is a geometric-series average with bounded numerator and denominator 1−exp(2π i h/sqrt3)≠0, so tends0; Weyl criterion. A fixed even arithmetic progression q=q_0+2d k likewise has irrational step d/sqrt3. The continuous function 4sqrt3 C dist(x,Z)^2 of the phase has range [0,sqrt3 C], hence exact cluster interval; empirical convergence follows from equidistribution and the uniform o(1) perturbation (continuous bounded test functions suffice). If U uniform on [0,1], dist(U,Z) is uniform on [0,1/2], giving CDF 2*sqrt(y/(4sqrt3 C)) = sqrt(y/(sqrt3 C)) on this range. The mean oscillatory correction is sqrt3 C/3 if desired.

Suppose an expansion with real coefficients through rank14 existed on any such progression. Rank0...13 coefficients forced uniquely to e_0,...,e_13 by successive limiting subtraction, using O(t^{14}) discrepancy. Then rank14 residual relative to that polynomial would need converge to a constant, but its cluster set is [e_14,e_14+sqrt3 C] of positive length. Contradiction. QED.

Dependencies: previous fully audited ordinary minimizer restriction and normalization; standard analytic implicit-function theorem, Taylor uniform estimate, classical irrational rotation equidistribution. This is a direct derivation, not a new open problem solved. Independent internal cold audit passed; no external peer review.