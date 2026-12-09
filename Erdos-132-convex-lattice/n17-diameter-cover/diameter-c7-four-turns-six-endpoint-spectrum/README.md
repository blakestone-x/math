# Four turn labels cannot fit into a six-distance seven-cycle

**Proposition.** Suppose seven points form a cycle of diameter edges in a planar set. If these seven points determine at most six distances, their seven turn deficits take **at most three distinct values**. In particular, a hypothetical 17-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with exactly seven diameter endpoints determines at least seven distances already on those endpoints, after applying the existing exclusions of at most three turn deficits.

The exact finite filter uses the permitted order-seven distance-pattern list from [Amit–Claude v3, Proposition 5](https://hexagonmath.org/2610.00534v3) at its [pinned source/data revision](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/certificates/L7.json). It does not assume all entries are realizable. Three rows fail elementary strict chord comparisons, and one fails an exact saturated Gram identity.

## 1. Order and label constraints

The seven vertices are strict hull vertices. Their diameter graph restricted to the cycle vertices has no additional edges, since a planar diameter graph has at most one cycle (Amit–Claude, Lemma 8), or by the [projective support arc argument](../diameter-cyclic-eight-nine-endpoint-spectrum/README.md). Two disjoint diameter edges cross properly.

In convex hull order \(v_0,\ldots,v_6\), a diameter cycle is the step-three star: for any cycle edge remove its endpoints and look at the five remaining vertices along their cycle path. Consecutive vertices on that path are on opposite sides of the removed diameter, since their edge crosses it. Thus the two sides have respectively two and three remaining vertices; the removed edge links positions three or four apart in hull order. All cycle vertices have degree two in the cycle, so both such steps occur. See also the [odd-trunk proof](../diameter-odd-trunk-two-deficits.md). Consequently if \(w_0,\ldots,w_6\) is a chosen traversal of the cycle (either orientation), one cyclic hull order is \(w_{5j\bmod7}\), because \(3\cdot5\equiv1\pmod7\).

The number of distinct turn-deficit angles equals the number of distinct hull-side lengths. The spokes at \(v_i\) go to \(v_{i+3}\) and \(v_{i+4}\), and the side between those two endpoints has length \(2D_{\rm len}\sin(\theta_i/2)\) for diameter length \(D_{\rm len}\). Here \(\theta_i\in(0,\pi/3]\) by the diameter bound, so the relation is strictly increasing.

For every \(i\) there is a strict comparison
\[
 |v_i-v_{i+1}| < |v_i-v_{i+2}|.
\]
Indeed \(v_{i+5}\) is at equal (diameter) distances from \(v_{i+1},v_{i+2}\). Thus the perpendicular bisector of their hull side meets the convex polygon along the segment from that side's midpoint to \(v_{i+5}\). The midpoint lies in the interior of that side and \(v_{i+5}\) is extreme, so the segment is the entire intersection with the line. Vertex \(v_i\) belongs to the same side of the line as \(v_{i+1}\), by the cyclic boundary order. This proves the inequality. This is also the seven-vertex instance of the monotonic comparison in Amit–Claude's proof of Lemma 11.

## 2. The four rows

The verifier reads all 4,667 patterns in `L7.json`, whose coverage of at most six distances is the cited proposition. It tests every color for a whole 7-cycle, follows that cycle, and records the words \(L_i,D_i\) of side and offset-two colors in hull order. The 48 candidate colors across 46 patterns have numbers of side colors \(1,2,3,4\) in counts \(3,15,26,4\); no color has five or more. The cases with four side colors are:

| Pattern index | Cycle color | Hull sides | Offset-two chords |
|---:|---:|:---|:---|
|3352|3|0 2 4 5 5 4 2|1 0 2 1 2 0 1|
|3538|2|0 1 4 3 3 3 1|3 4 5 4 5 1 1|
|3541|1|0 5 4 4 4 2 2|2 3 5 3 2 3 4|
|4343|4|3 5 5 1 2 2 2|0 2 2 2 3 1 2|

Color numbers are identifiers, not ranks. In the last three rows the strict relations \(L_i<D_i\), interpreted on squared lengths, give respectively \(1<1\), \(2<4<2\), and \(1<2<1\). They are impossible.

For 3352, let the six distinct squared lengths be \(x_0,\ldots,x_5\), and normalize \(x_0=1\). For the squared distance matrix \(M\) dictated by its pattern, twice the Gram matrix based at vertex 0 has entries \(M_{0i}+M_{0j}-M_{ij}\) for \(i,j=1,\ldots,6\). In any planar realization its \(3\times3\) principal minors vanish. All \(x_j\) are nonzero and distinct, so
\[
 P=\prod_{j=1}^5 x_j\prod_{0\le i<j\le5}(x_i-x_j)
\]
is nonzero and an auxiliary variable \(w=1/P\) exists. Work over the rationals, first replacing the minors by a Gröbner basis \(G\) and reducing \(P\) modulo \(G\) (leaving its value unchanged on the common zero set), then taking a Gröbner basis with the auxiliary equation \(wP-1=0\). The remainder of \(4x_3-1\) is exactly zero. Thus the required diameter color 3 has \(x_3=1/4<x_0\), a contradiction. These are necessary polynomial equations even for degenerate planar placements; positivity is not assumed in the ideal calculation, only the nonzero/distinct saturation from the pattern.

## 3. The seventeen-point consequence

When \(|E|=7\), the cover number at least four excludes a forest by Kőnig's theorem, and excludes a diameter graph with a cycle and leaves by the \( \lceil |E|/2\rceil\) independent-set bound of Amit–Claude's Lemma 8(3). Thus the graph is exactly the seven-cycle, of maximum degree two. The at-most-two-deficit theorem makes that trunk regular, and the [regular heptagon result](../diameter-regular-seven.md) excludes it. The [three-deficit word classification](../c7-three-deficit-word-reduction.md) leaves six words, excluded by the [seven-formal-label check](../c7-three-deficit-seven-label-exclusion.md) (degree at most three is automatic here) and the [eight-formal-label check](../c7-three-deficit-eight-label-exclusion.md). The present proposition removes every remaining possibility with at most six endpoint distances. It does not remove seven- or eight-distance endpoint sets.

## Replay

Run `python verify.py /path/to/planar-distance-sets/seven-distances/certificates/L7.json` using the pinned revision. The verifier checks its Git blob identity, uses a direct color-to-cycle scan, and performs the one exact ideal calculation with SymPy. It requires no file from the other project beyond the published pattern list.
