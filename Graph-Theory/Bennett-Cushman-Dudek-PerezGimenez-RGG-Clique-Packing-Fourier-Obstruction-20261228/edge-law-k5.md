# Exact geometric edge-law criterion for almost-perfect local random geometric graph packing; one-dimensional clique threshold exactly five

## Source and precise result

Patrick Bennett, Ryan Cushman, Andrzej Dudek, Xavier Pérez-Giménez, Almost-perfect packings and Tuza's conjecture in the random geometric graph, arXiv:2606.09736v1 (8 June 2026), https://arxiv.org/html/2606.09736v1#S6 . Section 6, Question 2 asks for the minimum dimension d0(F) supporting almost-perfect F-packing in a reasonable radius regime. Their Theorem 4 and Corollary 5 yield d0(F)≤χ(F)−1, and Section 4 demonstrates d0(K3)=1. At the end of §6 the authors explicitly conjecture informally that d0(K4)=3 while noting it could be smaller. We prove **d0loc(K4)=d0loc(K5)=1** and, combining with our repository's earlier exact Fourier obstruction, a complete one-dimensional clique threshold. In fact an exact necessary-and-sufficient continuous geometric criterion holds for every fixed connected nonempty graph F; it generalizes source Random Experiments II/III. All graphs of chromatic number at most five admit almost-perfect local packing already in dimension one.

Definition here: for a fixed d≥1, local dense regime means iid uniform n points in unit Euclidean cube or flat unit torus, radii r_n→0 and n r_n^d→∞. Let P_F(G)=m_F ν_F(G)/m_G, the maximum covered proportion of host edges by edge-disjoint copies of F, with 0 if no edges. d0loc(F) is the least positive dimension such that P_F→1 in probability for every such radius sequence (equivalently at least one such sequence by theorem below). The torus conclusions additionally hold for fixed sufficiently small radii, or arbitrary sequences r≤r0 with r0<1/max(3,|V(F)|) and n r^d→∞. Cube shrinking-radius scope essential. The source's informal d0 is understood for their own local range; our result settles its K4 suspicion in that range, not a claim about geometrically different nonlocal cube radii. The original source provides error δ-fixed bounds with κ2(F,d,δ)n^-1/d≤r≤κ3(F,d,δ), so our local regime indeed includes those guarantees for every fixed δ. No assertion about intermediate sparse Tuza Question 1.

Our existing public repo main at docket d6497a038701067ac004cf15b1521bc471caf432 already contains independent Fourier, Gram-rank, and high-dimensional critical-rank lower-bound programs, folder Graph-Theory/Bennett-Cushman-Dudek-PerezGimenez-RGG-Clique-Packing-Fourier-Obstruction-20261228. Exact paper.md therein expressly leaves K4/K5 open, and proves d=1 excludes t≥6; no duplicate claim of that obstruction. We use it to complete the classification, recounting its elementary one-feature proof for self-containment. Current conventional exact source and K4/K5 one-dimensional geometric packing searches yielded no matching constructive result. Specialist registry direct coverage not independently verified; no first-priority certification. Source Kahn fractional matching theorem and prior fractional geometric transfer explicitly credited.

## 1. Geometric edge-law characterization for every fixed F

Fix finite simple connected graph F with v vertices and m≥1 edges. Pick a distinguished root vertex and set x_root=0. Define compact drawing space

D_{F,d}={ (x_i)_{i∈V(F)}: x_root=0, x_i∈R^d, |x_i−x_j|≤1 for each ij∈E(F) }.

Vertices may coincide; actual edge lengths must have no zero atom in any law meeting the criterion. Connectedness bounds |x_i|≤v−1 by a path from root, so D is compact. Define edge-length empirical probability measure of a drawing

L_x=(1/m)Σ_{ij∈E(F)} δ_{|x_i−x_j|}

on [0,1], and desired radial law U_d([0,t])=t^d, 0≤t≤1.

