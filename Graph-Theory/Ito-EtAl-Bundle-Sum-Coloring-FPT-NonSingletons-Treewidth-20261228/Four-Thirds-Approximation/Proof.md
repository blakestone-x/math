# Minimum sum coloring with bundles: 4/3 approximation for all bipartite graphs, exact LP gap and UGC-optimal even on paths

Independently internally audited by two separate mathematical reviewers. This answers the third explicit source question, alongside the companion results. External review and novelty priority remain provisional.

## 1. Primary scope and prior

Takehiro Ito, Naonori Kakimura, Naoyuki Kamiyama, Yusuke Kobayashi, Yoshio Okamoto, *Minimum Sum Coloring with Bundles in Trees and Bipartite Graphs*, ISAAC 2025 pp.40:1–40:14, DOI10.4230/LIPIcs.ISAAC.2025.40, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2025.40, full arXiv:2509.15080v1 https://arxiv.org/html/2509.15080v1 §5 last third open question explicitly asks for a better approximation ratio on trees and bipartite graphs than Darbouy–Friggstad. Latest arXiv https://arxiv.org/abs/2509.15080 still v1 Sep18 2025; both Takehiro Ito https://www.dais.is.tohoku.ac.jp/take/papers.html and Yusuke Kobayashi https://www.kurims.kyoto-u.ac.jp/~yusuke/research.html current publication lists retain original ISAAC contribution. Source §2 defines positive integer weights, nonempty bundles not necessarily disjoint, every vertex covered WLOG. We allow nonnegative rational weights too. Source Thm2 exact independent-set incidence matching reduction and Thm3 connector bundle path reduction are explicitly prior; §4.2 already uses ordinary bipartite coloring as cost upper 2Σw. Neither trivial 2-approx nor hardness mechanism claimed new.

Darbouy and Friggstad, *Approximating Minimum Sum Coloring with Bundles*, SWAT 2024 DOI10.4230/LIPIcs.SWAT.2024.21 https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SWAT.2024.21, Theorem2 gives 4e≈10.874 approximation on perfect graphs, but 2 is trivial on bipartite graphs. The newer Mishra–Pawar–Purohit–Roy–Saurabh, *Minimum Sum Coloring Revisited*, FSTTCS Dec7 2026 DOI10.4230/LIPIcs.FSTTCS.2026.42 https://drops.dagstuhl.de/storage/00lipics/lipics-vol400-fsttcs2026/LIPIcs.FSTTCS.2026.42/LIPIcs.FSTTCS.2026.42.pdf pp42:1–3 separately cites SWAT 10.874 and Ito, gives exact 2.443^n exponential algorithm for arbitrary weighted bundles (and FPT above-guarantee for ordinary singleton MSC), not this approximation or first-open-deficit FPT. Current live repo broad query 'bundle coloring approximation 4/3' no paths; exact name/source, half-integral conflict rounding, authors, and indexed WRS/Hexagon/LeftToSolve/AIProofWatch/Nistal searches gave no prior identical approximation. Priority provisional.

Classical weighted vertex-cover LP half-integrality (Nemhauser–Trotter) and polynomial rational LP optimization are standard; we also give elementary threshold proof if desired. Conditional hardness uses prior Bansal–Khot 2009 *Optimal Long Code Test with One Free Bit*, direct author institute record https://research.ibm.com/publications/optimal-long-code-test-with-one-free-bit and primary paper https://scispace.com/pdf/optimal-long-code-test-with-one-free-bit-2b11uk2237.pdf p1, strengthening Khot–Regev 2008. Their exact Unique Games-hard promise is distinguishing graphs having two disjoint independent sets of size at least (1/2−ε)n each from graphs with no independent set of size δn, for arbitrary small positive constants ε,δ. No UGC proof asserted.

## 2. Main theorem

For every finite bipartite simple graph G and explicitly listed family B_1,...,B_ℓ of nonempty vertex subsets with nonnegative rational weights w_i, there is deterministic polynomial-time algorithm returning a proper coloring with positive labels, of cost Σ_i w_i max_{v∈B_i}c(v) at most (4/3) times optimum. It uses at most three colors and applies even to overlapping bundles. Moreover a simple explicitly specified LP lower bound has worst-case integrality gap exactly 4/3 (supremum). Assuming UGC there is no polynomial-time (4/3−ε)-approximation for any fixed ε>0, even on connected paths when all weights equal one and bundles form an independent partition; thus the factor is conditionally optimal simultaneously for trees and bipartite graphs. The algorithm and integrality gap are unconditional.

