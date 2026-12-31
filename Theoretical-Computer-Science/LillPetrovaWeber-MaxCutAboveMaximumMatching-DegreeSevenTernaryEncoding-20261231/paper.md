# Exact degree-seven encoding of signed ternary quadratic optimization by the MaxCut matching surplus

Blake Stone — 31 December 2026

## 1. Results and scope

This is a companion to the preceding paper *MaxCut above the maximum-matching lower bound is strongly NP-complete at excess one* [S]. That paper gives a connected simple weighted-graph reduction answering negatively the parameterization candidate in Lill–Petrova–Weber, Algorithmica 87 (2025), §5.1.3. Here we show that the same exact objective encoding works with maximum vertex degree at most seven, even for a general class of signed ternary quadratic functions. No unweighted-simple-graph hardness is claimed.

Let a signed ternary quadratic function be given explicitly by

    P(z)=−Σ_{i=1}^h d_i z_i² + Σ_{i<j} e_ij z_i z_j,    (1)

where all d_i are strictly positive integers, e_ij arbitrary integers, and z_i∈{-1,0,1}. Its interaction graph has vertex set {1,...,h} and an edge ij where e_ij≠0. Put p*=max_z P(z)≥0 (zero is feasible). All coefficients are encoded in binary and h≥1.

**Theorem 1.** There is a deterministic polynomial-time construction of a finite simple graph G with positive integer edge weights, maximum degree at most 7, and a unique maximum-weight perfect matching N, such that

    mc(G,w)−(w(E(G))+w(N))/2 = 2p*.                   (2)

The matching and all its weights are explicit. The lower bound (w(E(G))+w(N))/2 is an integer. The number of vertices is O(h+m), where m is the number of nonzero interactions; the weights are polynomially bounded whenever the original coefficients are polynomially bounded in h+m. If the interaction graph is connected, G is connected. From a maximizing cut one can recover a maximizing ternary vector directly.

**Corollary 2.** Deciding whether a cut beats the Gutin–Yeo matching guarantee by additive excess at least one is strongly NP-complete even on connected simple graphs of maximum degree at most seven with positive integer weights polynomial in the graph order and a supplied unique maximum-weight perfect matching. On this family the exact maximum surplus formula of [S],

    2 max(0,ω(H)−K+1),

continues to hold for the reduction from n-vertex CLIQUE instances (2≤K≤n). Equality to the matching guarantee is coNP-complete on the same family. Thus this parameterization is para-NP-hard even at bounded graph degree. All statements concern weighted positive-integer graphs, not simple unweighted graphs.

## 2. Reduce the interaction degree while preserving the exact maximum

Let U=Σ_{i<j}|e_ij| and L=U+1. For each i of interaction degree r_i>0 create r_i labeled copies (i,1),...,(i,r_i), one per incident nonzero edge, in any fixed order. For isolated i create just one copy. Denote the number of copies by s=Σ_i max(1,r_i)≤h+2m. For each original interaction e_ij between i and j, introduce that same coefficient between the corresponding unique copies, one for each endpoint. Let y_v∈{-1,0,1} be the new copy labels. Put the original unary term −d_i y_(i,1)² only on the first copy of each variable. Along the path joining successive copies of i add the penalty

    −L (y_(i,k)−y_(i,k+1))²,    k=1,...,r_i−1.        (3)

Empty paths yield no such penalties. Call the resulting quadratic function P′(y).

If some copy path is nonconstant, at least one path-edge squared difference is at least 1, so P′(y)≤U−L<0 because the original unary terms are nonpositive, all penalties nonpositive, and total positive contribution from all original interaction terms is at most U. The zero vector gives P′=0. Hence every maximizing y is constant along each copy path. On these consistent vectors all penalties vanish, and P′(y)=P(z) where z_i is the common copy value. Conversely every original ternary vector induces such a consistent y. Therefore max P′=p*, and all maximizing assignments directly recover maximizers of P.

Expanding (3) writes P′ in the form (1) on the copies:

    P′(y)=−Σ_v d′_v y_v² + Σ_{uv} e′_uv y_u y_v.