**Theorem A.** The following are equivalent:
 (a) d admits P_F→1 along at least one local dense cube or torus radius sequence.
 (b) d admits P_F→1 along every local dense radius sequence on both hosts.
 (c) There exists a probability law ξ on D_{F,d} such that ∫ L_x ξ(dx)=U_d.
 (d) For every continuous real f on [0,1], its uniform-ball radial average lies in the range of possible edge-average bounds:
 min_{x∈D} ∫ f dL_x ≤ ∫_0^1 f(t)d(t^d) ≤ max_{x∈D}∫ f dL_x.
 
Furthermore on the torus the implication (c)→P_F→1 holds whenever n r_n^d→∞ and 0<r_n≤r0<1/2, without needing r_n→0. Necessity for torus extends if r0<1/v (or min(1/v,1/2)). For disconnected F without isolated vertices the same proof works by translating each component's anchor to zero independently in the defining drawing space; no isolated vertex restriction is needed if n→∞ with F fixed since isolated roles can be filled from distinct host vertices. State main theorem connected to streamline exposition. Edges of F are actual edges used by copies, not induced requirement: source allows noninduced copies.

The criterion is an exact geometric convex feasibility condition, not an explicit finite formula for d0 all F. Condition (d) gives separating-feature obstruction criterion including our repository Fourier/Gram obstructions (Gram requires nonlinear Jensen but yields a separating linearized moment combination if infeasible).

### Necessity: empirical laws and compactness

Let r→0 with n r^d→∞, so n²r^d→∞. For every bounded continuous f, sum f(|X_i−X_j|/r) over unordered host edges, using toroidal distance when appropriate. Its normalized mean (dividing by host edge count) tends in probability to u_f=∫_0^1 f(t)d(t^d). For torus r<1/2, displacement uniform in radius r ball conditional adjacency, exactly. For cube, displacement density is ∏_{j=1}^d(1−|z_j|)_+ before restricting |z|≤r, and scaling z/r gives uniform unit ball asymptotically by dominated convergence. The edge count itself is asymptotic in probability to (θ_d/2)n²r^d. To verify variance for either bounded feature sum, disjoint vertex pairs are independent, overlapping pairs have product expectation O(r^{2d}) by conditioning on shared vertex (probabilities ≤θ_dr^d); diagonal terms O(r^d). Thus variance O(n²r^d+n³r^{2d}), and ratio variance goes to zero on n⁴r^{2d} scale. These same empirical concentration estimates were previously proved in our repository Fourier obstruction; no claim new. For any packed edge set covering fraction→1, its feature average differs from full graph average by at most 2||f||∞(1−coverage), deterministic.

Choose a maximum packing, and for each copy fix any labeling by V(F). On cube translate its root to zero and divide by r. On torus lift along a spanning tree of F rooted at the distinguished vertex: assign unique displacement representatives of each tree edge with norm≤r, which exist when r<1/2, and then sum along tree paths. For any remaining edge, the difference of lifted endpoints and its minimal displacement representative is an integer vector of norm at most v r<1 eventually, so equals zero. Normalized lift therefore belongs to D and all its true used edge lengths match. On torus fixed sufficiently small radii same argument valid under r0<1/v.

Form the probability distribution ξ_n uniform over the normalized drawings of copies in this packing, whenever nonempty. Its barycentric edge-length law equals the pooled normalized length distribution of covered host edges, since each copy uses exactly m distinct edges and edge-disjointness holds. If P_F→1 in probability on any sequence, a diagonal deterministic selection of graph outcomes ensures convergence of this edge-length law weakly to U_d: use countable dense continuous functions on compact [0,1], concentration for each finite initial set of tests and coverage probability; select increasing finite test sets with errors→0 on a subsequence. Compact probability measures on D give a subsequence ξ_n→ξ weakly. For every continuous f, x↦∫ f dL_x continuous, so limiting pooled law is ∫L_x ξ(dx)=U_d. This proves (a)→(c), and the fixed small torus necessity as stated.

### Sufficiency: exact pair marginals, occupancy balancing and fractional matching

