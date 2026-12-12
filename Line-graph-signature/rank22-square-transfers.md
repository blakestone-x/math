# All cyclically four-edge-connected exact-girth-four short seeds at rank 22

For any ordinary order in the [rank-22 reduction](rank22-reduction/README.md), consider a simple cyclically four-edge-connected cubic seed of exact girth four with the required number of distinct once-subdivided links. Its unit graph has a ten-edge acyclic matching.

Choose a square. Its exterior ports are distinct: a repeated outside neighbor yields a cyclic five-vertex side with cut size at most three. The square exterior is connected, since every component has minimum degree at least two and would need four of the four outgoing spokes. It is also bridgeless: cutting a putative bridge leaves each of its two sides with at most one vertex of degree one and no isolated singleton, hence each side has a cycle. Each would need at least three of the original four spokes in addition to the bridge, impossible. The square is induced.

The prior [strict square transfer](rank20-o22-complete/square-case.md) handles any internal mark or marked opposite spoke pair with a rank drop of two and a gain of one. In the only weight-eight local mask, put one spoke unit on the exterior side and invoke the already verified weight-seven profile. Use the complete [rank-20 nine-edge unit witness](rank-twenty-exact-max.md). Thus the only remaining local markings are bare, one spoke, or two adjacent spokes.

## A bare square: direct rank drop and gain

There is a perfect pairing of the four ports with both paired links absent from the decorated exterior. Otherwise select a blocking present link from each of the three different pairings. Any two links from different pairings share an endpoint, so the selected links form either a triangle or a three-edge star. The exterior is triangle-free and every port has exterior degree at most two, so neither is possible.

Delete the four square vertices and add the two chosen direct links. The resulting unit graph is simple, connected and bridgeless. It has four fewer vertices and two fewer ordinary cycles, so fictitious rank drops by two. Take the rank-20 nine-edge matching. Delete the two temporary links from its induced endpoint forest to view the unchanged exterior forest. Restore the square as follows:

- If neither temporary link is matched and at least one port was unselected, add a square edge incident with the corner at that port. Its selected path attaches to the exterior at most once. If all four ports were selected, they lie in at least three components of the exterior forest: both temporary links could be added to that forest without making a cycle. Choose two adjacent square corners whose ports are in distinct components and add their square edge.
- If just one temporary link was matched, replace it by the two spokes at its ends. The selected corners either reconnect only those same ports or add two separate attachments. The other temporary link has been deleted, so the forest condition is preserved.
- If both temporary links were matched, again at least three exterior components contain the four ports. Drop a port from the one possibly identified pair, or any port if all are separate. The other three square corners induce a path, and their three spokes attach that path to three distinct exterior components. The two temporary matches are replaced by three real ones.

There is a gain of one in all three cases.

## Nonbare residuals

Use the [two independently verified neutral replacements](rank20-o24-o26-three-edge-connected/README.md), with opposite-pair path units $(2,1)$ for one marked spoke or $(2,2)$ for adjacent marked spokes, after rotation. The original motifs contain the marked spoke units. The replacements preserve fictitious rank and always have a simple decorated graph because each artificial path has an interior unit.

If the compressed graph contains a double bundle, the [rank-22 nonsimple reduction](rank22-reduction/README.md#the-short-seed-reduction) already supplies the ten matched edges. Otherwise one new link carries two removable units; shortening that path drops rank by two while preserving a simple bridgeless graph. The rank-20 witness and chain restoration give ten. In either branch the neutral square lift recovers ten in the original graph.

This resolves the square-bearing cyclically four-edge-connected class at every remaining ordinary order without a full seed census.
