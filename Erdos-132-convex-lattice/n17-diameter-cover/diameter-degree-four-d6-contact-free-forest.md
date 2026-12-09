# Six-chord degree-four crossings are contact-free at seventeen points

**Theorem (scoped reduction).** Let \(S\) be a seventeen-point planar set with at most eight distances. Suppose its diameter graph has vertex-cover number at least four, and let \(O\) be a degree-four diameter vertex whose four neighbors determine six distinct nonunit chord lengths amongst themselves. Every diameter edge whose endpoints lie outside \(\{O,A_0,A_1,A_2,A_3\}\) has no diameter incidence from either endpoint to any of the four anchors. Consequently the diameter graph is a forest. This does not exclude the degree-four six-chord regime itself, and makes no claim in the three-, four-, or five-chord regimes.

## Crossing coverage

The [degree-four structure lemma](diameter-degree-four-structure.md) places the four anchors \(A_0,A_1,A_2,A_3\) on a unit arc of span less than \(\pi/3\). An outside diameter edge \(PQ\) is a true crossing, whose endpoints' anchor distance lists are strictly monotone in opposing directions. Only their far slots \(P A_3\), \(Q A_0\) can be diameter contacts. The anchor palette has six old nonunit squared labels plus the diameter, so there is at most one novel squared label. In a strictly monotone list an endpoint can reveal that label at most once.

The [all-old exclusion](diameter-degree-four-d6-all-old.md) eliminates the case of no novel incidence for all contact flags. For two contacts, both far slots are already unit. The single novel occurrences are the [near](diameter-degree-four-d6-one-near-reveal.md) and [interior](diameter-degree-four-d6-one-interior-reveal.md) cases. Double novel occurrences are either both near, excluded by [the symmetric-support theorem](diameter-degree-four-d6-symmetric.md) because both near and both far pairs are then equal, or [one near and one interior](diameter-degree-four-d6-mixed-double-reveal.md), or [both interior](diameter-degree-four-d6-double-interior-reveal.md). These exhaust two contacts.

For exactly one contact, after the all-old exclusion there are the following mutually exhaustive cases.

| Novel incidences | Exclusion |
|---|---|
| Noncontact endpoint only, far | [Far reveal](diameter-degree-four-d6-one-contact-far-reveal.md) |
| Noncontact endpoint only, near | [Near reveal](diameter-degree-four-d6-one-contact-near-reveal.md) |
| Noncontact endpoint only, interior | [Interior reveal](diameter-degree-four-d6-one-contact-interior-reveal.md) |
| Contact endpoint only | [Contact-only reveal](diameter-degree-four-d6-one-contact-contact-only.md) |
| Both endpoints at the same anchor | [Same-anchor double reveal](diameter-degree-four-d6-one-contact-double-same.md) |
| Both at distinct anchors; noncontact reveal at \(A_0\) (near, in the orientation \(Q A_0=1\)) | [Distinct, near](diameter-degree-four-d6-one-contact-double-distinct-p-near.md) |
| Both at distinct anchors; noncontact reveal at \(A_1\) | [Distinct, \(A_1\)](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md) |
| Both at distinct anchors; noncontact reveal at \(A_2\) | [Distinct, \(A_2\)](diameter-degree-four-d6-one-contact-double-distinct-p-a2.md) |
| Both at distinct anchors; noncontact reveal at \(A_3\) (far) | [Distinct, far](diameter-degree-four-d6-one-contact-double-distinct-p-far.md) |

Thus every surviving true crossing is contact-free.

## Diameter-graph consequence

Delete \(O\), leaving the bipartite diameter graph \(H\) from the structure lemma. No outside vertex that contacts an extreme anchor can be incident with any true crossing, by the theorem just proved. Such an outside vertex has at most one extreme contact: left/outside witnesses can contact only \(A_3\), and right/outside witnesses only \(A_0\). The interior anchors have no edges in \(H\). Therefore \(H\) splits into the two extreme contact stars (possibly empty), a detached graph \(F\) of outside true crossings, and isolated vertices. Since diameter graphs have no even cycle and \(H\) is bipartite, \(H\) is a forest. There is also no path in \(H\) between any two of \(O\)'s neighbors, so restoring \(O\) creates no cycle. This rules out both of the former possible odd trunks, \(C_5\) and \(C_7\), in the six-chord regime, without using the diameter-multiplicity cutoff.

More precisely, if \(c_0,c_3\) are the contact counts at the two extreme anchors, then
\[
  \tau(G)=1+\mathbf1_{c_0>0}+\mathbf1_{c_3>0}+\nu(F).
\]
Indeed \(\tau(G)=1+\tau(H)\) by the leaf-replacement argument, a nonempty star has cover number one, and the bipartite \(F\) has cover number equal to its matching number. Thus at least \(3-\mathbf1_{c_0>0}-\mathbf1_{c_3>0}\) edges of a matching must lie entirely in the contact-free crossing forest. The residual metric problem is to eliminate such zero-contact supports (and separately the lower chord orders).
