# Minimum-dilation tournament is NP-complete at dilation 1, with a 4/3 hardness gap on {1,2}-metrics

Two independent mathematical/source audits passed. Direct priority searches found no matching complete-tournament hardness reduction. Historical priority remains provisional.

## 1. Source and actual scope

Sujoy Bhore, Ahmad Biniaz, Kevin Buchin, Jean-Lou De Carufel, Antonia Kalb, Anil Maheshwari, Saeed Odak, Carolin Rehs, Michiel Smid, *Sparse Oriented Spanners in Metric Spaces*, ESA 2026 Article 117, DOI 10.4230/LIPIcs.ESA.2026.117, final proceedings https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.117/LIPIcs.ESA.2026.117.html. Latest expanded author version arXiv:2612.09975v1, December 2026, explicitly repeats in §6 (direct live https://arxiv.org/html/2612.09975v1 line 847) the open problem of computational hardness of minimum dilation tournaments, distinguishing their previous hardness for orientations of arbitrary underlying undirected graphs. The current authors' theorem for optimal worst-case general-metric dilation 3/2 is separate and credited; the open problem is computing a tournament optimal for its particular input metric, not obtaining the worst-case guarantee. Arnold Filtser and Alon Spector, *Optimal Tournament Dilation and Sparse Oriented Spanners*, arXiv:2612.15227v1, 9 Dec 2026, also prove a 3/2 worst-case polynomial construction; no claim of improving that universal approximation or settling Euclidean worst-case dilation. Prior Buchin–Kalb–Maheshwari–Odak–Rehs–Smid–Wong, *Computing oriented spanners and their dilation*, SoCG 2025 (arXiv:2412.08165) proves hardness for arbitrary prescribed underlying graph, not the complete graph.

Results proposed here:
(A) Deciding whether a finite metric admits a tournament of oriented dilation exactly 1 is NP-complete, even with every distance between distinct points equal to 1 or 2. In fact it is NP-hard to distinguish optimum dilation 1 from optimum at least 4/3. Thus no deterministic polynomial-time approximation with a fixed factor smaller than 4/3 unless P=NP, in this class. The reduction is from triangle-free 4-COLORABILITY, known NP-complete by Frédéric Maffray and Myriam Preissmann, *On the NP-completeness of the k-colorability problem for triangle-free graphs*, Discrete Math. 162 (1996), 313–317, DOI 10.1016/S0012-365X(97)89267-9; direct publisher abstract explicitly includes every fixed k≥4.
(B) On metrics with two near-equilateral distances a,b satisfying 1<b/a<4/3, there is a separate bipartite-incidence-only version of the reduction from ordinary 4-colorability. In particular, for rational distances 1,5/4 this gives gap 14/13. Another clean two-distance version 1,3/2 (where 4-edge cycles may also meet some other pair minima) gives gap 8/7; a three-distance version 1,4/3,5/3 gives gap 6/5, but (A) is stronger and sufficient for arbitrary metrics.
(C) Exact dilation-one recognition is also NP-complete on finite sets of explicit integer-coordinate points in Euclidean space whose ambient dimension is part of the input, via the bipartite incidence version (B) and a simple signed pair-coordinate embedding. A gap of at least 1+3/(10N) for N points gives no FPTAS under P≠NP in unrestricted dimension. Not a fixed-dimension or plane hardness claim.

No claim that 4/3 is optimal inapproximability factor. No statement about the separate source question whether an instance-optimal tournament always admits shortest cycles of at most four edges for all pairs; also no sparsity restriction or average-dilation theorem.

## 2. Exact dilation definition and general elementary facts

For a metric (P,d) on at least three distinct points, define
T(p,q)=min_{r∈P\{p,q}}[d(p,q)+d(p,r)+d(q,r)].
An oriented complete graph (tournament) is an orientation of each undirected pair exactly once, no opposite arcs, no loops; each arc weight is the metric weight. For each p≠q define W(p,q) to be the minimum weight of a directed closed walk containing both p and q, with ∞ if none. Dilation = max_{p≠q} W(p,q)/T(p,q). This is exactly source Definition 1 (proceedings §2 lines 81–93), not a shortest-path/diameter ratio, not a spanner-edge count condition. The argument does not require their additional shortest-walk cycle assertion.

Always W(p,q)≥T(p,q). Indeed any directed closed walk containing p,q can be cyclically split into directed subwalks p→q and q→p. If such walks exist, shortest paths in each direction have no repeats (strictly positive distances), and the minimum closed walk weight equals the sum of those two shortest-path lengths. At most one of these directions can be a single arc, so one path has an intermediate vertex r distinct from p,q. By triangle inequality that path weight is ≥d(p,r)+d(r,q), and the other direction's path weight≥d(p,q). Thus W≥T. A minimum-perimeter directed triangle through p,q gives W=T. Conversely, if all arc weights≥a>0 and T(p,q)<4a, a directed closed walk of weight equal to T through distinct p,q must have exactly three edges: a walk of 0 or 1 edge cannot visit and close through two distinct vertices, 2-edge directed closed walks are forbidden by orientation, and walks with ≥4 edges have weight≥4a. A length-three directed closed walk is a directed triangle on three distinct vertices (no loops/opposite arcs).

For rational explicitly encoded metric distances, a tournament is a polynomial-size certificate and its dilation can be computed exactly in polynomial time using all-pairs shortest paths plus minimum triangle perimeters (or a simpler triangle scan in the near-equilateral subclass). Thus dilation≤1 recognition is in NP, with ∞ handled by nonreachability. Since W≥T, at most 1 is exactly 1. A claimed approximation output can be evaluated, or its necessary incidence-coloring extracted directly below.

## 3. Polynomial-size bipartite incidence graph encoding 4-colorability

Let G be an n-vertex input graph with n≥1, and V its core vertices. In (A) G is triangle-free, in (B),(C) arbitrary (triangle-free would also suffice). Proper four-colorings assign each core one of the four binary pairs (0,0),(0,1),(1,0),(1,1). Build an auxiliary bipartite relation E between two shores A and B as follows. Call E edges short incidence edges; this denotes the relation, not necessarily all distance-one pairs in version (A).

Let l=ceil(log_2(n+2))≥2, and M=64l (even). First construct witness shore B_0:
- two distinct global witnesses g_1,g_2, each incident to every core vertex;
- one distinct private witness b_{uv} for each unordered NONEDGE uv in G, incident among cores to exactly u and v;
- for each core u, a dedicated group U_u of M unary witnesses, each incident among cores only to u.
There are no other incidence edges to cores. Let B be B_0 padded with extra dummy witnesses to the next power-of-two size s=2^r≥|B_0|. Dummy witnesses are incident to no cores. Assign each witness a distinct label in {0,1}^r (all binary strings, in any deterministic order including padding). Add 2r hub vertices h_{j,ε}, j∈{1,...,r}, ε∈{0,1}, forming with V the shore A. Every hub is incident to EVERY witness in B. There are no incidence edges within a shore. No other incidence edges. The input metric will be a complete graph with all pairs present, and incidence edges only determine distances.

Every pair of distinct A vertices has a common incidence neighbor: core–core, both globals; hub–core, that core's global and unary witnesses; hub–hub, every witness. Every pair of distinct B vertices has all hubs as common neighbors. Every A vertex has at least M incidence neighbors (and indeed at least M&plus;2 for cores, s≥M for hubs). In particular for each A-B pair u,v, u has another B neighbor w≠v.

Crucial exact property for ORIGINAL EDGE uv of G: within B, u and v have only g_1,g_2 as common incidence neighbors. Pair-private witnesses exist ONLY for nonedges, unary ones have one core neighbor, and dummy none. For an original nonedge, its own private witness is available.

Size: |B_0|=2+number of nonedges+nM≤2+n²/2+64n l. Since l≤n+2 for n≥1, |B_0|≤65(n+2)^2 and s<130(n+2)^2 (or ≤ if equal at rounding). Consequently r≤8+2l, 2r≤16+4l≤12l for l≥2. So M/2=32l>2r. Further |A|=n+2r≤13(n+2), |B|≤130(n+2)^2. Overall N=|A|+|B|=O(n²+n log n)=O(n²), explicit complete rational matrix construction polynomial. Bounds are deliberately loose.

## 4. Orientation extension lemma (satisfying every pair, not only constrained core edges)

Suppose G has a proper 4-coloring. We construct an orientation of the COMPLETE graph on A∪B with the following three properties, independent of actual distance values:
(i) every A-A pair belongs to a directed triangle whose third vertex is a common incidence neighbor in B;
(ii) every B-B pair belongs to a directed triangle whose third vertex is a hub (two incidence edges);
(iii) every cross pair u∈A,v∈B belongs to a directed triangle u,v,w with w∈B and w≠v, such that uw is a short incidence edge. In particular if uv is an incidence edge, the triangle uses two incidence edges; if it is not, the other cross edge uw is incidence, and no other nonincidence cross edge is needed.
These will be minimum triangles in each metric construction.

### 4.1 Orient incidence edges

For an incidence pair (u,w) with u∈A and w∈B, define its bit as 1 for u→w and 0 for w→u. For every core u set the bits on g_1,g_2 equal to the two bits of its given proper color. For each nonedge uv in G independently orient its pair-private witness edges with opposite bits (e.g. lexicographic ordering of core vertices). Then for any two distinct cores u,v there is a common witness with opposite bits: if edge their proper colors differ on some global witness; if nonedge use their private witness.

For hub h_{j,ε} and witness w labeled β(w), set its incidence bit to β_j(w) xor ε. Each hub bit row has exactly s/2 zeros and s/2 ones because B contains all binary labels. Any two distinct hub rows differ at some witness: if same j opposite ε they are complementary at every label, if different coordinates j≠j' there are labels whose adjusted bits differ. Any two distinct witnesses w,w' differ in some coordinate j; at the two complementary hubs h_{j,0},h_{j,1}, their incidence bit pairs are (1,0) and (0,1) in some order. Thus for every distinct pair of witnesses there is a directed incidence path of two edges in EACH direction through some hub. Indeed if bit(h,w)=0 and bit(h,w')=1 the orientation is w→h→w'; the complementary row reverses it.

It remains to orient unary core-witness incidence edges. For each core u, choose a distinct unary witness w_h∈U_u for each hub h (possible since |U_u|=M>2r). Fix the u−w_h bit to be opposite to the already assigned h−w_h bit. This ensures u and h have some shared witness with opposite bits, for every hub. At most 2r<M/2 unary bits have been prescribed. Complete the remaining bits with exactly M/2 zeros and M/2 ones overall: if p zeros and q ones were prescribed, p+q=2r<M/2 gives p,q≤M/2 and exactly M−p−q positions remain to allocate M/2−p zeros and M/2−q ones. No further incidence edges to orient. In particular every A vertex now has at least M/2 outgoing incidence edges and M/2 incoming incidence edges: cores from their balanced unary group, hubs from balanced all-witness rows with s≥M.

### 4.2 Orient same-shore pairs

For each pair u,v∈A choose a common incidence witness w with opposite bits, as guaranteed for all core-core, core-hub and hub-hub cases. Opposite incidence bits mean u→w→v or v→w→u. Orient same-shore edge uv to close its chosen directed triangle. This is consistent: each pair uv is oriented once, and its chosen triangle uses only that same-shore arc and two already fixed incidence arcs. Thus (i) holds.

Every pair v,w∈B has directed incidence paths through hubs in BOTH directions as established above. Therefore its same-shore edge can be oriented ARBITRARILY and will still close one of these two directed triangles. Thus (ii) holds for every choice of orientations of all pairs in B.

We choose these B-B orientations carefully to cover all cross pairs. Initially take them independent unbiased random bits (one bit per unordered B pair), with all earlier orientations fixed. For any cross pair u∈A,v∈B, consider two cases.

If uv is an incidence edge, its direction is already fixed. Choose witnesses w≠v incident to u with direction opposite to uv at u. There are at least M/2 such w (balanced incidence guarantee; v is automatically excluded). Each random B-B edge vw has independent probability 1/2 to close a directed triangle u,v,w with the two fixed incidence edges. Conditional on incidence bits, different w correspond to distinct unordered B-B edges, so these trials are independent for this given pair. Probability no suitable triangle exists is at most 2^{−M/2}.

If uv is not an incidence edge, its direction is still free. For each w incident to u (automatically w≠v) consider the two-edge path through w using the fixed incidence arc uw and the random B-B arc wv. Exactly one of the two possible orientations of wv makes these arcs a directed path (in one direction between u and v; the direction depends on fixed uw). There are at least M such w and independent random wv arcs for this pair. Probability none gives a directed path is at most 2^{−M}, in particular ≤2^{−M/2}. If at least one exists, later orient the nonincidence edge uv in the reverse direction to close that triangle, using only the already fixed uw and wv.

No independence across different cross pairs is needed. By union bound the probability that any cross pair fails is ≤|A||B|2^{−M/2} ≤ 1690(n+2)^3 (n+2)^{−32} =1690/(n+2)^29<1 for n≥1. Thus there exists a simultaneous choice of the B-B arcs for which every incidence cross edge lies in the needed directed triangle and every nonincidence cross edge can be closed. Fix such a choice. For each nonincidence cross pair, independently orient its own edge to close a selected path. This cannot interfere with any other witness used above, since every triangle chosen for a nonincidence pair uses exactly one nonincidence cross edge (that pair itself), one incidence edge and one B-B edge. Earlier A-A and B-B witness triangles use only incidence arcs plus their own respective side arcs. Hence all (i),(ii),(iii) hold in a single tournament orientation.

The metric construction (reduction) is fully deterministic: this probabilistic existence argument only builds a feasible orientation on a YES metric from a coloring. If a deterministic orientation construction given the coloring is desired, use the method of conditional expectations: each failure event is a conjunction of prescribed unfavorable B-B bits (at least M/2 of them), whose conditional probability under a partial assignment is zero if a favorable bit already fixed, or an exact power of 1/2 for its unassigned bits otherwise. Maintain the sum of these probabilities, initially <1; set each unassigned B-B edge to the direction not increasing the conditional sum (average of two branches is previous sum). The exact sums of polynomially many dyadic rationals with polynomial bit length can be computed in polynomial time. Final sum is a nonnegative integer below one, hence zero, and then close all unassigned cross pairs as above.

This proves full YES feasibility, including all auxiliary-auxiliary, core-auxiliary, incidence and nonincidence pairs. No hidden assumption of a preoriented tournament: every final edge has exactly one direction and can be filled by the described order.

## 5. Strong gap 4/3 on {1,2} metrics (triangle-free input)

Use triangle-free input G from Maffray–Preissmann NP-hardness. On P=A∪B prescribe distances between distinct points:
- d=1 on ALL B-B pairs;
- d=1 on all A-B incidence edges E;
- d=1 on every G-edge joining two core vertices in A;
- d=2 on every other pair (including core nonedges, hub-core, hub-hub, nonincidence cross pairs).
Diagonal zero, symmetric. It is a genuine metric: for distinct triples, every distance≤2 while each sum of two nonzero distances≥2, and repeated-point triangle inequalities are automatic. No geometry claim for this particular metric.

For EVERY unordered pair p,q the minimum triangle weight T(p,q)=d(p,q)+2. Lower bound direct because the additional two distinct-point distances are each ≥1. Attainment:
- For A-A, choose any common incidence witness as in §3 (two unit edges).
- For B-B choose a hub (both incidence edges unit), or any third witness.
- For cross u∈A,v∈B choose another incidence witness w of u (exists), then uw and vw are unit (all B-B unit).
Thus all minima are d+2, either 3 or 4.

If G is four-colorable, the completed tournament from §4 realizes a directed triangle of exactly this minimal weight for every pair: (i) common incidence, (ii) hub, (iii) another incident witness plus unit B-B. Consequently all dilations equal one by §2. The fact some minima equal 4 poses no issue: we only use existence of actual min triangles, not a claim that every optimal walk for those pairs has three edges.

Conversely, let any tournament on this metric be given. Extract a four-color assignment to each core u from its two global incidence bits on g_1,g_2. If G is not four-colorable, there is an original edge uv whose two endpoint bits agree on BOTH global witnesses. For this pair d(u,v)=1 and T(u,v)=3. Which triangles can have perimeter 3? They must have both additional distances 1.
- A third vertex in A cannot be a unit neighbor of both u and v. If it is a hub, all hub–core distances are 2. If it is a third core w, unit distances to both imply uw and vw are G-edges, contradicting triangle-free G since uv is an edge.
- A third vertex in B must be a common incidence witness of u,v. For original edge uv these are exactly g_1,g_2, by construction.
In either of these two triangles the incidence bits of u,v agree at the global witness. Then both arcs to/from it point into it or both point out of it, making a directed cycle impossible regardless of uv's own direction. Thus no perimeter-3 directed triangle through u,v exists in this tournament.

Any other directed triangle through uv has length at least 4 because weights are 1 or 2. Any directed closed walk through distinct uv with ≥4 edges likewise has weight≥4; fewer than 3 edges are impossible. The shortest closed walk therefore has W(u,v)≥4 (or ∞ if absent), yielding dilation≥4/3. This conclusion holds for EVERY orientation on NO instances, not just for a particular failed extension. On YES optimum is exactly 1. NP-hard gap proved by deterministic poly-time map. Since exact decision is in NP, NP-completeness, and any polynomial-time approximation with ratio γ<4/3 (say 4/3−ε) would distinguish the gap. If output is an orientation, equivalently extract the global bit coloring and check it: in a YES instance an approximation below4/3 cannot produce a same-bit edge. This is even with the metric explicitly restricted to distinct-point distances {1,2}; no sparse underlying graph in the optimization, all possible arcs of the tournament are chosen.

## 6. Bipartite-incidence two-distance family, and Euclidean integer-coordinate embedding

For a separate construction on the same P built from arbitrary G, set all incidence edges E to length a>0 and ALL nonincidence pairs to b>a, including all same-shore pairs. No dependence on G-edges except the existence of pair-private witnesses only for nonedges. Suppose b/a≤2, so this is a genuine metric. For 1<b/a<4/3 it is near-equilateral and every minimum triangle weighs <4a.

Every same-shore pair has d=b and minimum triangle weight b+2a (common incidence witness exists). Any cross pair u∈A,v∈B has minimum weight d(u,v)+a+b: every triangle has a same-shore edge of length b, and the remaining cross edge has length≥a; another incidence neighbor w∈B of u ensures attainment. All YES triangles from §4 realize these exact minima: for A-A or B-B two incidence arcs of length a, for cross pairs one additional incidence a and B-B arc b. Thus dilation 1.

For NO G a same-bit original G-edge uv exists exactly as in §5 but now d(u,v)=b, T=2a+b. Since all A-A distances are b>a, no same-shore third vertex minimizes triangle; the common incidence witnesses in B are precisely the two globals. Both fail to be directed cyclic by same incidence bits. Any other directed triangle through uv has weight ≥a+2b because at least one additional distance exceeds a. Any longer closed walk has ≥4a. If 1<b/a<4/3, then a+2b<4a, so W(u,v)≥a+2b. Thus optimum NO ≥(a+2b)/(2a+b)=1+(b−a)/(2a+b). More generally if b/a=3/2, a+2b=4a and T=7a/2<4a, the same bound gives 8/7, despite some other pairs' minima possibly reaching 4a or more; YES construction unchanged. At a=1,b=5/4 the bound gives 14/13. These are weaker gaps than §5 but enable the next Euclidean exact realization.

### 6.1 Integer-coordinate Euclidean representation

Let N=|P|≥5 (our construction has many more). Identify its vertices p_1,...,p_N. Use D=binom(N,2) coordinate positions indexed by unordered pairs {i,j}, i<j. For coordinate {i,j}, set point vector x_i's value to 1, x_j's value to +1 if {p_i,p_j} is an incidence edge E and −1 otherwise, and give every other point vector coordinate 0. All coordinates are integers in {−1,0,1}. For any i, ||x_i||²=N−1 because exactly N−1 pair coordinates contain i and contribute 1. For distinct i,j, they share a single nonzero coordinate {i,j}, so inner product is +1 for an incidence pair, −1 otherwise. Hence squared Euclidean distances are
||x_i−x_j||²=2(N−1)−2⟨x_i,x_j⟩ = 2N−4 (incidence) or 2N (nonincidence).
The vectors are distinct. Thus we realized EXACTLY the two-distance metric above with a=√(2N−4), b=√(2N). For N≥5, b/a=√(N/(N−2))<4/3, since 9N<16(N−2) iff 7N>32. All minima and hardness conclusions of §6 apply. The embedding has N points, D=O(N²) coordinates each, O(N³) integer entries of constant bit size and is explicitly computable in polynomial time. Dimension is variable with N. No numerical tolerance or approximation of intended distances, all equalities exact.

Dilation-one recognition is in NP on this promised Euclidean subclass: a tournament certificate can be checked by scanning all triples to see a minimum-perimeter directed triangle for each pair, since all distances in {a,b}, ratio below 4/3 implies T≤3b<4a and any four-edge closed walk weighs more than T. To determine minima exactly it suffices to compare the NUMBER of long edges in a triangle (perimeter 3a+j(b−a), strictly increasing in j); unit/long status is determined from the integer coordinate squared distances. If one insists on a language restricted to this two-squared-distance Euclidean class, the promise itself can be verified from coordinates in polynomial time (all squared pair distances either 2N−4 or 2N, distinct points); then same NP certificate applies. We do NOT claim a general NP-membership result for arbitrary Euclidean distance comparisons or fixed dimension.

To quantify gap, for N≥5 one has r=b/a=√(N/(N−2))≥1+1/N (square: N/(N−2)−(1+1/N)^2 = (3N+2)/(N²(N−2))>0). Thus
NO optimum≥1+(r−1)/(2+r)>1+3/(10N)
since r<4/3. A fully polynomial-time approximation scheme (FPTAS) for variable-dimensional Euclidean minimum dilation tournaments, given ε=1/(10N), would produce orientation with dilation≤1+ε in YES and no same-bit original edge; on a NO instance no such coloring is possible. Check the extracted four-color assignment from the returned orientation in polynomial time, yielding P=NP. If algorithm returns approximate value instead, the usual guaranteed multiplicative upper estimate separates these gap thresholds too (with ε sufficiently small, e.g. 1/(10N)). This gap is inverse polynomial in output input size; no constant-factor Euclidean hardness or no-PTAS conclusion follows. In particular no claim for fixed ambient dimension or planar point sets.

## 7. Optional intermediate three-distance gap 6/5 (not needed for strongest result)

For arbitrary G and same incidence gadget, take all within-shore distances c=4/3, cross incidence 1, cross nonincidence b=5/3. Metric because max<2 min. For any same-shore pair minimum triangle c+2 via common incidence witness; any other triangle with same-shore third has 3c=4, or a noncommon witness gives at least c+1+b=4. For any cross pair minimum triangle d+1+c, attained via other incidence witness and same-shore c. All YES extension triangles minimum. In NO an edge uv with same global bits has T=c+2=10/3 and no minimum directed triangle (only the two globals are common incidence witnesses). Every other triangle or four-edge walk costs ≥4; gap6/5. This confirms the progression of constants with different metric classes; §5 gives even stronger 4/3 using triangle-free G and only two integral distances.

## 8. Priority and audit gates

Source latest arXiv:2612.09975v1 direct live §6 line847 retains exact open question after their optimal 3/2 worst-case update. Independent direct specialty WRS exact DOI/title/aliases minimum dilation tournament, directed/oriented dilation tournament, Bhore Biniaz returned zero; Diderot 330 title/author/aliases zero; conventional exact current search and Luminary indexed gate no exact reduction. Current public repository query exact DOI/title zero relevant; “minimum dilation tournament” matched unrelated archived highlights where separate generic words occurred, exact excerpts verified not same work. Mandatory references cited §1, including primary triangle-free 4-colorability hardness. Prior worker confirmed same direct source and distinct SoCG25 arbitrary graph/ESA23 budget restrictions. These negative priority searches are provisional, not exhaustive.

Independent cold checklist:
1. Literal complete tournament (not arbitrary underlying graph), closed-walk objective and denominator. General lower W≥T, no 2-edge walk.
2. Construction E common-witness incidence for ORIGINAL edges and NONedges; all hub incidences, padding.
3. All auxiliary pair constraints: binary rows and complements give every B-pair BOTH directed cheap paths; balanced unary bits avoid every hub restricted row via distinct witnesses and fill; A-A pair direction independent.
4. Cross-pair random B-B coverage trials independent within each pair only; union bound and deterministic conditional-expectations option; no interference from late nonincidence arc choices; explicit M,l,B counts.
5. Metric {1,2} including B-B all1 and only ORIGINAL core edges length1. Triangle-free excludes same-shore cheapest triangle through an original edge. Any longer walk ≥4, giving true 4/3 gap, not merely no optimum1. YES realizes all pair minima d+2.
6. Separate Euclidean version uses ALL same-shore and nonincidence lengths b, not the gap metric, signed pair-coordinate dot products exactly as stated; N≥5, square-root ratio/gap inequality, no inappropriate constant factor or fixed-d claim.
7. Latest source and prior attributions; no claim of first general arbitrary graph hardness or universal 3/2 theorem.
