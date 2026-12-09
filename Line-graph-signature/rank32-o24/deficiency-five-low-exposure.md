# Rank 32, ordinary order 24: deficiency five with zero or one ordinary exposure

Assume the hypotheses and notation of the [order-24 quotient proof](../rank32-o24-partial/README.md). For d=5 with maximal exposed ordinary count t=0 or 1, let A,E be the reached ordinary and marked sets. Their marked graph has excess j=5−t and at most 19 edges, and each of its components has positive excess and at least eight ordinary vertices by girth six. Thus its ordinary order v obeys v≤14+t≤15 and it is connected. Its ordinary boundary is δ=v−2j−2k where k counts extra inner seed edges. Both shores are nonsingleton (the reached shore has at least eight vertices in its positive component), so δ≥4 by the order-24 ordinary short-shore bounds.

We use the [dense-shore gluing rule](excess-three.md#reached-shore-and-its-uniform-exterior-model): a rooted marked spanning tree supplies v−1 inner matches, with its root covering a sole extra edge if k=1. Denote the distinct exterior owners by P, b=|P|, and N the ordinary exterior after deleting P. Write m for the number of exterior ordinary edges. The bound is e(N)≥m−3b+δ, with equality after adding e(P). At a unique owner p there is just one inside incident cut link and there are two exterior neighbors. If k=0 we can root at that inner endpoint and add the crossing match, keeping at most one selected outer attachment to p. For a marked crossing use the inside endpoint and the unit instead, omitting p. To leave at most one attachment where needed, drop one of p's N-neighbors, costing at most two N-edges. These statements and the exterior ordinary-to-subdivided lift are proved in the dense-shore companion. We use [the full-host exterior edge lemmas](../rank32-high-orders/README.md#exterior-edge-count-lemma-used-above) and [four-/seven-edge bounds](../rank30-o26-complete/README.md#building-and-joining-the-matching).

## t=0

Now j=5 and δ=v−10−2k≥4, so v=14,k=0,δ=4. The ten-vertex exterior has thirteen edges. Removing all owners loses at most eight, leaving at least five for two acyclic exterior matches. The other thirteen come from the marked rooted tree.

## t=1

The excess is four, so 12≤v≤15 and δ=v−8−2k. A complement of ordinary order j' that is a forest requires boundary at least j'+2. A cyclic complement of order ten cannot have boundary four and a cyclic complement of order nine cannot have boundary five. With δ≥4 this gives:
* v12 only δ4,k0;
* v13 only δ5,k0;
* v14 only δ6,k0 (δ4 would force a cyclic 4-shore on ten vertices or a forest with too few cut links);
* v15 only δ7,k0 (δ5 likewise impossible on nine exterior vertices).

**v12 (m=16).** Rooted tree gives eleven. For b≤2, deleting all owners leaves fourteen or more edges for four. For b=3, some owner is unique; crossing and pruning at most two from the at-least-eleven N-edges leaves enough for three (eleven plus cross plus three). For b=4 all owners unique. If e(N)≥9, use the same crossing/pruning. Otherwise N has eight vertices and exactly eight edges. If N has a degree-zero or degree-one vertex w, cross at any owner adjacent to w and omit w, leaving at least seven N-edges for three. If its minimum degree is two, then it is entirely degree two; ordinary girth at least six on eight vertices means it is one C8. Omit any vertex w adjacent to an owner (it has exactly one such neighbor), and three pair edges in the remaining seven-vertex path give the needed three.

**v13 (m=14).** Rooted tree gives twelve. For b≤4, N has ≥7 edges for three. For b=5 all owners unique. A P-edge gives a cross owner with at most one N-neighbor, and N has ≥5 edges for two furthers. If P is independent, N has six vertices and four edges, hence is a forest. There is a low-degree vertex w whose omission leaves two disjoint edges. An isolate is immediate. Otherwise choose a leaf; if removing it leaves three edges and no two disjoint, those three form a claw. The sole original leaf was then in a separate K2 (the fifth vertex of the reduced graph is isolated, and the original graph has no isolate). Instead delete one claw leaf. In either case the omitted w has a cut owner in P, and crossing there leaves at most one outside attachment. Use two disjoint remaining N-edges, which are acyclic in girth six.

**v14 (m=12).** Rooted tree gives thirteen. If b≤4, N contains at least six edges giving two; if b=5 a unique owner exists and crossing/pruning leaves at least one from the ≥3 N-edges. If b=6 all owners are unique and (e(N)=e(P)). If there is a P-edge cross at its endpoint and take any N-edge. If both sets are independent, the six degree-two P vertices subdivide the links of a simple cubic graph on the four vertices of N (parallel links would lift to an ordinary 4-cycle). That graph is K4. Naming its vertices a,b,c,d, cross the owner on ab and choose the exterior edge from c to the cd owner. The crossed owner has no selected exterior endpoint among a,b, the cd owner attaches to A only at its own cut link, and d is omitted. Thus the one exterior match plus the crossing give fifteen.

**v15 (m=10).** Rooted tree gives fourteen. If a unique owner exists add a crossing. Otherwise b≤3, so N has at least (10-9+7=8) edges; any one completes the matching.

This proves the two deficiency-five exposure classes left out of the earlier [partial quotient proof](../rank32-o24-partial/README.md) and [excess-three shore proof](excess-three.md).
