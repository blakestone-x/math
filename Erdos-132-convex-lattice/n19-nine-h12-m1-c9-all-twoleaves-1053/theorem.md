# Sixteen balanced h12 masks excluded by a two-leaf diameter-C9 constraint

**Theorem.** The sixteen exact full d-masks in `cases.json` cannot occur in a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and unique diameter06.

There are twenty-two deletion witnesses but only **sixteen distinct masks**. Repeated witnesses are not counted twice. Twelve masks were already frozen in the gap2/4 packet; this packet subsumes them and adds four gap3 masks, not sixteen additional masks. The packet is disjoint from the two previously identified C11 masks (zero-based full-mask indices131 and179). It does not close the balanced h12 sector or the full n19 problem.

## Population-free two-leaf lemma

Suppose a strictly convex planar set with at most eight positive distances contains a diameter nine-cycle C, and two further vertices each have exactly one diameter neighbor among C. Such a set is impossible. Parent separation is unrestricted; the finite candidate list below also rules out two distinct points with the same parent.

The core classification is the population-free diameter-C9 classification1007, pinned at `6fb1edd5fb879b4cff532349da3170b4e3c05abb`, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. It includes every core with at most eight distances, allowing missing ranks, and leaves the regular nonagon and canonical nonregular classes59,134,291,293,325,343,344,361. Canonical transformations are dihedral hull relabelings and order-preserving rank compression; they preserve the cyclic separation of the two parent indices.

For the nonregular cases we reuse the exact **population-free point-extension conclusions**, conditional on that classification, established in1048 at commit `1c9340858527c3d15c9c8a2d1de58de63e747f33`, [`../n19-nine-h13-m1-complete-1048/theorem.md`](../n19-nine-h13-m1-complete-1048/theorem.md). Although that packet's final theorem concerns h13 and three leaves, the following underlying calculations concern individual added points and contain no n19 population, twelve-site total, or three-leaf hypothesis:

* Classes325 and361 allow no additional point while keeping at most eight distances, by the exact saturation theorems pinned in1048.
* Class59 and the304q²−296q+1 branch of291 allow no added point with exactly one core diameter parent. The complete number-field coordinate candidate enumerations and exact parent-set tests are `sat59.py` and `sat291.py`.
* In the208q²−128q+1 branch of291, the new complete candidate-pair check below excludes any two singleton leaves. The original1048 `sat291b.py` is copied byte-for-byte in `finite291b/`; the additional `verify-pairs.py` asserts exactly three singleton candidates and checks all three unordered pairs.
* Classes134/293 (familyA) and343/344 (familyB) have no noncenter added point with any diameter contact with the core, by the exact candidate lists and diameter-incidence gcd tests in `familyA.py` and `familyB.py`. Their origin candidate is strictly inside a core orbit triangle and cannot be one of the added strict hull vertices.

These are exactly the proved pointwise extension assertions used here, not an extrapolation of1048's three-parent gap1,4,4 conclusion. The finite candidate generation and the generic/exceptional parameter coverage remain the explicit published dependencies identified in1048.

For the regular nonagon, the new included theorem `regular9/theorem.md` shows that at most one new point can have diameter contact with the core in an at-most-eight-distance set. Its farthest-vertex-cone argument does not assume singleton parenthood in advance. It forces each new contact to the unique opposite radial position;48 exact nonzero algebraic norm certificates, independently corroborated by rational intervals, show that every possible pair of distinct parents introduces a ninth length. Thus the regular case also forbids the required two leaves.

All classified cases are excluded, proving the two-leaf lemma. No comparison of n18 or n19 multiplicities is involved in this lemma.

## New exact finite291b pair obstruction

