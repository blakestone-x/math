# Unconstrained Euclidean Hosoya minimization is NP-hard in the plane

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and novelty provisional; no claim of NP membership.

## Source and scope

John C. Bowers, Bradley McCoy, Dema Nasrawt, Aidan Pawlak, *Spanning Trees Minimizing Geometric Indices*, https://arxiv.org/abs/2612.25361 (submitted Dec 15, 2026; latest HTML https://arxiv.org/html/2612.25361, §4, lines 459–462) explicitly asks whether minimum Euclidean Hosoya spanning tree computation is NP-hard without a total-length constraint. Their Theorem in §3 establishes weak NP-hardness when BOTH total length and index are bounded. Their §3.3 hardness concerns Hamiltonian paths only, not arbitrary trees. The actual source weighted index (§1, lines 110–123) includes all matchings, empty weight one, with matching weight the product of Euclidean edge lengths. It is not scale invariant.

We show that the unconstrained problem is NP-hard for rational points in R², with coordinates and a rational decision threshold of polynomial bit complexity (indeed O(log n) bits each in the reduction). There is no degree, length, or noncrossing constraint in the optimization. Exact optimization is therefore NP-hard; no NP membership assertion for arbitrary algebraic lengths is needed.

**Prior gate.** The source directly describes this precise version as open. Indexed searches for the exact arXiv identifier, title, unconstrained Euclidean Hosoya NP-hardness, and exact title/ID combined with WorldResearchState, AIProofWatch and Project Diderot did not disclose a solution; current internal repository exact ID search returned zero. Independent direct WRS (13,646 works) exact source ID, title, Hosoya and author queries were zero; Diderot (326 works) same zero. Current author’s JMU workshop/homepage describes the prior constrained result. These are screening results, not exhaustive proof of priority. The previous minimum-length degree-three spanning-tree hardness and maximum-degree-three grid Hamiltonian path hardness are explicitly credited to Papadimitriou–Vazirani, *On two geometric problems related to the travelling salesman problem*, J. Algorithms 5 (1984), 231–246, DOI https://doi.org/10.1016/0196-6774(84)90029-4. Their precise grid-graph result is independently restated as Theorem 3 in *Minimum bottleneck spanning trees with degree bounds*, https://minerva-access.unimelb.edu.au/server/api/core/bitstreams/f67a56db-c81a-505a-b17e-7e3965ed1dbe/content#page=13 (lines 341–356 and ref.18), with free endpoints and connected vertex-induced grid graphs of maximum degree three. An explicit independent graph-class database citation confirms the same unrestricted endpoints. This old source problem is the only hardness input; our gadget and second matching coefficient are distinct from the classical degree-bounded MST proof.

## 1. Setup and reduction

Start with a connected finite induced square-grid graph G on n≥2 vertices of maximum degree at most 3, with each vertex specified by integer coordinates. Whether G has a Hamiltonian path is NP-complete by the preceding theorem. Translate G into [0,n−1]², possible since a connected n-vertex unit grid graph has coordinate differences at most n−1. Disconnected instances and trivial n may be handled separately.

Write
a=9/10, δ=1/(100 n²), α=a−δ,
s=sqrt(a²+(1−a)²), b=sqrt(α²+(1−α)²),
D=100n+2, L=D−2=100n.

At every grid vertex v choose an absent cardinal-neighbor direction (exists because degree≤3); place the eight-point gadget below at Dv, rotated by a multiple of 90° so local S points in that absent direction.

Ports N=(0,1), E=(1,0), S=(0,−1), W=(−1,0).
Corners NW=(−a,a), NE=(a,a), SW=(−α,−α), SE=(α,−α).

The perimeter cycle runs N,NE,E,SE,S,SW,W,NW,N. The four top edges, on the path E–NE–N–NW–W, have weight s; the four bottom edges on W–SW–S–SE–E have weight b. We have 0<b<s<1 and s≥0.9. Reflection or rotation of coordinates does not alter these weights. Each of N,E,W is incident to at least one top edge. S cannot be used to connect to an original neighbor, by construction.

All noncycle distances within the gadget exceed s. Indeed port-port distances are at least sqrt(2); corner-corner distances are at least 2α>1.79; every port-corner pair not on the cycle differs by at least 1+α in some coordinate. These bounds hold for all n≥2.

