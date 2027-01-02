# A single analytic sublogarithmic potential separates overdamped and kinetic relaxation at every temperature and friction, with harmonic norm-resolvent stability

2 January 2027.

## Abstract

Helffer–Nier's 2005 compact-resolvent conjecture has already been disproved by He [He26], using a bounded analytic oscillatory perturbation of the harmonic potential and exact energy cutoffs giving a bounded kinetic graph-norm sequence. The preceding logarithmic-depth study [L27] already strengthened this at fixed temperature to zero in the Fredholm essential spectrum and complete failure of uniform kinetic relaxation. We extend that mechanism to one explicit real-analytic sublogarithmic additive perturbation of the harmonic potential valid simultaneously at every positive temperature and friction, and establish harmonic norm-resolvent stability for arbitrarily small coefficients of this perturbation. The same potential in each dimension works simultaneously for every fixed positive inverse temperature and friction. The configuration-space and phase-space scalar Witten operators have compact resolvent, with simple isolated zero eigenvalue and positive gap, whereas zero belongs to the Fredholm essential spectrum of the fully frictional kinetic Fokker–Planck operator. On its orthogonal complement to the Gibbs equilibrium, the contraction semigroup has operator norm exactly one at every finite time. Thus there is no uniform L² relaxation to equilibrium at any positive rate, although the corresponding overdamped process has exponential L² convergence. The proof uses a weighted form comparison for arbitrary sublogarithmic perturbations and increasing-depth, shrinking-width Hamiltonian wells. Normalized Gibbs-weighted energy cutoffs have kinetic output tending to zero, not merely bounded output. The scalar Witten resolvents converge in operator norm to the harmonic resolvent as the perturbation coefficient decreases to zero, even though every positive coefficient destroys uniform kinetic relaxation at all temperatures. He’s bounded-perturbation counterexample, the preceding fixed-temperature logarithmic-depth theorem [L27], and Hairer's earlier oscillatory-mechanism insight are explicitly credited. No first compactness or zero-essential separation is claimed.

## 1. Statement and normalization

For d≥1 define the explicit potential

    A(x)=log log(e+x²),      V_d(x)=|x|²−A(x_1) cos(x_1³),
                      x=(x_1,...,x_d)∈R^d.                       (1)

Here e is the base of the natural logarithm, ⟨x⟩=(1+|x|²)^(1/2), and all logarithms are natural. The function A is nonnegative and tends to infinity as |x|→∞. It is real analytic on R, and so is V_d. It satisfies A(x)=o(log⟨x⟩) as |x|→∞. In particular

    V_d(x)=|x|²+o(log⟨x⟩)                                         (2)

uniformly in direction as |x|→∞. The derivative of A is explicitly 2x/[(e+x²)log(e+x²)]; all its derivatives have at most polynomial growth (by differentiation of this expression and of A itself). Thus all derivatives of V_d grow at most polynomially, separately for each fixed order. In particular this is a smooth proper confining potential, bounded below.

For any inverse temperature β>0, let

    W_β= -Δ_x + β²|∇V_d|²/4 − βΔV_d/2                            (3)

be the nonnegative scalar Witten operator on flat L²(R^d,dx), defined by its closed nonnegative form or, equivalently, the self-adjoint closure of its test-function operator. We also use the phase-space scalar Witten operator for βΦ, Φ(x,p)=V_d(x)+|p|²/2. It equals W_β plus the scalar Witten oscillator acting on p.

For any β>0 and velocity friction γ>0 define the kinetic operator on flat L²(R^(2d),dx dp) as the maximal accretive closure of

    K_{β,γ}= X_H + γ(−β^-1 Δ_p + β |p|²/4 − d/2),
    X_H=p·∇_x−∇V_d(x)·∇_p.                                     (4)

The sign of X_H can equally be reversed by the unitary p↦−p, and has no effect on the conclusions. At β=γ=1 this is the Helffer–Nier normalization. The test-function core is C_c^∞(R^(2d)). To justify maximal accretivity in the stated normalization, make the constant unitary dilation y=√β p and z=γ√β x. Dividing (4) by γ gives the operator

    y·∇_z−∇_z U(z)·∇_y−Δ_y+|y|²/4−d/2,
             U(z)=β V_d(z/(γ√β)),

since ∇_z U=(√β/γ)∇_x V_d. [HN05, Proposition 5.5] proves maximal accretivity of the closure on C_c^∞ for any smooth real U. Thus (4) is indeed maximally accretive and generates the strongly continuous contraction semigroup T_t=exp(−tK_{β,γ}).

Theorem 1. For the single potential V_d of (1), the following hold for **every** d≥1, β>0, γ>0:

(a) W_β and the phase-space scalar Witten operator have compact resolvent. W_β has kernel exactly the span of the nonzero normalizable Gibbs square root exp(−β V_d/2), and its next spectral value is strictly positive.

(b) There are test functions u_j∈C_c^∞(R^(2d)) with disjoint configuration-coordinate supports escaping to infinity and

    ||u_j||₂=1,     ||K_{β,γ}u_j||₂→0.                            (5)

