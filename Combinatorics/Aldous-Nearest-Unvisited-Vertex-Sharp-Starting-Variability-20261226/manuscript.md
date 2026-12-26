# Sharp starting-vertex variability of nearest-unvisited-vertex walks: negative answers to Aldous Open Problem 4 and Conjecture 5

Mathematical manuscript, 26 December 2026. Independent internal mathematical audit passed; publication priority and external review remain provisional. This is a deterministic finite weighted graph construction, not an answer to the random geometric or mean-field limit questions.

## 1. Exact source and results

David J. Aldous, The Nearest Unvisited Vertex Walk on Random Graphs, Probability in the Engineering and Informational Sciences 36 (2022), 851–866, DOI 10.1017/S0269964821000115, arXiv:1912.13175, §2.4 Open Problem 4 and §2.5 Conjecture 5, asks whether max_s L(G,s)/min_s L(G,s) is universally bounded, and conjectures that sd(L(G,S))/E L(G,S) is universally bounded when S is uniform among vertices. Here a nearest-unvisited-vertex (NUV) walk repeatedly moves, along a shortest path, to the nearest vertex not yet visited, stopping as soon as all vertices have been visited. Assume all distances between distinct unordered vertex pairs are distinct, as in source. No return leg is required.

Both answers are negative. More precisely, over connected positively weighted graphs on N vertices, the maximum possible start-length ratio is O(log N), and there is an infinite sequence of examples attaining Ω(log N). The coefficient of variation is O(sqrt(log N)), and another infinite sequence attains Ω(sqrt(log N)). Thus both orders are sharp. Our proof of the lower bounds uses one fixed tie-free metric exhibiting both a long and a short walk. The long route is the well-known construction of Stefan Hougardy and Mirko Wilde, On the Nearest Neighbor Rule for the Metric Traveling Salesman Problem, Discrete Applied Mathematics 195 (2015), 101–103, DOI 10.1016/j.dam.2014.03.012, arXiv:1401.2071, Lemma 1 and Figs. 1–2. Their bad-tour bound alone does not compare two starting vertices in the same tie-free metric. We explicitly choose a symmetric perturbation that enforces a particular long route and at the same time gives a linear short route from the other bottom corner. The concentration counterexample then uses pendant cloning to weight these two starts.

Direct internal GitHub default-branch searches on 26 December 2026 for 1912.13175 and "nearest unvisited vertex" found no relevant proof; one unrelated Si random cover-time audit was the only result for the phrase. Conventional current primary-source searches for Aldous NUV Open Problem 4/Conjecture 5, start variability and coefficient of variation, found the source and general NN tour lower/upper bounds, but no direct answer to these two same-instance questions. No exhaustive specialist priority search is asserted. The classical logarithmic approximation bound is explicitly prior; our packing argument makes its consequence for these exact questions transparent.

## 2. Universal upper bounds

Write L_s for the NUV length from s and m=min_s L_s>0 (N≥2). For a given route, let v_0,...,v_{N−1} be the order of first visits and ℓ_i=d(v_i,v_{i+1}); no new vertex is passed before arrival at v_{i+1}, since it would be strictly closer. The departure points with ℓ_i>r are pairwise r-separated: for i<j, v_j was unvisited at i, hence d(v_i,v_j)≥ℓ_i>r. Order these points by their first visits along a minimum-length NUV route; consecutive selected points cost at least r in that route. Therefore their number is at most 1+m/r and at most N−1. Also every intervertex distance is at most m, since the minimum route visits both. Integration of number of long legs (layer cake) gives

 L_s ≤ ∫_0^m min(N,1+m/r) dr ≤ m + m + m log N = (2+log N)m,

by splitting at m/N. This proves universal start-length ratio R≤2+log N. For uniform S and μ=E L_S, E L_S²≤(max L_s)μ. Hence Var(L_S)/μ²≤max L_s/μ−1≤1+log N. No outside assumption on the graph metric is needed. This upper-order fact is consistent with the older nearest-neighbor approximation estimates of Rosenkrantz–Stearns–Lewis (1977), and with Aldous's own metric-entropy estimate.

## 3. The credited long ladder order

For integer k≥0 put w=8·2^k−3, n=2w, and use the two-row rectangle P_k={0,...,w−1}×{0,1} with Manhattan distance d₀. Let B_k be the Hougardy–Wilde ordering, indexed from zero, starting at b=(0,0) and ending at the middle top vertex ((w−1)/2,1). To make the proof and perturbation fully reproducible, define B_0 on the five columns, in order:

 (0,0),(0,1),(1,1),(1,0),(2,0),(3,0),(4,0),(4,1),(3,1),(2,1).

For k>0 let v=8·2^(k−1)−3, so w=2v+3. In the following concatenate lists, shifting x-coordinates by the indicated offset:

 B_k = B_{k−1} at offset 0;
        (v,1),(v,0),(v+1,0),(v+2,0);
        B_{k−1} at offset v+3;
        (v+2,1),(v+1,1).

