# Full fractional and Hall-ratio strengthening of the same-dimensional high-girth unit-distance theorem

Independently internally audited theorem, no external priority assertion. This extends a 2026 ordinary chromatic result; it does not evaluate the unknown optimum fractional chromatic number of Euclidean space.

## Source and prior

István Tomon, *Geometric triangle-free graphs of large chromatic number*, arXiv:2610.03517v2 (October 2026), https://arxiv.org/html/2610.03517v2, Theorems 1.3, 1.5 and 5.2 assert that every ordinary chromatic number achieved by a finite unit-distance graph in R^d, d≥2, is attained by induced unit-distance graphs of arbitrarily large girth in the same dimension. §5 uses the Cartesian-power realization (Lemma 5.1, itself credited to reference [44], Theorem 3.4), standard container procedure, and short-cycle count (Claim 5.5). These are direct PRIOR, not new mechanisms claimed here. Our change is quantitative slice supersaturation for an independence-ratio rather than ordinary-coloring objective, followed by fractional-to-uniform transfer.

M. Matolcsi, I. Z. Ruzsa, M. Varga, P. Zsámboki, *The fractional chromatic number of the plane is at least 4*, arXiv:2311.10069v4, https://arxiv.org/html/2311.10069v4, Theorem 2 already proves the unrestricted equality of finite fractional chromatic supremum with finite Hall ratio in the plane. Their argument constructs discrete cubes from rational-coordinate generators and averages translates. The proof in §2 below is the LP-dual form of this same prior argument, which works verbatim in every Euclidean dimension. No new claim for unrestricted equality. Dúcz–Varga, arXiv:2606.28157, https://arxiv.org/abs/2606.28157, already resolve Erdős's planar independence-ratio question by finding a finite witness with ratio below 1/4. Our consequence retains that strict inequality at any prescribed girth, not the first unrestricted witness. Existing high-girth fractional-chromatic results for arbitrary graph classes, including growing fractional chromatic thresholds and counterexamples to Hall ratio control, do not supply same-dimensional induced unit-distance geometry; this theorem makes no host-subgraph claim for arbitrary graphs.

Direct searches of exact title/source IDs and terms "Tomon fractional unit distance girth", "high-girth fractional unit-distance", and registry/site-index searches (AIProofWatch, lefttosolve, Diderot) returned no same fractional high-girth geometric theorem; AIProofWatch returned unrelated small planar fractional witnesses. Current repository search 2610.03517 and 2606.28157 zero results; high-girth unit-distance returned two unrelated files at main commit 4315659f19fdd4cdfbbac65f3816383ac1c5f1df. Search incompleteness acknowledged, priority provisional.

## 1. Theorems

For every finite nonempty simple graph H and positive integer g, there exist induced subgraphs J_k of Cartesian powers H^{□k}, with girth at least g, such that

  |V(J_k)| = (1+o(1)) k^(-7/10) |V(H)|^k,
  α(J_k)/|V(J_k)| ≤ α(H)/|V(H)| + O((log |V(J_k)|)^(-β))

for every fixed β<1/10, β>0, when |V(H)|≥2 and k→∞. Constants can depend on H,g,β. In particular the independence ratio is asymptotically no larger than the base independence ratio. We do not assert equality for this sequence.

For d≥2 define X_d as the supremum of χ_f over all finite unit-distance graphs in R^d, not necessarily induced. Then for every integer g,

  X_d = sup { |V(J)|/α(J) : J finite nonempty induced unit-distance in R^d, girth≥g }
      = sup { χ_f(J) : same class }.

Thus every fractional lower bound strictly beneath X_d is achieved already by the uniform ratio of a finite induced unit-distance graph having arbitrary prescribed girth. In particular for every g planar induced unit-distance graphs of girth≥g and α/|V|<1/4 exist, using Dúcz–Varga's prior finite witness. No claim that the exact supremum is attained by a finite graph. Girth of an acyclic graph is infinity. In d=1 every unit-distance graph has bipartite components and no cycle, so the analogous equality is exactly 2, realized by one edge.