In particular zero belongs to the Fredholm essential spectrum (K_{β,γ} is not Fredholm), and the kinetic resolvent is not compact. The same conclusions hold for the formal time-reversed kinetic sign, since reflection in p is unitary.

(c) Write G for the normalized positive function proportional to exp[−β(V_d(x)+|p|²/2)/2], and P_G for the rank-one orthogonal projection onto G. Then ker K_{β,γ}=C G, K_{β,γ}^*G=0, and

    ||T_t−P_G||_{2→2}
       = ||T_t|_{G^⊥}||_{2→2}
       =1                   for every t≥0.                     (6)

Consequently there is no uniform L² relaxation to Gibbs equilibrium, in particular no exponential L² relaxation estimate with any positive rate and finite prefactor. The restriction of the kinetic generator to the centered space has zero in its spectrum (indeed it is not boundedly invertible there). The statement does not require any claim that the nonselfadjoint spectrum has nonzero eigenvalues accumulating at zero.

(d) By Gibbs conjugation, the reversible overdamped diffusion with generator β^-1Δ_x−∇V_d·∇_x has a strictly positive L² gap and exponential L² convergence to its invariant probability measure, whereas the underdamped Langevin diffusion with Hamiltonian drift and friction γ has (6) in its Gibbs L² space. This is a fully thermostatted one-particle (or separably lifted d-particle) model, not a chain with some velocity coordinates missing friction or noise.

Theorem 1 extends the preceding fixed-temperature zero-essential separation [L27] to a single potential with sublogarithmic growth of its oscillations that works at every fixed positive temperature and friction. Its spectral/dynamical conclusion is stronger than the bounded-analytic noncompact-resolvent construction [He26], as already established in a fixed-temperature logarithmic-depth class by [L27]. We make no claim that the same zero-essential or semigroup conclusion holds for every bounded perturbation.

## 2. A general sublogarithmic Witten compactness lemma

Lemma 2. Suppose V∈C^∞(R^d;R) satisfies

    V(x) = |x|²+o(log⟨x⟩) as |x|→∞.                              (7)

For every fixed β>0 the Witten operator (3) with V instead of V_d has compact resolvent, simple isolated zero eigenvalue, and positive gap.

Proof. Let w(x)=exp(−β V(x)). The ground-state multiplication f↦w^(1/2) f is a unitary from L²(w dx) to flat L²(dx), and on C_c^∞ it identifies the nonnegative Witten form with

    q_w(f)=∫ |∇f|² w dx.                                         (8)

Indeed (∇+β∇V/2)(w^(1/2)f)=w^(1/2)∇f. Because V is smooth, multiplication by its positive exponential maps compact smooth functions bijectively onto themselves. Thus the corresponding form domains are identified by completion in their form norms.

Fix any c∈(0,1), for example c=1/2. From (7), for the fixed β there is C>0 such that everywhere

    |β(V(x)−|x|²)| ≤ c log⟨x⟩ + C.

Put w_-(x)=exp(−β|x|²)⟨x⟩^-c. Then

    e^-C w_- ≤ w ≤ e^C ⟨x⟩^(2c) w_-.                            (9)

The reference weight is exp(−Ψ_-(x)), Ψ_-=β|x|²+c log⟨x⟩. Its flat Witten potential is

    U_-(x)=|∇Ψ_-|²/4−ΔΨ_-/2.

Since ∇Ψ_-=2β x+c x/(1+|x|²) and Δ log⟨x⟩ is bounded on R^d, we have U_-(x)≥β² |x|²−C_0. Applying the standard ground-state identity to w_- on C_c^∞, and dropping the nonnegative ordinary gradient term in the flat form, yields

    ∫⟨x⟩² |f|² w_- dx
          ≤ C_1[ ∫|∇f|² w_- dx + ∫|f|² w_- dx ]
          ≤ C_2[ q_w(f)+||f||²_{L²(w)} ].                       (10)

The second inequality follows from the lower comparison in (9). Combining (9),(10), for R≥1,

    ∫_{|x|>R}|f|² w dx
       ≤ e^C R^(-2+2c) ∫⟨x⟩² |f|² w_- dx
       ≤ C_3 R^(-2+2c)[q_w(f)+||f||²_{L²(w)}].                 (11)

All these estimates extend to the closed form domain by completion (equivalently use the weighted norm estimates there). The exponent is negative. On each fixed bounded ball, w is smooth and strictly positive with positive lower and finite upper bounds, so a bounded weighted form-norm set is bounded in the ordinary H¹ of that ball. Rellich compactness there and the uniform tail (11) imply compactness of the full form-domain embedding into L²(w dx): choose a large ball to make the tails uniformly small, then a finite covering on that ball. The unitarily equivalent flat form embedding is compact, hence W_β has compact resolvent.

