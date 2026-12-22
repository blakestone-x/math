# Every Boyer coefficient for minimum-degree-three line graphs

**Theorem.** Let H be any finite simple graph such that its line graph G=L(H) has minimum degree at least three. Then at every integer rank k the number of ordinary zero-forcing k-sets of G is at most that of P_n, where n=|E(H)|. The same inequality holds with any one actor in G suppressed, against P_n with one endpoint suppressed. No connectivity, matching, cycle-factor, maximum-degree or source-leaf restriction is imposed. (An empty line graph is trivial.) The proof also covers all minimum-degree-four line graphs and does not require any previous coefficient-range theorem.

## 1. Source forts and a finite rank reduction

Discard isolated vertices of H. Write n=|E(H)|, v=|V(H)|, a=the number of degree-two vertices, l=the number of leaves, and h=v−a−l=the number of vertices of degree at least three, called high vertices. Every source edge xy has d(x)+d(y)≥5 because its line-vertex degree is d(x)+d(y)−2. Thus each source vertex of degree one or two is adjacent only to high vertices; in particular 2a+l≤sum_{high x}d(x), and a≤n/2.

The edge set of any simple cycle, or any simple path between distinct source leaves, is a nonempty fort in G: every outside source edge meeting one of these sets shares an internal or cyclic vertex with two of its edges. Leaf endpoints have no outside incident edge. A seed avoiding such a set cannot force all vertices, even with one actor suppressed. Let f be the minimum edge length among all such cycles and leaf-to-leaf paths in H. There is such a set whenever n>0: every nontrivial connected acyclic source component is a tree with two leaves, and a cyclic component has a cycle.

The endpoint-suppressed path has exactly binom(n−k,k) failed seeds at 0≤k≤floor(n/2) (an adjacent blue pair or a blue unsuppressed endpoint forces; all other seeds stall), and no failure target above floor(n/2). Its ordinary comparator has a no larger target. For k≥f, count the binom(n−f,k) seeds avoiding the fixed fort, which is at least binom(n−k,k). For k≤2, no first force is possible in any graph of minimum degree at least three. Rank zero and n=0 are trivial. Thus assume 3≤k<f and 2k≤n.

A second necessary condition for a forcing seed S of source edges is that the white graph on E(H)\S is a forest, and each of its connected components (including isolated vertices on the fixed v-vertex set) contains at most one original H-leaf. Otherwise a cycle or a leaf-to-leaf path is a disjoint fort. With n−k white edges, a forest has v−n+k connected components. Thus v−n+k≥l and
k≥n−v+l=n−a−h≥(n−a+l)/3≥n/6.
Here 3h≤2n−2a−l by the degree sum. We may suppose n≤6k and l≤3k−n+a; if either fails, every rank-k seed fails. This is valid for disconnected graphs and remains a necessary condition under actor suppression.

We need an elementary lower bound on n when f is large. Let r=floor((f−1)/2)≥1 and b_i=3·2^floor((i−1)/2). If H has leaves, choose a component with a leaf w and root at its neighbor v0 of degree at least four, excluding the branch to w. If H has no leaves, root at a vertex of maximum degree in any nontrivial component; this degree is at least three, because every edge has degree sum at least five. In both cases there are at least three retained first-level vertices. All retained vertices through depth r are nonleaves: in the leaf-root case a second leaf there would be within distance r+1<f of w. The shortest-path tree through depth r is unique (two shortest paths of length at most r would give a cycle of length at most 2r<f). Any non-parent edge within the ball must join two depth-r vertices, and this is possible only if f=2r+1. For each nonroot vertex x considered together with its children at depth at most r, its two-step forward incidence count is at least two: if d(x)=2, its child has degree at least three; if d(x)≥3, it has at least two children, each of degree at least two. All vertices used have at least one child or forward incidence. Thus the retained layer counts through r are at least b_i; at r+1 instead count forward incidences from depth r (degree minus one), so they are at least b_(r+1) as well. In counting edges, these external incidences are distinct except possibly edges joining depth-r vertices in the odd case, which are counted twice.

