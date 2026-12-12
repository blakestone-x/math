# Fifteen strict hull vertices and five diameters are impossible

Under the established 17-point Erdős–Pach counterexample hypotheses, a configuration cannot have fifteen strict hull vertices and exactly five diameter pairs.

## Dependencies and scope

Use the pinned diameter-forest theorem, no-three-cover exclusion, no-nine-cocircular theorem, eight-distance-rank bound, and convex-hull cap/crossing/SSS propagation rules of the existing repository. The diameter forest must have at least eight active vertices: otherwise its maximum matching, hence its minimum vertex cover by König's theorem, has size at most three. Five edges therefore leave three, four or five nontrivial trees. The exact cyclic-order census gives respectively 40, 44, 16 types after no-three-cover. All diameter endpoints are extreme. Fifteen strict hull vertices leave exactly two nonextreme sites, allowing positions on hull edges.

The primary prior h15 packets called five-tree-ladder-836 and four-forest-843 concern TEN diameters, not five, and do not establish the present result. Their ear/ray and strict convexity arguments remain reusable. This proof does not assume a new unproved geometric realization of a combinatorial type.

For each of the 100 possible diameter diagrams, independent exact ear/wedge profile enumeration bounds each nonextreme site's second-distance degree by two. A second-distance pair cannot join two nonextremes: for a diameter-inactive center its closed radius-d disk contains the whole set, and strict convexity excludes a distinct nonextreme point from its boundary. Thus at least 14 of the required 18 second-distance pairs lie on the hull.

## Complete exact certificate

The independent Python enumeration reproduces every admissible dihedral diameter orbit and its hull d-mask count. The canonical orbit-by-orbit comparison in verify.py matches the separate JavaScript census, not just the aggregate count. Totals:

|Nontrivial diameter trees|Diameter types|Admissible hull d masks|Grouped rank-search visits|
|---|---:|---:|---:|
|3|40|74,799|508|
|4|44|52,252|496|
|5|16|22,267|160|
|Total|100|149,318|1,164|

All groups are rejected by exact rank interval propagation or the necessary hull marking rules. There are ZERO terminal low-rank searches, ZERO budget exits, ZERO pending retries and ZERO Gram words. Every top-rank gap chamber is included by the inherited engine. The pure JavaScript and native accelerated paths were both run to completion and their ledgers matched exactly in all three sectors. Independent denominator reconciliation was also executed.

An initial optional reduction forced an inactive-inactive d chord in the three-tree sector (eight active vertices). This reduced 74,799 masks to 24,066 but is NOT needed: the final theorem checks all 74,799, so the nine-point-core condition is not an additional dependency of this proof. Exploratory lens files are outside the minimal package.

Run python3 verify.py for the independent denominator plus pure replay; add --accelerated to compile and replay the native engine. Necessary inputs and all three original final ledgers are included. This is a classical exact finite certificate, not a Lean formalization. It excludes this hull/multiplicity case only, not the full Erdős #132 problem.

Pinned background: https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md ; no-three-cover at main commit 1fb9376dd79394b7e9b0d27d148b9aa0322c22b3; geometric rank-rule packet h12-m10-complete-926 at cd0337210df11a1efbe5d137525d3f919cff4ebf. The n=15 engine is the explicit dimension specialization of the pinned h11 engines from batch986, with all chord, triple and quadruple index ranges resized; no h11-specific count is imposed.