The measure w dx is finite by (7). The function f=1 is in the closed weighted form domain and has zero form energy: choose smooth compact cutoff functions tending to one with bounded gradients tending to zero on the tails, and use finiteness of w. Thus w^(1/2) is a zero eigenvector of W_β. Conversely zero form energy implies ∇f=0 in distributions (on compact sets the weighted Sobolev form identifies with ordinary H¹), so f is constant a.e. on connected R^d. The kernel is one-dimensional. Nonnegative self-adjointness and compact resolvent then give a strictly positive next eigenvalue.

For completeness the self-adjoint realization used above is the closure of the Witten differential expression on C_c^∞, not merely an unspecified extension. This standard fact for the nonnegative smooth Witten expression is also proved in [He26, Appendix A]. One direct proof is as follows. If u∈L² lies in ker(W^*+1), local elliptic regularity for the smooth scalar potential makes u locally smooth. Test the distributional equation against η_R²u with a real compact cutoff η_R=1 on the radius-R ball and ||∇η_R||∞≤C/R. Writing D=∇+β∇V/2 and taking the real part gives

    ||D(η_R u)||²+||η_R u||² = ||u∇η_R||² ≤ C² R^-2 ||u||².

Thus u=0. The symmetric nonnegative closure has closed range for W+1 by its coercive norm estimate, and that range is dense by the preceding kernel test. It is onto, implying self-adjointness. It therefore equals its Friedrichs operator. ∎

For V_d in (1), (7) is immediate. In phase space the Witten operator for βΦ is a tensor sum of W_β and the nonnegative velocity oscillator

    −Δ_p+β²|p|²/4−β d/2.

Both have compact resolvent; their eigenvalues are nonnegative, finite in number with multiplicity below any fixed finite level, and diverge to infinity. Their tensor sum therefore also has compact resolvent. This proves Theorem 1(a), including the phase-space normalization used in [HN05].

## 3. Exact increasing-depth energy wells

We now work first in one configuration dimension. Write V(x)=x²−A(x)cos(x³), A(x)=log log(e+x²). Let r_j=(2πj)^(1/3) for integer j≥1, and define the phase interval and its local coordinate

    I_j=((2πj−π)^(1/3),(2πj+π)^(1/3)),
    t=x³−2πj∈(−π,π),    x=(r_j³+t)^(1/3).

These intervals are adjacent with disjoint interiors and escape to +∞. Uniformly on I_j,

    |x−r_j| ≤ C r_j^-2,       c r_j^-2 ≤ dx/dt ≤ C r_j^-2,
    |x²−r_j²| ≤ C/r_j.                                          (12)

The first two assertions follow from the mean value theorem on the interval r_j³±π and dx/dt=1/(3x²); the third follows by multiplying the first by |x+r_j|. Write a_j=A(r_j), which tends to infinity. Since |A'(x)|≤C/|x| for x≥2, again by the mean value theorem,

    sup_{x∈I_j}|A(x)−a_j| ≤ C r_j^-3.

The relative potential

    U_j(x)=V(x)−(r_j²−a_j)

then has the exact decomposition

    U_j(x)=a_j(1−cos t)+R_j(x),     |R_j(x)|≤C/r_j.               (13)

Here R_j=(x²−r_j²)+(a_j−A(x))cos t. In particular U_j≥−C/r_j; in fixed endpoint collars |t|≥2π/3, U_j≥(3/2)a_j−C/r_j; and in the narrow center |t|≤a_j^-1/2, U_j≤1/2+C/r_j. All these bounds are uniform for large j. No derivative bounds of U_j in x are needed in the kinetic estimate.

Choose once and for all a smooth cutoff ψ:R→[0,1] which is identically one on (−∞,1/3] and identically zero on [1/2,∞). For any fixed β,γ in the theorem put, on I_j×R,

    h_j(x,p)=p²/2+U_j(x),
    F_j(x,p)=exp(−β h_j(x,p)/2) ψ(h_j(x,p)/a_j),                  (14)

and extend F_j by zero outside I_j. By (13) the cutoff is identically zero in fixed collars of the endpoints of I_j, for every p, when j is sufficiently large. On its support p²/2≤a_j/2+C/r_j, so it is also compactly supported in p. Hence F_j is a genuine smooth compactly supported test function, with extension across the interval boundary introducing no derivative terms. For all sufficiently large j its norm is nonzero.

The Hamiltonian transport annihilates it identically:

    X_H h_j = p U_j'(x)−V'(x)p=0,
    X_H F_j=0.                                                   (15)

The equality holds throughout the well since U_j differs from V only by a scalar, and outside the well F_j is smoothly zero. The construction depends crucially on the exact Hamiltonian energy, not a local quadratic approximation.

## 4. Vanishing kinetic output after normalization

For fixed x, let f_j(p)=ψ(h_j/a_j); differentiation in p gives

    f_j' = (p/a_j)ψ'(h_j/a_j),
    f_j''=a_j^-1 ψ'(h_j/a_j)+p² a_j^-2 ψ''(h_j/a_j).