Set
B(f)=sum_(i=1)^r b_i + c_f b_(r+1),   c_f=1/2 if f is odd and 1 if even.
We have n≥B(f), and if l>0 we improve by one, for the excluded leaf edge. For f≥4 this is an integer. The bound is increasing in f, since moving from odd to even increases c_f, and moving from even f to the next odd f adds a positive boundary term. At f=17,18 the bounds are 114 and 138, respectively, both strictly greater than 6(f−1). On increasing f by two the lower bound increases by b_(r+1)+c_f(b_(r+2)−b_(r+1))≥48 for r≥8, while 6(f−1) only increases by 12. Consequently k≥16 and f≥k+1 imply n≥B(f)>6(f−1)≥6k, contradicting the necessary seed-size condition above. We have reduced to the finite parameter range
3≤k≤15,   max(2k,B(k+1)+1_{l>0})≤n≤6k,
0≤a≤floor(n/2),   0≤l≤min(n−2a,3k−n+a).
Here l≤n−2a since leaf edges are not incident to degree-two vertices and are all distinct. No graph enumeration is needed.

## 2. A sufficient family of stalled seeds, counted by independent blocks

Put u=n−2a. The a disjoint two-edge groups incident to degree-two source vertices are the pair blocks, and the u remaining individual source edges are singleton blocks. Take at most one blue edge from each pair block. The polynomial counting these seeds is (1+2z)^a(1+z)^u; at rank k its coefficient is T.

Impose these further exclusions:
* At every high source vertex, do not allow all its incident edges to be blue.
* If a high vertex has a blue incident source-leaf edge, do not allow all but one of its incident edges to be blue.

The remaining seeds are robust stalled sets of G. Indeed a blue source edge with both endpoints nonleaves sees at least one white edge at each endpoint, by the pair condition for degree-two vertices and nonsaturation at high vertices. These are two distinct neighboring line vertices because H is simple. If the blue edge has a leaf endpoint, its high endpoint has at least two incident white edges by the second exclusion. There is no edge between leaves, or a leaf and degree-two vertex. These robust seeds are proper (k≤n/2, n>0); thus their number suffices for both comparators.

For d distinct prescribed blue edges in distinct blocks, with q from pair blocks and d−q from singleton blocks, put
C(d,q)=[z^(k−d)](1+2z)^(a−q)(1+z)^(u−d+q).
This is exactly the number of domain seeds containing them: the orientations in their pair blocks are fixed. Use zero when k<d. At any high source vertex the incident edges all belong to distinct blocks, since two such edges at the same high vertex cannot also share a degree-two vertex in a simple graph.

## 3. An affine certificate-cost bound by triple interpolation

The possible q-values for a triple of prescribed blue incident edges lie between q0=max(0,3−u) and q1=min(3,a). These form a nonempty integer interval: a+u≥3 from n≥2k≥6. Define V0=C(3,q0), V1=C(3,q1), D=max(1,q1−q0), P=V1−V0, A=D V0−q0 P. The sequence C(3,q) on this interval is discretely convex. Indeed its second difference C(3,q)−2 C(3,q+1)+C(3,q+2) equals
[z^(k−5)](1+2z)^(a−q−2)(1+z)^(u−3+q),
because ((1+2z)−(1+z))²=z². This is nonnegative whenever all three arguments are in the interval. Hence C(3,q)≤(A+Pq)/D by the chord between endpoints. For the single-point case D=1, P=0, this also holds.

At a high vertex of degree d≥3 with q paired incident edges, a seed containing all d contains every triple. Averaging the triple bounds over the binom(d,3) triples, with mean paired count 3q/d, gives
C(d,q)≤(A+3Pq/d)/D.
The average on the right is nonnegative because each affine value at an actual triple bounds its nonnegative count. Since d≥3, multiplying by d/3 only increases it:
3D C(d,q)≤\mathcal B(d,q):=d A+3q P.
This affine cost in d,q is crucial because it can be summed over arbitrary high vertices, regardless of degrees or arrangements.

