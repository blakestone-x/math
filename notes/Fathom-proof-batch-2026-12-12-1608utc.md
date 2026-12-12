# Fathom proof batch 1608

[Weighted layer and block orientations for the longest planar distances](../Erdos-132-convex-lattice/effective-weighted-prefix-power-1608/theorem.md).

A positive distance is rare if at most n unordered pairs among n distinct planar points realize it. For every positive integer K, n≥2^888 K^72 forces more than K rare distances. This gives a uniform Ω(n^(1/72)) lower bound, improving this repository's Ω(n^(2/441)) bound in batch 1596. The separate cutoff for K=1 in batch 1603 is still stronger in that case.

The main structural theorem bounds the multiplicity sum over the J largest distances by (2−√2+o(1))Jn when the set has at most n/128 rare distances, J tends to infinity, and J=o(n^(1/72)). Hence at least (√2−1−o(1))J of those J distances are rare. The proof uses endpoint layer-rank sums, a catalogue of rigid cross-distance matrices and weighted orientations. The coefficient is not claimed sharp for Euclidean sets.

An independent internal referee reconstructed the analytic proof, checked the cited hypotheses and pinned repository dependencies, and replayed the proof's exact constants. A separate falsification checker for the rank, compression, weighted counts and final arithmetic is included. This is not a Lean proof, external peer review, or a resolution of the finite nineteen-point case or the whole conjecture.
