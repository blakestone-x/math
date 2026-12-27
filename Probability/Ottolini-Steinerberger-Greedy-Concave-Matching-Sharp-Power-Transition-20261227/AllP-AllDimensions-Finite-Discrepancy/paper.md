# Closest-pair greedy bipartite random matching: full one-dimensional power range and dimension-dependent finite-sample bounds by residual-discrepancy variance

Mathematical companion, December 26, 2026; two independent internal cold mathematical audits passed, and bibliographic metadata was corrected without proof changes. Companion to the [deterministic transition theorem](../README.md), but this upper-bound proof is independent of it. No external peer acceptance or priority certification.

## 1. Scope and prior

Andrea Ottolini and Stefan Steinerberger, Greedy matching in optimal transport with concave cost, Ann. Fenn. Math. 50 (2025), 549–562, DOI 10.54330/AFM.173113, arXiv2307.03140v2 https://arxiv.org/pdf/2307.03140#page=5, §2.3 Cor1 and following paragraph explicitly asks sharp expected rate n^(1−p) on [0,1] for 0<p<1/2; their result sharp only p<1/4. Their d=2 bound is n^(1−p/2), d≥3 n^(1−p/d), both for p<1/2. Here a direct finite-sample bounded-difference argument proves all p>0 one-dimensional rates, and analogous upper rates in all dimensions. This does not solve their §2.6 separate greedy/Dyck comparison or exact constants. Parent deterministic theorem has separately audited sharp ratio for every metric, valid random sharp one-dimensional rates up to p*=log_3 2; here we remove that restriction using randomness.

Stable matching is the closest-pair greedy algorithm for finite distinct opposite-color distances and is a classical special case of Gale–Shapley (also lexicographically minimizing the short-edge preference). Precise directly relevant prior: Holroyd–Janson–Wästlund, Minimal matchings of point processes, PTRF 184 (2022), 571–611, DOI10.1007/s00440-022-01151-y, https://research.chalmers.se/publication/531261/file/531261_Fulltext.pdf#page=7 Theorem4(i), including γ=−∞ stable matching explicitly, proves *infinite* intensity-one Poisson line tail O(r^-1/2) and infinite critical moment; proof §9 pp39–40 uses noncrossing and a random walk maximum. Their Lem8 identifies γ=−∞ with stability. Credit these exact prior infinite-line upper and critical divergence. The present result concerns equal-size fixed-count finite Euclidean samples, all d, with uniform finite-scale estimates and two-sided line tail, independent resampling argument, and no need for stabilization or geometry of noncrossing. Related prior finite **one-color** Frieze–McDiarmid–Reed 1990 SIAM J Comput 19 666–672 DOI10.1137/0219045 gives expected ordinary length Θ(log n), not bipartite. Two-color Poisson matching HPPS (Holroyd–Pemantle–Peres–Schramm) 2009, DOI10.1214/08-AIHP170, has related prior tail bounds and all-invariant lower moment obstruction d=1,2. Our proof is finite and does not claim first Poisson-line theorem. Companion independent research in current program also derives Poisson stable upper through a residual variance argument, and another lane independently develops finite one-dimensional local LLN with general densities and noncrossing/random-walk upper. Those are distinct from this finite all-d Hilbert-valued Efron–Stein approach; no separate named solve count.

For optimal concave assignment, directly verified Goldman–Trevisan arXiv2305.09234v1 §1.3(2), Eq1.2–1.3 and Remark5.1 old critical sqrt(n log n) normalization; Bobkov–Ledoux JFAA 2024 correction DOI10.1007/s00041-024-10105-y p6 Eq12 correct critical upper sqrt(n)log n in total cost. Caracciolo–D'Achille–Erba–Sportiello 2020 Dyck upper credited. Parent sliding-window lower independently reproduces sharp optimal phase for p<1 and is included in simpler form here. Recent exact conventional searches for finite bipartite greedy all-p and residual Efron–Stein yielded source, infinite prior, and one-color prior; no exact finite all-d bound found. Specialist archives not comprehensively accessible; priority remains provisional.