This is exactly their Figs.1–2 recursion. It visits every vertex exactly once. The Manhattan lengths of its two new long legs at each merge are both (v+1)/2 and there are five extra unit legs. All other lengths inherited. Induction shows the total is

 T_k=(12+4k)2^k−3.

The order is a legal nearest-unvisited sequence when ties are resolved in its favor. Every unit leg is a nearest possible distance. The longer jumps occur only on leaving a completely visited recursive block of odd width u from its top center: the chosen top vertex of the adjacent separator is at distance (u+1)/2, and every other still-unvisited vertex is outside that block and at horizontal distance at least (u+1)/2. This works for any contiguous embedding with previously visited portions elsewhere and gives the required nearest condition for every recursive long leg. The two unit legs inside the terminal separator are as in the displayed list. Thus the credited lower bound is explicitly realized, not just invoked from a worst-case approximation ratio.

## 4. A single strict metric preserving the long walk and allowing the short walk

Let i(p)∈{0,...,n−1} be the index of p in B_k. For unordered pair {p,q} let c(p,q)=0 if their B indices differ by 1, and 1 otherwise. Let I(p,q)=n·min(i(p),i(q))+max(i(p),i(q)), an injective integer code on pairs. Define d(p,p)=0 and for p≠q

 d(p,q)=d₀(p,q) + ε[1+c(p,q)/4 +(i(p)+i(q))/(32n) + I(p,q)/(128 n³)],    (1)

with ε=1/10 (or any sufficiently small positive rational).

This is a strict symmetric metric: each nonzero correction is between ε and 1.4ε, so for three distinct vertices d(p,q)≤d₀(p,r)+d₀(r,q)+1.4ε<d(p,r)+d(r,q). For ties on d₀, c prioritizes the consecutive B pair; next index sum prioritizes smaller destination B index for a fixed source; then the unique tiny code breaks remaining unordered-pair ties. These rankings are lexicographic because the full index-sum correction <1/16 compared to 1/4, and index-code range <1/(128n) compared to the gap 1/(32n); distinct integer d₀ values remain ordered. Thus all unordered-pair distances distinct (including the case of equal d₀, c and index sum, broken by I). The complete graph with lengths d realizes exactly this metric, not a changed distance closure. From b the NUV walk is precisely B_k: at each vertex its prescribed next is d₀-nearest, the other consecutive B neighbor already visited, and c makes the forward edge strictly preferred over every other tied candidate. Its length LB satisfies T_k≤LB≤T_k+0.14(n−1).

From g=(w−1,0), the *same metric* gives a short walk. We prove this explicitly, because allowing independent tie-breaking from the two starts would not answer the source. The B order has a repeating local pattern: base blocks start at columns 8j and occupy 5 columns, separators occupy the next 3, ending at the last base. This follows from recursion because v+3 is a multiple of 8. Each base B_0 order is as above; each separator has four consecutive local points top-left, bottom-left, bottom-center, bottom-right then the next block's bottom-left, and its last two top-right and top-center visited later. All unit-distance pairs with c=0 are therefore:
- vertical at x≡0,1,4,5 mod 8;
- bottom horizontals between residues 1–2, 2–3, 3–4, 5–6, 6–7, 7–0 (next block);
- top horizontals between residues 0–1, 2–3, 3–4, 6–7.
Only actual columns in the rectangle are included. Long consecutive B edges may also have c=0 but they can never beat a unit d₀ edge. In the following tie checks at unit edges, (1) gives priority first to c=0, then smaller destination B-index.

The short walk sweeps right-to-left along the bottom row, except at each column x≡1 or5 mod8 it replaces the direct left-bottom step by the detour

 (x,0)→(x,1)→(x−1,1)→(x−1,0).

Here are all comparisons, as an induction downwards on x. At the initial right corner x≡4, both top and left-bottom are consecutive in B and the left-bottom index is smaller, so it moves left. At a bottom vertex x≡2,3,6 or7, the left-bottom edge is consecutive and the vertical is not, whereas the right-bottom vertex has already been visited; hence it moves left. At x≡1 or5, the vertical edge is consecutive and the left-bottom edge is not, so it begins the detour. At top x≡1, the top-left edge is consecutive and the top-right edge is not; the bottom is visited. At top x≡5, both top-left and top-right are nonconsecutive unit candidates and the preceding base block's top-right (x−1,1) has smaller B index than the separator's top-middle (x+1,1), so top-left wins. Upon arriving at top x−1≡0, the bottom successor is consecutive and the top-left edge nonconsecutive (if present); top-right already visited. Upon arriving at top x−1≡4, the bottom and top-left candidates are both consecutive, but bottom4 occurs before top3 in the base B_0 order. So in both cases it descends. At bottom x−1≡0 or4, top already visited and right-bottom already visited; the remaining left-bottom vertex, if any, is distance one. No other point can be closer. This completes the induction including left boundary x=0.

