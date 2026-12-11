# Twelve new balanced h12 masks from a C9 with one contact

**Theorem, subject to the explicitly linked component proofs.** The sixteen exact full d-masks in `cases.json` are impossible for a nineteen-point exactly-nine-distance counterexample having twelve strict hull vertices and unique diameter06. Four were already excluded in the earlier two-singleton-leaf packet. Thus this packet contributes exactly twelve new masks, not sixteen.

Deleting the indicated endpoint0 or6 removes the sole diameterD. The remaining eleven original hull sites remain in strict convex position and determine at most eight distances, all at mostd. Each stored witness gives nine of these sites forming a diameter C9, and the remaining two sites. Exactly one of those two has exactly one d-neighbor among the core; the other has none. The full exact d-mask makes these statements exact rather than assertions about an incomplete graph.

## Exhaustive classified-model exclusions

Use the population-free ordered C9 classification1007 at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. Every core belongs to the regular family or classes59,134,291,293,325,343,344,361, including all admissible exceptional parameters and missing ranks.

* Regular C9: the new [regular-after-contact theorem](../diameter-c9-regular-after-contact-1056/proof.md) says a regular core with one new diameter-contact point cannot admit a second additional point with at most eight distances. It applies here because the witness supplies that contact point. This is the explicit same-batch dependency, not merely the earlier two-contact lemma.
* Classes59 and291a: [finite two-addition obstruction](../diameter-c9-finite-twoadd-1055/theorem.md), immutable commit45471cb817f308aaff4b9c7a430ba0e8c677c3a8, excludes any two additions preserving the core diameter and strict convexity, independently of contact pattern.
* Class291b: the separately proved ordered-model contradiction excludes the208q²−128q+1 branch: its rank5 squared length is3 while rank6 is(4−4q)/3 and both rootsq are positive. Its immutable dependency is specified in `dependencies.md`.
* Classes134/293 (familyA): the exact pointwise extension results in1048 at1c9340858527c3d15c9c8a2d1de58de63e747f33, `../n19-nine-h13-m1-complete-1048/theorem.md`, exclude any noncenter added point with a core diameter contact. The possible center is inside a core orbit triangle, whereas both additions here are strict hull vertices. These are population-free pointwise statements conditional on the classification, not an extrapolation of the final h13 three-leaf theorem.
* Classes343/344 (familyB): the same1048 pointwise diameter-contact exclusion suffices, with the center likewise not extreme. The new stronger family-B ten-point saturation theorem is additional corroboration but is not needed by this witness packet.
* Classes325/361: the population-free saturation statements explicitly pinned in1048 permit no added point with at most eight distances.

All models are excluded. No n18/n19 population assumption is imported into these component extension theorems.

## Exact mapping and disjoint scope

The new masks have zero-based raw indices70,73,83,164,174,177,281,291,294,461,463,469 in the freshly generated767-mask balanced list. Their source terminal indices are respectively351,348,338,280,270,267,204,194,191,120,118,113. Terminal indices are mapping labels, not mathematical dependencies.

The four overlapping raw masks69,130,295,489 have terminal labels352,309,190,98 and were already in the sixteen-mask two-singleton packet. `prior-twoleaves.json` preserves its exact records for a literal overlap check. The union has28 distinct C9-excluded masks, disjoint from the two earlier C11 masks(raw131,179). None of these counts claims a complete balanced h12 closure.

## Replay

Run `python3 verify-witnesses.py` using Python3. It regenerates767 full masks at threshold13 using the unchanged audited n12 generator, checks the complete masks and unique diameter, verifies every nine-cycle in convex hull order and every exact parent set, and reconciles all four overlaps by literal mask equality. The generator is inherited from1043 at50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`.

The local replay is a witness/census verifier, not a replay of all linked geometric component proofs. Those separately audited exact proofs are explicit dependencies. No rank-search cutoff or unfinished computation is treated as a contradiction. Classical exact proof, not Lean formalization.