Assume (c). Work first on flat torus, host radii 0<r≤r0<1/2 and n r^d→∞. Fix small η>0. Partition into cubic cells of side s=1/ceil(1/(ηr)), with s≤ηr and s≥ηr/(1+ηr). Let M=s^-d be the number of equal cells, N=ceil(n/M)=ceil(ns^d) the uniform target occupancy. Since n r^d→∞, λ=ns^d→∞ for every fixed η. Let N_C be actual occupancy. For each cell retain up to N original points, remove excess, add arbitrary distinct dummy points in deficient cells until exactly N. (Dummy points only used in this proof, not graph output.) Sum of altered counts satisfies
 
E Σ_C |N_C−N| ≤ M(sqrt(λ)+1) = o(n)
 
by binomial variance ≤λ. Markov gives both removed and added point counts o_P(n). In balanced graph G' retain only edges between distinct cells whose center toroidal distance is ≤r−√d s. Then every pair of contained points in adjacent cells lies within r (torus triangle inequality); no within-cell edges are used. Each cell center has O_d((r/s)^d) nearby centers; for fixed η constant, or directly bound by comparing union of their cells to radius r+√d s. Hence every point in G' has degree ≤C_d N(r/s)^d = O_d(n r^d). This is the source's regularized cell graph idea and occupancy correction (source Lemma 10); here simple expected L1 bound suffices for actual local dense sequence.

Choose a drawing x with law ξ, a random orthogonal map O with normalized Haar probability (in d=1 random ± sign), and an independent uniform torus translation W. Set Y_i=W+r O x_i mod 1. Independently select one uniformly random oriented edge (i,j) of F (there are 2m). By the assumed average radial law and rotation, Z= r O(x_j−x_i) has the uniform law on radius r Euclidean ball, and Y_i is uniform torus independent of Z because translation uniform independently of all other variables. Therefore (Y_i,Y_j) has density 1/(θ_d r^d) on ordered pairs of points at toroidal distance≤r, for r<1/2. Importantly only **averaged edge law** required, not individually uniform edges of F. Uniform oriented edge independent of drawing and all ensuing vertex selections is enough. This random experiment extends source Random Experiments II/III, which impose uniform edge marginal in the special constructions.

For each i let C_i be cell containing Y_i. In each used cell choose distinct actual balanced vertices for the roles mapped to that cell uniformly without replacement, independent between cells. This is possible for n large since N≥v. Selection is independent of oriented edge choice, and remains independent across different cells given the cell choices. Let Z_i be the resulting balanced vertices. Let E be the unordered pair {Z_i,Z_j} of the chosen oriented edge if it lies in G', and a failure symbol otherwise. Let T be the edge set of the full labeled F-copy on Z_i when every F edge is in G', and failure otherwise. Nonadjacent roles can lie in same cell, even originally coincide geometrically; without-replacement sampling preserves distinct actual vertices and doesn't require nonadjacent edges. On T valid, the m edges are distinct and E is uniform over them given T (edge choice independent, each edge has two orientations).

For a fixed edge e={u,w} in G', endpoint cells C,D distinct. Every pair of geometric points in these cells has toroidal distance≤r; the uniform ordered pair density above therefore gives
 P(E=e)=c := 2s^{2d}/(θ_d r^d N²).
The factor 2 counts the two ways the ordered edge endpoints land in C,D. Given these ordered endpoints' role cells and all other cells, independent vertex selections in C,D assign u,w to their respective roles with probability 1/N², unchanged even when other roles share their cells (uniform injections). Thus exact formula valid. On T=t (a valid edge-set copy, even if multiple embeddings yield same edge set), P(E=e|T=t)=1/m for each e∈t. Hence define fractional weight on all hyperedges t of hypergraph whose vertices are host edges of G' and whose hyperedges are edge sets of F-copies:
 f(t)=P(T=t)/(m c).
