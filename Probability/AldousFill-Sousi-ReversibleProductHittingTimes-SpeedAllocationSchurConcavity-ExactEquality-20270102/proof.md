# Stationary reversible product hitting times: optimal speed allocation and exact equality

2 January 2027. Candidate for independent cold audit; not a solution to Sousi's three-walker race conjecture.

## Theorem

Let Q be a finite irreducible reversible continuous-time generator with stationary probability π on V, and D⊆V^m invariant under coordinate permutations. Start m≥2 independent walkers with generators λ_i Q from independent π starts. Let τ_λ be the first entrance to D, including time zero, and infinity for nonentrance. Fix total speed L>0, allowing zero individual speeds. For every s>0 the function E exp(−s τ_λ) is symmetric concave in λ, hence Schur-concave. Thus if λ majorizes μ, then

    E exp(−s τ_λ) ≤ E exp(−s τ_μ).

Equal speeds maximize this transform and one active walker minimizes it. Accordingly E τ_λ^q ≥ E τ_μ^q for 0<q≤1 (extended values). If D^c is nonempty, the asymptotic exponential survival decay rate is also symmetric concave and Schur-concave in λ. No pointwise stochastic order or q>1 assertion.

## Proof and equality

Use H=ℓ²(D^c,π^⊗m), extending all functions by zero on D. Let A_i be the compression of −Q_i (coordinate i generator) to H. Reversibility gives symmetric positive semidefinite A_i by the edge Dirichlet form. The killed generator is −A_λ=−Σ_i λ_i A_i. For u=1 on D^c, the killed semigroup gives P(τ_λ>t)=〈u,e^(−tA_λ)u〉; finite backward equations remain valid for zero speeds. If D^c is empty all assertions are immediate.

For s>0, by integrating the survival function and using the finite spectral decomposition,

    F_s(λ)=〈u,(sI+A_λ)^−1 u〉
          = ∫_0^∞ e^(−st) P(τ_λ>t) dt,
    E e^(−sτ_λ)=1−sF_s(λ).

Pathwise integration verifies the last identity even if τ=∞. Complete the square:

    F_s(λ)=max_f {2〈u,f〉−s||f||²−Σ_i λ_i〈f,A_i f〉}.       (1)

The unique maximizing vector is f_λ=(sI+A_λ)^−1 u. As a maximum of affine functions F_s is convex. Permuting coordinates is unitary and preserves u, so F_s is symmetric. If λ majorizes μ, the finite majorization theorem gives μ as a convex combination of permutations of λ, proving the stated order.

There is an exact deficit identity for any convex combination λ̄=Σ_j t_j λ^(j), t_j>0, Σ t_j=1:

    Σ_j t_j F_s(λ^(j))−F_s(λ̄)
    = Σ_j t_j 〈f_{λ^(j)}−f_{λ̄},
              (sI+A_{λ^(j)})(f_{λ^(j)}−f_{λ̄})〉.         (2)

Indeed subtract the objective of (1) evaluated at f_{λ̄} from each maximizing value and complete the square, then use affinity. Equality holds iff all corresponding maximizers agree. This applies to each chosen permutation representation of majorization.

For 0<q<1 use t^q=c_q∫_0^∞(1−e^(−st))s^(−q−1)ds, c_q>0 by substitution, with monotone convergence for t=∞. For q=1 use (1−e^(−st))/s↑t as s↓0.

For survival exponent, A_λ has nonpositive off-diagonal entries in the weighted coordinates; replacing a lowest Rayleigh minimizer by its coordinatewise absolute value does not increase energy. There is therefore a nonnegative nonzero lowest eigenvector with positive inner product with u. Finite spectral decomposition of the survival expression yields

    −lim_{t→∞} t^−1 log P(τ_λ>t)
      = min_{||f||=1} Σ_i λ_i 〈f,A_i f〉.

This is symmetric concave, including when the rate vanishes because a zero-speed chain can never hit. No irreducibility of the killed matrix is needed.

## Two-walker meeting times, full equality characterization

For m=2 and D={(x,x)}, let T_y be the unit-speed single-particle hitting time of y, and M the meeting time of two independent unit-speed walkers starting from π⊗π. The endpoint allocation (L,0) has entrance time T_y/L, where x,y are iid π, whereas the equal allocation has time 2M/L. Thus

    E exp(−2sM/L) ≥ E_{x,y iid π} exp(−sT_y/L).            (3)

In particular 2EM≤Σ_{x,y}π(x)π(y)E_xT_y.