The one-dimensional velocity operator in (4) satisfies the exact identity

    (−β^-1 ∂_p²+β p²/4−1/2)[ e^(−β h_j/2) f_j ]
       = e^(−β h_j/2)[−β^-1 f_j''+p f_j'].                      (16)

Indeed e^(−β h_j/2) equals an x-dependent constant times the oscillator ground exp(−β p²/4), and direct product differentiation gives the right side. Thus only derivatives of the cutoff remain. In view of (15), K_{β,γ}F_j is γ times the right side of (16).

The derivatives of ψ are supported where a_j/3≤h_j≤a_j/2. By (13), there |p|²≤a_j+C/r_j, so the bracket in (16) is bounded by a constant C_β independent of j, because a_j→∞. Also h_j≥a_j/3 there. The x interval has length at most C r_j^-2 by (12) and the p support has length at most C√a_j. Therefore

    ||K_{β,γ}F_j||₂²
        ≤ C_{β,γ} r_j^-2 √a_j exp(−β a_j/3).                    (17)

On the center subinterval |t|≤a_j^-1/2 and |p|≤1 we have −C/r_j≤h_j≤1+C/r_j, by (13). Since a_j→∞, ψ(h_j/a_j)=1 throughout this rectangle for all sufficiently large j. The absolute value of F_j squared is then exp(−β h_j)≥c_β>0 uniformly there. The x length of the center subinterval is at least c r_j^-2 a_j^-1/2 by (12). It follows that

    ||F_j||₂² ≥ c_β r_j^-2 a_j^-1/2.                             (18)

These two volume estimates precisely compensate the shrinking physical well width. The relative Gibbs cutoff suppresses the remaining velocity derivatives exponentially in the diverging well depth, while the central mass loses only a power of that depth.

Normalize v_j=F_j/||F_j||₂. Equations (17),(18) give

    ||v_j||₂=1,    ||K_{β,γ}v_j||₂
          ≤ C_{β,γ} √a_j exp(−β a_j/6) →0.                      (19)

The upper bound works for every fixed β>0,γ>0, no matter how small β or large γ. The single underlying potential does not depend on them. No uniform convergence rate as β↓0 or γ→∞ is asserted. Since the supports in x are disjoint and escape to infinity, v_j are orthonormal and weakly converge to zero.

For d>1 the potential is a sum of the above one-dimensional V(x_1) and |x'|² on the remaining d−1 coordinates. The kinetic expression (4) is the corresponding sum on the two phase-space factors. Let G' be the normalized Gibbs square root of the harmonic remaining variables, which is Schwartz and annihilated by their kinetic operator. Choose smooth compact cutoffs G'_j solving

    ||G'_j||₂=1,       ||K'_{β,γ} G'_j||₂→0.

For example multiply G' by a smooth radial cutoff tending to one on expanding phase-space balls, normalize, and use the polynomial harmonic coefficients and Gaussian tails to see the commutator error tending to zero. The product u_j=v_j⊗G'_j is then a test function in every variable, normalized, and has disjoint x_1 supports. By exact separability of the expression,

    ||K_{β,γ}u_j||₂ ≤ ||K^{(1)}_{β,γ}v_j||₂+||K'_{β,γ}G'_j||₂→0.

This proves (5) in all dimensions. As a simple corollary, no closed realization extending the test-function expression and having nonempty resolvent set can have compact resolvent, since a compact resolvent would map every bounded graph-norm sequence to a relatively compact sequence. For the maximal accretive realization we prove the stronger Fredholm obstruction below.

## 5. Exact essential spectrum and failure of every uniform relaxation rate

The operator (4) is the sum of the formally skew-adjoint Hamiltonian transport and the nonnegative velocity form. Its exact dissipation identity on the test core is

    Re⟨u,K_{β,γ}u⟩
       = (γ/β)|| (∇_p+β p/2)u ||².                              (20)

The transport is divergence free in (x,p). Expanding the velocity form gives precisely the oscillator in (4), which proves (20) by integration by parts. For the closed core realization, choose graph-norm test approximants. Applying (20) to differences shows that their velocity annihilation derivatives are Cauchy in L²; the distributional derivative identification then proves (20) for every u in the domain.

The normalized Gibbs square root G=Z^-1/2 exp(−βΦ/2) is smooth and Schwartz. Indeed Φ=|x|²+|p|²/2+o(log⟨x⟩) with derivatives of at most polynomial growth, so every derivative of G is bounded by a polynomial times a fixed Gaussian. Exact Hamiltonian invariance and the oscillator ground state identity give K_{β,γ}G=0 at the level of the differential expression. G is in the closure domain: multiply it by smooth compact radial cutoffs whose derivatives have polynomially bounded sizes and use Gaussian tails and polynomial coefficients to see graph-norm convergence. The same integration-by-parts identity against test functions with the formal adjoint expression −X_H plus the unchanged velocity oscillator gives G∈D(K_{β,γ}^*) and K_{β,γ}^*G=0. One can also identify the adjoint realization by maximal accretivity of the opposite-transport operator.

If K_{β,γ}u=0, (20) gives (∇_p+β p/2)u=0 in distributions, so u(x,p)=f(x)e^(−β |p|²/4) for some f∈L²(R^d); this follows, for instance, from multiplication by the smooth nonzero Gaussian inverse on compact subsets and constancy of a function with zero p-distributional derivatives. Inserting this form into the differential equation Ku=0, the velocity oscillator term vanishes and the transport gives

    p·(∇_x f+β ∇V_d f/2)e^(−β |p|²/4)=0

in distributions. Integrating against compact test functions in p with independent first moments gives (∇_x+β∇V_d/2)f=0. Hence e^(β V_d/2)f is a distributionally constant locally integrable function on connected R^d, so u is a scalar multiple of G. This establishes the claimed one-dimensional kernel.

The sequence u_j of (5) now proves that K_{β,γ} is not Fredholm. To be explicit, if K had closed range and finite-dimensional kernel, the inverse of its restriction to the orthogonal complement of the kernel, as a map from its domain with graph norm onto that closed range, would be bounded by the bounded inverse theorem. In particular there would be a constant C such that

    dist(u,ker K)≤ C||Ku||₂,       u∈D(K).

But u_j are orthonormal and weakly null, so their projections onto any finite-dimensional kernel converge to zero, their distances to the kernel tend to one, and their kinetic outputs tend to zero. This contradiction proves that zero lies in the Fredholm essential spectrum. This argument uses the strong approximate-kernel sequence (5), not just failure of compactness of the resolvent.

Because T_t G=G and T_t^*G=G, the centered space G^⊥ is invariant and

    T_t−P_G = 0 on C G,   T_t−P_G = T_t on G^⊥.

Let z_j=(u_j−P_G u_j)/||u_j−P_G u_j||₂. We have z_j∈D(K)∩G^⊥, ||z_j||=1 and ||Kz_j||→0 since KG=0 and ||P_G u_j||→0. A generator-domain vector of a contraction semigroup satisfies

    T_t z_j−z_j = −∫_0^t T_s K z_j ds,
    ||T_t z_j−z_j||₂ ≤ t||Kz_j||₂.

For each fixed t≥0, ||T_t z_j||→1. Contractivity gives the matching bound at most one, so (6) holds exactly. In particular no estimate ||T_t−P_G||≤C exp(−λ t), with C<∞ and λ>0, is possible. More strongly no deterministic function of time tending to zero can bound this operator norm.

This does not contradict possible strong convergence for each individual initial state; the worst-case normalized initial functions can depend on t. Nor is it a claim of pointwise nonergodicity. It is precisely the spectral and uniform L² relaxation obstruction.

## 6. Interpretation in the two diffusion models

Let the normalized configuration Gibbs measure be dμ_x=Z_x^-1 e^-βV_d dx. Under the unitary f↦Z_x^-1/2 e^-β V_d/2 f from L²(μ_x) to flat L²(dx), the negative of the overdamped generator

    L_over=β^-1 Δ_x−∇V_d·∇_x

becomes β^-1 W_β. This follows by direct differentiation or the quadratic form (8). Its kernel is the constants and its spectral gap is positive by Theorem 1(a), so the spectral theorem gives exponential convergence in L²(μ_x) to the mean with prefactor one.

The normalized phase-space Gibbs measure dμ=Z^-1 exp(−βΦ) dx dp similarly identifies the negative of the usual underdamped backward generator

    L_under = X_H − γ p·∇_p + (γ/β)Δ_p

with −X_H plus the oscillator in (4). Reflection p↦−p is unitary on both flat and Gibbs spaces and turns this into K_{β,γ}. Thus (6) is the operator norm of its Markov semigroup restricted to mean-zero L²(μ). The Hérau–Nier/Hairer heuristic that irregular oscillations at infinity can disrupt comparison of overdamped and inertial dynamics is made quantitative here at the level of exact failure of every uniform relaxation rate, while all configuration Witten resolvents remain compact for every positive temperature.

The stochastic interpretations are conservative, not merely formal differential expressions. For the underdamped SDE, the coefficients are smooth and locally Lipschitz, and the proper bounded-below energy Φ satisfies the exact Itô generator identity

    L_under Φ = γ d/β−γ |p|² ≤ γ d/β.

Shift Φ to be nonnegative and stop the local solution at its increasing proper energy sublevels. The stopped expectation is at most its starting energy plus γdt/β, so the probability of exiting a level M by time t is bounded by that quantity divided by M. Letting M→∞ proves nonexplosion. For the overdamped SDE the x_1 coordinate is one-dimensional and its classical scale function s(x_1)=∫_0^{x_1}exp(β V_1(v))dv satisfies L_over s=0 and tends to opposite infinities at the two ends. A smooth nonnegative function equal to |s| outside a compact interval is proper and has generator bounded above (zero outside that compact interval). Adding |x'|² for the independent harmonic coordinates gives a proper Lyapunov function of all x with generator bounded above. The same stopped expectation argument proves nonexplosion. The Gibbs-weighted realizations used here are the conservative diffusion generators: in the overdamped case directly the closed symmetric gradient form, and in the underdamped case the closure of the Hamiltonian and velocity Ornstein–Uhlenbeck sum. For the latter, the global Hamiltonian flow is volume preserving and energy conserving, and the velocity Ornstein–Uhlenbeck flow preserves its Gaussian. Each induces a Gibbs-preserving Markov contraction on L²(μ). The contraction-semigroup product formula for a sum whose test-core closure generates a contraction semigroup (as established above) gives the same closed semigroup and preserves positivity and constants; its adjoint preserves constants as well. Together with the nonexplosion and uniqueness of the smooth-coefficient diffusion this gives the usual conservative Langevin interpretation. The norm conclusions above already hold at the precise L²-generator level independently of this additional interpretation.

## 7. Arbitrarily small sublogarithmic coefficients and harmonic norm-resolvent stability

For d≥1 and 0≤ε≤1 define

    V_ε(x)=|x|²−ε A(x_1)cos(x_1³),    A(t)=log log(e+t²).

For every fixed inverse temperature β>0, write W_{β,ε} for its nonnegative scalar Witten operator on flat L²(R^d). For every positive ε the kinetic operator with this potential and any fixed friction γ>0 still has zero in the Fredholm essential spectrum and its Gibbs-centered semigroup has norm one at every finite time. This follows by exactly the same deep-well proof as Theorem 1, now with a_j=ε A(r_j) tending to infinity. We give the additional contrast:

Theorem 3 (norm-resolvent stability). For every fixed β>0,

    ||(W_{β,ε}+I)^−1−(W_{β,0}+I)^−1||_{2→2}→0 as ε↓0.           (NR1)

In particular every fixed scalar Witten eigenvalue, counted with multiplicity, converges to its harmonic counterpart. The positive overdamped L² gap therefore tends to the harmonic value 2, even though for every ε>0 the kinetic centered semigroup of every fixed positive friction has norm exactly one at every finite time. The perturbations satisfy

    sup_x |V_ε(x)−|x|²|/(1+log⟨x⟩)→0,

and converge to the harmonic potential in C^∞ on every compact set. They are not bounded perturbations in the supremum norm. No uniform-in-temperature kinetic convergence is claimed.

### Proof of the scalar norm-resolvent convergence

Write w_ε(x)=exp(−β V_ε(x)). Fix once and for all c∈(0,1). Because A(t)=o(log⟨t⟩), there is a constant C_{β,c} independent of ε∈[0,1] such that

    |β(V_ε(x)−|x|²)| ≤ c log⟨x⟩+C_{β,c}.

Define w_-(x)=exp(−β|x|²)⟨x⟩^-c. Exactly as in Lemma 2,

    e^-C w_-≤w_ε≤e^C⟨x⟩^(2c)w_-,
    ∫_{|x|>R}|f|²w_ε dx
       ≤ C' R^(-2+2c) [
                    ∫|∇f|²w_ε dx+∫|f|²w_ε dx ]              (NR2)

