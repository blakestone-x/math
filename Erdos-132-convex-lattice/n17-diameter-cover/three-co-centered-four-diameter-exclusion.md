# Three co-centered diameter pairs in the four-edge matching branch

**Theorem.** A 17-point counterexample to Erdős–Pach #132 whose diameter graph consists of exactly four disjoint edges cannot have three of those edges with the same midpoint.

Normalize the diameter to 2 and move the common midpoint to the origin. The three unit-radius axes are distinct. If the fourth diameter has the same midpoint, all eight diameter endpoints are cocircular, contradicting the [eight-cocircular exclusion](eight-circle-reductions.md). Thus it has a different midpoint. At least one of its endpoints is strictly outside the unit circle, since two points in the closed unit disk can be at distance 2 only if they are antipodal on its boundary. No cross pair from its endpoints to an anchor is a diameter, because the four disjoint edges are the entire diameter graph.

For each of the three unordered pairs of anchor axes, let \(q=|u\cdot v|\) for their unit direction vectors. Their cross squared lengths are \(2+2q\) and \(2-2q\). Thus the old squared palette consists of the diameter square 4, those two values for each distinct positive \(q\), and the square 2 if some \(q\) vanishes. All the following cases are disjoint and exhaustive.

| Old levels | Core shape | Exclusion |
| --- | --- | --- |
| Seven | Three distinct positive \(q\)'s | The [seven-old anchor result](../erdos132-six-circle-antipodal-seven-chord-sharp.md) allows at most two points outside the circle; 17 points would then include at least eight cocircular points. |
| Six | A perpendicular pair, with the third direction not a bisector | [No displaced mate](perpendicular-triple-midpoint-fourth-diameter/README.md). |
| Five | Exactly two distinct positive \(q\)'s, and no zero | The outside endpoint has either [no old radius](symmetric-triple-all-new-vertical-endpoint/README.md), [at least three old incidences](symmetric-triple-three-old-incidences/README.md), [two distinct old radii among two old incidences](symmetric-triple-distinct-two-old/README.md), or [one distinct old radius](symmetric-triple-one-distinct-old/README.md). These cover all possible occurrences. |
| Four | A perpendicular pair and a third direction on an axis bisector | [No displaced fourth diameter](perpendicular-bisector-triple-fourth-diameter/README.md). |
| Three | The three projective directions equally spaced, giving a regular hexagon | [Regular-hexagon exclusion](regular-hexagon-triple-displaced-fourth/README.md). |

For completeness, in the five-level row the two equal positive absolute dot products share an axis. Select the signs of the other two directions so that both make the smaller angle with the shared direction. As the two axes are distinct, they lie on opposite sides of the shared direction, giving the reflected form \((1,0),(c,d),(c,-d)\) in those proofs. The degenerate \(c\) values corresponding to the other rows are excluded from that reflected five-level domain. In the three-level row, all three shorter distances between directions on the projective circle agree. The three cyclic gaps are then all \( \pi/3\): if any gap is at least \( \pi/2\), the other two shorter gaps would have to equal the common distance and sum to it, a contradiction. This gives the regular hexagon after taking both endpoints of each axis.

This aggregate excludes the three-co-centered branch only. Other midpoint distributions for four disjoint diameters, and other diameter forests, remain open.