Here d′_v is L times the number of incident copy-path edges plus d_i if v=(i,1), else zero additional original unary term. Every d′_v>0: if v is first, d_i>0; if not, it has the preceding path edge. The nonzero interactions consist of original edges (one incident at most per copy), and path edges of coefficient +2L (at most two incident per copy). They are distinct: path edges join copies of the same i, whereas original edges join different i. Thus the new interaction graph is simple of maximum degree ≤3. It is connected whenever the original interaction graph is connected, by contracting each connected copy path. Zero interactions and isolated variables cause no problem.

The representation of each copy includes its path predecessor and successor, when present, and its unique original interaction, when present. This structure, not merely the degree bound three, will balance the physical graph degrees.

## 3. Exact graph encoding by matched twins and sign partners

For every copy v create two physical blocks A_v and B_v, each containing two new graph vertices, and join the two vertices within each block by an internal edge of weight M+d′_v. Put

    U′=Σ_{uv}|e′_uv|,    M=2U′+1.

For each v join A_v and B_v by all four edges of weight M. For each nonzero interaction e′_uv create a complete four-edge link between physical blocks as follows, with all four edge weights |e′_uv|:

- For a path interaction directed in its fixed copy order u→v, use A_u,B_v (since the coefficient +2L is positive).
- For an original interaction with positive coefficient, choose either ordering u,v of its endpoints and use A_u,B_v.
- For an original interaction with negative coefficient, use A_u,A_v.

The interaction graph is simple, so no two distinct interactions can produce the same block-pair link. The sign-partner links A_v,B_v join blocks of the same copy, hence are distinct from all interaction links. No loops or parallel edges are created. All weights of introduced edges are positive integers; M+d′_v>M≥|e′_uv| because d′_v>0 and M=2U′+1.

We verify maximum degree carefully. Each physical block has one sign-partner link. Among path interactions a copy has at most one outgoing path edge (touching A_v) and one incoming path edge (touching B_v), so each of its A_v and B_v receives at most one path link. Each copy also participates in at most one original interaction; it touches exactly one of A_v,B_v in the chosen encoding. Thus each physical block is linked to at most three other physical blocks in total. Every graph vertex has its one internal edge plus two external edges per linked block, giving degree ≤1+2·3=7. This bound holds for both A and B vertices, including first/last and isolated copies.

The graph is connected when the copy interaction graph is connected: inside a copy the two physical blocks are internally connected and joined to one another, and each copy interaction gives at least one link between the corresponding connected groups. There are four graph vertices per copy and O(s) edges by the degree bound.

The internal edges constitute a perfect matching N. Assign to each graph vertex half the weight of its internal edge. Every internal edge has exactly its endpoints' total charge; every cross edge has strictly smaller weight than its endpoints' total charge, by the strict weight comparisons above. A matching uses each vertex at most once, so no matching exceeds total charge w(N). Any matching containing a cross edge or failing to cover a vertex has strictly smaller weight, since all charges positive. Thus N is the unique maximum-weight matching.

The elementary cut identity underlying [S] is included for completeness. In a two-vertex physical block with cut spins x₁,x₂∈{-1,1}, its ternary label q=(x₁+x₂)/2 is 0 for opposite spins and ±1 for equal spins; any ternary vector across separate blocks is realized by some cut. For internal weight W, the matching lower bound B=(w(E)+w(N))/2 assigns contribution W and its cut value is W(1−q²). For any four-edge link of per-edge weight c between two physical blocks with ternary labels q,r, the bound assigns contribution 2c and its cut value is 2c−2cqr, by summing the four terms c(1−x_a x_b)/2. In particular B is an integer, and the exact surplus from all edges is the sum of the diagonal penalties −W q² and cross interactions −2cqr.

Write a_v,b_v for the labels in A_v,B_v. The internal weights plus sign-partner links contribute

    −M Σ_v(a_v+b_v)² − Σ_v d′_v(a_v²+b_v²).          (4)

Every other link contributes −2|e′_uv| times the appropriate signed product of one of a_u,b_u and one of a_v,b_v. The total absolute value of these terms is at most 2U′. If any a_v+b_v≠0, (4) gives total surplus ≤−M+2U′=−1. The zero-label cut has surplus 0, so every maximizing cut has b_v=−a_v for all v. Conversely every consistent vector is realized independently across physical blocks.

