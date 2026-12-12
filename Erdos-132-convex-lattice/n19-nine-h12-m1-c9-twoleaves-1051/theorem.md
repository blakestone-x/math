# Twelve balanced h12 masks excluded by a two-leaf diameter-C9 constraint

**Theorem.** The twelve exact full d-masks in `cases.json` cannot occur in a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and unique diameter06.

There are sixteen deletion witnesses but only **twelve distinct masks**: four masks have a gap-two witness after deleting one diameter endpoint and a gap-four witness after deleting the other. These are not counted twice. The packet is disjoint from the two previously identified C11 masks (zero-based full-mask indices131 and179). It does not close the balanced h12 sector or the full n19 problem.

## Population-free two-leaf lemma

Suppose a strictly convex planar set with at most eight positive distances contains a diameter nine-cycle C, and two further vertices each have exactly one diameter neighbor among C. If their two distinct parent vertices have shorter cyclic separation1,2 or4 in the core's convex hull order, such a set is impossible. Thus two distinct singleton parents, if possible, must be separated by3.

The core classification is the population-free diameter-C9 classification1007, pinned at `6fb1edd5fb879b4cff532349da3170b4e3c05abb`, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. It includes every core with at most eight distances, allowing missing ranks, and leaves the regular nonagon and canonical nonregular classes59,134,291,293,325,343,344,361. Canonical transformations are dihedral hull relabelings and order-preserving rank compression; they preserve the cyclic separation of the two parent indices.

For the nonregular cases we reuse the exact **population-free point-extension conclusions**, conditional on that classification, established in1048 at commit `1c9340858527c3d15c9c8a2d1de58de63e747f33`, [`../n19-nine-h13-m1-complete-1048/theorem.md`](../n19-nine-h13-m1-complete-1048/theorem.md). Although that packet's final theorem concerns h13 and three leaves, the following underlying calculations concern individual added points and contain no n19 population, twelve-site total, or three-leaf hypothesis:

* Classes325 and361 allow no additional point while keeping at most eight distances, by the exact saturation theorems pinned in1048.
* Class59 and the304q²−296q+1 branch of291 allow no added point with exactly one core diameter parent. The complete number-field coordinate candidate enumerations and exact parent-set tests are `sat59.py` and `sat291.py`.
* In the208q²−128q+1 branch of291, every possible singleton parent belongs to{2,5,8}, by `sat291b.py`. Any two distinct members have shorter cyclic separation3, so none can realize separation1,2 or4.
* Classes134/293 (familyA) and343/344 (familyB) have no noncenter added point with any diameter contact with the core, by the exact candidate lists and diameter-incidence gcd tests in `familyA.py` and `familyB.py`. Their origin candidate is strictly inside a core orbit triangle and cannot be one of the added strict hull vertices.

These are exactly the proved pointwise extension assertions used here, not an extrapolation of1048's three-parent gap1,4,4 conclusion. The finite candidate generation and the generic/exceptional parameter coverage remain the explicit published dependencies identified in1048.

For the regular nonagon, the new included theorem `regular9/theorem.md` shows that at most one new point can have diameter contact with the core in an at-most-eight-distance set. Its farthest-vertex-cone argument does not assume singleton parenthood in advance. It forces each new contact to the unique opposite radial position;48 exact nonzero algebraic norm certificates, independently corroborated by rational intervals, show that every possible pair of distinct parents introduces a ninth length. Thus the regular case also forbids the required two leaves.

All classified cases are excluded, proving the two-leaf lemma. No comparison of n18 or n19 multiplicities is involved in this lemma.

## Exact application to the twelve full hull masks

Let d be the second-largest distance and06 the unique larger diameter D. Deleting either0 or6 removes the only D-pair. The eleven remaining hull sites determine at most eight distances, all at most d. For each case the supplied witness consists of:

1. the deleted diameter endpoint;
2. nine of the remaining sites in convex hull order and their simple length-d star cycle;
3. the other two sites, each with exactly one d-neighbor among those nine;
4. the two parent indices, whose shorter core separation is2 or4.

The exact thirteen-edge d-mask is supplied in full. Every omitted hull pair is shorter than d except the unique06 pair; therefore the singleton-parent statements are exact, not statements about an incomplete subgraph. The cycle makes d the diameter of the remaining subset. Deleting a vertex preserves the strict convex position of all other original hull vertices. The population-free two-leaf lemma applies directly and excludes each mask.

The zero-based full-mask indices in the fresh767-mask balanced census are

    69,130,132,134,141,145,165,169,176,178,295,489.

Their exploratory terminal indices are respectively

    352,309,307,305,298,294,279,275,268,266,190,98.

Terminal indices are source-mapping labels only, not a proof dependency. Exactly twelve witnesses have gap4 and four additional witnesses have gap2; the extra gap2 witnesses occur on masks already counted through gap4. All full masks, cycle hull orders, extra sites, parent sets and deletions are in `cases.json`.

## Replay and limits

Run `python3 verify.py`. It regenerates all767 full d-masks from the n12 unique-diameter necessary constraints and threshold13, matches each exact mask, verifies all sixteen deletions and diameter cycles, checks the two extra sites and their exact singleton-parent sets, and verifies their cyclic gaps. It asserts twelve distinct masks and explicit disjointness from the two C11 masks. It then freshly runs and exactly compares both regular-nonagon arithmetic checkers.

The verifier does not rerun the published C9 classification or the1048 finite/parametric extension calculations; those are explicit immutable dependencies whose population-free scope is identified above. The new exact geometric and algebraic checks require only Python's standard library. No unfinished rank-search branch or node-limit exit is treated as an exclusion. This is a classical exact proof, not Lean formalization, and no other balanced mask is claimed excluded here.