### Step 1: conflict cover relaxation

Let H have one vertex i per bundle. For distinct i,j place conflict edge ij iff there is an edge of G with one endpoint in B_i and the other in B_j (either orientation). If G[B_i] is not independent call i forced. Put W=Σ_i w_i and solve the weighted vertex-cover LP
    τ* = min Σ_i w_i x_i
    0≤x_i≤1; x_i+x_j≥1 for every edge ij of H; x_i=1 for every forced i.
Set L=W+τ*. For any proper coloring c, the bundles of maximum color 1 have independent union. Thus every forced bundle and at least one endpoint of every H edge has maximum color≥2. Their characteristic vector is feasible LP cover. Therefore
    cost(c)≥W+Σ_{i:max c(B_i)≥2}w_i≥L.
This applies even if c uses many colors and even if bundles overlap. In particular L≤OPT.

We can choose an optimal LP solution x_i∈{0,1/2,1}. For completeness, from any rational optimal solution x draw a real threshold t uniform in (0,1/2). Replace x_i with 0 if x_i<t; with 1 if x_i>1−t; with 1/2 otherwise (ties irrelevant). If a rounded coordinate is zero, every conflict neighbor has x_j≥1−x_i>1−t, and so rounds to one. No edge with zero and non-one endpoint exists; all other pairs feasible. Forced ones stay one. For x_i≤1/2, E rounded x_i=(1/2)(2x_i)=x_i; for x_i≥1/2, E rounded x_i=1−(1/2)2(1−x_i)=x_i. Hence expected objective equals τ*, and every rounded objective≥τ*. Deterministically scan the finitely many open intervals between breakpoints x_i and 1−x_i in (0,1/2), testing rational midpoint, and take the minimum. This obtains exact half-integral optimum without invoking a specialized LP algorithm. Solve the rational LP by standard polynomial bit-complexity linear programming; the conflict graph is explicit polynomial size (enumerate bundle memberships at G edge endpoints). Weights all zero give trivial cost zero, so no division issues.

Let W_0,W_h,W_1 denote total weights of x=0, x=1/2, x=1 bundles. Then W=W_0+W_h+W_1 and L=W_0+(3/2)W_h+2W_1.

### Step 2: recolor the original bipartition, paying only at one-valued cover bundles

Take any bipartition A,C of G (independently orient each component arbitrarily); baseline color 1 on A and 2 on C. This is proper and every bundle has maximum≤2, hence cost≤2W.

Let Z be union of all zero-valued bundles. Z is independent: an edge within one such bundle would make it forced; an edge between two would violate their LP cover constraint. Write F=Z∩C (the zero-bundle vertices originally color2), and R=N_G(F)⊆A. Since Z independent, R∩Z=∅. Define the second coloring:
    color1 on (A\R)∪F;
    color2 on C\F;
    color3 on R.
All color classes independent: R⊆A, C\F⊆C; and F has no edge to A\R by definition of R. Thus proper. Every Z vertex has color1 (in particular Z∩A disjoint from R). A bundle containing any vertex v∈R must have cover value x=1: v has a neighbor in F which belongs to a zero bundle, and the bundle of v is either that same zero bundle (impossible by independence) or a conflict neighbor; LP forces x=1. Therefore half-valued bundles have no color3, maximum≤2, and one-valued bundles maximum≤3. The cost of this coloring is at most
    C'=W_0+2W_h+3W_1.

Output cheaper of the two explicit colorings. If W_1≤W_0,
    (4/3)L−C'=(W_0−W_1)/3≥0.
If W_1≥W_0,
    (4/3)L−2W=2(W_1−W_0)/3≥0.
(Equality W_1=W_0 allows either.) Thus cost≤(4/3)L≤(4/3)OPT. This proves theorem. No use of max independent set oracle, and no hidden restrictions on overlaps/connectivity. Uncovered vertices, if allowed, simply colored using the same scheme. Running time polynomial in graph edges/vertices, total membership list and weight-bit input.