## 2. Main theorem

Let X_1,...,X_n and Y_1,...,Y_n be two independent iid samples from the uniform distribution on [0,1]^d, d≥1. Greedy repeatedly selects the shortest remaining opposite-color Euclidean pair. All opposite-color distances are distinct almost surely. Denote the resulting n edge lengths by ℓ_i, G_p(n)=Σ_i ℓ_i^p for every fixed p>0, and N_n(r)=# {i: ℓ_i>r}. For every n≥1, r>0,

    E N_n(r) ≤ min(n, sqrt(n ceil(sqrt(d)/r)^d))             for 0<r≤sqrt(d),
    N_n(r)=0                                              for r≥sqrt(d).

The bound remains valid for samples independent from the same arbitrary Borel probability law on [0,1]^d when a common exchange-invariant, restriction-consistent random tie-order is used; uniform continuous law needs no such convention. More generally, on any bounded metric probability space having a measurable partition into M(r) sets of diameter ≤r, replace ceil(sqrt(d)/r)^d by M(r). Exact random tie model: attach independent continuous labels to the two sets of n points, order edges with equal length lexicographically by the increasing ordered pair of their two labels. These labels are part of each independent sample coordinate, and retain all of their old values under insertion/deletion or replacement of another coordinate. Almost surely all labels distinct, edge order is symmetric in colors and restriction-consistent.

Consequently for Euclidean uniform samples all fixed p>0:

    E G_p(n) ≤ C_{d,p} n^(1−p/d)            if p<d/2,
                 C_d sqrt(n) log(2n)        if p=d/2,
                 C_{d,p} sqrt(n)           if p>d/2.

For p<d/2 the upper is sharp in order for every d, by nearest-neighbor lower; no assertions of matching lower at p≥d/2 for d≥2. For d=1, we prove a stronger two-sided tail: some universal c,C,r0>0 and all sufficiently large n,

    c min(n,sqrt(n/r)) ≤ E N_n(r) ≤ C min(n,sqrt(n/r)),     0<r≤r0.

Thus in one dimension the full expected phase for every fixed p>0 is

    E G_p(n) ≍ n^(1−p)           (p<1/2),
               sqrt(n) log n     (p=1/2),
               sqrt(n)           (p>1/2).

All constants independent of n; no claim of exact leading coefficients. In particular even convex costly powers p≥1 have greedy order sqrt(n); optimal matching in that range need not have this order. The bounded differences also give for every p>0,d≥1,

    P(|G_p(n)−E G_p(n)|≥u) ≤ 2 exp(−u²/(n d^p)).

For one-dimensional p≤1/2, and all d in the subcritical p<d/2 range, division by expectation yields relative concentration. This says normalized by the (possibly unknown) exact expectation, not a claimed leading constant. For d≥2 critical upper only; no assertion of relative concentration there.

## 3. Deterministic insertion lemma

A finite labelled configuration has any fixed global strict total order on its edges compatible with distance (and with the restriction of the order to configurations obtained by deleting vertices). Fix a cutoff r≥0. Process all opposite-color edges of length ≤r in increasing order and greedily accept an edge iff both endpoints still unmatched, then remove both. This is the usual closest-pair procedure stopped after all length≤r matches, whether there are equal numbers of colors or not; every eventual greedy edge of length≤r appears before any longer edge.

Compare two runs from configurations A and B differing by exactly one vertex, say B obtained from A by adding v. Process the joint edge list from B in both runs, treating absent endpoints as unavailable in A. Initially the unmatched sets differ by exactly v. Inductively, suppose the symmetric difference of the unmatched sets consists of exactly one vertex w.