## 2. Prior-derived fractional-to-uniform transfer in any Euclidean dimension

Let H be finite, with distinct embedded vertices x in R^d. Add all omitted unit edges, if any; this only increases χ_f. Translate one vertex to zero. Let Γ be the additive subgroup spanned over the integers by its vertex coordinates. It is a finitely generated torsion-free abelian group, hence isomorphic to Z^r. If H has one vertex there is nothing to prove. For larger H, r≥1 and take F_N corresponding to the integer coordinate cube [-N,N]^r. Its embedding in R^d is injective because Γ is a group of actual vectors, irrespective of whether it is topologically discrete. Since the finite vertex set is contained in a fixed cube [-M,M]^r, F_N−V(H) is contained in [-N−M,N+M]^r, so |F_N−V(H)|/|F_N|→1.

The finite fractional coloring LP has dual nonnegative vertex weights w(x) with weighted sum on every independent set at most 1, maximizing Σ_x w(x)=χ_f(H). Let I be any independent set in the induced unit-distance graph on F_N. For each translation t∈F_N−V(H), the set {x∈V(H):t+x∈I} is independent in H and its weighted sum is ≤1. Sum these inequalities: for every i∈I and x∈V(H), the unique translation t=i−x is in the index domain. Therefore

  |I| χ_f(H)≤|F_N−V(H)|.

Consequently the uniform ratio |F_N|/α(F_N)≥χ_f(H)|F_N|/|F_N−V(H)|→χ_f(H) from below, in the sense of a lower bound. This is the dual formulation of Matolcsi et al. Theorem 2's translated-cube approach; the all-dimension extension needs only the additive group.

## 3. The new Cartesian independence-density retention lemma

Write m=|V(H)|≥2, a=α(H), G=H^{□k}, N=m^k. The case a=m is edgeless and theorem immediate by arbitrary subset cardinality. Suppose a<m. Each of the k coordinate directions partitions the N vertices into N/m slices, each inducing H. Every edge of G belongs to exactly one of the km^{k−1} slices: its unique changed coordinate determines that slice.

For W⊂V(G) with |W|≥(a/m+ε)N, call a slice bad if it contains more than a vertices of W. In each direction, total excess over a is |W|−aN/m, bounded above by m times the number of bad slices in that direction (negative deficits only reduce the total). Each bad slice contains an edge of G[W]. Sum over directions, use distinctness of their edges:

  e(G[W]) ≥ k(|W|−aN/m)/m ≥ εkN/m.

This is true for every real ε>0, including when its premise is vacuous. The average degree is at least 2εk/m.

Fix β∈(0,1/10), ε=k^(−β), threshold D=εk/m and a deterministic tie ordering of vertices. For each independent set I of G, run the following greedy procedure on a live set W initially V(G). While its maximum induced degree is at least D, choose a maximum-degree vertex v with the fixed tie order. If v∉I delete v; if v∈I record v in S and delete v and all its live neighbors. Upon termination let T be the live set. All elements of I are in S∪T since I is independent. Each record deletes at least D+1 vertices, whence |S|≤N/D. The fingerprint S determines T: replay the same algorithm, treating v∈S as the affirmative choice. Induction proves replay matches all steps, since any selected affirmative vertex during original execution was recorded, and selected vertices cannot recur. The final remainder has maximum degree below D, hence by the preceding supersaturation cannot have size ≥(a/m+ε)N. For all sufficiently large k, 1/D≤ε (because β<1/2). Containers S∪T therefore have size ≤(a/m+2ε)N, and their number is at most

  Σ_{j≤N/D} binom(N,j) ≤ exp[O_m(N log k/(εk))].

The entropy bound follows from the usual binomial estimate since N/D=o(N). No independence of containers is required.