### Step 3: exact LP gap via source matching mechanism (prior-derived lower)

For arbitrary graph F on n vertices, form a vertex-disjoint edge component p_(u,e)p_(v,e) in G for each edge e=uv of F. Each original vertex v has one bundle consisting of all its incidence vertices; if v is isolated, use one isolated physical vertex for that bundle rather than an empty bundle. All weights one. This is Ito Thm2 reduction with trivial isolated-vertex handling. The bundles form an independent partition, and their conflict graph exactly F, with no forced vertices. Write α(F) maximum independent size, τ(F)=n−α(F). Then
    OPT(G,B)=2n−α(F)=n+τ(F).
Indeed max-color-1 bundles form independent set S of F, so cost≥2n−|S|. Conversely take maximal-size independent S, color every matching edge one endpoint1 and other2, choosing endpoint of S to be1 when present; isolated vertices color1. All selected bundles max1 and others max≤2, giving equality. This exact objective relation is already implicit in source Thm2 and is not claimed new.

Choose F=K_n for n≥2. The cover LP value τ*=n/2 (all x=1/2 feasible; sum all pair inequalities gives (n−1)Σx≥n(n−1)/2), so L=3n/2 while OPT=2n−1. The ratio tends 4/3. Step2 proves upper, hence exact integrality gap supremum. This is not a claim that every finite instance attains equality. On paths one can obtain the same asymptotic gap using the connector construction next, although only bipartite full-class gap needed.

### Step 4: UGC-optimality on connected paths and independent partitions

To turn the above physical matching (plus isolated components) into a path, order its components arbitrarily, orient their physical endpoints arbitrarily, and between consecutive components insert precisely one new connector vertex adjacent to the end of preceding and start of next. Each component is itself P1 or P2; concatenation is one simple path. All connectors together form one additional independent bundle B_0 of weight1 (if only one component there is no connector and omit B_0). Old bundles remain independent since no old-old edges were added. This is the same classical connector idea as Ito Thm3, which uses four copies for exact integer decision threshold; for approximating multiplicative gaps one copy and O(1) objective overhead suffice.

In any proper coloring of the path, restriction to original physical vertices has cost≥2n−α(F); B_0 cost≥1 when nonempty. Conversely take source matching optimum using colors1,2, and color all connectors3. This is proper and additional cost≤3. Thus
    2n−α(F) ≤ OPT_path ≤ 2n−α(F)+3.
All weights exactly one, no zero-weight dummy vertices required. Isolated F vertices handled above; no topology promise issue. For LP upper in this path example take all old x_i=1/2 and new x_0=1/2, feasible (every conflict edge endpoints half, no forced bundle). Therefore path L≤(3/2)(n+1). Using F=K_n, ratio≥(2n−1)/(1.5(n+1))→4/3, so exact LP gap supremum even on paths.

By Bansal–Khot UGC hardness, for arbitrarily small constants ε,δ>0 it is NP-hard to distinguish F with α(F)≥(1/2−ε)n from F with α(F)<δn, assuming UGC. In yes case OPT_path≤(3/2+ε)n+3, no case OPT_path>(2−δ)n. If desired take disjoint union of q copies of F first, preserving α/n and choosing q constant depending on approximation gap (or q large but polynomial) to guarantee n sufficiently large so connector overhead negligible. Then for any fixed γ<4/3 choose ε,δ sufficiently small with γ(3/2+ε)<2−δ and amplify n so γ[(3/2+ε)n+3]<(2−δ)n. A polynomial γ-approximation would distinguish the UGC-hard cases by its returned feasible cost. Therefore no such algorithm unless UGC false (or P=NP). This uses exact prior hardness and Ito reduction; not a new proof of UGC or classical vertex-cover threshold.

## 3. Interpretation

Third explicit source open approximation question gets unconditional 4/3 algorithm, improving even the trivial bipartite factor2, not merely general perfect-graph factor4e. Integral gap is exact for this small cover relaxation, and UGC-optimality strengthens the answer on the very restricted unweighted paths with independent partitions. No claim that optimum equals LP in general or that unconditional P≠NP excludes all lower approximation ratios. Distinct prior-aware same-program theorem. Two cold audits are linked; no external peer review.