For a fixed s>0 equality holds in (3) iff the normalized diagonal R_a(x,x)/π(x) of the single-chain resolvent R_a=(aI−Q)^−1 is constant in x, where a=s/L. Indeed (2) applied to the two endpoint allocations says that equality holds iff their maximizers coincide. They are

    f_{L,0}(x,y)=E_x[(1−e^(−aT_y))/s],
    f_{0,L}(x,y)=E_y[(1−e^(−aT_x))/s],

by the killed semigroup integral and full support of π. The strong Markov property at T_y applied to ∫_0^∞ e^(−at)1_{X_t=y}dt gives E_x e^(−aT_y)=R_a(x,y)/R_a(y,y). All resolvent entries are positive by irreducibility. Detailed balance gives π(x)R_a(x,y)=π(y)R_a(y,x). Equality of the two transforms for all ordered pairs is thus exactly constancy of R_a(x,x)/π(x).

Equality between any two distinct imbalances |λ_1−λ_2| at the same total L has precisely the same criterion. Symmetry and convexity make d↦F_s(L/2+d,L/2−d) nondecreasing for d≥0. If two distinct nonnegative d's tie, the smaller allocation is a strict interior convex combination of the larger allocation and its swap. By (2) both endpoint optimizers of this combination coincide, say f. Subtract their resolvent equations to obtain (A_1−A_2)f=0. Consequently the same equation remains valid for every speed allocation on the line, including (L,0),(0,L). Conversely equality of those extreme allocations forces equality at every imbalance by (2).

Equality for every s>0, equivalently equality in distribution in (3), holds exactly when π is uniform and p_t(x,x) is independent of x for every t≥0. Indeed aR_a(x,x)→1 as a→∞ by the finite resolvent expansion. If the normalized diagonal is constant for every a, this forces uniform π. Constancy of the ordinary resolvent diagonal for all a is equivalent by uniqueness of Laplace transforms to equality of continuous return functions. Conversely these conditions give equality for all s. For simple random walk on finite regular graphs, this is the familiar walk-regularity criterion, by the exponential power series of the adjacency matrix.

Mean equality is strictly weaker. At s=0 the two endpoint killed matrices are positive definite since each active irreducible walker eventually hits any target; their optimizers are (x,y)↦E_xT_y/L and its transpose. The same square-completion identity (2) gives equality in the mean comparison exactly when mean hitting times are symmetric. Zixuan He, WRS-P004993-v1, Dec10 2026, gives an explicit 77-regular graph on 120 vertices whose directed mean hitting times coincide but which is not walk-regular. Thus actual graphs have equality of mean meeting and half-hitting times but strict inequality of the Laplace transforms for some positive parameter. We do not claim the first example of non-walk-regular mean symmetry.

## Prior and scope

Aldous–Fill, Reversible Markov Chains and Random Walks on Graphs, actual Ch14 §14.2 Proposition14.5, https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch14.S2.html , gives maximum-start mean inequality and equality in symmetric chains, via optional sampling of 2t+f(X_t,Y_t). It does not state the present stationary fixed-total-speed majorization or distributional equality. Exact computation for meeting times and infection times of random walks on graphs (2015), DOI 10.1186/s40736-015-0016-2, actual Theorem2 gives first-step Laplace equations with distinct holding rates and special graph formulas; theorem3 gives group difference-walk equality for a special additive graph. The present argument applies the classical resolvent variational principle to arbitrary symmetric product entrance sets; no novelty claimed for inverse convexity itself.

WRS-P004993-v1 actual p1–2 (Dec10) is mean hitting symmetry, not speed optimization. WRS-P008112-v1 actual p1–2 (Dec12), Fixed-time visitation reversals and Laplace-time monotonicity under Markov chain circulation, changes antisymmetric circulation holding traffic fixed, not reversible product speeds. AIRR ARR-2026-7BDYKRF9MW9038WW actual Dec29 v1, The minimum survival exponent of dissimilar vicious walkers and a geometric mean inequality for Dirichlet energies, optimizes Brownian collision survival exponents over variance contrasts and ordered nonstationary starts. AIRR ARR-2026-6F3GEHS7HE983VNB Dec25 and ARR-2026-13PTW2DVXA8TMRBZ Dec24 concern stationary hitting relaxation constants and shorting reversible chains. Two independent normalized statement-only top-ten rankings over full AIRR5391 and WRS14045 at 13:43 returned no exact speed allocation theorem. Three direct current queries returned the above Aldous–Fill and 2015 first-step paper but no exact general theorem.

The stationary product start and permutation-invariant target underlie the symmetry. No pointwise ordering for deterministic starts, asymmetric targets, nonreversible generators, or fixed-time stochastic ordering is claimed. In particular (3) compares marginal Laplace transforms, not which of two dependent clocks wins the three-walker race in Sousi Conjecture1.5.