Let P be the 8n rational points formed by these gadgets before scaling. Distinct gadgets are disjoint. For adjacent grid vertices the two facing ports are at distance exactly L, and form the unique pair at that distance between the gadgets. Every competing pair has a cardinal projection difference at least D−1−a=L+0.1, since only the facing port reaches coordinate extremum 1 (or −1). For nonadjacent grid vertices center distance is at least sqrt(2)D and all offsets have norm at most sqrt(2), so cross distance is at least sqrt(2)(D−2)=sqrt(2)L>L. All within-gadget distances are at most 2sqrt(2)<L. Thus the shortest available cross edges correspond bijectively to original grid edges.

## 2. Exact minimum-spanning-tree characterization

Run Kruskal in increasing distinct-weight classes; any choice of tie ordering yields a minimum spanning tree, and every minimum spanning tree is obtained from some tie ordering (graphic matroid greedy theorem, or the exchange characterization).

Before any cross edge is considered, a gadget has its bottom path (all four b edges) and exactly three of the four top s edges. The bottom path has no cycle. The full perimeter is an eight-edge cycle, so every choice omitting precisely one top edge yields a connected seven-edge internal tree. All other internal edges are longer than s and hence skipped. Since the preferred cross edges of weight L connect the gadgets according to connected G, Kruskal then adds n−1 such edges and no more; they form an arbitrary spanning tree T0 of G after contracting gadgets. Conversely any choice of these internal paths and any T0 gives an MST by a tie ordering. Every MST shares the same weight multiset: 4n copies of b, 3n copies of s, n−1 copies of L.

Define its total length and all-pair product sum:
C1=n(4b+3s)+(n−1)L,
C2all=(C1²−n(4b²+3s²)−(n−1)L²)/2.

These expressions do not depend on G's geometry or the MST choices, only on n.

For any spanning tree T, let A(T) be the sum of products of unscaled weights over unordered distinct edge pairs sharing a vertex. Every two distinct edges share at most one vertex, and hence for an MST its weighted 2-matching coefficient C2(T) is exactly C2all−A(T).

## 3. Hamiltonian paths are detected by the weighted adjacent-pair sum

Let T be any MST and let T0 denote its contracted original spanning tree. Distinct preferred cross edges never meet at a gadget point, because each cardinal port serves at most one original edge. Therefore A(T) comprises internal–internal and cross–internal pairs only.

The internal tree in a gadget is a path of seven edges, so its six adjacent pairs have products smaller than 1. Consequently 0≤A_internal≤6n.

Before deleting the top edge, the weighted internal degrees of N,E,W are 2s,s+b,s+b, respectively. Deleting one top edge removes weight s at exactly one of these ports (the other endpoint is a corner). Call that port sacrificed. Every N,E,W can be sacrificed by a permissible deletion. In local coordinates S is absent and the chosen cross edges of T0 occupy some subset of N,E,W.

Thus the cross–internal contribution is exactly
A_cross(T)=L sum over selected cross-edge endpoints [2s−(s−b)·1_{local E or W}−s·1_{sacrificed port}].

There are 2(n−1) such endpoints. Let B=4s L(n−1) and A*=B−sL/2.

If G has a Hamiltonian path, choose it as T0. At every gadget at most two of the three potential ports are occupied, so choose the deleted top edge at an unused port. No sacrifice penalty occurs. The reverse triangle inequality for the two vectors (a,1−a) and (α,1−α) gives s−b≤sqrt(2)δ. Therefore for the resulting MST
A(T)≥B−2(n−1)L(s−b)≥B−0.02L.
Here 2(n−1)sqrt(2)/(100n²)<0.02 for n≥2. In particular A(T)≥A*+L/3 (since s≥0.9).

If G has no Hamiltonian path, every original spanning tree T0 has a vertex of degree 3: a connected tree of maximum degree at most 2 is a Hamiltonian path. At such a gadget all N,E,W are occupied. One of them must be sacrificed, so
A(T)≤B−sL+6n = B−sL+0.06L ≤ A*−L/3.
The last inequality uses s/2≥0.45 and 0.45−0.06>1/3. Any orientation and any deletion choice obey the same bound.

Set C2*=C2all−A*. We have proved a uniform dichotomy solely within the MSTs:
- yes: some MST has C2(T)≤C2*−L/3;
- no: every MST has C2(T)≥C2*+L/3.

The large external weight is used only here, to dominate internal contributions. A second, global scaling below makes total length the first lexicographic priority.

## 4. Rational scaling enforces this lexicographic order without constraints

