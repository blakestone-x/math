# CBU circular clique exact finite interval classification — Lean

Source: Gonçalves, Limouzy and Ochem, DMTCS 25:3 (2024), Problem 36, arXiv:2301.03865v4. The exact mathematical manuscript is Goncalves-Limouzy-Ochem-CBU-Problem36-Exact-CircularChromatic-FiveHalves-Cutoff-AllCircularCliques-FourFiveCycle-ConservedOrientation-PeriodFive-Review-20261228.md. The source lower guarantee and geometric definition/characterization are credited.

## Actual scope
The checked statements use positive real intervals. For every required edge the endpoints touch (`R u=L v ∨ L u=R v`). Arc labels and consecutive traversal signs are derived from those intervals, not assumed to obey the cycle rules. Finite Boolean exhaustive kernel proof establishes literal source four-cycle balanced orientation and five-cycle adjacent minority pair (either sign). Conservation of the four-sign sum minus chord sign yields constant ±1; negate all signs if needed. Allowed four-letter windows have exactly five states and the phase increases modulo 5. An n-periodic sign sequence therefore has 5∣n.

`FiniteCirculant n L R` uses real interval endpoints on Fin n and actual forward cyclic differences +1,+4; touching is symmetric, so this is the undirected ±1,±4 graph. For every n>0 (including all source n≥5), existence iff 5∣n, with explicit interval pattern when 5 divides n. `FiniteCircular p q L R` uses Fin p, positive intervals, and exact oriented difference `∃d, q≤d ∧ d≤p−q ∧ j.val=(i.val+d)%p`; this is the usual circular clique adjacency. For positive q and p≥2q, existence iff 2p≤5q. The exclusion is fully checked: pull back along i↦qi for witnesses p=5r+3,q=2r+1, then the general rational-ratio floor lift i↦floor(pi/A) (including shifted period and edge bounds). The constructive direction explicitly realizes K5/2 using interval labels and pulls back by the same floor lift. The exact rational witness gap 1/(4r+2) and arbitrarily-close witness ratios are formally proved for every real c>5/2.

The theorem is the complete finite positive-interval-contact classification; the general geometric realization equivalence for CBU/homomorphism closure and definition of circular chromatic number are prose prior bridges, not claimed formalized here. The source's graph-level Problem 36 universal sufficient cutoff follows from the identified exact finite class and prior closure, but the present module does not represent full-dimensional boxes or all graphs' χ_c.

## Reproduction
Save PASS as CBUCycle.lean, Check as Check.lean, build as build.sh. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. With exact compiler and prebuilt pinned dependency checkout, run LEAN_BIN=/path/to/lean CBU_DEPS=/path/to/mathlib/.lake/packages bash build.sh (mathlib itself included as a child dependency root, e.g. symlink). Local pinned replay, not public CI.

Author fresh separate-object build and standalone importer EXIT0; 72 axiom reports (36 distinct, 30 full standard axioms, 5 propext only, 1 axiom-free). No warnings/errors/admissions/custom axioms. Author log SHA256 4617807f75c3d70b0caf410cbfd3fa7c91711ce0b2b8f9a59a9ca87af09e5af2.
Source 21079 bytes SHA256 f33b9ab5669c037904878b54cdf9b2f60ee9add2d68551f94f9c22c222174947.
Check 2651 bytes SHA256 aa41d0b4dc0a0fef0a53d2bf3c8ed3bc587eb2d4392f59e02f0b02e07f4521ac.
Build 1621 bytes SHA256 04420508a30a8db5017d8caf2a8b50917e4431c9557c9a6270eede348254f707.
Independent root separate-object replay EXIT0, all input hashes match, 72 reports / 36 unique, 30 standard full, 5 propext only, 1 axiom-free. No warnings/errors/admissions/nonstandard axioms. Independent replay log SHA256 ed95e45e18bd29fe4639399677ca5f84a15ab27c574d2793613b3f6b6a2463b5.
