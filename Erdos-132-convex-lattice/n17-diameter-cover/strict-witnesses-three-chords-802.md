# Strict short witnesses in the ten-edge, three-isolated-chord case

Use the 17-point Erdős #132 residual of [batch 785](isolated-d-chord-seam-785.md): normalized diameter \(1\), second-largest distance \(d\), one nontrivial subcubic diameter tree. Suppose it has ten edges, and the graph of isolated \(d\)-chords has three nonempty components. Then **at most five \(d\)-pairs are closed-strip double normals**. At least **13** distinct \(d\)-pairs consequently have strict short witnesses, using at least **seven distinct** short pairs. No entire 17-point case is resolved.

## Closed-strip pairs on the hull

The connected diameter tree uses 11 active vertices. Each isolated chord component needs at least two isolated vertices, so all six remaining vertices belong to three single-edge components. The ten diameter edges and three isolated chords are strict double normals by batch 785, equivalently their endpoints are unique projection extrema along their directions. All 17 vertices are therefore strict hull vertices.

Call a pair closed-strip if all other points project into its closed segment. Two disjoint closed-strip pairs either cross or are opposite sides of a rectangle: when the segments do not cross, their four hull endpoints form a convex quadrilateral with the pairs as opposite sides, and the two strip conditions make all four interior angles at most \(\pi/2\). Thus each angle is \(\pi/2\). In particular a closed-strip pair crosses every disjoint **strict** double normal.

Using the two banks of batch 785, write the cyclic order
\[
 A_1,\ldots,A_p,\ X_1,X_2,X_3,\ B_1,\ldots,B_q,\ Y_1,Y_2,Y_3,
\]
where \(X_iY_i\) are the three isolated \(d\)-chords. In-band indexing follows cyclic order on both banks. An active–active closed-strip \(d\)-pair cannot join vertices of the same bank, since it must cross every isolated chord. If its endpoints are in opposite banks, add it to the diameter tree. Any disjoint edges of this enlarged two-bank graph cross, because at most one edge is not a strict double normal. Crossing means the bank indices agree in order, so whenever \(i<i'\), every \(B\)-neighbor index of \(A_i\) is at most every \(B\)-neighbor index of \(A_{i'}\). Such a graph is acyclic: a cycle's first \(A\)-vertex has cycle neighbors \(B_j,B_k\) with \(j<k\), and \(B_j\)'s other cycle neighbor violates the order. But adding an edge to the tree on its active vertices creates a cycle. No such closed-strip \(d\)-pair exists.

For an active–isolated candidate, crossing both disjoint isolated chords forces the type \(X_3A_i\), \(X_1B_j\), \(Y_3B_j\), or \(Y_1A_i\). For example \(X_k A_i\) crosses \(X_\ell Y_\ell\) exactly when \(\ell<k\), so \(k=3\). The unit-edge crossing rule then fixes the active endpoint. For \(X_3A_i\), every other \(A\)-vertex must lie on the cyclic arc from \(A_i\) to \(X_3\): its unit neighbor is in bank \(B\), on the other arc. Thus \(i=1\). For \(X_1B_j\), the arc from \(X_1\) to \(B_j\) must contain every other \(B\)-vertex, giving \(j=q\). Interchanging banks and gaps gives the other two. The four candidates are
\[
 A_1X_3,\quad X_1B_q,\quad B_1Y_3,\quad Y_1A_p.
\]
The first and third are disjoint and do not cross, hence could coexist as closed-strip pairs only in a rectangle. The isolated chord \(X_3Y_3\) would be a diagonal of that rectangle, but has length \(d\), equal to a side, a contradiction. The second and fourth are excluded together by \(X_1Y_1\) in the same way. At most two candidates survive, besides the three isolated chords.

## Strict witnesses and aperture

At least 18 pairs have length \(d\) in this residual. For any such pair not closed-strip, an outside point \(P\) beyond one endpoint \(U\) satisfies \(|VP|^2>d^2+|UP|^2\) for the other endpoint \(V\); hence \(|VP|=1\) and the short witness \(|UP|^2<1-d^2\), as in [batch 781](double-normal-witness-781.md). This gives at least \(18-5=13\) witnessed \(d\)-pairs. Each short pair witnesses at most two by [batch 783](witness-capacity-783.md), giving at least seven distinct strict short pairs. Any doubled witness is mixed: the same-orientation case would put one hull vertex strictly inside a triangle, since \(d>\sqrt3/2\) by batch 785's ten-edge bound.

One may refine the count if the number \(X\) of active–isolated \(d\)-pairs is known. At least \(\max(0,X-2)\) of them need strict witnesses, and each such witness uses that isolated vertex as the nonunit endpoint of its short pair. Neither mixed doubling (both short endpoints would be active) nor same-orientation doubling is available. The active–active witnessed pairs need separate short pairs having both endpoints active, at least \(\lceil\max(0,15-X)/2\rceil\) of them. This sum is an additional lower bound.

Independently, every ten-edge staircase in that residual has full aperture
\[
 T>\frac{33}{20}+G+\max(2G,Q),\qquad
 G=2\arcsin(s/2),\quad Q=2\arccos((1+d)/2),
\]
where \(s\) is the minimum distance. The first seven consecutive edges are connected and span more than \(33/20\) by [batch 776](../../notes/Fathom-proof-batch-2026-12-09-776utc.md). Each remaining gap costs at least \(G\). The terminal three bank moves contain a switch, since there are no runs of three identical moves. A two-gap interval across that switch costs at least \(Q\), since its two crossed lengths total at most \(1+d\) by the [staircase crossing rule](third-distance-781.md). The third gap costs at least \(G\). If either end's three-gap word alternates, retain the seven edges at the other end and use two switches in the three-gap word; both crossed lengths are at most \(d\), giving the additional bound \(T>33/20+2\arccos d\). The strongest applicable lower bound on \(T\) can replace \(33/20\) in the full seam of [batch 801](isolated-aperture-gap-801.md).
