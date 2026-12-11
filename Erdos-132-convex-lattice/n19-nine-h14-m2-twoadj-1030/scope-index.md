# Complete h14 two-diameter proof index

**Combined theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly two diameter pairs.

The complete diameter graph with two edges is either a two-edge star or a matching. The independent full diameter/cap census gives27 dihedral graph types. Within a matching, classify by the number a of adjacent unordered pairs among its four hull endpoints. The census permits only a=0,1,2. These mutually exclusive scopes exhaust all27 types:

| Scope | Types | Full d-masks | Grouped visits | Distinct terminal masks |
|---|---:|---:|---:|---:|
|Matching, a=0|12|362904|353050|2462|
|Two-edge star|6|2190|4010|92|
|Matching, a=1|6|141558|121620|589|
|Matching, a=2 (this packet)|3|92652|147572|2368|
|Total|27|599304|626252|5511|

The counts are disjoint across diameter types. The earlier five-type step-five separated packet is a subset of the first row and is **not** added again.

## Exact authenticated component packets

Published predecessor proof pins are:

* [Separated endpoints, batch1027](../n19-nine-h14-m2-separated-1027/theorem.md), commit `509ed014e025453667d51ac96e0cb76b65f0aa03`.
* [Two-edge stars, batch1028](../n19-nine-h14-m2-stars-1028/theorem.md), commit `391ddbd1a7c3cf6673fd9dc82a051131f0828544`.
* [One adjacent endpoint pair, batch1029](../n19-nine-h14-m2-oneadj-1029/theorem.md), commit `43ec419f2ca3bed9624d6c2708b8005848f3bbd0`.

All three predecessor siblings are also present together at commit `43ec419f2ca3bed9624d6c2708b8005848f3bbd0`. The current packet proves the disjoint final two-adjacency sector.

Each component contains its theorem, complete independent mask census, full portable verifier, fixed exact receipts and per-file manifest. The previously frozen manifest identities are:

* All12 separated-endpoint matching types: `1beea881ea62a4d146a84f85e60eafdab657d99298a08dfe93d0b30f3d2db10c`.
* All6 two-edge stars: `046f929a9941f57b464b751e9fbb042078954441a382a0e6568d7cac6c831f71`.
* All6 one-adjacency matching types: `2b33f650db31887aeb3c0405e6c67558cb72755ae3cb4079ab49f8a92033274b`.
* All3 two-adjacency matching types: the current packet's `manifest.json`.

Run `python3 verify.py` in each of these four packets to replay the combined proof. This packet's verifier independently rechecks that the entire27-type census partitions into these12+6+6+3 categories, then completely replays its own final-three scope. It does not represent re-reading old receipts as rerunning another packet's rank search.

The separated packet records its intermediate269 and2 budget-cutoff masks and closes all of them with exact subsequent retries. The other three packets have complete terminal receipts at their fixed budgets without outstanding exits. All5511 terminal masks close in every relevant chamber, with full alternate-value-order checks. No unresolved chamber, full rank word, or budget exit is used as an exclusion.

## Geometric dependencies and remaining scope

The global off-hull d-pair caps are5 for separated endpoints,6 for the star and one-adjacency cases, and7 for two adjacencies. They use the actual five nonextreme sites at h14; the stronger contact bounds count the possible distinct double-neighbor circle intersections, not only a per-point maximum.

All four components depend on the published n19 exactly-nine counterexample circle cap9, pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`, and on the generic strict-convex cap/diagonal/SSS framework pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`. No n18 population constant, forest assumption, diameter-cover restriction or degree bound is imported.

The union above proves the entire h14,m_D=2 sector, not the entire h14 branch or Erdős132. Other diameter multiplicities are logically separate. The independently published h14,m_D=1 theorem is not needed for this two-diameter proof.
