# Exact global probe optimization for sign-symmetric anisotropic priors

A separate refinement of the real-star companion (SHA256 4d502d790b0751b6778a8f7bc2bf0b4c90f74282ff7fc993dcc3e6a2e396385e). The companion's exact fixed-Bell result holds for all inversion-symmetric priors and constant quadratic weights. Here we establish global probe optimality under the following additional, precise symmetry, without assuming full rotational invariance.

**Corollary.** Consider one call of the Bia–Gagatsos depolarized SU(2) rotation channel. Suppose, in a common orthonormal coordinate frame, the prior is invariant under each coordinate sign flip, and the fixed quadratic weight W is diagonal positive definite in that frame. Then the physical minimum risk over all ancilla-assisted probes equals the infimum of their Bayesian NH bounds and equals the real-star value (1) on a Bell probe with transformed first moments W^(1/2)C. The paired POVM of the companion attains the optimum. This includes anisotropic ellipsoidal and box priors invariant under sign flips, not all inversion-symmetric priors.

**Proof.** Let G={I,R_x,R_y,R_z}⊂SO(3), where R_j is rotation through π around coordinate axis j. Each R_j flips the signs of the other two coordinates, so the given prior is invariant under G and the diagonal weight W commutes with all its elements. In SU(2) take implementing unitaries V_I=I and V_j=−iσ_j; projective phases cancel in all conjugations. The group average of the qubit input marginal under the conjugate representation is half the identity:

  [σ+Σ_j V̄_j σ V̄_j†]/4=I₂/2.

Indeed expand σ in the Pauli basis, whose three traceless components each remain unchanged under its own axis conjugation and are negated under the other two; complex conjugation only changes a Pauli sign and does not affect the conjugation.

For each fixed arbitrary probe, pull back its augmented PSD NH moment matrix to tester variables with bottom σ⊗I via the completely positive adjoint from baseline §5. Apply the finite average over G, rotating parameter indices and conjugating tester matrices by V̄⊗V as there. The objective is invariant since the prior is invariant, the channel is covariant, and W commutes with G. The average is feasible with unchanged objective and bottom I₄/2. Scaling all tester blocks by two gives ordinary feasible NH variables on a Bell output; the weighted prior moments are halved so the objective is unchanged. This proves every probe's NH bound is at least the Bell-probe NH bound.

Independently, individual sign-flip invariance implies inversion symmetry, and hence the real-star theorem applies to the Bell moments with diagonal W. It provides a physical attaining strategy for that Bell NH bound. Combining both directions gives the asserted optimized equality. As before, any required reports in a closed convex prior region are actual posterior means and automatically lie in that region. No general anisotropic optimality claim follows without the stated symmetry. QED.

## Explicit solution for diagonal moments (no optimization solver)

For the sign-flip-symmetric prior, the off-diagonal entries of B and C in the coordinate frame vanish: B is an expectation of sin² r times n_i n_j and C_{ij} is an expectation of θ_i cos r sin r n_j, each odd under a single flip if i≠j. A diagonal W leaves the transformed matrix C'=W^(1/2)C diagonal. Write B=diag(b_j), C'=diag(c_j), and assume a>0 and b_j>0 on the supported vector coordinates (the general kernel compression is as in the companion). Let d_j=|c_j|. In (1), averaging the real n×m variable X over simultaneous diagonal sign conjugations preserves the objective because A is scalar and B,C' are diagonal. The objective is convex (a positive Frobenius quadratic, squared nuclear norm and linear term), so the minimizer can be taken diagonal. Its sign can be chosen to match c_j since only the linear term depends on signs. Consequently it reduces to

  min_(x_j≥0) [ a Σ_j x_j² + (Σ_j √b_j x_j)² −4 Σ_j d_j x_j ].

There is a unique minimizing vector, given by

  x_j = [2 d_j−√b_j T]_+/a,
  T = Σ_j √b_j x_j,

where [u]_+=max(0,u). This follows directly from the Karush–Kuhn–Tucker conditions (or one-sided derivatives at x_j=0) of the strictly convex differentiable quadratic on the nonnegative orthant. The scalar equation for T has a unique nonnegative solution because T−Σ_j√b_j[2d_j−√b_j T]_+/a is strictly increasing and goes from nonpositive at zero to positive for large T. For the active set J={j:2d_j>√b_j T} it can be evaluated exactly as

  T = (2 Σ_(j∈J) √b_j d_j)/(a+Σ_(j∈J) b_j).

Only three coordinates are present in this rotation problem; sorting the threshold values 2d_j/√b_j, checking the finitely many possible active sets and using the last formula gives the exact T including ties and zero entries. Multiplying each active stationarity equation by x_j and summing shows aΣx_j²+T²=2Σd_jx_j, so the globally optimized risk is simply P−2Σ_j d_j x_j. The scalar/vector support-degenerate cases return the trivial P or omit zero b_j columns as appropriate. Reports are those of the companion with X=diag(sign(c_j)x_j).

Thus this class of genuinely anisotropic one-call experiments admits a closed elementary threshold computation for its exact optimal Bayesian NH bound, not just a finite-dimensional convex program.
