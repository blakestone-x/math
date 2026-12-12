# Three separated-endpoint h12 diameter matchings excluded

**Theorem.** A nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and exactly two disjoint diameter pairs cannot have all four diameter endpoints pairwise nonadjacent on the hull and at least one diameter of shorter cyclic span four.

The three dihedral representatives are{04,26},{04,27},{04,28}, generic census indices22,23,24. The five other separated matchings and sixteen contact matchings are outside this result.

## Fresh off-hull bound: seven

There are seven nonextreme sites. Eight hull sites are diameter-inactive, and strict convexity of their radius-d disks shows that a nonextreme's d-neighbors are diameter-active and no d-pair joins two nonextremes.

Each active endpointA has one diameter partnerB. All hull vertices exceptB lie within A's radius-d disk. A nonextreme d-neighborQ ofA therefore cannot lie in conv(hull\{B}), by strict convexity of that disk. Q lies in the open ear atB, inside the triangle formed byB and its immediate hull neighbors but outside the polygon withB deleted.

If B,C are nonadjacent, the three vertices of C's ear triangle all belong to hull\{B}. That triangle lies in conv(hull\{B}), disjoint from B's open ear. Thus open ears of nonadjacent vertices are disjoint. All four active endpoints here are pairwise nonadjacent, so two distinct d-neighbors would require Q in two disjoint partner ears. Each nonextreme has at most one d-neighbor; at most seven d-pairs lie off hull. Hence at least13 of the at-least20 d-pairs lie on hull. No unique-diameter or h14/h15 population argument is imported.

## Independent census and complete exact search

For every cyclic four-subset a<b<c<d with no adjacent pair, the only disjoint diameter matching is the crossing pair{ac,bd}. Enumerating all such subsets and24 dihedral relabelings gives exactly eight separated matching types, matching the generic36-type census. None has span three; exactly three have minimum span four.

The complete full d-mask counts at threshold13 are5110,7684,8553, totaling21347. Nonmaximal masks are included. Group visits11146,13778,16742 total41666 and leave34,164,258 mask/chamber rows, totaling456. Exact deduplication gives174 terminal masks.

All1740 terminal/chamber searches close at fixed20000 nodes per chamber,19690 total visits in each traversal order, zero opens. Reverse traversal is a same-engine robustness check, not an independent implementation. No budget exit proves an exclusion.

## Sources and portable replay

The generator and grouped engine are unchanged n12 sources from1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. Their diameter-edge input is arbitrary. Off7 is proved here for separated matchings, not assumed from uniqueness.

The terminal engine is unchanged from the independently audited balanced-h12 and star packets. It uses exact diagonal-sum, ordered-SSS and fixed-rank circle contradictions. Circle cap9 applies specifically to n19 exactly-nine counterexamples, pinned atc0c62c26449a55f7cdfccd157c848d67cd617e17, `../n19-nine-circle10-1022/theorem.md`. No experimental U25 circumcenter-domain or fixed-point rule is included.

Run `python3 verify.py` with Python3 and Node. It independently enumerates eight separated orbits, checks the three-type scope, regenerates21347 masks, replays every grouped search and compares all residual rows, reconstructs174 terminal inputs, and freshly runs both orders requiring exact receipt equality and zero opens. `--compact` still replays census and grouping but explicitly labels terminal work as saved-receipt reconciliation.

No whole h12 mD2 closure is claimed. Star results are disjoint but separate. Classical exact proof, not Lean formalization.