Write q for either root of the irreducible polynomial208q²−128q+1. The1048 model uses coordinates(a,b) with squared norm a²+3b². The copied source verifies its complete nine-vertex distance word and six distinct core lengths. Seven fixed core anchors suffice for complete extension enumeration: among seven distances with at most two new values, either three are old, or one new value occurs at least three times. In the former case three old radii and three noncollinear anchors determine Q by subtraction and a2x2 linear solve, checked against an original quadratic equation. In the latter Q is the circumcenter of three anchors. All35 triples and6³ old assignments are tested (7560 old trials), plus circumcenters. This yields113 candidates before filtering and13 noncore candidates with at most two new core distances.

Exactly three of those13 candidates have one core diameter parent, one each at2,5,8. Their coordinates are:

* parent2: (−4/3−2q/3, 5/9−14q/9);
* parent5: (−1/6+8q/3, −17/18+4q/9);
* parent8: (3/2−2q, 7/18+10q/9).

Each has exactly the same two new squared distances u=(16q+11)/3 and v=(8q+19)/3 to the core. Each of their three mutual squared distances is w=4q+8. Exact number-field equality verifies that u,v,w are pairwise distinct and none belongs to the six-value core palette. Thus every pair produces at least nine positive distances. Same-parent distinct pairs are impossible because there is only one candidate per parent.

All tests are exact in Q[q]/(208q²−128q+1). Irreducibility is asserted. Both field embeddings are injective, so nonzero differences stay nonzero in every real embedding; the selected CRootOf representation does not discard a second admissible embedding. The enumeration even overcovers candidates failing geometric inequalities, which is safe for exclusion. `verify-pairs.py` freshly executes the copied complete enumeration and then asserts every stated cardinality and all three pair unions. This is not a numerical search or a sampled compatibility test.

## Exact application and source mapping

Deleting either endpoint of the unique diameter06 leaves eleven strict hull vertices with at most eight distances, diameter d. Each stored witness consists of a diameter C9 core and the two remaining vertices, each with exactly one d-neighbor among the core. Full exact d-masks make these singleton assertions exact rather than partial subgraph assertions. The population-free lemma above excludes all sixteen cases.

`cases.json` stores the complete thirteen-edge masks, fresh full-mask index, original terminal index, deleted endpoint, cycle, convex core order, extra vertices and their exact parents. Regenerating all767 masks at threshold13 establishes the following source mapping:

* raw69, terminal352: delete0 gap4;
* raw130, terminal309: delete0 gap4;
* raw132, terminal307: delete0 gap4, delete6 gap2;
* raw134, terminal305: delete0 gap4;
* raw135, terminal304: delete0 gap3, delete6 gap3;
* raw141, terminal298: delete0 gap4;
* raw144, terminal295: delete0 gap3;
* raw145, terminal294: delete0 gap2, delete6 gap4;
* raw165, terminal279: delete0 gap4, delete6 gap2;
* raw166, terminal278: delete6 gap3;
* raw169, terminal275: delete6 gap4;
* raw175, terminal269: delete0 gap3, delete6 gap3;
* raw176, terminal268: delete6 gap4;
* raw178, terminal266: delete0 gap2, delete6 gap4;
* raw295, terminal190: delete6 gap4;
* raw489, terminal98: delete6 gap4;

There are4 gap2,6 gap3 and12 gap4 witnesses. The four new gap3 masks have terminal indices269,278,295,304. All sixteen masks are distinct and disjoint from the two prior C11 masks(raw131,179). This is a union of exact excluded masks, not a claim that the balanced h12 branch is closed.

## Portable replay and scope

Run `python3 verify.py` (Python3 and SymPy required). It independently regenerates all767 masks, verifies every exact source mapping and every deletion/cycle/singleton-parent witness, executes both regular-nonagon exact checkers, and freshly reruns the finite291b candidate enumeration and three-pair checks. Outputs are compared with saved receipts. The copied generator is the unchanged n12 generator from the already audited steps3/4 packet1043, pinned at50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`.

The complete C9 classification and the other1048 pointwise model exclusions are explicit immutable dependencies, not rerun here. Their population-free component scope is stated above. No unfinished rank search or budget exit is used. This is a classical proof with exact certificates, not a Lean proof; no other balanced mask or full n19 conclusion is asserted.
