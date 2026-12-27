# Sharp planar disjoint scramble constant, including every fixed girth

Two independent internal mathematical/source audits passed, 27 Dec 2026. The original source Proposition 5.7 gives the Cartesian row-path lower bound and Proposition 5.10(4) already proves dsn(C_m□P_n)=min(m,2n), covering the unsubdivided girth-4 lower construction. This prior is credited; the sharp fixed-girth upper constant, triangulated girth-3 and subdivided girth>4 constructions are the distinct companion. This is not the ordinary scramble number: the separate Question7.7 planar ordinary scramble counterexample and sharp Θ(n^(2/3)) show a genuinely different scale. No additional named open conjecture resolution claimed here.

For a fixed integer g≥3, let D_g(n) be the maximum of dsn(G) over all finite simple connected planar graphs on n vertices having girth at least g (forests are allowed with infinite girth). Then
\[
\boxed{D_g(n)=\frac{2}{\sqrt{g-2}}\sqrt n+O_g(1).}\tag{1}
\]
In particular all planar graphs have extremal disjoint scramble number asymptotic to 2 sqrt n; simple bipartite planar graphs have sharp extremal constant sqrt 2. For g=3 the lower constant is realized already by graphs of maximum degree at most six. For g≥4 the lower constant is realized by bipartite graphs when g is even, of maximum degree at most four. For g odd≥5 the girth statement has no bipartiteness restriction. No exact finite-n formula claimed. This is a precise refinement of the source's disjoint-scramble packing bounds, not a claim that the square-root exponent itself was previously unknown.

Source: Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v4 https://arxiv.org/pdf/2311.17342v4, §2.3 defines literal connected components after egg-cuts, §5 Proposition5.4 gives dsn≤sqrt(n Δ), §6.1 partition normalization is explicit. The same-program ordinary planar scramble sharp order and Q6.5 complexity proofs are separate. Eriksson, AIRR Dec5 2026, ARR-2026-7VSD5G2CSW93E8R4, already credits the double-count bound ν·e≤2m for disjoint eggs; this is a prior method. We sharpen the planar edge budget by accounting for a spanning tree inside every connected part, and give matching constructions. No first planar growth-exponent claim.

## 1. Upper bound

Let k=dsn(G). If k≥2 retain precisely k disjoint connected eggs of order at least k, which leaves the hitting number exactly k and cannot decrease separating cut number. Normalize them to a partition of all V(G): while any unused vertex exists, by connectedness some unused vertex is adjacent to an occupied egg and can be added to that egg without destroying connectivity or disjointness. Separating any two enlarged eggs also separates the original eggs, so e does not decrease. This is the normalization in the source arXiv v4 §6.1 lines1056–1065, credited. Denote the partition by E_1,...,E_k.

For each egg E_i, its edge boundary δ(E_i) has size at least k even under the literal two-connected-component definition. Indeed take any other egg E_j, and let C be the component of G−E_i containing all E_j. Since E_i is connected, every other component of G−E_i attaches to E_i (G connected); hence G−C is connected. Deleting δ(C) gives exactly two connected components containing whole E_j and E_i respectively. Moreover δ(C)⊆δ(E_i), proving |δ(E_i)|≥e≥k. This also handles disconnected complements of individual eggs.

Summing over i, each edge between eggs is counted twice, so the number M_cross of such edges satisfies
\[
M_\mathrm{cross}\ge k^2/2.
\]
Every connected part E_i has at least |E_i|−1 internal edges (a spanning tree), hence the total internal edge count ≥n−k. Thus
\[
|E(G)|\ge n-k+k^2/2.\tag{2}
\]
For any connected simple planar graph of girth at least g the usual Euler face bound gives \(|E(G)|\le g n/(g-2)\). The standard stronger \(g(n-2)/(g-2)\) holds when there are cycles and face boundaries of a planar embedding have cycle length at least g (bridges can only increase boundary walk lengths); the weaker bound stated here also covers trees and tiny orders directly. One can obtain it by peeling bridges to cyclic pieces, applying Euler to each cyclic block and adding bridges. Combining with (2) yields \(k^2\le4n/(g-2)+2k\), so
\(k\le1+\sqrt{1+4n/(g-2)}\).
Case k=1 is immediate. For g=3, n≥3, m≤3n−6 gives the slightly sharper explicit \(k\le1+\sqrt{4n-11}\). This proves the upper half of (1).

## 2. Matching g=3 construction (triangular annulus)

Choose any even k≥4 and integer \(r=\lceil(k+2)/4\rceil\ge2\). Use the cylindrical grid \(C_k\square P_r\): vertices (i,j) for i∈Z/kZ, j∈[r], with radial edges (i,j)-(i,j+1) and circumferential edges (i,j)-(i+1,j). Embed it on a planar annulus with concentric polygon layers and radial columns. Each quadrilateral between columns i,i+1 and layers j,j+1 gets one diagonal:
- if representative i∈{0,...,k−1} is even, add (i,j)-(i+1,j+1);
- if i odd, add (i,j+1)-(i+1,j).
Distinct quadrilaterals have disjoint interiors. This is a simple planar graph, maximum degree ≤6; k even ensures diagonal orientations alternate consistently around the whole annulus. The k eggs are the full radial columns, pairwise disjoint connected.

