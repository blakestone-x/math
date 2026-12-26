# Uniform boundedness of reparameterized factor vectors in sequential reweighted message passing

**Research preprint.** The mathematical arguments have undergone independent internal AI-assisted review. They have not been formally verified or externally peer-reviewed; priority remains provisional. Vladimir Kolmogorov, *A new look at reweighted message passing*, IEEE Transactions on Pattern Analysis and Machine Intelligence 37(5), 919–930 (2015), arXiv:1309.5655, Remark 3 following Theorem 5, explicitly conjectures boundedness of the reparameterized factor vectors produced by SRMP. We prove the conjecture for the algorithm as stated, without imposing extra normalization, and more generally for arbitrary interleavings of its two basic anisotropic updates AMSD and AMPLP, arbitrary valid nonnegative weights and arbitrary finite initial factor values. A simple invariant, the sum of the negative parts of factor-wise minima, is nonincreasing at each basic update. This provides explicit bounds and establishes the existence of J-consistent limit points under the source convergence theorem. It does not assert convergence to a single point or global MAP optimality.

## 1. Model, source and theorem

Use the notation of Kolmogorov. There are finitely many variables with finite nonempty label sets X_i; F is the finite set of factors (subsets of variable indices). Write X_α=∏_{i∈α}X_i and X=∏_i X_i for local and global assignments. All factor values θ_α(x_α) are finite real numbers, as in the source. Let immutable global energy

    E(x)=Σ_(α∈F) θ_α^0(x_α),   x∈X.

Reparameterization means that the same E(x) is represented by updated sum of factor values at every x. Parent-child directed edges (α,β) satisfy β⊊α, and x_α∼x_β means agreement on the child indices. Each child assignment extends to a parent assignment, and every local factor assignment extends to a global assignment. This simple extension property is crucial for the final upper bound.

At any stage set

    c_α = min_(x_α∈X_α) θ_α(x_α),   Φ(θ)=Σ_α c_α,
    N(θ)=Σ_α (-c_α)_+,   E_max=max_(x∈X) E(x).

The source dual objective is Φ, a lower bound on min E. The notation N(θ) denotes total negative minimum mass, not number of variables.

The source §3 Fig. 1 defines two types of finite reparameterization step. AMSD(β,I'_β,ω) acts on a child β and a chosen subset of its parents, with nonnegative weights ω indexed by the child and its chosen parent edges and summing to 1. AMPLP(α,O'_α,ρ) acts on one parent α and a chosen subset of its children, with weights ρ on the parent and those child edges also nonnegative summing to 1. The precise updates are rederived below from source equations (7)–(12).

**Theorem.** For any sequence of AMSD or AMPLP steps, with arbitrary (even adaptively chosen) subsets, order and valid probability weights, for every t,

    N(θ^t) ≤ N(θ^0),                                         (1)
    −N(θ^0) ≤ θ_α^t(x_α) ≤ E_max+N(θ^0)                    (2)

for every factor and local assignment. Thus every iterate lies in a single explicit compact box, independently of the number or schedule of updates. The sum-of-minima objective is nondecreasing and bounded above by min E, hence converges. No positivity of initial factors or positive lower bound on the weights is needed.

These conclusions concern the actual numerical factor vectors (without arbitrary extra gauge shifts), not merely their normalized within-factor differences. The source exact Algorithm 1 has a finite first forward pass that need not coincide with AMSD; applying the theorem from the end of that pass proves its asserted boundedness conjecture. The finitely many initial values are included by enlarging the compact box. Details in §4.

## 2. AMSD: collect conditional minima, redistribute total minimum

Fix child β and a selected set P of parent factors of β. Let their weights be ω_β and ω_a (a∈P), all nonnegative and total 1.

For each a∈P, AMSD collects its conditional min-marginal

    δ_a(y)=min_(z∈X_a: z|_β=y) θ_a(z), y∈X_β,

by subtracting δ_a(z|_β) from its factor and adding δ_a(y) to θ_β. Denote the resulting parent residual r_a and child total H:

    r_a(z)=θ_a(z)−δ_a(z|_β),
    H(y)=θ_β(y)+Σ_(a∈P)δ_a(y).

Then r_a≥0, and for every child label y its conditional minimum over parent extensions is exactly zero. Since δ_a(y)≥c_a, the number

    h=min_y H(y)

satisfies h≥c_β+Σ_(a∈P)c_a. The second step redistributes H:

    θ'_a(z)=r_a(z)+ω_a H(z|_β), a∈P,
    θ'_β(y)=ω_β H(y).

