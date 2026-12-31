# Remaining abundances at critical first loss have the stationary face law

Additional corollary to the three preceding extinction-time, stationary-current and first-species companions; all explicit model hypotheses remain unchanged.

Write ν_{i,a} for the unnormalized face measure

  ν_{i,a}(dx_{−i})=Z_a^(-1) exp(−V(0,x_{−i})) ∏_{j≠i} x_j^(a_j−1) dx_{−i}

on the other coordinates, and recall κ_i(a)=ν_{i,a}(whole face). Define the probability μ_i*=ν_{i,a*}/κ_i(a*) using the limiting parameter vector. At the first threshold crossing let M_k be the vector of remaining abundances X_{−i}(τ_k) on the event C_k=i. For every fixed t≥0, i∈J and bounded continuous test H on the remaining-coordinate closed box or orthant,

  E[1_{rτ_k≤t, C_k=i} H(X_{−i}(τ_k))]
    − (r_i/r)(1−exp(−t)) ∫ H dμ_i* →0.

Thus if the rate proportions converge, the marked joint first-loss law is exponential time independent of the label and, conditional on any label of positive limiting mass, the remaining-coordinate mark has the stationary face law, independent of time. The label proportions may fail to converge; the displayed moving-proportion approximation still holds. The same conclusion includes the specified stationary currents. For labels of vanishing probability, no conditional mark assertion is implied by this absolute error. The statement does not assert total variation convergence or unbounded mark moments.

## Proof

For n=1 the mark is a singleton and this reduces to the first-species theorem. Otherwise first consider a smooth test H compactly supported in the interior of the remaining-coordinate box or orthant, with 0≤H≤1. Let ψ_i=(1−g_i)∏_{j≠i}g_j be the smooth boundary lift in that companion, and f=f_0/||f_0||₂ its normalized product cutoff. Use ψ_{i,H}=H(x_{−i})ψ_i in place of ψ_i. It vanishes at any exit of a target other than i, with value H(x_{−i})∏_{j≠i}g_j(x_j) on the pure i-exit face; it vanishes at simultaneous exits. Its L² norm on U still tends to zero. Since H is compactly supported away from the other coordinate boundaries, multiplying by it preserves the reflecting-face properties of the extended test used in the stopped Green argument. On the orthant explicit tail and polynomial growth again show that the full generator of the extended test is square integrable; in the nonreversible orthant the same bounded rectangle exhaustion and stopped Itô argument apply.

We verify every extra energy/advection term. On U,

  1−g_i(x)=D_i^(-1)∫_x^δ χ_δ(y)y^(−a_i)dy   for ε_i≤x≤δ,

and this is zero above δ. Tonelli gives

  ∫_{ε_i}^δ (1−g_i(x)) x^(a_i−1)dx
       ≤ D_i^(-1)∫_{ε_i}^δ y^(−a_i) (y^a_i/a_i)dy
       ≤ δ/(a_i D_i)=o(r_i).

Here D_i∼I_i and κ_i has positive limit. Since 0≤1−g_i≤1, the same bound holds with its square. On the support of H and its derivatives, the other coordinates range over a fixed compact set, while x_i in this bound is ≤δ. Marginal factors, x_j and b_j for j≠i are consequently uniformly bounded there, with integrable power weights. Therefore

  ∫ |ψ_i B H|dπ=o(r_i),        ||ψ_i B H||²₂=o(r_i),
  ∫ Σ_{j≠i} c_j x_j ψ_i² |∂_j H|² dπ=o(r_i).

For H with compact support these conclusions use exactly the same box or unbounded pointwise coefficient bounds as in the first-species theorem; if b=0 the first two terms vanish. The derivatives of ψ_{i,H} are H∂ψ_i+ψ_i∂H, so E(ψ_{i,H})=O(r), ||Bψ_{i,H}||²₂=o(r) and ∫|Bψ_{i,H}|dπ=o(r), by these estimates and the original ψ_i estimates.

