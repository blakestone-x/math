# At most four neighbor chord lengths at a degree-four diameter vertex

**Theorem (remaining angular shapes at seventeen points).** Let \(S\) be a seventeen-point planar set with at most eight distances, whose diameter graph \(G\) has vertex-cover number at least four. If \(O\) is a degree-four diameter vertex, its four unit neighbors determine at most four distinct chord lengths amongst themselves. Equivalently the three successive positive gaps on their short arc have, up to reversal, one of the following forms:
\[
 (a,a,a),\qquad (a,b,a)\ \text{with }b<a,\qquad
 (a,b,a)\ \text{with }b>a,\qquad (a,a,2a).
\]
Every degree-four six- and five-chord regime is excluded; the four displayed angular regimes and the lower-degree cases remain open here.

## Proof

The [degree-four structure lemma](diameter-degree-four-structure.md) puts the diameter neighbors on a unit arc of span less than \(\pi/3\), and makes \(H=G-O\) bipartite with \(\tau(H)=\tau(G)-1\ge3\). By König's theorem \(H\) has a three-edge matching. Only the two extreme anchors have incident edges in \(H\), so at least one matched edge has both endpoints off the star. This is a true crossing.

The [six-chord theorem](diameter-degree-four-six-chord-exclusion.md), followed by the [sum-chamber elimination](diameter-degree-four-repeated-angular-gap.md), rules out all configurations with three distinct gaps when \(O\) has at least five chord lengths. For exactly five chord lengths, the two equal gaps are adjacent, because equal first and last gaps also make the two adjacent sums coincide. Up to reversal write \((a,a,z)\). The [long-gap result](diameter-degree-four-six-remaining-chambers.md) excludes \(z>2a\), and the [intermediate result](diameter-degree-four-five-remaining-chambers.md) excludes \(a<z<2a\). The equalities \(z=a,2a\) produce fewer than five chords, so only \(0<z<a\) would be possible.

In that last regime the [short-gap palette lemma](d5-equal-short/two-novel-necessary.md) forces both distinct novel lengths to be revealed on a true crossing, and the [all-contact short-gap proof](d5-equal-short/all-contacts.md) excludes every contact flag. This contradicts the true crossing forced by the matching. Hence there are at most four chord lengths. The four displayed gap types are the cases with at most four distinct values among \(x,y,z,x+y,y+z,x+y+z\) in the [short-arc classification](diameter-degree-four-structure.md#3-exactly-fourteen-ordered-angular-regimes).

The final five-chord proof uses 1,866 exact short-gap fill profiles and 102,226 directed interval cells, plus the independent old/single/duplicate-novel palette check. No step of the argument assumes an upper cutoff on diameter multiplicity.