for R≥1. Both constants in (2) are **uniform in ε∈[0,1]**: the reference weight and its confining scalar Witten form depend only on β,c,d, and the displayed comparisons have uniform C. The estimate extends to the closed weighted form domains as in Lemma 2. On each fixed compact set, the w_ε are uniformly bounded above and below by positive constants and converge uniformly to w_0.

Consider an arbitrary sequence ε_n↓0 and bounded sequence g_n in flat L²(R^d) with g_n⇀g weakly. This weak convergence assumption causes no loss when proving operator-norm convergence: every bounded sequence in this separable Hilbert space has a weakly convergent subsequence. Put

    u_n=(W_{β,ε_n}+I)^−1 g_n,
    f_n=w_{ε_n}^(-1/2)u_n.

The form equation gives

    ∫|∇f_n|²w_{ε_n}+∫|f_n|²w_{ε_n}
        = Re⟨u_n,g_n⟩
        ≤ ||u_n||₂ ||g_n||₂
        ≤ ||g_n||₂².                                            (NR3)

The identity with real part holds also for complex inputs, and the last step follows from W_{β,ε_n}≥0. In particular the weighted form norms of f_n are uniformly bounded. On each compact ball this bounds the ordinary H¹ norms of f_n by a constant depending on the ball only. By local Rellich compactness and a countable diagonal extraction, along a subsequence we have

    f_n→f strongly in L²_loc,   f_n⇀f weakly in H¹_loc.

