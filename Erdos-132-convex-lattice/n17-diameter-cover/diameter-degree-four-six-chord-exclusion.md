# At most five anchor chord lengths at a degree-four diameter vertex in the seventeen-point case

**Theorem (six-chord exclusion).** Let \(S\) be a planar set of seventeen points determining at most eight distinct distances. Suppose its diameter graph \(G\) has vertex-cover number at least four. For every degree-four diameter vertex \(O\), the six distances among the four diameter neighbors of \(O\) include a repetition. In the ordered short-arc coordinates of these neighbors, with successive positive gaps \(x,y,z\), at least one of the conditions
\[
 x=y,\qquad y=z,\qquad x=z,\qquad x=y+z,\qquad z=x+y
\]
holds. In particular the six-chord branch is excluded from the degree-four residual; the three-, four-, and five-chord cases and the lower diameter-degree cases are separate.

## Proof

The [degree-four structure lemma](diameter-degree-four-structure.md) puts the four neighbors \(A_0,A_1,A_2,A_3\) on a unit arc of span \(\delta<\pi/3\). It also shows that \(H=G-O\) is bipartite and \(\tau(H)=\tau(G)-1\ge3\). By König's theorem \(H\) has a three-edge matching. Each edge of \(H\) incident with an anchor meets one of \(A_0,A_3\); the two interior anchors have no incident edge in \(H\). Therefore at least one of the three matched edges has both endpoints outside the five-point star. Such an edge \(PQ\) is a true crossing, and the lists of its distances to the anchors are strictly monotone in opposite directions. Each endpoint can have a diameter incidence with an anchor only at its far slot.

Suppose now the four anchors have six distinct chord lengths. They and the diameter furnish seven distinct distances, so at most one further distance is available to \(PQ\) and all other vertices. The [all-contact elimination](diameter-degree-four-d6-contact-free-forest.md) proves that any such crossing has zero extreme contacts. We now exhaust the zero-contact possibilities:

| Novel incidences in the two anchor lists | Exclusion |
|---|---|
| Neither endpoint reveals novel | [All-old exclusion](diameter-degree-four-d6-all-old.md) |
| Exactly one endpoint reveals novel | [Sole reveal](diameter-degree-four-d6-zero-contact-sole-reveal.md), all four slots |
| Both reveal novel at the same anchor | [Same-anchor double reveal](diameter-degree-four-d6-zero-contact-double-same.md) |
| Both reveal at distinct extremes | [Opposite-extremes double reveal](diameter-degree-four-d6-zero-contact-double-opposite-extremes.md), both near or both far |
| Both reveal at distinct interiors | [Distinct-interior double reveal](diameter-degree-four-d6-zero-contact-double-distinct-interior.md) |
| One extreme and one interior reveal | [Mixed double reveal](diameter-degree-four-d6-zero-contact-double-mixed.md), near and far, both interior slots |

These cases are exhaustive because strict monotonicity permits at most one occurrence of the novel label in each list. All produce a contradiction, yet the true crossing is forced by the matching. Thus not all six anchor chords can have distinct lengths.

Finally, on the short arc chord length is a strictly increasing function of angular difference, and the six angular differences are \(x,y,z,x+y,y+z,\delta\). Positivity makes \(\delta\) unique. The two adjacent sums coincide exactly if \(x=z\); either sum can coincide with a single gap only when it equals the third gap not used in that sum. A repetition among single gaps gives \(x=y\), \(y=z\) or \(x=z\). This proves the displayed list. \(\square\)

## Replay overview

The five new zero-contact packets cover 3,153 projected strict profiles beyond the earlier all-old case, grouped in the separate orientation convention for each packet. Of these, 866 are eliminated by radius/order conditions, 386 by the already proved symmetric-support theorem, and 1,901 by directed exact checks. The latter require 2,217 radius branches and 156,616 cells. The individual replay files and the reasons for rejecting each type of cell are given in the linked packets. This theorem uses neither a multiplicity-at-most-ten assumption nor a claim about the topology of the surviving lower-chord diameter graphs.