The coordinates of P are multiples of 1/Q, Q=100n². Write m=8n and W=4Dn, an integer bound for every unscaled edge length (the entire point set is contained within a square of side D(n−1)+2). Squared lengths are integer multiples of Q^−2, so any two distinct edge lengths differ by at least
g=1/(2Q²W),
using x−y=(x²−y²)/(x+y).

Every nonminimum spanning tree admits a strictly length-decreasing single-edge exchange, by the standard cycle characterization of minimum spanning trees. Its weight excess over C1 is therefore at least g: the improved tree still has length at least C1. This proves a polynomial separation without any need for general square-root-sum comparison.

Choose the rational number
t=g/[1000(mW)³]
and scale every point coordinate by t. On this scaled set the index of an arbitrary spanning tree is exactly
Z_E(tT)=1+t C1(T)+t² C2(T)+R_t(T),
where C1(T) is its unscaled length, C2(T) its unscaled weighted two-matching sum, and R_t is the sum of all matching terms of degrees at least three. All these terms are nonnegative. There are fewer than m^k matchings of size k, with weights bounded by W^k before scaling. Since tmW<1/2,
0≤R_t(T)≤2(tmW)³ = 2t² g/1000 ≤ t²/50.
The bound is uniform across every spanning tree, including those using nonpreferred edges.

Define the ideal threshold z*=1+t C1+t² C2*. Choose a rational Z0 with |Z0−z*|≤t²/100. All constants in z* depend only on n and involve the square roots s,b of positive rationals; binary bisection on rational intervals gives this approximation in polynomial time. In fact Q,W,1/g,1/t are bounded by fixed powers of n, and C1,C2all,A* are bounded by fixed powers of n. Thus O(log n) bits of absolute square-root precision suffice, and all coordinate/threshold numerator and denominator sizes are polynomially bounded. One may choose a dyadic rational threshold rounded on a grid with spacing at most t²/100.

In a yes instance, the selected MST from §3 has index
Z_E(tT)≤z*−t² L/3+t²/50 < Z0,
since L≥200. In a no instance every MST has index at least z*+t² L/3>Z0.

For a non-MST in either instance, nonnegativity of matching coefficients gives Z_E(tT)≥1+t(C1+g). Also A*>0 and C2*≤C2all≤(mW)², regardless of the sign of C2*. Thus
Z_E(tT)−Z0 ≥ tg−t²[(mW)²+1/100]>0.
Indeed t[(mW)²+1/100]≤g/500 because mW≥1. Therefore no non-MST can satisfy the threshold, in either case.

The construction is an explicit polynomial-time many-one reduction from subcubic induced-grid Hamiltonian path to the decision problem asking whether unconstrained Euclidean Hosoya index ≤Z0 for some spanning tree of a rational planar point set. This proves the source §4 NP-hardness question affirmatively, in the plane already. The separation is inverse polynomial in n, and every optimum in these instances is an MST (a non-MST exceeds even the upper uniform MST index, by the same size bound on C2 and R_t). The latter is an optional stronger restriction, not a supplied constraint.

A solver for any ambient dimension d≥2 would solve these planar inputs by adding zero coordinates. There is no statement here for d=1, no claim integer-coordinate hardness (the fine metric scale matters), and no claim about finding optimal noncrossing trees for general point sets. These instances have an optimum that is an ordinary MST, so all such optimum choices are noncrossing in the usual segment sense; this is incidental.

## 5. Why this isn't the prior constrained result

The cited paper's constrained result simultaneously enforces an upper length bound and index bound and starts from PARTITION. Here one threshold alone suffices, and the reduction introduces a new geometric octagonal port cycle. Tiny global length scaling forces ordinary MSTs as a consequence of the objective itself. A separate much larger scale within the pre-scaled instance makes the second matching coefficient detect three occupied ports: the requirement to sacrifice a top edge is precisely what distinguishes a Hamiltonian path from any degree-three spanning tree. The prior degree-three MST result uses a different gadget and explicitly restricts degree, which we do not do.

The polynomial rational margin avoids relying on exact irrational sums in the reduction's input. No assertion of an NP certificate for arbitrary real-weight index comparison or any unproved numerical equality is involved. Both independent cold reviewers reconstructed the shortest cross-edge characterization, all MST tie choices, sacrifice accounting, rational remainder bound and old Hamiltonian-path restriction; no material defect identified.
