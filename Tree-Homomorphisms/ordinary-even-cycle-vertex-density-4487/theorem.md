# Exact ordinary even-cycle NUMBER profile including vertex count, and DENSITY profile
Dec 22. Complete even cycles with singleton coordinate K1, ordinary simple host graphs / bounded [0,1] graphons. Extends BR 2108.06377v2 Theorem2.15 (even number profile without K1) and complements 1244 mixed number profile without K1 / 1245 mixed nonnegative unbounded density profile. Independent cold audit passed. No odd length claim; prior literature search provisional.

## Statement
Let E be finite nonempty list of positive even cycle lengths e>=4. For a sequence of finite simple graphs X_R with vertex count n_R and nonzero S_e=hom(C_e,X_R), let z=lim log_R n_R and x_e=lim log_R S_e. Then full joint number tropical cone equals polynomial-size LP projection:
 z>=0, x_e>=0. For each target k∈E introduce a_k,b_k>=0 with
 a_k<=z,
 a_k+k b_k=x_k,
 a_k+e b_k<=x_e (each e∈E),
 a_k+2b_k<=2z,
 e(a_k+2b_k−z)<=x_e (each e∈E).
The ordinary [0,1]-graphon even-cycle DENSITY tropical cone is projection by y_e=x_e−e z. Thus rational polyhedral, polynomial-size. Finite simple positive counts and graphon positive densities only in tropical logs. This is the full cone including sparse graphs, not merely arbitrary bounded nonnegative weighted kernels; even-only.

## Necessity: spectral multiplicity lines and vertex budget
For ordinary graph adjacency A, eigenvalues λ_i real, |λ_i|<=n. S_e=Σ|λ_i|^e. Let M_2=Σλ_i²=2m, twice edge count. Then M_2<=n² and λ_max>=2m/n (Rayleigh quotient with all-ones), so for each even e,
 S_e>=λ_max^e >= (M_2/n)^e.
All S_e integers≥1 and same-parity nondecreasing by extension of closed walks with deterministic inserted backtrack (injective). z>=0, x_e>=0.

Fix target k. For each small δ>0 and large R, bin nonzero eigenvalues by exponent log_R|λ| into finitely many intervals of width δ covering [−M,z+1] for fixed M>z/k+1. Below R^(−M) total k-power contribution <=n R^(−kM)=o(1), negligible since S_k≥1. Upper |λ|<=n<=R^(z+o(1)) ensures all other eigenvalues in intervals. There are O((M+z+1)/δ) bins independent R. Choose bin maximizing k-power contribution; it is at least (S_k−o(1))/fixed bin count, hence exponent x_k+o(1) for each fixed δ. Let its lower exponent endpoint b and number of eigenvalues N_bin>=1 with exponent a=log_R N_bin. Then 0<=a<=log_R n and all eigenvalue magnitudes between R^b and R^(b+δ). Thus a+k b within kδ+o(1) of x_k, and for each e∈E,
 a+e b<=log_R S_e,
 a+2b<=log_R M_2<=2log_R n,
 e(a+2b−log_R n)<=log_R S_e.
Take R→∞ along subsequences followed by δ→0, extract bounded a,b subsequence (a within [0,z+1], b in [−M,z+1]). This gives exact line with a∈[0,z], b real, equality and all inequalities. If b<0, replace by a'=x_k=a+k b∈[0,z], b'=0. For e<k, old line budget gives x_e>=a+e b>x_k; for e>=k, backtrack monotonicity gives x_e>=x_k. New line satisfies every budget. a'<=z implies a'+2b'<=2z and e(a'+2b'−z)<=0<=x_e. Thus assume b>=0. Do this separately for each k. Every feasible tropical point obeys displayed LP.

Alternative to limit-bin argument: normalize eigenvalue count exponents; support functions compact and log-sum-exp approximated by maximum over finitely many logarithmic magnitude intervals. Above quantifies all finite sizes.

## Sufficiency: deterministic blowups and random sparse base blocks
Fix feasible z,x and lines (a,b) for each k. Construct one finite graph block for each line. All have vertex exponent <=z, cycle contribution exponent at own length x_k, others <=x_e. Disjoint union then add ceil(R^z) isolated vertices to force vertex exponent z; cycle counts add, own blocks positive, giving exact full tuple.

Case1 a+b<=z. Use ceil(R^a) copies of K_{m,m}, m=ceil(R^b). Vertex count exponent a+b, each even cycle count=2 per side scale m^e, so exponent a+e b. Thus budgets exact.

