# Independent verification and scope

Two independent nonauthor analytic reviews (prior and referee) separately verified the arbitrary-C and all-k boundary constructions. The final manuscript includes the stronger all-k version, which subsumes the arbitrary-C result at k=1.

Reviewed points:

- Compatibility of the new scale separation a_j=floor(N_j^{1/4})≫M_{j−1},N_{j−1} with the pinned core construction; all original sparsity properties are preserved.
- Exact continuous interval-union function F_k(c), continuity and endpoint limits, and transfer to integer sums with every number of current-stage summands.
- Uniform negligible contribution from all previous stages, one-sided nonnegative-summand constraints, attainment of upper β, and lower zero at the stage cutoff.
- Positive lower α: transition interval padding by zero, exact sum of k periodic blocks, cutoff truncation, residue width for every possible number of current summands, and all-prefix error bounds.
- All endpoints (0,0), (0,1), (1,1), simultaneity for real α, β and every fixed k, with one B and potentially different A.
- Necessity of the two boundary edges from the pinned core theorem.

No numerical experiment or formalization is claimed; the proof is analytical. Independent internal checks are not external peer review.

## Prior and dependencies

- [Pinned primary Kelvin manuscript](https://github.com/blakestone-x/math/blob/33d20ddb18898ab914c1ff5fadac45d2723dbeaa/Additive-Combinatorics/Kelvin-FaisantGrekosPandeySomu-Sparse-Sumset-Density-Spectrum-20261230/paper.tex), Section 3, establishes the sparse obstruction and its exact stage construction. The present result makes a further allowable scale choice, rather than claiming every arbitrary instance of the original B has this spectrum.
- [Faisant–Grekos–Pandey–Somu](https://arxiv.org/abs/1809.07584), §5 Q3/Q6, asks prescribed-density questions for infinite or zero-density B.
- [Grekos–Pandey–Somu](https://doi.org/10.2478/UDT-2024-0007), Uniform Distribution Theory 19 (2024), 87–96, [arXiv:2612.47045v1](https://arxiv.org/abs/2612.47045), proves prescribed interior density pairs for finite B of fixed diameter. This is a different scope; no contradiction.
- The primary packet records the rolling 90-day plus older search, including Leonetti–Tringali's positive upper-Buck-zero result and Chu's corrected highly-sparse scope. No exact equivalent pair spectrum of this specially constructed B was found in the inspected sources; worldwide priority is not assured.

No general characterization of all infinite B, no conclusion for multiplicatively highly sparse sets, and no additional o(h(x) log x) sparsity assertion in this companion.