For its gradient pairing with f, the extra contribution E(f,ψ_i dH) is o(r) by Cauchy–Schwarz using E(f)=O(r) and the o(r_i) weighted gradient bound just proved. In the i-coordinate pairing, H is independent of x_i, so the original negative i-energy acquires H in the face integral. By the same uniform-in-layer compact and tail domination, this equals

  −c_i I_i^(-1) ∫ H dν_{i,a} + o(r_i)
    = −r_i ∫ H dμ_i* + o(r_i),

since ν_{i,a}→ν_{i,a*} against bounded continuous tests and κ_i(a)→κ_i(a*). For j≠i in the original paired derivative term, insert bounded H; the factor g_i(1−g_i) still makes that contribution o(r_j). Consequently

  E(f,ψ_{i,H}) = −r_i ∫ H dμ_i* + o(r).

All bounds required in sections 2–4 of the first-species companion now hold for this modified test. Specifically its principal current integral is o(r) using the L¹ bound; the transverse terms are o(1) by the integrated orthogonal energy and E(ψ_{i,H})=O(r), ||Bψ_{i,H}||²=o(r). The stopped Green identity and normalized time integration yield

  E_π[1_{X_0∈U, τ≤t/r} ψ_{i,H}(X_τ)]
     − (r_i/r)(1−exp(−t)) ∫ H dμ_i* →0.

The difference between this weighted boundary expression and the actual H-marked i-loss is nonnegative and at most the unmarked deficit between W_i and the actual i-loss, because H∈[0,1]. That unmarked deficit tends to zero by the first-species theorem. Initial excluded mass again tends to zero. This proves the statement for the smooth nonnegative compact tests; by linearity and rescaling it holds for all smooth compact interior tests.

To extend to all bounded continuous H, choose smooth compact interior cutoff χ with 0≤χ≤1 such that ∫(1−χ)dμ_i* is arbitrarily small; this is possible because μ_i* is a probability with density on the open remaining-coordinate face, assigning no mass to its boundary. The formula with χ, and the already-proved unmarked formula with 1, show that the actual expected ignored mass E[1_{rτ≤t,C=i}(1−χ)] is bounded in limsup by ∫(1−χ)dμ_i*, since (r_i/r)(1−e^−t)≤1. This also bounds the ignored mass in the predicted expression. On the compact support of χ, approximate χH uniformly by smooth compact interior functions. The result follows by first choosing χ and approximation, then taking k→∞, then sending approximation errors to zero. This proves the full test-function statement without needing mark tail moment estimates.

The independence conclusion when r_i/r converges follows from the joint cumulative-time and bounded-continuous mark identities, tightness as just shown and the exponential survival bound. In particular for labels of limiting proportion p_i>0 one may divide by P(C=i)→p_i. The argument neither divides by vanishing rates nor assumes independence of the underlying interacting species.

## Explicit radial Gibbs mark

In the exact stationary-classification example V=βS+qS²/2 with S=Σw_ix_i, the face law is simply the same radial Gibbs family in n−1 variables with the i-th shape deleted. In coordinates s=Σ_{j≠i}w_j x_j and y_j=w_j x_j/s, its radial density is proportional to s^(A−a_i*−1) exp(−βs−qs²/2), A=Σa_j*, and the proportions are independent Dirichlet(a_j*:j≠i). This follows directly from the same change of variables used in the existing stationary-classification theorem. The exit mark statement interprets that old face-density formula dynamically; no new radial-Dirichlet normalization is claimed.

## Scope and priority

Classical equilibrium measures, quasistationary exit flux, and multiple-hole narrow escape determine exit location distributions in many other settings; e.g. *A spectral approach to the narrow escape problem in the disk*, arXiv:2401.06903, treats a Brownian disk with small disjoint absorbing windows and the associated normal-derivative exit law. The present result concerns moving degenerate coordinate faces in coupled immigration models, including varying Feller ratios and the specified stationary circulation. The existing Gibbs laws and their radial/Dirichlet face descriptions are antecedents, not new distributions in themselves. The new claim is the precise first-loss sampling law for the remaining population vector within the scope of the preceding companions.