For these consistent labels set y_v=a_v. A positive interaction e′_uv>0 is realized by A_u,B_v and gives −2e′_uv a_u b_v=2e′_uv y_u y_v. A negative interaction is realized by A_u,A_v and gives −2|e′_uv|a_u a_v=2e′_uv y_u y_v. The penalty −M Σ(a+b)² vanishes, and the remaining diagonal is −2 Σ d′_v y_v². Hence the total surplus is exactly 2P′(y). Taking maxima and applying §2 proves (2) and the reconstruction of maximizing assignments.

Complexity: s≤h+2m, and the number of path links is ≤s. Therefore U′≤U+2Ls=O((U+1)(h+m)), and M and all internal weights are bounded by polynomials in h+m and the magnitudes of the original coefficients. In particular the construction is polynomial-time also in bit complexity even when original coefficients are binary and large; the output weights use a number of bits polynomial in input bits. If original coefficients have polynomial magnitude, so do the output weights. The lower bound is the actual efficiently computed maximum-matching guarantee, not a surrogate.

## 4. Clique specialization and degree-seven hardness

Given H on n vertices and 2≤K≤n, use the explicit anchored ternary quadratic from [S]:

    P(t,z)=−(K−1)t²−CΣ_i z_i²+(C+1)tΣ_i z_i
           −D Σ_{{i,j}∉E(H), i<j} z_i z_j,

with D=n+1, C=Dn+1. All diagonals strictly positive and all coefficients polynomial magnitude; the interaction graph is connected because anchor t is joined to each other variable. Its maximum is max(0,ω(H)−K+1): if t=0, all nonzero z have value ≤−C s+D binom(s,2)<0. If t≠0 take t=1 by global sign symmetry; deleting any z_i=−1 raises value by at least 2C+1−D(n−1)>0. For z∈{0,1}^n the value becomes |S|−(K−1)−D q, q the number of nonedges in the selected set S. If q>0 deleting an endpoint of a nonedge increases value by at least D−1>0. Therefore the optimum at t=1 is attained by a maximum clique and equals ω(H)−K+1. This also proves the companion's needed input optimality independently.

Here m=O(n²), all coefficients O(n²), and U=O(n³) because the anchor contributes n(C+1)=O(n³) and nonedges contribute at most D binom(n,2)=O(n³). Consequently s=O(n²), U′=O(n⁵), and M and all graph weights O(n⁵). The graph construction of §3 has O(n²) vertices and edges, and its weights are polynomial even under unary encoding. In fact s≥n+1, so O(n⁵) is also a polynomial in the graph order. This proves the claimed connected degree-seven strong NP-hardness at fixed threshold B+1 exactly as in [S]. Membership in NP follows from cut verification and polynomial-time maximum-weight matching (the matching is also supplied explicitly in the reductions). Complementing the strict-improvement reduction establishes coNP-completeness of equality. Formula (2) preserves the exact surplus, not only its positivity. The construction does not imply simple unweighted hardness or an exact optimal degree threshold.

## 5. Provenance and priority

[S] Blake Stone, *MaxCut above the maximum-matching lower bound is strongly NP-complete at excess one*, 31 December 2026. This companion uses the matched-twin sign-partner mechanism from [S] and adds a path copy synchronization construction with balanced use of physical blocks; the complete proof is above. The parent reduction's broad complexity claim is credited explicitly. Standard quadratic penalty enforcement and vertex copy paths are not claimed as new in general. The new scope is the degree-seven exact matching-surplus embedding for arbitrary signed ternary quadratics with strictly negative diagonal, and the consequent strengthened graph-class hardness.

J. Lill, K. Petrova, S. Weber, *Linear-Time MaxCut in Multigraphs Parameterized Above the Poljak–Turzík Bound*, Algorithmica 87 (2025), 983–1007, DOI [10.1007/s00453-025-01306-y](https://doi.org/10.1007/s00453-025-01306-y), §5.1.3 (maximum-matching-bound candidate parameterization). Gregory Gutin and Anders Yeo, *Lower Bounds for Maximum Weighted Cut*, SIAM J. Discrete Math. (2023), DOI [10.1137/21M1411913](https://doi.org/10.1137/21M1411913). The cited source's positive Poljak–Turzík and older Edwards–Erdős results are distinct and not contradicted by either [S] or this companion. The main paper's primary and current/historical searches cover the original candidate; a separate independent bounded-degree prior and cold check is requested. The proof is stated as a strengthening of [S], not a second independent answer to the same source question.
