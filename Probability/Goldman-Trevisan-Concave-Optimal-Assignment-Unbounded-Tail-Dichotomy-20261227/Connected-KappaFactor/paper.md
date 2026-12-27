# Connected simple bipartite kappa-factors in the concave supercritical range: exact distributional and tail extension

Mathematical companion, December 27, 2026; two independent internal cold mathematical audits passed, with the source critical-normalization editorial correction. This is a companion to the exact unbounded assignment dichotomy (frozen 16066 B SHA256 66d7c9fe36f51aaeca9fc327fcc823ca1263ff46f2d2fbd473b0e59e93487a86, the frozen manuscript), independently mathematically passed. Do not count as independent solution of the whole connected-factor conjecture: the subcritical range remains here unaddressed and the graph construction is already in the authors' earlier work.

## Source and prior

Goldman–Trevisan, On the concave one-dimensional random assignment problem and Young integration theory, arXiv:2305.09234, https://arxiv.org/pdf/2305.09234 physical p4 §1.3(3) conjectures their matching/TSP method extends to the connected bipartite κ-factor problem. Journal Ann. Sc. Norm. Super. Pisa 27(1) (2026), 589–612; search-indexed publisher version physical p5 repeats the connected factor question (https://journals.sns.it/index.php/annaliscienze/article/download/6396/2887/5953#page=5), direct opening redirects to subscription. Exact model comes from their earlier paper OT methods for combinatorial optimization over two random point sets, full revised primary https://cvgmt.sns.it/media/doc/paper/5734/thermo_COP_revised.pdf physical p17 §3.3: feasible simple κ-regular spanning connected graphs in K_{n,n} for n≥κ≥2. IMPORTANT: their Lemma3.10 physical p22 explicitly constructs the cyclic-shift factor from an optimal matching and a one-color TSP order, Eq3.10. This is exactly the deterministic construction used below and is credited, not newly discovered. Their higher-dimensional theorem assumes d≥3 and p∈[1,d), so does not give this 1D supercritical limit; their new source cites Barthe–Bordenave for lower power related general theory. The source concave paper itself Lemma3.3 gives exactly κ=2 bounded-support error via same shift. Consequently the bounded-support result here is a prior-derived immediate corollary. Distinct contribution of this companion is the full sharp extension to **arbitrary probability laws**, with exact tail condition, divergence, and mean/L²-negligible factor overhead, using the separately proved unbounded assignment theorem and new elementary tail estimate. No first-priority claim. Live exact repo search connected bipartite factor Goldman Trevisan returned zero before proof; conventional current searches found the primary above, no matching exact all-law theorem, specialty archive coverage incomplete.

## Statements

Fix p∈(1/2,1) and integer κ≥2. Let (X_i),(Y_i) independent iid real samples with common probability law μ, treating coincident spatial points as distinct labels. For n≥κ, let M_p(n) denote minimal perfect assignment cost with edge weight |x−y|^p, and C_{p,κ}(n) the minimal total weight connected spanning simple κ-regular bipartite graph in K_{n,n}. The same conclusions hold for minimum κ-factor without connectivity. Define T_p(μ)=Σ_{j≥0}2^{pj}√μ{|x|≥2^j}.

If T_p<∞, then
C_{p,κ}(n)/√n ⇒ κ Z_p,
E C_{p,κ}(n)/√n → κ E Z_p,
and (C_{p,κ}(n)−κ M_p(n))/√n→0 in L².
Here Z_p=√2 sup_{f(0)=0,[f]_{C^p}≤1} G_μ(f) is the finite extended bridge/Young limit of the separately proved assignment theorem. If T_p=∞, C_{p,κ}(n)/√n→∞ in probability. Thus exactly the same sharp growth criterion governs connected and unconstrained factors. All statements allow atoms and no moment assumption in the divergence case. A fixed κ=1 connected spanning graph is not possible for n>1, and the unconstrained κ=1 problem is exactly the assignment dependency.

More generally the following deterministic bound applies for every n≥κ≥2 and 0<p≤1. Let b_1≤…≤b_n be one sample in increasing order, with b_{n+1}=b_1, and
D_p(b)=Σ_{i=1}^n |b_{i+1}−b_i|^p.
Then
κ M_p ≤ C_{p,κ} ≤ κ M_p + κ(κ−1)/2 · min(D_p(X),D_p(Y)).
For bounded support of diameter L, D_p≤L^p(1+(n−1)^{1−p}) for n≥2. This gives asymptotic transfer even for κ=κ_n≤n with κ_n=o(n^{p−1/2}) and p>1/2: C/(κ_n√n) has same distributional and expectation limits as assignment; for any κ_n≥2 divergence follows from lower when T_p=∞. No general growing-κ statement for unbounded law with no quantitative rate assumption. For critical p=1/2 and bounded support, the deterministic bound is O_κ(√n) overhead, negligible relative both to the source's literal old normalization √(n log n), Eq1.2/1.3, and to the corrected √n log n normalization (Bobkov–Ledoux JFAA 2024 correction DOI10.1007/s00041-024-10105-y, p6 Eq12, already credited in the underlying matching program). It transfers any independently established limit on the correct scale, not proving existence of a critical constant or endorsing the old source normalization.

## Proof

### 1. Deterministic inequality (prior cyclic construction, explicit constant)

