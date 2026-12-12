# Eleven hull vertices, six diameters: entire two-tree case excluded

Under the established17-point Erdős–Pach counterexample hypotheses, there is no configuration with eleven strict hull vertices, six diameter pairs, and exactly two nontrivial diameter trees. This excludes the full f2 sector, not the full eleven-hull or seventeen-point problem.

## Necessary geometric input
There are eight diameter-active hull sites, three inactive hull sites and six nonextreme sites. The disk/nine-point-core argument in lens-foundation-988.md forces a second-largest-distance chord between inactive hull sites. The strict crossing-sum inequality forces this chord to cross every diameter. This general argument is independent of whether there are five or six diameter edges. Each side contains four active sites, since each side is a vertex cover and no three-cover is allowed.

The independent census finds185 admissible dihedral diameter orbits.159 lack such an inactive chord and are excluded geometrically;26 admit one (19 have one candidate,7 have two). The unfiltered177556 hull second-distance masks reduce to17453 necessary masks.

There is a second exact census of the26 remaining orbits. A perfect matching of four diameter edges follows from no-three-cover and the eight active sites. The matching is unique because the graph is a forest. List the active endpoints on each side of the inactive chord in cyclic order; all four matching edges must cross, so their matching is order-preserving. Each extra diameter joins adjacent matching blocks: a gap of at least two would fail to cross a strictly intermediate matching edge. Both orientations of the same adjacency gap cannot coexist. With six diameter edges, choose two of the three adjacency gaps and one of two orientations per gap, giving12 patterns. Insert the third inactive site in any of the10 cyclic gaps of the10-point base. The120 labelled patterns give exactly the same26 dihedral types; skeleton.py verifies set equality, not just cardinality.

## Disjoint exact search
Earlier unfiltered raw-index shards3/4 cover28 orbits,21936 masks and4563 terminal masks, with8 exact empty retries. These include five of the26 lens-compatible types.
The new filtered searches omit all raw orbit indices congruent to3 or4 modulo8. Among the remaining157 orbits,136 have no allowable inactive chord. The remaining21 supply14608 masks; the independent Python and JS counts agree separately for every raw orbit. Search splits those157 orbits by raw index parity; the zero-mask136 are skipped automatically. The two new ledgers have10406 terminal masks,10398 direct closures and8 exact empty retries. Thus28+136+21=185 is a disjoint cover.

Every pending row is preserved, every retry exhausts all ten top-gap chambers, and all16 retries in the combined proof have zero full rank labels. No Gram certificate or numerical geometric tolerance is needed in this sector. A budget limit only delegates a row; it is never treated as a contradiction.

## Replay
Run python verify.py for independent census, exact candidate-order reconciliation, and pure-script retries. Add --accelerated to compile/use the native implementation. Add --full to repeat all four first-pass searches as well. Inputs and sources are supplied. Production used native searches; this does not assert that every node has already been duplicated independently.

See scope.md and foundation977.md for the pinned hull/spoke/rank propagation hypotheses (their historical m7 counts are not this theorem's counts). The forcing argument is retained in lens-foundation-988.md. Earlierf4/f5 exclusions and this result leave onlyf3 for h11,m6 unless separately closed.
