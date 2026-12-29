---
title: "Rational slopes and eventual affine periodicity for unique-Hamiltonian grid deletion"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For each fixed grid width m at least two, the minimum vertex deletions required to leave an induced graph with exactly one undirected Hamiltonian cycle has a rational linear growth rate and an exactly affine-periodic tail. The rate is a minimum mean cycle in a finite productive deterministic saturated-count automaton. We provide explicit two-sided error and finite period bounds using padding, integer potentials, and a finite reachability construction. Independent exact certificates illustrate widths three through six, crediting prior formulas and the previously established bounded-width classification."
---

# Context and exact prior status

Maxime Jaccon's MathOverflow 516913 [1], 15 November 2026, asks which fixed widths admit bounded deletion counts as length grows. The sibling Mathematics Stack Exchange answer by MathsLover dated 25 November [2] proves the full classification, with a linear lower bound for nonexceptional widths. An earlier November 24 collective proof [3] also supplies the raw deterministic SCC classification including the exact Catalan counts. We do not claim either classification as a new result. Specifically the zero-slope cases are exactly m=2 or a multiple of four, by those previously reported results. Their primary proofs were examined by independent referees; [3] was accessed by one referee while direct access by the root was unavailable.

Width-three formulas and width-four constructions were already discussed in November 2025, and Kapre [4] gives the same exact six-row formula and prefix, with a reported Lean check; this release is not that formalization. The November 24 collective source also reports frozen exact width-five and seven results; the width-five numerical certificate itself was not retrieved, so no novelty is claimed for its independent computation here. Our own checks for widths three through six are independent reproductions and illustrations.

Karp's minimum cycle mean theorem [5], classical min-plus eventual-periodic theory [6], and standard frontier transfer methods for Hamiltonian cycles [7] supply important foundations. The focus here is the grid-specific all-width rational-slope and affine-tail conclusion, including explicit finite bounds and a direct proof handling padding and the uniqueness requirement. Scoped second searches did not locate an identical theorem with those bounds; priority remains provisional.

# Theorem

For each fixed integer m≥2, there exists a nonnegative rational number ρ_m, an integer period p>0, and a threshold n1≥2 such that

$$
M(m,n)=\rho_m n+O_m(1),\qquad M(m,n+p)=M(m,n)+p\rho_m
$$

for every n at least n1 in the periodic identity.
Here M is minimum number of vertex deletions so an induced m×n grid remainder has exactly one undirected Hamiltonian cycle. Furthermore ρ_m and explicit finite uniform error bounds are computable from the finite weighted deterministic mask transfer automaton. In particular, for every fixed m, M is bounded or grows linearly; no unbounded sublinear case. The source divergence question is equivalently positivity of a rational minimum mean cycle. Prior work already identifies the zero-width exceptions. The previously reported classification of positive versus zero slope is attributed below.

# Transfer and graph

Use the exact deterministic saturated-count automaton: state vector coordinates count partial path-pairings (all noncrossing matchings on nonempty even subsets of m rows), EMPTY and DONE, using saturated 0/1/2. Each retained row mask A determines unique next vector, cost w=m−popcount(A). Initial EMPTY count1; accepting iff DONE coordinate exactly1, irrespective of unfinished counts. Every accepted word corresponds to one induced grid with a unique HC, and vice versa (the transfer semantics are detailed below). Number of raw coordinates ≤1+Motzkin(m), since noncrossing matchings on even subset are counted by sum binom(m,2k) Catalan(k), including empty, then add DONE. Determinized graph finite. Restrict to states reachable from initial and that can reach accepting. Denote N its vertex count, ≤3^(1+Motzkin(m)). All accepted walks stay in this productive graph.

