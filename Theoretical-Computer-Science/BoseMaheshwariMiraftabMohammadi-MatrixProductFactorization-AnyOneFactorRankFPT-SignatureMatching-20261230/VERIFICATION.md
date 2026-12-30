# Verification

Frozen proof: 12,683 bytes, December 30, 2026. Two independent mathematical hard passes (root reviewer and prior-art reviewer). They checked the rank bound via column-basis restriction; false-twin quotient construction; rank of nonempty blow-up; zero target columns and impossible mixed second-factor edges across isolated/nonisolated first-factor vertices; signature equation including diagonal entries; binary counts; class-pair matching and internal evenness; the simultaneous-rank joint-type occupancy equations; and active-set reduction by one factor's edge count. Exact second-factor rank is not asserted in the one-rank or one-edge-cap reductions that delete irrelevant edges. The joint-type formulation separately handles exact rank bounds on both factors.

The direct source is arXiv:2612.22408v1, §6 Open Problems 6 and 9. The priority review found no direct matching factor rank or edge-count FPT theorem in focused current and historical searches, the repository source-ID check, or the full live WRS index (14,045 records). Other WRS results for this source, P010139 (prescribed singular left factor) and P010136 (connected cubic hardness), address different questions. The source's ordinary NP-completeness and classical Lenstra fixed-dimensional integer programming are credited.

Run: python verify.py

This compares the prescribed-first-factor signature feasibility criterion, solved by direct enumeration of signature population sum vectors for each class, with independent brute enumeration of all possible second adjacency matrices. Exhaustive over all simple adjacency targets and first factors through n=5: 1,052,741 tested (A,B) cases, 1,052,741 independently enumerated (B,C) products, 1,183 feasible (A,B). No discrepancy. This diagnostic illustrates the exact signature lemma; the theorem follows from the proof, not finite extrapolation.

PDF: two clean TeX compilation passes and rendered visual inspection.