Because w_{ε_n}^(1/2)→w_0^(1/2) uniformly on compact sets and all are locally bounded there, this implies u_n→u=w_0^(1/2)f strongly in L²_loc. In addition (2),(3) give

    ∫_{|x|>R}|u_n|² dx ≤ C'' R^(-2+2c)

uniformly in n. The same tail bound for u follows by local convergence and monotone convergence over increasing bounded annuli. Hence u_n→u strongly in flat L²(R^d). This proves relative compactness of the entire family of resolvent outputs of bounded inputs under varying ε.

The limit f has finite weighted harmonic form energy: on each fixed ball, weak H¹ lower semicontinuity with weights w_{ε_n} converging uniformly and bounded below gives

    ∫_{ball}|∇f|² w_0 ≤ liminf_n ∫_{ball}|∇f_n|² w_{ε_n}.

Take increasing balls and use the uniform bound (3). The L²(w_0) norm is already finite since u is flat L². We also need that f belongs to the **closed** harmonic weighted form domain, not just to a formal finite-energy class. Choose smooth cutoffs χ_R equal to one on increasing balls with ∇χ_R uniformly O(R^-1). Then χ_R f→f in L²(w_0) and in weighted first derivatives, using integrability of both f and ∇f and the cutoff product rule. Each compactly supported χ_R f is ordinary H¹ locally and can be approximated in ordinary H¹ by C_c^∞ using standard convolution and truncation; w_0 is smooth and bounded above and below on each slightly larger compact set, so the approximation is also in weighted form norm. This proves the domain assertion.

