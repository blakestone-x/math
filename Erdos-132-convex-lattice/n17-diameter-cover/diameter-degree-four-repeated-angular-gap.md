# A repeated angular gap at every degree-four diameter vertex in the seventeen-point residual

**Theorem (degree-four angular reduction).** Let \(S\) be a seventeen-point planar set determining at most eight distances. Suppose its diameter graph has vertex-cover number at least four. For every degree-four diameter vertex \(O\), the three successive angular gaps \(x,y,z\) of its four diameter neighbors on their short arc obey
\[
 x=y\quad\text{or}\quad y=z\quad\text{or}\quad x=z.
\]
In particular a five-chord degree-four vertex must have **two equal adjacent gaps**, not three distinct gaps in either sum relation. Together with the earlier six-chord theorem, this leaves seven short-arc regimes up to reversal of the original fourteen. The full seventeen-point question and other chord regimes remain open.

## Proof

As in the [degree-four crossing setup](diameter-degree-four-structure.md), the four diameter neighbors of \(O\) sit on a short unit arc of span \(\delta<\pi/3\). The bipartite graph \(H=G-O\) has cover number at least three, hence a three-edge matching. At most two of its edges touch the extreme anchors, the only anchors incident in \(H\). Therefore there is a true crossing \(PQ\) with both endpoints off the star.

If the three gaps were distinct, the [six-chord exclusion](diameter-degree-four-six-chord-exclusion.md) would force \(z=x+y\) or \(x=y+z\). Indeed, the only possible remaining collision among \(x,y,z,x+y,y+z,x+y+z\) is a sum of the two shorter positive gaps with the third. With distinct gaps this gives exactly five chords. Reflect so \(z=x+y\), with \(x\ne y\).

By the [necessary-two-novel lemma](d5-sum/two-novel-necessary.md), the crossing reveals both novel distances in that chamber. The [zero- and one-contact exclusion](d5-sum/zero-one-contacts.md) and the [two-contact exclusion](d5-sum/two-contacts.md) rule out every contact flag, contradicting the matching. Thus two of the three gaps are equal. If the vertex has exactly five chords, the equality \(x=z\) is impossible because it makes both \(x=z\) and \(x+y=y+z\) collide, leaving at most four values.

There are no six-chord regimes left. In the five-chord list of the [original short-arc classification](diameter-degree-four-structure.md#3-exactly-fourteen-ordered-angular-regimes), this removes the two strict orders within the sum chamber, leaving the three adjacent-equal-gap regimes. The lower-chord cases are untouched: one three-chord regime and three four-chord regimes remain, for seven total.

## Sum-chamber proof ingredients

The proof first excludes the old-only support by an elementary strict-contraction enumeration and a rotor inequality. Exact independent support tests cover the two ways just one distinct novel length can be revealed. Both-novel support geometry uses the oriented two-circle root for each endpoint, so no fully known paired anchor is needed. The contact-flag interval checks treat 1,008 exact zero-contact profiles in 26,526 cells, 532 exact one-contact profiles in 35,706 cells, and 182 exact two-contact profiles in 9,946 cells. The Gram certificates used near phase boundaries are replayed alongside their geometric hypotheses. Neither the chord-collision theorem nor this use of the matching requires a cutoff on the total number of diameter edges.