Any accepted word can append any number of zero masks and remains accepted: after a DONE partial cycle, empty column preserves it; no unfinished paths can cross an entirely deleted column, and no new partial path arises. This is true even if first accepting vector has nonzero other coordinates. Each appended zero-mask column costs m. Also M(m,n)≤(m−2)n for n≥2, by keeping a full 2×n ladder. Its unique HC is perimeter: every interior vertical cut has two horizontal edges available, a connected cycle crosses any nontrivial cut a positive even number of times, hence both horizontal edges forced at each cut; then only end rungs can be used.

# Rational slope and explicit bounds

Let ρ=min_{C} (total edge cost of C)/(length C), over simple directed cycles in productive graph. Such cycles exist (arbitrary long accepted walks in finite graph); treating parallel mask edges as distinct. Any non-simple closed walk decomposes into simple cycles and has mean≥ρ. Since all costs in {0,…,m}, 0≤ρ≤m; write ρ=a/b in lowest terms, denominator 1≤b≤N.

For any accepted length-n walk erase closed subwalks until simple directed path remains, length at most N−1. Erased cycles cost≥ρ times their lengths. Remaining path cost≥0. Therefore M(m,n)≥ρ(n−N+1). This implies lower error −m(N−1).

Pick a vertex s of a minimum-mean simple cycle length ℓ≤N, and shortest unweighted paths from initial to s and s to some accepting state. Both lengths≤N−1 by simplicity, so combined L≤2N−2, combined cost W0≤mL. For n≥L, insert k=floor((n−L)/ℓ) repetitions of the cycle and append r=n−L−kℓ zero masks. Cost W=W0+kℓρ+mr. Therefore W−ρn=W0−ρL+(m−ρ)r≤mL+m(ℓ−1)≤3m(N−1). For 2≤n<L, 2×n ladder gives M≤mn≤2m(N−1). Consequently for every n≥2,

$$
\rho n-m(N-1)\le M(m,n)\le\rho n+3m(N-1).
$$

In particular common slope across all residues, no divergent subsequence with a different linear rate. The padding step is essential: general finite min-plus graphs can have several reachable slopes by residue.

# Eventual exact affine periodicity (finite proof, not extrapolation)

On every productive edge e:i→j define integer reduced cost c_e=b*w_e−a. All directed cycles have nonnegative sums by minimum mean definition. Let h(i) be shortest total reduced cost from initial to i in productive graph. It is finite and attained by a simple path (erase cycles of nonnegative cost), h(initial)=0, and −a(N−1)≤h(i)≤(bm−a)(N−1). The standard shortest path inequality h(j)≤h(i)+c_e gives nonnegative integer adjusted edge cost d_e=c_e+h(i)−h(j).

For any length-n path of total ordinary deletion cost W ending at state i, adjusted cost D=sum d_e=bW−an−h(i). For an optimal accepted path, upper bound just proved and h(i) lower bound imply
 D ≤ 3bm(N−1)+a(N−1) ≤ B:=4bm(N−1).
All adjusted edge costs nonnegative, hence each prefix adjusted cost≤B. For n≥2, some optimal accepted path lies entirely in the augmented finite graph of pairs (i,t), i productive, t integer 0≤t≤B, edge (i,t)→(j,t+d_e) when within budget. Start (initial,0). It has K≤N(B+1) vertices.

Let R_n denote subset of augmented vertices reachable in exactly n steps. R_0 singleton, R_{n+1} deterministic successor-union of R_n. Only finitely many subsets, ≤2^K, so sequence eventually periodic: threshold T<2^K and period 1≤p≤2^K. For all n≥2,
 bM(m,n)−an=min{t+h(i): (i,t)∈R_n, i accepting}.
Equality because every augmented accepting path corresponds to feasible deletion word and at least one optimum retained. For n≥max(2,T), periodicity of R_n implies bM(n+p)−a(n+p)=bM(n)−an, so M(n+p)=M(n)+pρ. In particular b|p since integer minima and gcd(a,b)=1. Constants enormously conservative but finite. The proof does not depend on efficient computability of determinization. For known small widths independently reproduced exact certificates from the small-width verifier give (ρ3,ρ4,ρ5,ρ6)=(1/3,0,3/7,2/5), consistent.