For any two distinct columns, the oriented cycle splits into two disjoint arcs between them. On each arc, oriented in the increasing-column direction (one runs from first egg to second, the other reverse), construct r edge-disjoint paths following the horizontal same-j edges for each row j. Also construct r−1 diagonal-only paths: if the first strip is even start at rows 1,...,r−1, otherwise start at rows 2,...,r; move +1 in j on even strip and −1 in j on odd strip. Alternation ensures the path stays in [r] throughout, starting rows remain distinct after each step, and every strip uses distinct diagonal edges. These r−1 paths are pairwise edge-disjoint and share no edge with horizontal paths; sharing vertices is harmless. The two cycle arcs use disjoint strips, so altogether there are 2[r+(r−1)]=4r−2 edge-disjoint paths between the two full-column eggs. Any edge-cut separating them blocks every path. With r chosen, 4r−2≥k. Hence the disjoint scramble has order k. Its n_k=kr=k²/4+O(k) vertices prove sharp leading constant 2.

## 3. Matching every fixed g≥4 by controlled radial subdivisions

Choose any even k≥max(4,g) and r=k/2. Use the same planar cylindrical grid \(C_k\square P_r\) but without diagonals. Let
\[
a=\lfloor(g-2)/2\rfloor,\qquad b=\lceil(g-2)/2\rceil.
\]
Both are positive, a+b=g−2. Replace each radial edge in even-index column by a path of edge length a, in odd-index column by length b; the new interiors are private. No horizontal edges subdivided. This preserves simplicity and planarity. Full-column eggs now include all of their radial-subdivision vertices, are connected, and partition V(G). The number of vertices is
\[
n_k=k+\frac{k}{2}(a+b)(r-1)
=k+\frac{g-2}{2}k(k/2-1)=\frac{g-2}{4}k^2+O_g(k).
\]
The maximum degree is at most 4. For g even, a=b and the entire graph is bipartite: all horizontal cycle edges alternate as k even; choose row coloring offsets to agree with the common radial path parity, and alternate colors on subdivisions.

Any two distinct column eggs are joined by r horizontal row paths on each of the two cycle arcs, giving 2r=k edge-disjoint paths (two arcs use disjoint strips, each row uses distinct edges). Hence their edge-cut number ≥k and disjoint scramble order exactly k.

Check the girth rather than just facial sizes. A simple cycle either avoids all radial edges and then is a whole horizontal cycle of length k≥g, or uses entire radial subdivided segments (interiors degree2). Each traversed radial segment changes the underlying layer index by ±1, so their number is positive even. At least two horizontal edges are needed: with none cycle is in one column path, with exactly one it cannot return to original column. If it uses at least four radial segments then its length ≥4a+2≥g: for g=4 equality lower bound is 6≥4, for even g=2a+2 this clear, for odd g=2a+3 with a≥1 likewise. If it uses exactly two radial segments, they join the same pair of adjacent underlying layers in different columns (same column would repeat the same path, impossible in simple cycle). Two horizontal portions each connect these columns, one on each layer. If column parity differs the radial lengths sum a+b=g−2, and at least two horizontal edges give length≥g. If parities agree, distinct columns of even k with same parity have circular distance ≥2, so those two horizontal portions together use at least four edges. Radial lengths sum at least2a, total ≥2a+4≥g. All cases yield girth≥g. There is in fact a length-g quadrilateral boundary between adjacent columns and adjacent underlying layers, but only the lower girth is needed. This proves the desired matching class for all g≥4.

## 4. All orders, subclasses and prior scope

For either construction the sequence over sufficiently large even k has n_k=(g−2)k²/4+O_g(k), grows monotonically, and increments n_{k+2}−n_k=O_g(k). For arbitrary large n take the largest eligible even k with n_k≤n; then n<n_{k+2}, so k=2 sqrt(n/(g−2))+O_g(1). Add n−n_k pendant vertices, preserving simplicity, planarity, connectedness and girth. Old eggs and their path witnesses remain, so dsn≥k. If maximum degree claim desired on all n rather than construction subsequence, attach all additional vertices along one pendant path at a boundary vertex of degree ≤5 (g=3) or ≤3 (g≥4), keeping max degree within 6 or 4 respectively; no effect on cuts between old eggs. For g even the parity-preserving radial construction and pendant path give bipartite graphs of the same girth. In particular g4 attains the sharp bipartite planar constant sqrt2, since any simple planar bipartite graph has girth at least4. For g3, one may also extend to maximal planar on same vertex set without destroying old eggs/paths, hence constant2 holds also in maximal planar class (no simultaneous max-degree-six claim under triangulation).

The primary source provides the general max-degree disjoint scramble estimate and partition-normalization trick. Eriksson's AIRR paper gives generic edge budget via disjoint eggs; planar edge count then gives square-root order immediately. Our candidate contribution is the sharp leading coefficient (all fixed g), using internal-tree expenditure and explicit alternating annular edge-path constructions. Current direct source/author/keyword and live repository searches returned the general prior disjoint bounds and ordinary separate planar extremal work, no matching sharp constant theorem. No exhaustive priority certification. No separate original conjecture solve count; same CDKMS program. No GitHub edits or external claims.