For any test h∈C_c^∞(R^d), the exact weak resolvent equation for f_n is

    ∫ w_{ε_n} [∇conj(h)·∇f_n+conj(h) f_n]
      = ∫ conj(h) w_{ε_n}^(1/2) g_n.                            (NR4)

This follows from the unitary ground-state form transformation in §2. In the left side, weak convergence of gradients and strong local convergence of f_n, together with uniform convergence of the weights on the support of h, allow n→∞. In the right side h w_{ε_n}^(1/2)→h w_0^(1/2) strongly in flat L², while g_n⇀g; thus it converges to the corresponding pairing with g. Consequently

    ∫ w_0 [∇conj(h)·∇f+conj(h) f]
      = ∫ conj(h) w_0^(1/2) g.                                 (NR5)

By the just-proved form-domain assertion and density of C_c^∞ in that domain, (5) extends to all form tests. Uniqueness of the harmonic form solution gives

    u=w_0^(1/2)f=(W_{β,0}+I)^−1 g.                              (NR6)

Every convergent subsequence of the relatively compact family has this same limit, so the strong convergence holds along the original weakly convergent g_n sequence, not just the extracted subsequence.

The harmonic resolvent R_0=(W_{β,0}+I)^−1 is compact, hence R_0 g_n→R_0 g strongly whenever g_n⇀g. Combining this with (6) gives

    ||[(W_{β,ε_n}+I)^−1−R_0]g_n||₂→0

for every bounded weakly convergent input sequence. If (1) were false, there would be ε_n↓0 and unit inputs g_n for which the norms above were bounded below by a positive constant. A weakly convergent subsequence would contradict the preceding result. This proves (1).

### Spectral and dynamical consequences

Each resolvent is compact and nonnegative self-adjoint. Its nonzero eigenvalues, in nonincreasing order with multiplicity, are (1+λ_j(W_{β,ε}))^-1. The min-max principle for compact self-adjoint operators gives absolute differences of every fixed ordered resolvent eigenvalue bounded by the operator norm in (1). Taking the inverse transformation, which is continuous at every positive resolvent eigenvalue of the harmonic operator, yields convergence of every fixed Witten eigenvalue. For V_0=|x|² the scalar Witten operator is −Δ+β²|x|²−β d, whose eigenvalues are 2β times nonnegative integers with the oscillator multiplicities. Its first positive eigenvalue is 2β. Thus the physical overdamped generator −(β^-1 W_{β,ε}) after Gibbs conjugation has first decay rate converging to 2.

For each ε>0, Theorem 1 applies with each well depth a_j replaced by ε a_j. That depth still diverges with j at fixed ε. The expanding-depth Gibbs cutoff, exact Hamiltonian cancellation and normalized kinetic residual estimates are unchanged in form, with constants allowed to depend on ε. The unique Gibbs-centered kinetic contraction semigroup therefore still has operator norm one for every finite t, whereas the overdamped gap tends to 2 as ε↓0. In particular no bound on the kinetic exponential L² relaxation rate can be recovered from arbitrarily close harmonic scalar Witten resolvent data alone in this class.


## 8. Exact priority and scope

[HN05, printed p. 3, Conjecture 1.2] proposed the compact-resolvent equivalence under its smooth-potential formulation; the forward implication was proved there without growth assumptions, and the reverse implication was known under additional derivative and ellipticity hypotheses. [HN05, Proposition 5.19(ii)] also proves that zero in the essential spectrum of the scalar Witten operator implies zero in the kinetic essential spectrum. Our present theorem gives a contrasting example where the scalar Witten zero is simple and isolated but the kinetic zero is Fredholm-essential, hence it does not merely apply their existing implication.