On arriving at (0,0) the bottom row is fully visited. The still-unvisited top vertices are exactly those not touched by the detours: residues 2,3,6,7 and the extreme top-right x=w−1. The first unvisited top vertex is x=2, distance 3; then every remaining top point is visited in increasing x-coordinate order, since d₀ distance between top points is exactly horizontal distance and all unvisited points are to the right. There is no tie in this final passage.

There are d_count=(w−1)/4 detours: the x's are 1,5,...,w−4. The first sweep costs w−1+2d_count in d₀; the final jump and sweep cost 3+(w−1−2)=w. Total good length in d₀ is (5w−3)/2. Thus LG≤(5w−3)/2+0.14(n−1)<1.4n. The ratio LB/LG diverges linearly in k, i.e. Ω(log n), since w=8·2^k−3. This is already a tie-free counterexample to Open Problem 4. Independent pre-freeze numerical traversal using the same lexicographic priorities through k=8 gave good Manhattan lengths 11,31,71,151,311,631,1271,2551,5111, exactly formula, while the credited bad route has prescribed T_k. The proof above supplies all k, not extrapolation from those checks.

## 5. Pendant cloning: unbounded coefficient of variation

The starting distribution is uniform over vertices, not a freely chosen mixture. We realize the desired mixture without substantially altering metric NUV costs. Let k≥2 and set B=n³, G=(k−1)n³. Attach B new distinct pendant leaves to the original bad start b and G leaves to the good start g, keeping all original complete-graph edges. Each pendant edge has strictly positive tiny length e_j, with total over all new leaves E<δ<min(1/100, minimum nonzero difference between distinct original d distances, minimum original d distance)/4. Choose e_j=δ·2^(−j), j=1,...,B+G, with rational δ satisfying these conditions. Distances between two distinct vertices are the original distance between their base vertices (zero when same base) plus the sum of their own pendant lengths, with an original vertex's added length zero. They remain all distinct: different original base-pair distances, including zero, have gap>4δ; for equal base-pair distance, any two distinct endpoint pairs have different subsets of pendant edges, whose finite dyadic sums uniquely identify subsets. For zero base distance, different leaf pairs likewise have different subsets. The final graph is connected, positive weighted, and tie-free.

Any NUV walk inducing a given starting base follows exactly the original NUV order on base vertices. A pendant start first moves to its own base, since this is nearer than any other vertex. Upon first reaching either special base, all its attached leaves not yet visited are visited before leaving the base's cluster: from the base or one of its leaves, another local leaf is closer than every nonlocal vertex because total pendant lengths <δ and base separation >4δ. After these are visited, the next nearest unvisited base is selected by original distances; current leaf adds a constant to every such distance, and a leaf in any unvisited cluster is always further than its own unvisited base. Other base vertices remain unaltered. Induction proves preservation of original order, and no revisiting of a new leaf is needed (it is a dead end). Total extra length, beyond original walk, is between 0 and 2E, because each pendant edge is traversed at most twice, including initial and terminal cases.

The new vertex count is M=n+k n³. Let U be a uniform random starting vertex. A bad-type start (original b or its B leaves) has probability (1+B)/M between 1/(2k) and 2/k, and length in [LB,LB+2E]. A good-type start (g or its G leaves) has probability (1+G)/M≥1/3, and length in [LG,LG+2E]. The other original starts have probability (n−2)/M≤1/(kn²). Every original length is at most (n−1)diam≤n², so the other starts add at most 1/k+2E to the mean. Since LB=O(kn), LG=O(n) and the bad probability O(1/k), the mean E L(U)=O(n).

For two independent copies U,U', Var(L(U))=(1/2) E[(L(U)−L(U'))²]. Restrict to disjoint events where one start bad-type and the other good-type. For large k, LB−LG−2E≥c k n by the exact bounds above and w exponential in k. The variance is therefore at least p_bad p_good (LB−LG−2E)²=Ω(k n²). The coefficient of variation is consequently Ω(sqrt(k)). As log M=Θ(k) (n=16·2^k−6), this attains the order sqrt(log M) proven universally in §2. In particular Aldous Conjecture 5 is false even under its exact uniform-start and strict-distance assumptions. No claim is made for iid random edge perturbations or Euclidean random point models.

## 6. Scope

We use the old Hougardy–Wilde bad route, and do not claim discovery of a new logarithmic approximation lower bound relative to optimal TSP. The new same-metric construction is a compatible tie perturbation allowing the explicit short second-start route, and pendant weighting converts those two starts into a divergent coefficient of variation under source's uniform-start law. Both questions answered in full, at sharp asymptotic order. This should be treated as two closely related named problems in one paper. Direct primary and conventional prior gate cited above; specialist priority otherwise unresolved.