* Edges incident to no such w have the same availability in both runs and are simultaneously accepted or rejected.
* An edge involving w either is rejected in both runs (other endpoint unavailable), or is accepted only in the run containing w as unmatched. The second endpoint z was unmatched in both runs immediately before this event; after the event w is unavailable in both runs, whereas z remains available only in the opposite run. Thus the symmetric difference transfers from w to z and stays a singleton.

Consequently insertion/deletion changes the final residual set in exactly one vertex (same proof permits an initially missing or previously unmatched vertex). In particular this is a statement about unmatched points only; matched partners and full stable matching can change along a very long alternating chain. Resampling a point coordinate with an independent copy, keeping other points and labels fixed, can be compared by first deleting the old vertex then adding the new labelled vertex, so the symmetric difference of the residual unmatched sets has cardinality at most two. Use separate temporary labels for old and new in the comparison; their geometric positions and all surviving labels are unchanged. This works also when positions coincide because vertices are distinctly labelled and the tie rule is restriction-consistent.

For any measurable disjoint partition C_1,...,C_M of the metric space, write signed residual vector D=(D_1,...,D_M), D_j=#unmatched reds in C_j−#unmatched blues in C_j after all edges≤r processed. Inserting/deleting one vertex changes D by exactly a signed standard basis vector, since just one residual vertex changes; resampling one coordinate gives ||D−D'||_2≤2 and ||D−D'||_1≤2. The vector is well-defined for any partition and cutoff, without needing monochromatic cells for this sensitivity. For a balanced configuration (n+n), |unmatched|=2N_n(r). For two balanced configurations that differ by one coordinate, their residual total counts differ by at most two (via symmetric difference), so |N_n(r)−N'_n(r)|≤1 simultaneously for all r. This is the deterministic sensitivity estimate for the scalar cost too, since for any p>0 the exact layer cake is

    G_p(n) = p ∫_0^D r^(p−1) N_n(r) dr,

where D is the ambient diameter. Therefore |G_p−G'_p|≤D^p, independently of n and without assuming continuity of the matching.

## 4. Finite-sample Hilbert variance argument in every dimension

Partition into M(r) cells of diameter at most r. Since the truncated greedy has inspected all opposite-color edges of length≤r, any one cell has residual vertices of at most one color (if two remained they would have been eligible when their edge was examined). Hence Σ_j |D_j|=2N_n(r). By color-swap invariance in the common-law iid model and symmetric edge order, E D_j=0 individually. Thus

    E ||D||_2² = Σ_j Var(D_j)
       ≤ (1/2) Σ_{i=1}^{2n} E ||D−D^(i)||_2²
       ≤ (1/2)(2n)·4 = 4n.

Here D^(i) is obtained after resampling just coordinate i independently; the scalar Efron–Stein inequality can be applied to each coordinate of D and summed, no extra vector inequality or specialized theorem needed. It is crucial to sum the squared sensitivities before estimating, not to separately use a bound of order n for every cell. By deterministic Cauchy–Schwarz and Jensen,

    2 E N_n(r) = E ||D||_1 ≤ sqrt(M(r)) sqrt(E||D||_2²) ≤ 2 sqrt(n M(r)).

Also N_n(r)≤n. Equal Euclidean subcubes on grid of side 1/m, m=ceil(sqrt(d)/r), have diameter≤r; choose half-open cells with boundary handling, M=m^d. For 0<r≤sqrt(d), m≤2sqrt(d)/r, so E N_n(r)≤min(n,C_d sqrt(n) r^(-d/2)). Integrate layer cake split at n^(-1/d) (constant factor adjustment harmless), yielding the three displayed rates: small r contribution n·(n^(-1/d))^p=n^(1−p/d); large r integrate p C_d sqrt(n) r^(p−1−d/2) up to sqrt(d). The lower for subcritical (and trivial bound for other p) follows regardless of matching from ℓ assigned to each red ≥its nearest blue distance. Given red point x, the probability no blue within c_d n^-1/d is at least 1−n v_d(c_d n^-1/d)^d≥1/2 by union bound when c_d sufficiently small. Summing over red points gives E G_p≥(c_d^p/2)n^(1−p/d). Coincident points/ties are irrelevant in uniform law.