This is exactly source Fig. 1(a), Eqs. (7), (8a,b), (9a,b), where θhat_β=H. For each a, taking conditional minimum at fixed y gives ω_a H(y), and then minimizing over y gives ω_a h, because ω_a≥0. For β the minimum is likewise ω_β h. Thus for the block S={β}∪P,

    c'_i=ω_i h,   i∈S,     h=Σ_(i∈S)c_i+Δ,    Δ≥0.          (3)

This identity is valid even when h<0 or some weight is zero. Every untouched factor remains unchanged. Global energy is unchanged because the collected conditional terms cancel when summed over any global assignment, and the redistributed H terms sum to H. The total minima of the block increase by exactly Δ, hence the overall Φ increases by Δ.

The negative parts of the new block's minima are

    Σ_(i∈S)(−c'_i)_+ = Σ_i ω_i(−h)_+ = (−h)_+
       ≤ (−Σ_i c_i)_+ ≤ Σ_i (−c_i)_+.                       (4)

The first inequality follows from h≥Σ c_i and monotonicity of the negative-part function; the second from subadditivity. Therefore N never increases in an AMSD step, without imposing any schedule or fairness condition.

## 3. AMPLP: dual collect table, same invariant

Fix parent α and a selected set C of its children, with weights ρ_α and ρ_b (b∈C) all nonnegative summing to 1.

The source Fig. 1(b), Eqs. (10a,b), (11), (12a,b), first collects the child factors into α, zeroing those child factors. The intermediate parent is

    H(z)=θ_α(z)+Σ_(b∈C)θ_b(z|_b), z∈X_α,

with h=min_z H(z)≥c_α+Σ_b c_b. For each child b, compute

    δ_b(y)=min_(z∈X_α: z|_b=y) H(z).

The redistribution gives

    θ'_b(y)=ρ_b δ_b(y), b∈C,
    θ'_α(z)=H(z)−Σ_bρ_b δ_b(z|_b).

For any child, min_y δ_b(y)=h because all parent assignments decompose into the child-label fibers and each fiber nonempty. Thus c'_b=ρ_b h. For the parent, δ_b(z|_b)≤H(z), so pointwise

    θ'_α(z)≥(1−Σ_bρ_b)H(z)=ρ_α H(z)≥ρ_α h.

At any element z* attaining the minimum h, all δ_b(z*|_b)=h: each is at least h globally and no larger than H(z*)=h. Equality in the displayed bound therefore holds at z*. Hence c'_α=ρ_α h too, including when ρ_α=0. Again (3) holds, this time with S={α}∪C and weights ρ. The redistribution preserves global E by cancellation at each assignment. The increment Δ of Φ is nonnegative, and the exact same inequality (4) shows N nonincreasing.

These two proofs establish a common scalar evolution law. Each step pools the minima of its selected block, adds the nonnegative increase in the dual objective, and redistributes the resulting minimum proportionally to the chosen probability weights. No step can create new negative minimum mass. In particular, the argument also gives the affine vector recurrence c'=P c+Δω on that block, where P is nonnegative column stochastic, but we do not require any matrix-product convergence theorem.

## 4. Uniform compactness and SRMP consequence

At any iterate of basic updates, (1) holds by induction. Every factor value θ_α(x_α)≥c_α≥−N(θ^0), proving the lower bound in (2). For the upper bound choose any global assignment x extending the chosen local assignment x_α. Since the total energy is unchanged,

    θ_α(x_α)
      = E(x)−Σ_(γ≠α) θ_γ(x_γ)
      ≤ E_max+Σ_(γ≠α)(−c_γ)_+
      ≤ E_max+N(θ^0).

This proves the exact stated compact box, which does not require the input factors individually nonnegative. These bounds also hold for every intermediate full AMSD/AMPLP update boundary; the collection and partial redistribution substeps within any single update are finite linear combinations and conditional minima of boundedly many bounded entries and valid weights, so are uniformly bounded too for a fixed finite factor system. In particular Θ(1) bound in iteration count is independent of step sequence.

Also Φ≤min_x E(x), because every θ_α(x_α)≥c_α. Thus its monotone ascent by the Δ values must converge, and the sum of all Δ's is at most min E−Φ(θ^0). This is an additional check on the invariant, not needed for (2).

For SRMP, source §4 establishes a forward/backward alternation of AMSD with I'_β=I_β and the valid distributions (14), (16). These weights may be zero and satisfy sum exactly one including the retained child weight. The source then implements a reduced-edge update in Algorithm 1 and proves in Proposition 3 that, starting with the second pass, the skipped min-marginal updates are zero and the procedure agrees with the basic AMSD update. It explicitly notes that its very first forward pass need not coincide with AMSD and the lower bound may decrease in that finite pass. All its operations (minima of finite tables, additions, subtractions, known finite nonnegative weights) produce finite factor vectors and preserve reparameterization by definition. Let θ^start be the state after that first pass. Apply (1)–(2) from θ^start onward. The finite initial episodes can be bounded separately, giving uniform boundedness of the entire sequence of factor vectors in literal Algorithm 1, without any optional gauge normalization. If instead one implements the original full AMSD formulation of SRMP from the beginning, (1)–(2) apply from θ^0 directly.

Theorem 5(c) of Kolmogorov proves that any limit point of θ^t is J-consistent and that its Φ equals the limiting value. The finite-dimensional compactness just established ensures such points exist. It also implies that the distance of the iterates to the J-consistent set tends to zero: if some subsequence stayed at distance ≥ε, compactness would give a convergent further subsequence whose limit is J-consistent, contradicting distance bound by ε via that very limit. This makes the source's convergence-to-local-consistency conclusion unconditional under its stated finite model and schedule (rather than additionally assuming boundedness).

Since SRMP switching forward/backward can lead to distinct phase values (source Remark 4), no convergence to a unique point is asserted. Local J-consistency is not global minimization of the original MAP objective. Messages may have nonunique reparameterization representations; boundedness here refers to physical factor vector θ in source convention, not arbitrary gauge choices. The optional practice of adding gauge constants after updates is not part of the recurrence analyzed; no boundedness assertion is made for arbitrarily imposed gauge shifts. In particular, one cannot infer message boundedness just from this factor bound in redundant representations.

## 5. Primary source and prior-art scope

Direct author and IEEE-linked primary source: V. Kolmogorov, *A new look at reweighted message passing*, IEEE TPAMI 37(5), 919–930 (2015), DOI 10.1109/TPAMI.2014.2363465; arXiv:1309.5655, https://arxiv.org/pdf/1309.5655; exact author-supported copy https://pub.ista.ac.at/~vnk/papers/_SRMP-PAMI14.pdf. The finite real-valued factor setup is in §2. The basic two updates are Fig. 1 and Eqs. (7)–(12). Section 4 and Proposition 3 specify the full and implemented algorithms; §5 Remark 3 explicitly asks for boundedness of θ^t. Source prior Propositions 1 and 2 prove objective maximality of the individual block updates but do not supply the negative minimum-mass scalar invariant above. Theorem 5(c) gives consistency of existing limit points, credited here.

Important adjacent prior: V. Voráček and T. Werner, *Convergence of Some Convex Message Passing Algorithms to a Fixed Point*, ICML 2024, PMLR 235, 49688–49697, arXiv:2403.07004. Direct full source Lemmas 3.2 and 3.4 prove boundedness in their two specific max-sum diffusion and max-marginal averaging algorithms, as part of stronger fixed-point convergence results. Their §5 conclusion explicitly distinguishes SRMP, which by design may only converge to a locally consistent set. We do not claim novelty for those earlier boundedness/convergence results. Our scope is the precise AMSD/AMPLP update family and SRMP's explicitly conjectured θ-boundedness, with a different scalar mechanism covering any combination of both updates. Conventional searches on 26 December 2026 by exact source, SRMP boundedness, conjecture and related convergence papers found this prior but no equivalently general SRMP proof. The conventional literature search is limited and cannot establish priority.

This result rules out unbounded drift of the actual factors under the stated updates, without requiring normalization after every step. It is an algorithmic invariant, not a measured numerical-performance or hardware claim. Finite nonempty label sets and finite factor values are part of the theorem; hard infinite costs or forbidden labels that break the extension property would require separate treatment.

References:
- V. Kolmogorov, A new look at reweighted message passing, IEEE TPAMI 37(5), 919–930 (2015), https://arxiv.org/pdf/1309.5655, §§2–5, Figure 1, Proposition 3, Theorem 5, Remark 3.
- V. Voráček, T. Werner, Convergence of Some Convex Message Passing Algorithms to a Fixed Point, ICML 2024, https://proceedings.mlr.press/v235/voracek24a.html, https://arxiv.org/pdf/2403.07004, Lemmas 3.2, 3.4, and conclusion.