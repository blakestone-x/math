# Dimension-independent qubit periodic-hypercube cutoff three and parity classification

For every spatial dimension k≥1, odd periodic side L≥3 is frustration-free iff a constant product ray satisfies all directional kernels; even L≥4 iff the open side-four test holds and a two-periodic product assignment exists. Thus a single periodic side-three test implies frustration-freeness at every periodic side L≥2 and the maximum-index cutoff is exactly three in that convention (source antiferromagnet example provides sharpness). Extends the periodic counterpart in [Shiraishi arXiv:2611.07337v1 supplement §I.3.1](https://arxiv.org/abs/2611.07337). Two independently audited all-dimensional proofs; prior source/topic/registry gate provisionally clear. Side2 separately treated; no L1, local dimension≥3, or arbitrary graph claim.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

[Two-dimensional open-square core](../Shiraishi-OpenSquareQubitFrustrationFreeness-ExactCutoffFour-20261229/README.md) · [Open all-dimensional companion](../Shiraishi-QubitFrustrationFreeness-AllSpatialDimensions-ExactOpenCutoffFour-20261229/README.md).

**Status:** internally audited mathematical proof, not external peer review or absolute priority determination.

[Lean verification of qubit binary extension, odd torus rigidity and literal sharp product kernels](../Shiraishi-OpenSquareQubitFrustrationFreeness-ExactCutoffFour-20261229/Lean-Binary-Core-And-Sharp-Kernels/README.md). 18 actual declarations (36 reports in independent fresh full module and importer: 28 standard triplet, six propext/Quot.sound, two no axioms), zero warnings/errors/admissions. Formalizes all 16 binary relation tables, arbitrary spatial dimension open [4]^D to an infinite period-two binary assignment, arbitrary odd finite torus existence of a common constant binary ray via cyclic step injection, and explicit rank-two product-kernel arcs, sharp three-chain/no-four-chain witness and cross-only periodic lower. Quantum 2-SAT product reduction, nonbinary Möbius/clause cases and full geometric/projective argument remain prose. No fully formalized Hamiltonian theorem claim.