Take each vertex independently with probability p=k^(−7/10) to form U. For each fixed container C, the binomial count |U∩C| has mean ≤(a/m+2ε)pN. The additive Chernoff bound gives probability ≤exp(−cε² pN) of exceeding (a/m+3ε)pN, for an absolute c>0 and large k; e.g. since mean≤pN, Bernstein's binomial inequality gives this exponent. Union bound over all containers tends to zero: ratio of log-container count to ε²pN is O(log k/(ε³k^(3/10)))→0 since β<1/10. Consequently α(G[U])≤(a/m+3ε)pN with high probability. Independently, |U|=(1+O(ε))pN with high probability by the same binomial concentration.

To delete short cycles, use Tomon Claim 5.5. A length-ℓ simple cycle changes each used coordinate at least twice, hence uses at most floor(ℓ/2) coordinates. Fixing initial vertex, choices and ordering of these coordinates and oriented base edges determine the cycle; number ≤C_(m,ℓ) N k^floor(ℓ/2). Every simple cycle survives with probability p^ℓ. Relative to pN, expected surviving ℓ-cycles bounded by

  C_(m,ℓ) k^[floor(ℓ/2)−(7/10)(ℓ−1)].

For even ℓ≥4 exponent 0.7−0.2ℓ≤−0.1; for odd ℓ≥3 exponent 0.2−0.2ℓ≤−0.4. Summation over fixed 3≤ℓ<g yields O(k^−1/10)=o(ε). Markov then ensures number of short cycles is o(ε pN) with high probability. Select one surviving vertex from each short cycle and delete the union of selected vertices; no new cycles created. Result J_k induced in G, girth≥g, size (1+O(ε))pN, α(J_k)≤α(G[U]). Hence α(J_k)/|V(J_k)|≤a/m+O(ε). As log |V(J_k)|∼k log m, stated rate follows. All events hold simultaneously with probability tending to one. The existence statements choose one realization per large k.

## 4. Same-dimensional geometry and exact supremum

Tomon Lemma 5.1 directly supplies induced unit-distance realization of every Cartesian power for d≥2. For completeness let X⊂R^d realize H faithfully, and choose independent Haar SO(d) rotations R_i. Set Φ(x)=Σ_i R_i x_i for x∈X^k. One-coordinate differences have exactly the base distance. For any pair differing in ≥2 coordinates, choose one nonzero difference vector and condition on all other rotations. The sum of the remaining difference vectors is nonzero almost surely: condition in turn on one other nonzero vector, whose rotated distribution is atomless on a sphere, so exact cancellation with any fixed others has probability zero. Given this nonzero sum, rotating the singled-out vector gives atomless uniform sphere measure; the event that its sum with the fixed vector has norm 1 is intersection with a hyperplane of sphere measure zero, as is exact cancellation. This works for d=2 (circle intersections finite) and higher dimensions. Finite union over vertex pairs proves injectivity and faithful adjacency simultaneously almost surely. Vertex deletion preserves faithful realization.

Now take any finite unit-distance H and any δ>0. Fractional-to-uniform transfer gives a finite induced base H' with |V(H')|/α(H')≥χ_f(H)−δ. Cartesian retention gives same-dimensional induced J of any fixed girth g with uniform ratio arbitrarily close from below to |V(H')|/α(H'). Thus the supremum of high-girth uniform ratios is at least χ_f(H)−δ. Sup over H and δ↓0 yields ≥X_d. Reverse and intermediate inequalities follow from |V(J)|/α(J)≤χ_f(J)≤X_d, by the uniform LP dual lower bound. This finishes the exact equality, including all finite lower bounds without evaluating the unrestricted optimum.

The planar >4 consequence uses the direct prior Dúcz–Varga finite H with strict uniform witness, and then the retention lemma alone, so does not even need the fractional-to-uniform transfer. All constructions are finite; no assumption on measurable colorings, no arbitrary triangle-free subgraph guarantee, and no change in Euclidean ambient dimension. No independent external priority conclusion.