# Corollary: two exact finite boundedness criteria and relation to earlier SCC test

ρ=0 iff some directed cycle in productive deterministic count graph consists solely of full-column masks (because all costs nonnegative). Equivalently a reachable deterministic orbit under repeated full-mask transfer has an eventually cycling vector that can reach accepting by some suffix; this can be decided by finite graph search. This is both necessary and sufficient for bounded deletions: if such cycle, pump and pad bounded prefix/suffix; if no such cycle, positive integer cost per cycle yields ρ≥1/N.

Prior raw pairing graph no simple-unit-cycle SCC criterion is a sufficient (not claimed necessary) test for ρ>0. The deterministic criterion is exact and incorporates prefix/suffix realizability. This distinguishes two sources of failure: raw full-strip connections may admit a unique walk but not be globally realizable from any prefix and suffix.



# Lemma 1: exact mask automaton

Process columns left-to-right. Each column has retained row bitmask A, deletion cost m−|A|. Boundary states are the empty (not yet started) state, every nonempty noncrossing perfect matching on an even subset of row stubs, and a DONE state. Noncrossing follows from the planar embedding; the underlying frontier construction is classical and directly appears in [2–4]. State counts track partial edge subsets with retained processed vertices degree2 counting stubs, each connected component a path joining two stubs, or the already completed single cycle. Interior closed components forbidden. A processed prefix with no vertices is precisely empty, not DONE.

For each state and mask A, enumerate the 2^(m−1) possible vertical-edge sets V. Prior incoming mask I must be subset of A. Degree condition forces outgoing bit o_i=2*1_A(i)−1_I(i)−1_V(i−1,i)−1_V(i,i+1), in {0,1} and zero outside A. Thus no vertical edge touches deleted row. Union-find on retained rows with old virtual pairing edges and vertical edges finds components; duplicate union detects a cycle, including virtual parallel edge. If there is exactly one cycle, exactly one component, O empty, transition to DONE. Otherwise, if any cycle, reject. With no cycle, each component must have two outgoing endpoints (degree2 including stubs) and gives a noncrossing pairing; it becomes corresponding next state. Empty mask allows EMPTY→EMPTY and DONE→DONE only, as any live stubs would hit deleted vertices and DONE cannot be extended by more retained vertices. DONE allows no other mask. Each distinct V contributes one transition multiplicity, so orientation is never double-counted. Contracted old pairings retain necessary connectivity only; different underlying old edge subsets remain distinct counted multiplicities. At end, only DONE is accepted: all other paths have pending outgoing stubs or never started. Consequently DONE count equals exact number of undirected Hamiltonian cycles for the given retained mask sequence. In particular counts may saturate at 2, preserving exactly 0/1/≥2 because all transitions are nonnegative integer linear maps.

Determinize by vector of saturated counts over all boundary states. Initial vector has 1 at EMPTY and 0 elsewhere. For every mask A there is exactly one deterministic next vector, multiplication by corresponding nonnegative transfer matrix with saturation at 2. Finite reachable deterministic state graph; accepting iff DONE coordinate is exactly 1 (unfinished partial paths are irrelevant at terminal). Weighted edge cost m−popcount(A). M(m,n) equals minimum cost among length-n walks from initial to any accepting state. Distinct mask words correspond to distinct induced retained grids; no abstraction of counts/integrality.

# Lemma 2: all-length weighted proof certificate