Case2 a+b>z. Let w=z−a>=0, v=2(b−w)>0. LP bound a+2b<=2z gives v<=a, so a>0. Build random simple base graph on N=ceil(R^a) vertices with edge probability p=R^{v−a}∈(0,1]. Its expected edge count Theta(R^{a+v}), tends to infinity, and with probability→1 actual edges >=half expectation (binomial variance suffices). We claim for any fixed even e,
 E hom(C_e,X)<=O(R^{max(a+e v/2, e v)}).
Enumerate all equality patterns of vertices along the e-cycle closed walk, finitely many depending only on e. Any nonzero pattern maps to connected simple quotient graph with s distinct vertices and f distinct edges. Number of vertex assignments<=N^s and edge existence probability p^f. Thus expected contribution O(R^{a(s−f)+vf}). If quotient is a tree, s−f=1, every edge must be traversed at least twice by a closed walk (bridge cut), so f<=e/2 and exponent<=a+ev/2. If quotient has cycle, s−f<=0 and f<=e, exponent<=ev. This proves expectation upper. By Markov and union bound over finitely many listed lengths, choose a graph simultaneously with all cycle counts <=constant times the stated quantities and edge count at least half expectation (positive probability for large R).

Lower in any such graph: average degree d=2m/N=Omega(R^v). For even e, closed backtracking star walks alternating a fixed start vertex and e/2 arbitrary neighbors contribute Σ_v deg(v)^{e/2}>=N d^{e/2} by Jensen. Also S_e>=λ_max^e>=d^e. Thus base cycle counts exponent exactly max(a+e v/2,e v), for every listed length. This construction is probabilistic existence of a simple finite host, not a numerical conjecture.

Blow up every base vertex into independent m'=ceil(R^w) twins, joining clone parts complete bipartite along base edges. Vertex exponent a+w=z. Hom cycle counts multiply by (m')^e since each source vertex independently chooses a clone. Therefore exponent
 max(a+e(v/2+w), e(v+w))
 =max(a+e b, e(a+2b−z)).
Both <=x_e by LP and own target k attains equality via first term. This finishes block construction and exact joint number profile.

## Density profile projection
For finite simple graph host, exact log density y_e=log_R S_e−e log_R n. Thus projected number cone lies in ordinary [0,1] graphon tropical cone (finite graphs interpreted as step graphons). Conversely every finite graph log-number tuple belongs to number tropical cone by taking tensor powers of that graph: hom counts multiply, vertices multiply, so choose R=e^m and exact exponent vector equals log counts per original graph. Thus every finite graph log-density tuple belongs to projected cone, even if n huge relative to the external tropical base. General [0,1] graphon finite-density tuples are limits of finite simple graph tuples by standard sampling/graphon approximation, and all-positive logs can be approximated arbitrarily closely. Projected rational polyhedral cone closed and invariant under positive scaling; taking tropical log-limit sequences yields inclusion. Therefore exact density tropical cone projection.

## Prior and limitations
BR 2108.06377v2 Thm2.15 gives even-cycle number profile without K1; prior Blekherman--Raymond--Singh--Thomas arXiv2004.05207 concerns graph density tropicalization with explicit complete/star families, not this specific even-cycle+vertex formulation in targeted search. Kopparty--Rossman cycles HDE note addresses pairs only. New ingredient sparse random base spectra/closed walks plus blowup and exact vertex budget, not just ordinary weighted spectral line/multiplicity. No odd cycle or mixed connected tree+cycle ordinary joint profile claim. Independent cold audit passed; primary prior-art search provisional. 


**Prior-art correction (December 22, 2026).** Blekherman, Raymond, Razborov and Wei, *On Domination Exponents for Pairs of Graphs*, [arXiv:2506.12151v2](https://arxiv.org/abs/2506.12151v2), Theorem 4.3, already determined the ordinary bounded even-cycle density tropical cone (including the edge coordinate). Accordingly the density projection in this note is an independent alternative derivation of existing results, not an original resolution. The finite graph number cone retaining the singleton coordinate is a separate lifted formulation; we make no priority claim for it pending more comparison. The proof and statement are unchanged. Their Problem 6 concerns mixed odd/even vertex-balanced inequalities and is resolved by the separate [mixed-cycle theorem](../BRRW-Problem-6-mixed-cycle-inequality-4488/theorem.md); their broader Problem 4 odd-cycle domination exponents remains open.