For each host edge e, sum_{t∋e} f(t)=P(T valid|E=e)≤1, so fractional matching; total f(H)=P(T valid)/(m c). For any different host edges e,e', there exists a vertex w in e' not in e. The fractional pair-codegree sum over t containing both is P(T valid, e'∈T| E=e)≤P(w in sampled role vertices|E=e). Given all cells, oriented role selection and exact two endpoint vertices, remaining uniformly injected roles have probability at most v/(N−2) of including w, by union bound; this holds even if w shares an endpoint cell. Conditioning E=e gives the same bound after integration (E=e only fixes the endpoint roles/vertices and their cell adjacency). Thus α(f)≤v/(N−2)→0 uniformly over all host edge pairs.

To see near-total mass of f, if every drawing edge has normalized length in [2√dη,1−2√dη], its transformed endpoints land in distinct adjacent cells. Indeed same cell would mean distance≤√d s≤√dηr; centers of distinct endpoints have torus distance at most original distance+√d s≤r−√d s. Because original transformed edge length≤r<1/2, minimal displacement agrees with the rotated Euclidean displacement. By union bound over edges and averaged radial law,
 P(T invalid) ≤ m[ (2√dη)^d+1−(1−2√dη)^d ] =: ε_F,d(η)→0.
 
Invoke exact prior J. Kahn, A linear programming perspective on the Frankl–Rödl–Pippenger theorem, Random Structures Algorithms 8 (1996), 149–157, Thm1.2; directly stated as source Lemma9. For fixed uniformity m and δ>0, there exists σ>0 such that α(f)<σ implies matching size ≥(1−δ)f(H). Our α→0, so for n large this yields an edge-disjoint F-packing in G' covering at least
 m(1−δ)f(H) = (1−δ) P(T valid) / c
 ≥ (1−δ)(1−ε_F,d(η)) (θ_d/2)r^d N²/s^{2d}
 = (1−δ)(1−ε_F,d(η))(1+o(1))(θ_d/2)n²r^d.
 
Discard all copies containing a dummy point. Each copy uses at least one edge incident to that point (connected graph F with m≥1), and edge-disjointness ensures number lost bounded by number of G' edges incident to dummy points, ≤O(nr^d) times o_P(n)=o_P(n²r^d). For isolated vertices in an extension, can relabel their unused positions freely from distinct original host vertices, so no issue. Restore removed original points and all their edges; remaining packing is in the original torus graph. Its total edge count m_G~(θ_d/2)n²r^d. Thus for fixed η,δ liminf covered proportion in probability ≥(1−δ)(1−ε_F,d(η)); since both arbitrarily small, convergence to one. This establishes sufficiency directly for every stated torus radius sequence. No claim of uniform rate over δ(n); the convergence argument is standard fixed δ.

For shrinking-radius cube, couple same iid sample to torus. Extra toroidal edges require an endpoint within distance r of a cube boundary. Their expected count ≤C_d n²r^{d+1} = o(n²r^d) since conditional adjacency probability ≤θ_dr^d. By Markov o_P(n²r^d). Drop any packed copy containing one extra edge, losing at most m times that number of covered edges by edge-disjointness. Cube and torus edge counts asymptotically equal, proving local cube sufficiency and (c)→(b).

### Convex dual

Probability laws on compact D form weakly compact convex set; ξ↦∫ L_x ξ(dx) is continuous affine into probability measures on compact [0,1] in weak topology. Thus its image K is compact convex. If U_d∉K, Hahn–Banach strict separation by a weakly continuous linear functional in the ambient signed-measure space gives continuous f with ∫f dU_d >sup_{L∈K}∫f dL, possibly replace sign. The latter supremum equals max_{x∈D}∫f dL_x because mixtures cannot exceed the maximum and one-point laws allowed. Conversely any violation of (d) prevents mixture representation. This proves (c) iff (d), finishing Theorem A. In particular when criterion fails, not merely lack of proof: there exists strictly separating feature; using empirical concentration and feature bound then forces a strictly positive uncovered fraction with high probability in stated sequence regime.

## 2. Exact K5 interval drawing and all graphs of chromatic number at most five

Let U be uniform on [0,1]. On line choose these five points

x_0=0,
x_1=3U/4,
x_2=3(1−U)/4,
x_3=(3+U)/4,
x_4=(4−U)/4.

They lie in [0,1], and all distinct except finitely many values of U. For transparent exact verification use grid units y_i=4x_i. The ten absolute pair distances have these distributions, each uniform on the indicated interval, with multiplicity:

* three U[0,3]: y1−y0=3U, y2−y0=3−3U, |y1−y2|=|6U−3|;
* two U[3,4]: y3−y0=3+U, y4−y0=4−U;
* two U[1,3]: y3−y1=3−2U, y4−y2=1+2U;
* two U[0,4]: y4−y1=4−4U, y3−y2=4U;
* one U[0,1]: |y3−y4|=|2U−1|.

Sum of all ten densities equals 5/2 on (0,1), (1,3) and (3,4): respectively 3/3+2/4+1=5/2; 3/3+2/2+2/4=5/2; 2/1+2/4=5/2. There are no atoms. Divide by 10 to get the density 1/4 on [0,4]; dividing distances by 4 gives exactly uniform [0,1]. This is an exact drawing law ξ for F=K5 and d=1. No numerical approximation. Discovery via finite grid search, proof entirely explicit. 

For any fixed t≤5, choosing a uniformly random t-subset of these five points makes its mean unordered pair distribution the same, so Theorem A proves d0loc(K_t)=1 for 2≤t≤5. In particular K4 source suspicion d0=3 is false in the local dense regime. Even more generally, for any fixed graph F with proper vertex coloring by at most five colors, choose a uniform random injection from used colors to the five locations (equivalent to random permutation). Assign each vertex to the location of its color, translate root to zero. Every F-edge joins distinct colors, and its pair of locations is uniformly random among all 10 unordered pairs, so its length law individually U[0,1]. Nonadjacent vertices of same color may coincide in drawing; distinct vertices in rounded host handled in §1. Thus χ(F)≤5 is sufficient for d0loc(F)=1 whenever F has edges. This strictly strengthens source's χ(F)−1 upper bound at low chromatic numbers. For arbitrary χ>5 this does not give a classification of all F.

## 3. Completeness for one-dimensional cliques: prior Fourier obstruction

Our public repo earlier proof already supplies exclusion t≥6, credit explicitly. For completeness suppose ξ exists on D_{K_t,1} and select averaged pair distance L uniform [0,1]. For every fixed real k, nonnegative squared complex sum
 0≤|Σ_{j=1}^t exp(ik x_j)|²=t+2Σ_{i<j} cos(k(x_i−x_j)).
Taking expectation yields 0≤t+t(t−1) sinc(k), since cos even and L uniform. Choose k=3π/2, sinc(k)=−2/(3π). For t≥6, 1−(t−1)2/(3π)≤1−10/(3π)<0 (π<10/3). Contradiction. Thus Theorem A and exact drawing law yield

 **d0loc(K_t)=1 iff 2≤t≤5 (among nonempty cliques).**

Moreover for t≥6, on every shrinking sequence with n²r→∞ the same bounded Fourier feature concentration (even if not dense) gives coverage bounded away from one, because unfilled edges' cosine values bounded below by −1; this direction is existing repo result. No claim exact d0loc(K_t) for t≥6 at dimension ≥2. The full original Question2 remains broader; the theorem resolves its specifically named K4 speculation, the complete one-dimensional clique classification, and gives exact general geometric characterization.
 
## 4. Verification and prior boundaries

Source direct §6 Q2, Thm4, Cor5, Section4 Random Experiment III and Lemmas9,17,18 all checked. Existing source triangle's length-mixture and all U(d) graphs are prior. Existing repo Fourier and Gram/leading dimension bounds credited and not duplicated. Classical Kahn matching theorem and compactness/separation standard. Distinct here elementary five-point configuration and general radial mixture iff (sufficiency abstracting exact source transfer, necessity compactness). Exact current live main d6497a03 paper.md explicitly says K4/K5 undecided, central d1 question not an internal duplicate at check. Conventional exact-source and K4/K5 queries returned original, unrelated packing papers, no exact competing construction. Direct specialist archives unavailable/not certified. No claim general Tuza solution, no claim induced packing, no first resolution attribution beyond provisional independent work. Three internal mathematical/source audits passed; priority provisional, no definitive first-priority claim.