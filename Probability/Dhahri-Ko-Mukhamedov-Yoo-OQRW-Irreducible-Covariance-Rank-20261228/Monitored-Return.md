# Monitored recurrence upgrade for homogeneous OQRWs: a first-return CP renewal lemma with faithful subinvariant mass

28 December 2026. Two independent cold mathematical/source reviews passed. Companion to [the all-local-irreducible Fourier/Green theorem](README.md) and [reachable-site theorem](Reachable-Sites.md). This is not a new named source-question count.

## Source/prior scope

Dhahri–Ko–Mukhamedov–Yoo arXiv:2610.01844 Definition 2.1 uses expected site occupation and TOM potential recurrence. Earlier Carvalho–Guidi–Lardizabal arXiv:1607.07218 treats monitored vs mean returns on the line. More importantly, Ivan Bardet, Denis Bernard and Yan Pautrat (J. Stat. Phys. 167, 173–204, 2017, DOI 10.1007/s10955-017-1749-3), *Passage times, exit times and Dirichlet problems for open quantum walks*, https://arxiv.org/html/1610.06772, Theorem 3.1, Proposition 3.3 and Proposition 3.12, already give the first-return CP renewal identity and the equivalence of all-state divergence and certain first return for **globally irreducible** semifinite OQWs; their examples distinguish a pure state with certain first return in the transient regime. These are substantive prior results, not a new claim here. Our setting assumes only irreducibility of the finite coin-local channel, not of the entire position-coin walk. Global irreducibility can fail even with primitive local channel (the telescoping displacement primitive example in the base proof). The extension below requires only faithful subinvariant mass for the first-return CP map and all-state Green divergence, not irreducibility of the full walk or of first-return CP map. Direct indexed searches for faithful invariant/subinvariant mass, monitored return and homogeneous OQW returned the above references, no exact matching general lemma located. Historical priority remains provisional, not first monitored equivalence for arbitrary OQWs.

## Finite-dimensional CP lemma

Let F be a completely positive trace-nonincreasing linear map on h×h matrices, and suppose there is a faithful density ρ>0 with F(ρ)≤ρ. The following are equivalent:
1. For every density σ, Σ_(k≥0) Tr F^k(σ)=∞.
2. F is trace preserving.
3. For every density σ, lim_k Tr F^k(σ)=1.

Proof. Implications 2→3→1 immediate. Put H_k=(F*)^k(I), positive decreasing sequence since F*I≤I, so norm-converges in finite dimension to h_∞≥0 with F*h_∞=h_∞. If ker h_∞ contains a nonzero vector, put K=ker h_∞. Every positive σ supported in K has F(σ) supported in K: Tr h_∞F(σ)=Tr h_∞σ=0 and positivity imply this support statement. On K the compression of H_k converges in norm to 0. For some k_0 it is bounded by (1/2)I_K, implying Tr F^(k_0)(σ)≤Trσ/2 for every positive σ supported on K. Iteration gives exponential decay uniformly on K (use monotonic trace between multiples of k_0). In particular the series in 1 is finite for a pure density supported there, contradiction. Thus h_∞>0. Now Tr h_∞(ρ−Fρ)=0 by the fixed-point equation; the positive operator ρ−Fρ must be zero by faithfulness of h_∞. Finally Tr ρ(I−F*I)=0 and ρ>0 give F*I=I. This proves the lemma without Jordan/peripheral spectral issues. A trace-subinvariant faithful mass and all-state divergence are essential here; mere divergence for one initial density does not suffice.

## Application to homogeneous finite-range walks

As in the base theorem let L_j be Kraus labels, s_j displacements, Σ L_j*L_j=I, ρ faithful invariant for Σ L_j ρ L_j*. Define F to be sum L_w σ L_w* over all positive-length words w whose displacement starts at 0, ends at 0, and avoids 0 at all intermediate strictly positive times. In particular zero-displacement one-step words are included. The path probabilities define the measured OQRW; multiple Kraus labels representing one displacement can be resolved and then averaged, leaving all site marginals and events unchanged.

The sum converges in trace norm for positive σ: first-return words are prefix-free, their continuation to any finite time is disjoint, total trace at most Trσ. Monotone increasing finite partial sums of positive matrices therefore converge in trace norm. Extend by linear decomposition into four positive parts to all matrices; finite-dimensional norm convergence and closure of CP cone give F completely positive and trace-nonincreasing. This is exactly the first-return CP operator (prior Proposition 3.3). Unique splitting of any origin-ending word at its successive strictly positive visits gives, by nonnegative Tonelli,

 Σ_(n≥0) p_n^σ(0)=Σ_(k≥0) Tr F^k(σ), and
 P_σ(at least k strictly positive visits)=Tr F^k(σ).

For the last identity one can sum all finite words ending at exactly the kth visit, a prefix-free set, and take increasing finite horizon. Thus h_∞ in lemma represents probability of infinitely many visits.

Key faithful subinvariant mass: form the reversed Kraus labels R_j=ρ^(1/2)L_j*ρ^(−1/2) with displacement −s_j. Their normalization is Σ R_j*R_j=ρ^(−1/2)[Σ L_jρ L_j*]ρ^(−1/2)=I. For forward word w=(j_1,...,j_n), L_w=L_{j_n}···L_{j_1}. Its reversed-order word in reverse walk has product R_{j_1}···R_{j_n}=ρ^(1/2)L_w*ρ^(−1/2). This inversion bijects forward first-return words with reverse first-return words: a reversed partial displacement is the negative of a terminal segment, equal to the original displacement at complementary time since total zero; avoidance of intermediate 0 preserved. Thus

 Fρ=Σ_w L_wρ L_w*
    =ρ^(1/2)[Σ_reverse words R_word* R_word]ρ^(1/2)≤ρ,

because reverse first-return words are prefix-free and normalized reverse channel gives total effect ≤I. Positive sums converge as above, so the Loewner inequality is rigorous.

Our base theorem gives all-state Green divergence exactly when local-channel irreducible centered covariance rank≤2. The CP lemma proves in that regime F trace preserving and all trajectories from any initial density have infinitely many positive visits of their starting site almost surely. Translation invariance gives same statement at every starting site. In all other regimes base finite-set Green bounds imply finitely many visits to every finite set almost surely by first Borel–Cantelli. Certain first return of a specific nonfaithful density in transient regime is not excluded (prior examples); faithful density cannot have certain first return in transient regime, because faithfulness would imply F*I=I, contradicting finite returns.

For an accessible target site different from initial site, conditional on hitting it at least once, the same local irreducible theorem applies to the internal coin at hitting time, and all further returns occur almost surely in the recurrent regime. This does not claim probability one of initially hitting every target merely because its expected Green occupation diverges; there can be inaccessible compatibility classes for portions of an initial mixture, as described in our reachable-site companion.

No assertion for arbitrary reducible coin, for coined unitary dynamics where monitoring changes position probabilities, or exact first-return time distribution. The first-return decomposition and global irreducibility results are prior; new scope is local coin irreducibility, including spatially reducible walks, using faithful reversed mass.

[Lean verification of finite return-word and mass algebra](ReversedReturn-Lean/README.md).