Every simple κ-regular bipartite graph on equal labelled sides has a decomposition into κ perfect matchings: for every subset S of one side, count its κ|S| incident edges into a neighborhood whose vertices each have degree κ, obtaining |N(S)|≥|S|; Hall yields one matching, remove it and iterate regularity. Therefore total cost≥κ M_p, whether connected or not.

Take an optimal matching and order one side b_1≤…≤b_n, using deterministic labels for ties. Write a_i for its matched partner. Add edges (a_i,b_{i+s mod n}) for all i and s=0,…,κ−1. Since κ≤n no two shifts coincide at a fixed i; each shift is bijective and the graph is simple κ-regular. Shifts0 and1 form an alternating Hamiltonian cycle on all labelled vertices: a_i–b_{i+1}–a_{i+1}–…–a_i, including n=κ=2. Hence connected. This is exactly the authors' earlier shift construction with the sorted cyclic order (optimal one-color TSP unnecessary).

Because 0<p≤1 the snowflake is a metric, for each s
|a_i−b_{i+s}|^p ≤ |a_i−b_i|^p + Σ_{t=0}^{s−1}|b_{i+t+1}−b_{i+t}|^p
(indices cyclic). Summing over i, shift s adds at most sD_p, then sum s gives κ(κ−1)/2. Symmetry allows either side, proving stated min. Bounded support bound follows from Jensen on n−1 noncyclic gaps summing b_n−b_1≤L; wrap gap≤L^p. No prior novelty claimed for construction; exact constants make probabilistic transfer immediate.

### 2. Sharp-law sufficient gap estimate (unbounded case)

If p∈(1/2,1), T_p<∞, and b_i are n iid μ, prove
||D_p(b)/√n||_2 →0.

Partition R into the central interval [−1,1) (endpoint conventions irrelevant) and disjoint dyadic signed shells of length L_j=2^j, j≥0, positive [2^j,2^{j+1}), negative (−2^{j+1},−2^j] modified at −1 to ensure a disjoint partition. Choose central (−1,1) and include both ±1 in adjacent shells if desired. Within each occupied cell the sample points form a consecutive block in sorted order. Let N be its count (Bin(n,m), m=μ(cell)); sum of noncyclic gaps internal to that block is at most L, so internal snowflake sum≤L^p (N−1)_+^{1−p}≤L^p N^{1−p}, also ≤L^p N. Because 2(1−p)<1, Jensen gives
||N^{1−p}||_2²= E N^{2(1−p)} ≤ (nm)^{2(1−p)}.
For sparse cell nm≤1, N^{2(1−p)}≤N for integer N (incl zero), so stronger ||N^{1−p}||_2≤√(nm). For dense cell nm≥1, (nm)^{1−p}≤√(nm). Thus contribution divided √n has L² norm ≤L^p√m, and tends to zero on each fixed cell as n→∞ from (nm)^{1−p}/√n=n^{1/2−p}m^{1−p}. Central interval length2 likewise.

For each noncyclic gap joining two DIFFERENT occupied cells, assign it to one of its endpoint cells with the larger dyadic radius index, central regarded index −1. Break equal indices deterministically. Its absolute gap length is ≤4·2^j for assigned signed shell j≥0 (both endpoint magnitudes≤2^{j+1}); if central assigned only central endpoints possible, impossible for distinct cells. Each occupied cell is a single block in sorted sequence, thus at most two external adjacent gaps can be incident to it and therefore assigned to it. Include the wrap gap from b_n to b_1: if extremal points in different cells, assign to larger index endpoint similarly, yielding at most one additional charge to that cell; if all points in one cell the wrap gap≤L, charge once to this cell. If n=2 gaps counted twice consistently. Consequently sum of cross-cell and wrap costs≤C_pΣ_cells L_cell^p 1_{N_cell>0}, with central L=2. The L² norm of each indicator is ≤min(1,√(nm)). Dividing √n gives ≤√m, converges to zero for every fixed cell. This estimate charges occupied cells only; empty intervening shells of arbitrary width cause no problem.

Finally Σ signed cells L_j^p√μ(cell)≤√2 T_p plus finite central term. Minkowski and nonnegative domination for the finite-shell sums (only finitely many occupied in each sample) now show by dominated convergence that the total normalized gap cost tends to zero in L². In particular finite moments and no bounded-support assumption needed separately; T_p already implies the relevant moment.

### 3. Transfer of limits

Under T_p<∞, deterministic inequality and preceding L² result imply normalized difference tends zero L², hence distribution and expectation converge by the exact underlying assignment theorem of the dependency. When T_p=∞, deterministic lower κM_p transfers divergence in probability without requiring integrability of C_{p,κ}. The same sandwich bounds the disconnected variant (its minimum between matching decomposition lower and connected upper), so both have identical limit. For variable κ≤n, divide deterministic estimate by κ√n and use bounded support D bound, giving O(κ n^{1/2−p}); claimed small growth range follows. Nothing is asserted at κ comparable to n^{p−1/2}, subcritical p<1/2, or critical precise limit.

## Scope

This is the supercritical component of source §1.3(3), with bounded-law limit directly derivable from authors' earlier cyclic construction and bounded theorem, and arbitrary-law sharp tail/bridge extension derived as above from independently reviewed new assignment result. The subcritical connected factor constant for varying densities, critical exact limit, and other Euclidean dimensions are not settled here. No claims of external acceptance or first priority.