If no leaves meet a high vertex, its only bad event is saturation, and this bound applies directly. For a vertex with leaf neighbors, d≥4 by d(leaf)+d(high)≥5. Put s=d−q. If there is exactly one leaf-edge at the vertex, the forbidden union comprises all prescribed d−1 subsets except the one omitting that leaf-edge (and includes the saturated assignment, as d≥4). Distinct such subsets can be simultaneously contained in a seed only if all d edges are blue. Thus its exact number of bad domain seeds is
U1(d,q)=q C(d−1,q−1)+(s−1) C(d−1,q)−(d−2) C(d,q).
If it has at least two leaf-edges, every one of its d possible d−1 subsets contains a leaf-edge, so the analogous exact union count is
U2(d,q)=q C(d−1,q−1)+s C(d−1,q)−(d−1) C(d,q).
Terms with zero multiplicity are interpreted as zero. These formulas are valid also at d=k+1, where saturation is impossible but d−1 subsets can occur. For d>k+1 the cost is zero. For U1, s≥1; for U2, s≥2. No impossible prescribed assignment with two edges in the same pair is used.

For given n,a,k, define nonnegative integer E as the maximum of zero, the values
2(3D U1(d,q)−\mathcal B(d,q))
over 4≤d≤k+1, 0≤q≤min(a,d−1), 1≤s=d−q≤u, and
3D U2(d,q)−\mathcal B(d,q)
over the same domain with s≥2. Then a high vertex with l_x leaf edges has total bad-union cost at most
(2\mathcal B(d,q)+l_x E)/(6D).
For l_x=0 this is the saturation bound, for l_x=1 the first maximum, and for l_x≥2 the second maximum and E≥0. When d>k+1 the cost is zero and \mathcal B(d,q) is nonnegative as noted above. All impossible incidence profiles may be retained in the maxima, which only weakens the bound.

Across high vertices, the total paired incidence count is 2a, and the total singleton incidence count is 2u−l, since each leaf removes one high endpoint of a singleton edge. The sum of their leaf counts is l. By the ordinary union bound, the number of robust stalled seeds is at least
T − [2\mathcal B(2a+2u−l,2a)+l E]/(6D).
No independence of vertex constraints is assumed.

## 4. Exhaustive exact rank inequalities

For every possible finite integer profile in Section 1, the companion checker verifies
6D T − 2\mathcal B(2a+2u−l,2a)−l E ≥ 6D binom(n−k,k).
All arithmetic is BigInt and all polynomial coefficients are finite positive binomial sums (except the explicitly subtracted overlap counts). The loop covers 4,889 leafless and 2,485 positive-leaf profiles; it includes k=16 conservatively, although the range is then empty. No floating-point numerical comparison, graph census, or heuristic choice is used. The resulting robust seed count proves the endpoint-suppressed path benchmark. Fort avoidance or the seed-size lower bound already handles all profiles outside this finite domain. This proves the theorem.

## Scope and prior art

[Boyer et al.](https://arxiv.org/abs/1801.08910), Conjecture 2, is the original zero-forcing polynomial question. [German](https://arxiv.org/abs/2605.10836) gives a split-decomposition reduction and [Menon–Singh](https://arxiv.org/abs/2405.01423) give graph-operation cases. The repo's [4314](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/eulerian-core-line-graphs-4314/theorem.md) and [4316](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/deficient-eulerian-cores-4316/theorem.md) establish restricted line-graph classes by source Eulerian-core allocations, and [4096](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/claw-free-cubic-all-ranks-4096/theorem.md) uses a quotient short-cycle and matching count for claw-free cubic graphs. The source cycle/leaf-path fort idea is elementary; the new ingredients here are the source incidence reduction and exact affine triple certificate count, removing all Eulerian-core restrictions at line minimum degree three. This is not an unrestricted line-graph theorem (degree-one or degree-two line vertices are excluded), not a theorem on arbitrary claw-free hosts, and not the full Boyer conjecture. Targeted primary/repo search did not identify an existing matching theorem, but no claim of full priority or external review is made. Independent cold reconstruction verified the source fort criterion, degree-sum Moore counting, affine triple interpolation, exact unions at leaf-bearing source vertices, and finite-profile completeness. The independent V8 replay returned all 7,374 profiles passing, with minimum scaled margin 30. No external peer review or formal Lean proof is claimed.