Let productive states be those that can reach accepting, found by reverse closure, a finite graph. Restrict to productive nodes, exact for all accepted paths. Fix length n0, period p and increment q. Compute exact dynamic-programming vector H_i of min cost to state i in n0 steps. For each residue r=0,…,p−1, obtain potentials D[r,i] by shortest-path relaxation with every edge i→j of cost w and residue increment, adjusted weight p*w−q. Start D[0,i]≤p*H_i and other residues ∞. The verifier explicitly checks every productive edge inequality D[r+1 mod p,j]≤D[r,i]+p*w−q and initial inequality. Thus for **every** path of n0+t total steps ending at accepting state j, D[t mod p,j] ≤ p*W−q*t by induction, including arbitrary long paths. If min over accepting D[r,j]=p*b_r−q*r where b_r is observed exact optimum at n0+r, then W≥b_r+q*floor(t/p). This provides a global lower bound without any presumed periodicity.

For every r, produce a mask word length n0+r, exact cost b_r, ending accepted, and mark an intermediate deterministic state s. Provide a cycle mask word length p cost q returning that exact state s, validated by actual replay. Inserting any number of cycles at s preserves acceptance and gives exact matching upper bound. Therefore M(m,n0+r+kp)=b_r+kq for all integer k≥0. Certificates include explicit traces and verify before report. All finite-width certificate arithmetic uses exactly represented integers and an Infinity sentinel, not floating-point estimates. The certificate periods can be nonminimal: p14 for width5 reduces to p7; p10 for width6 reduces to p5; p2 for width4 reduces to p1. Finite prefix values plus repeated formulas yield theorem as stated.



# Reproduced exact small-width values

For n≥2, the independent verifier obtains the following (n=1 is impossible). Width three: floor(n/3)+1 when n is congruent to one modulo three, and floor(n/3) otherwise. Width four: zero at n=2 and two at n≥3. Width five for n≥7: 3 floor(n/7)+a[n modulo 7], where a=(0,1,2,1,2,3,4); the earlier n2..6 values are 0,1,2,3,4. Width six for n≥16: 2 floor(n/5)+2; the earlier n2..15 values are 0,2,2,4,4,4,4,4,6,6,6,6,6,6. The corresponding slopes are 1/3,0,3/7,2/5. These values are not asserted novel (see context).

The exact verifier checks lower potential inequalities, 29 explicit pumping witnesses, and small prefix minima without relying on extrapolation. Independently verified state counts for m=3,4,5,6 are 14,34,137,706 reachable states and 8,20,89,496 productive states.

# Verification and limitation

Two independent referees reconstructed all-width rationality, slope error bounds, padding, shortest-path reduction and finite reachability periodicity. One independently verified minimum-mean certificates for widths two through six. Two additional exact referees independently regenerated the small-width deterministic automata, lower potentials and pumping words; one cross-checked 364,544 retained small grids by direct capped Hamiltonian enumeration with zero discrepancies. These results are reproducible checks of the illustrative examples. The finite-state mathematical proof establishes the all-width claim without testing infinitely many widths or lengths.

We do not claim discovery of the zero-versus-positive slope classification, raw Catalan SCC count or known small-width formulas. The exact rate for arbitrary width is still an open quantitative research target beyond the finite computation described; the general affine law is not an efficient algorithm in variable width. No machine formalization, external review or settled priority.

# References

[1] M. Jaccon, A boundedness question for unique Hamiltonian cycles, MathOverflow 516913 (15 November 2026).

[2] MathsLover, answer to A boundedness question for unique Hamiltonian cycles, Mathematics Stack Exchange answer 5156173 (25 November 2026).

[3] Collective evidence, Grid width classification, 24 November 2026; AI Proof Watch report Linear lower bounds for every nonexceptional grid width, 25 November 2026.

[4] S. Kapre, Exact deletion minima for unique Hamiltonian cycles on six-row grids, alphaXiv 2612.six-row-grid-hamiltonian-cycles (20 December 2026).

[5] R. M. Karp, A characterization of the minimum cycle mean in a digraph, Discrete Mathematics (1978).

[6] S. Sergeev and H. Schneider, CSR expansions of matrix powers in max algebra, arXiv:0912.2534.

[7] Bodroža-Pantić et al., transfer methods for Hamiltonian cycle counts in grid graphs (see referenced author-hosted match43.pdf).