For concentration, each of 2n independent input coordinates (position and optional label) has scalar bounded difference D^p uniformly over configurations where tie labels are distinct. One can take independent label ordering with deterministic tie conventions on label coincidences (a null event), or use the almost-sure bounded differences variant of McDiarmid. Therefore ∑ individual bounds²=2nD^(2p)=2n d^p, which yields the stated tail. No independence of realized edge lengths is invoked.

## 5. Sharp lower tail for every mesoscopic and small scale on the line

Use a sliding interval of length L∈[1/n,1/2]. Define Z_L(t) as number of original reds minus original blues in [t,t+L]. For every perfect matching, triangle inequality for pairwise inclusion indicators and their t-interval symmetric differences gives pathwise

    ∫_R |Z_L(t)| dt ≤ 2 Σ_i min(ℓ_i,L)=2 ∫_0^L N_n(s) ds.

In the uniform model, for each t∈[0,1−L] the discrepancy Z is centered sum of 2n independent bounded Bernoulli-centered terms (red terms positive, blue negative). v=E Z²=2nL(1−L)≥nL≥1. Fourth moment ≤v+3v²≤4v²; Paley–Zygmund applied to Z² gives P(|Z|≥sqrt(v/2))≥1/16. Therefore for some absolute a>0,

    ∫_0^L E N_n(s)ds ≥ a sqrt(n L),                  1/n≤L≤1/2.

We can turn this integral lower (valid for any matching) into pointwise lower *for greedy* because Section4 gave E N_n(s)≤C sqrt(n/s) for 0<s≤1, so

    ∫_0^r E N_n(s) ds ≤ 2C sqrt(n r).

Choose a fixed K≥2 large enough that a sqrt(K)≥4C, and r0=1/(2K). For 1/n≤r≤r0 put L=Kr. Then

    (K−1)r E N_n(r) ≥ ∫_r^{Kr} E N_n(s)ds
                       ≥ (a sqrt K−2C) sqrt(n r)
                       ≥ (a sqrt K/2) sqrt(n r),

using monotonicity N_n(s)≤N_n(r) for s≥r. Thus E N_n(r)≥c sqrt(n/r). For r<1/n and n large enough that 1/n≤r0, monotonicity yields E N_n(r)≥ E N_n(1/n)≥c n. Combining with upper gives stated two-sided bound. This pointwise deduction is stronger than merely lower bounding a moment, and does not require extracting a uniform subsequential distribution of long edges.

Integrate lower over [0,r0] in the layer cake: split at 1/n. The small interval contributes c n^(1−p); for p<1/2 the integral above cutoff of sqrt(n)r^(p−3/2) contributes the same order (for n large); at p=1/2 it contributes c sqrt(n)log(n r0); for p>1/2 its integral over any fixed subinterval of (0,r0] contributes c_p sqrt(n). The matching upper first section holds for all p>0, including p≥1. This completes the full one-dimensional expected phase and finite-scale tail.

## 6. Limitations

Sharp deterministic power threshold p*=log_3 2 is logically independent of sharp random threshold d/2. Here color balance and independent sampling, not deterministic optimality, are essential. No exact leading constants, concentration at supercritical scale, universal high-d lower for p≥d/2, arbitrary dependence, or stochastic local law claimed. The finite partition variance lemma is dimension-free and applies to bounded metric spaces with covering partitions, including discontinuous common marginal via randomized symmetric tie rule. The proofs are self-contained except familiar Efron–Stein, McDiarmid and Paley–Zygmund. Direct infinite stable matching prior explicitly cited; no assertion this is the first infinite-line tail exponent. Independent audits needed before any release.