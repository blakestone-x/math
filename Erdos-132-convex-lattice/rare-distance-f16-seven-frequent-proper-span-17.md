# Seven frequent roots require a full binary residue span

**Reduction.** In the split dyadic real-quartic setting for a hypothetical 17-point Erdős–Pach #132 counterexample, suppose all seven frequent colors are root and the only deeper color is the diameter. The active root norm residues must span \(\mathbb F_{16}\) over \(\mathbb F_2\). With the [trace-one exclusion](rare-distance-f16-seven-frequent-trace-face-17.md), they therefore number at least five. This still leaves full-span palettes of five, six or seven residues, and it does not address the separate case with the diameter at root.

## 1. A proper span would give one of 184 binary subspaces

Write \(q(x,y)=xy\) on the normalized split digit coordinates. By the [diameter rook argument](rare-distance-f16-seven-frequent-trace-face-17.md), every axis holds at most three points and each site at most two, so at least nine sites are occupied. Translate one occupied site to zero. If the norm residues have proper binary span, there is a nonzero trace functional vanishing on them, and a scalar change of one coordinate makes it the ordinary binary trace. Thus \(Q(x,y)=\operatorname{Tr}(xy)\) vanishes on each occupied site and on each difference of occupied sites, including deeper pairs. Its polar form
\[
 B((x,y),(x',y'))=\operatorname{Tr}(xy'+x'y)
\]
vanishes on the binary span \(W\) of the occupied sites, and \(Q\) does likewise. The form \(B\) is nondegenerate, so \(\dim_{\mathbb F_2} W\le4\); nine sites force equality. Both coordinate images have dimension at least three, since any axis with at most four distinct digits would hold at most \(4\cdot3=12\) points.

Let \(X\) be the first coordinate image, of dimension \(k=3\) or 4. The kernel of the projection on \(W\) is \(\{0\}\times Y\), where \(Y=X^\perp\) under the binary trace pairing: inclusion follows from \(B|_W=0\), and both sides have dimension \(4-k\). For any basis \(x_1,\ldots,x_k\) of \(X\), choose lifts \((x_i,y_i)\) in \(W\). The matrix \(C_{ij}=\operatorname{Tr}(x_i y_j)\) is alternating (symmetric with diagonal zero) by \(B|_W=Q|_W=0\). Conversely for a fixed alternating \(C\), each \(y_j\) can be found by the trace equations, unique modulo \(Y\); those lifts and \(\{0\}\times Y\) give a unique \(W\). There are 15 choices of dimension-three \(X\), each with 8 alternating matrices, and one dimension-four \(X\) with 64 alternating matrices: 184 subspaces. All coordinates are exact in \(\mathbb F_2[Z]/(Z^4+Z+1)\).

For every nonzero \(v\in W\), the occupied site set \(S\) intersects its translate \(S+v\) because both have more than eight elements in \(W\) of size 16. Hence **every nonzero value \(q(v)\) attained by \(W\)** is an active root residue. For a residue \(r\ne0\), use the Cayley graph on \(W\) whose neighbor differences are
\[
          L_r=\{v\in W:q(v)=r\}.
\]
Write \(g_r=|L_r|\). Its weighted pair count is \(E_r=w^\mathsf T M_r w/2\), where \(M_r\) is its adjacency matrix and \(w\in\{0,1,2\}^{16}\) its physical populations. We always have \(\|w\|^2\le33\). Since the graph is \(g_r\)-regular, \(2E_r\le g_r\|w\|^2\) by \(2 w_i w_j\le w_i^2+w_j^2\) on each graph edge. Consequently \(g_r=1\) is impossible: it is an active residue with at most 16 pairs, below 18 required for even one frequent color.

## 2. Exact fiber census

The [standalone verifier](verify_f16_seven_frequent_proper_span_17.js) enumerates those 184 spaces by the preceding parameterization, rejects a second projection of dimension below three, and checks their complete lists of difference fibers. Exactly 133 spaces pass the axis test, and 120 of those have a forbidden singleton fiber. The other 13 spaces all have \(q(v)\ne0\) for every \(v\ne0\), so differing sites never share a coarse axis: all the diameters are within doubled sites. Their nonzero fibers have these types:

| Spaces | Fiber sizes | Verified additional data |
|---:|---|---|
| 3 | \(5,5,5\) | Nonconstant Cayley eigenvalues in \(\{-3,1\}\) for each fiber |
| 10 | \(3,3,3,6\) | Each size-three fiber is a two-dimensional binary plane minus zero; the size-six fiber is the disjoint union of the nonzero parts of two such planes |

The exact eigenvalue check uses the 16 additive characters of the chosen binary coordinates on \(W\), \(v\mapsto(-1)^{c\cdot v}\). They form an orthogonal real basis, and the eigenvalue is the sum of the character on the fiber. The first row therefore gives the same count as the [norm graph computation](rare-distance-f16-seven-frequent-three-residues-17.md): \(2E_r\le33+4\cdot17^2/16<106\) for each residue, so \(E_r\le52\) and at most two actual frequent colors per residue. Three residues cannot hold seven colors.

## 3. The four-fiber type cannot realize a mono six-generator graph

In any of the ten spaces of the second type, each size-three residue graph is the disjoint union of four copies of the complete graph on four sites (cosets of its binary plane). Its weighted degree estimate is \(2E_r\le3\cdot33=99\), so it can carry at most two frequent colors.

If such a residue were monochromatic of squared color \(s^2\), each of its complete blocks would contribute at most its own physical population in root edges. To see this, four mutually adjacent occupied sites would give four planar equidistant points. Three occupied sites must all be singleton: a doubled site with two singletons would give both twins at distance \(s\) from the two singleton points separated by \(s\). The twin squared gap is then \(3s^2\) by the two circle intersections, which has the same valuation as \(s^2\) and cannot be deeper. Three singleton sites give three edges. For two occupied sites, both cannot be doubled: four equal cross gaps between two equal diameter chords force common midpoint and perpendicularity, hence a square, [already ruled out](rare-distance-f16-six-root-with-diameter-17.md). So two occupied sites give at most two edges, and zero or one occupied site gives none. Summing over the blocks gives at most 17 edges, not enough for a frequent monochrome residue. Thus every size-three residue carries exactly two colors.

The remaining size-six residue therefore carries exactly one frequent color. Its two binary planes intersect trivially and span \(W\); representing \(W\) as their direct sum makes its Cayley graph precisely the \(4\times4\) rook graph (rows and columns of these new coordinates, not the original split axes). No two doubled sites can be adjacent in this monochrome graph, by the same square obstruction. So the doubled sites form a matching in the \(4\times4\) rook graph; there are at most four. All diameter edges occur inside doubled sites in this space, and there are at least four diameter edges, so the matching has exactly four doubled sites and meets every row and column. The remaining nine singleton sites each have a doubled neighbor in its row and another, distinct doubled neighbor in its column. This makes 18 incidences from singleton to doubled sites. A doubled site cannot have three singleton neighbors in a monochrome residue, because two fixed same-radius circle centers give at most two intersections. Thus the four doubled sites have at most eight such incidences. This final contradiction excludes the four-fiber type.

Every proper span has now been ruled out. A four-element residue palette that spans the binary space of dimension four would be a basis, so some binary linear functional would equal one on all four basis elements, violating the trace-one exclusion. Thus any surviving palette has full binary span and at least five residues.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_f16_seven_frequent_proper_span_17.js
