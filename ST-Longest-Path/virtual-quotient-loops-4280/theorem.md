# Revised ST with real loops in the virtual-component quotient

Use the symmetric Euler completion and basic splices of repository batches 4259, 4262, 4273 and 4275. Primary problem: [Du–Zhan, arXiv:2612.21926v1 §3, Conjecture 4](https://arxiv.org/abs/2612.21926); this gives sufficient cases, not revised ST in full.

## Real loop edges

An original edge chord is real if both of its directional slots are actual word cuts. Contract components of all non-real chords, retaining every real edge. A real edge is called a loop edge below if its original two labels lie in the same contracted component; it has distinct ends in the original graph. Allow such loop edges. Impose:

1. For any two distinct virtual components, the real edges joining them are a matching on original labels.
2. In the simple support of the nonloop quotient, every edge of any triangle has multiplicity one in the nonloop quotient.
3. For each real loop edge xa with both ends in virtual component X, no *other* virtual component contains a real neighbor of x and also a real neighbor of a.

Either an immediate splice exists, or all real crossings are between two loop edges sharing an original label. Consequently a real simple cycle with no two cyclically consecutive loop edges is sufficient to splice, even for representative choices from overlapping lists and unbounded transition degree. In particular, if the real loop edges themselves form a matching on original labels, all real chords are noncrossing in the no-splice regime.

## Proof

The interlacer row of each real chord has even degree at each original label: strictly between its slots the symmetric Euler tour makes a closed walk, and a chord interlaces exactly when it contributes one of its two occurrences to this walk. Summing the degree parity over a virtual component leaves only incident nonloop real edges; a non-real chord and any real loop each contribute zero or two. Exclude disjoint real crossings by the four-center splice.

If two crossing real nonloop chords share label x, write them xa and xb. Their quotient components X,A,B must be pairwise distinct by (1). In the row of xa, edge xb contributes odd degree at B, and all real interlacers touch x or a. No additional edge from x to B exists by (1), hence the row must contain an edge from a to B. Reversing the roles gives an edge from b to A. Since XAB is a support triangle, uniqueness in (2) makes these two additional edges the same, namely the real edge ab. The original triangle xab splices by 4259.

If a real loop xa crosses a real nonloop xb, use the even row of xa at B. The edge xb contributes one. Condition (1) excludes another real edge from x to B, and (3) excludes any real edge from a to B. All real interlacers touch x or a, contradiction. Thus only a loop-loop crossing at a common original endpoint is possible. Edges of a simple cycle share an endpoint only when adjacent on the cycle; the hypothesis therefore makes its chords noncrossing. Apply the 4262 noncrossing-cycle lemma.

## Degree four, both open and closed words

When the real loop edges are a matching, the general conclusion “all real chords noncrossing” supplies exactly the premise used in 4275's degree-four conclusion and 4276's Hall-representative extension. For completeness, a selected word with every label occurring at least three times has at least two incident real edges at every nonendpoint if the full permitted degree is at most four. Each distinct endpoint has at least one real edge. A closed word then has a real cycle unless it already has an immediate insertion; the only possible real forest in the distinct-endpoint case is a real spanning path. At the first label x the missing arcs have odd incidence, so an odd number of its virtual chords have exactly one missing orientation. The whole missing component at x is inserted contiguously at the seam. Fully missing x-chords have both slots there and cross no real chord. In the dual tree of the noncrossing real chords, the partially missing ones trace an odd number of paths from the seam region, and even degree in every real interlacer row at x makes each dual-edge usage even. An empty dual path follows; its chord, together with the real path between its ends, supplies a noncrossing cycle using only one missing direction. Apply 4262. For overlapping lists this is conditional on a selection with every label appearing at least three times and the quotient hypotheses computed on the full permitted graph; Hall's three-clone condition guarantees only the selection multiplicity, not the quotient hypotheses.

## Unbounded examples with loops

Take a connected simple 6-regular bipartite base graph, for instance with shores both indexed modulo s≥6, giving each left index i neighbors i,i+1,…,i+5. Replace each base vertex by four labels carrying a consistently oriented virtual 4-cycle, and give its opposite labels 0 and 2 one real edge (use it both directions). Allocate the six incident base-edge stubs to the four labels with multiplicities 1,2,1,2. At each base edge connect the two assigned port labels and use both directions. Every original label has real degree two and one incoming and one outgoing virtual direction; its full transition degree is four. The connected balanced directed graph has a closed Euler word giving each label at least three occurrences. The virtual quotient has its original base support and exactly one real loop per component. All three conditions hold (every nonloop quotient edge is unique), all labels are dirty, and the loops are a matching. This family is outside the loopless prerequisites of 4275 for the displayed words, without making any assertion about all other splice criteria.

Literature and scope: 4275 removes the old one-triangle guard but requires looplessness. The new local guard treats quotient loops, not unrestricted parallel triangles or internal real loop graphs. No external review or priority assertion.
An independent cold audit checked the loop/nonloop parity arguments, the degree-four and Hall dependencies, and the six-stub construction. This is internal verification, not external peer review.