Neither the first compact-resolvent counterexample nor the first zero-essential separation is the contribution claimed here. Our previous manuscript [L27], at its fixed-temperature normalization, proves the exact compactness and Poincaré threshold a≤1/2 for V_a(x)=x²+a log(1+x²)sin(x²), and zero in the Fredholm essential spectrum plus centered semigroup norm one at all finite times for every a>0. In particular the prior work already exhibits the spectral-gap and kinetic-relaxation separation, with the same essential-depth idea. We credit that theorem directly and use it as the conceptual predecessor. The distinct contribution here is the single sublogarithmic potential valid at all temperatures/frictions, the general sublogarithmic weighted compactness lemma, and the exact scalar norm-resolvent stability while the kinetic failure persists. [He26, Theorem 1], dated 10 December 2026, proves that the bounded analytic potential |x|²+A sin(x_1³), at every fixed amplitude A>0, has compact Witten resolvent but noncompact kinetic resolvent, by using Hamiltonian energy cutoffs in shrinking fixed-depth wells. Its actual primary manuscript explicitly gives a **bounded** kinetic graph-norm sequence. It does not assert a sequence with output tending to zero or the semigroup identity (6). We import and credit the essential energy-cutoff mechanism and replace the fixed-depth wells by increasing-depth sublogarithmic oscillations, use the exact Gibbs square root to cancel the velocity oscillator except in the exponentially suppressed cutoff region, and prove weighted Witten compactness for those unbounded but sublogarithmic perturbations. The fixed-temperature zero-essential and exact relaxation obstruction were already obtained in [L27]. The new scope is simultaneous over β,γ for one sublogarithmic potential, together with norm-resolvent harmonic approximation.

[Hairer08, Remark 1.7, printed p. 6] specifically anticipated that a counterexample to the Helffer–Nier phenomenon could arise from irregular oscillation at infinity; his chain model lacks friction in some degrees of freedom. Earlier Hairer–Mattingly work [HM09] also establishes essential-spectrum obstructions in partially thermostatted oscillator chains. Neither mechanism gives the present fully frictional single-particle example; we explicitly credit both the oscillatory heuristic and their distinct no-gap antecedent rather than claiming the first use of energy-localized sequences.

## References

[HN05] B. Helffer and F. Nier, *Hypoelliptic Estimates and Spectral Theory for Fokker–Planck Operators and Witten Laplacians*, Lecture Notes in Mathematics 1862, Springer 2005, DOI 10.1007/b104762. Actual monograph indexed PDF p. 3 Conjecture 1.2, Proposition 5.5 on maximal accretivity, and Proposition 5.19(ii):
https://ndl.ethernet.edu.et/bitstream/123456789/59092/1/77.pdf

[He26] Zixuan He, *A bounded analytic perturbation separates Witten and kinetic Fokker–Planck resolvent compactness*, WRS-P005469-v1, 10 December 2026. Actual PDF-derived text and primary PDF:
https://worldresearchstate.com/research/papers/WRS-P005469/v/1/text.txt
https://worldresearchstate.com/research/papers/WRS-P005469/v/1/paper.pdf
Theorem 1 and Appendix A, both checked directly.

[L27] *Compact Witten resolvent and Poincaré inequality do not force kinetic relaxation: an exact analytic logarithmic-depth phase diagram*, 2 January 2027. Exact immutable predecessor:
https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Mathematical-Physics/HelfferNier-Hairer-KineticFokkerPlanck-PoincareCompactWitten-NoKineticRelaxation-LogarithmicDepthWells-20270102/proof.md
Its Theorem and §2A.2–§2A.4 explicitly establish the fixed-temperature threshold and zero-essential/no-norm-relaxation conclusions. The actual manuscript was read directly.

[Hairer08] M. Hairer, *How hot can a heat bath get?*, arXiv:0810.5431, Remark 1.7 p. 6, actual PDF https://arxiv.org/pdf/0810.5431 .

[HM09] M. Hairer and J. C. Mattingly, *Slow energy dissipation in anharmonic oscillator chains*, Communications on Pure and Applied Mathematics 62 (2009), 999–1032 (preprint actual PDF https://www.hairer.org/papers/Anharmonic.pdf ). Introduction and Theorems 3.11, 3.13 therein on partially thermostatted chains.

[Li12] W.-X. Li, *Compactness criteria for the resolvent of the Fokker–Planck operator*, Annali della Scuola Normale Superiore di Pisa, Classe di Scienze, Ser. 5, 11 (2012), Corollary 1.3, additional Hessian control. This kind of condition is not satisfied by the present rapidly oscillating wells.

Independent internal verification: the director and both independent peer lanes cold-reconstructed the exact 26,456-byte universal sublog proof, the integrated 28,572-byte version including the conservative diffusion interpretation, and the 9,073-byte scalar norm-resolvent technical companion. No gap was found. Those previously separate mathematical texts are combined here; changes to the prose and notation do not change the proven scope. Fresh current raw and focused kinetic gap searches (WRS 14,045 and AIRR 5,380 entries) identify [He26] as exact earlier bounded-amplitude compactness separation; the direct own-repository gate identifies [L27] as the exact earlier fixed-temperature zero-essential separation. Both are fully credited; no first such result is claimed. The new all-temperature single sublog potential and scalar norm-resolvent stability are the stated scope. Fresh focused direct norm-resolvent/sublog harmonic searches likewise located no exact paired scalar-norm-resolvent/kinetic-no-uniform-relaxation theorem; this was independently confirmed by the prior lane with the same current registry scope.
