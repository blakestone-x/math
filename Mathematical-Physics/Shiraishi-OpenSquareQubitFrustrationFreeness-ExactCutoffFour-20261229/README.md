# Exact qubit frustration-freeness cutoff four on open squares (OQP PU2, qubit case)

For the source’s homogeneous anisotropic two-body nearest-neighbor qubit projectors on an open L×L square, frustration-freeness at L=4 implies a pure product assignment periodic with period at most two in each direction, giving frustration-freeness for every open size. A rational rank-two horizontal kernel with product arcs 0→1→+ and unrestricted vertical edges is frustration-free at L=3 but not L=4; hence the sharp minimum cutoff is L_open(2)=4. This resolves the qubit cutoff part of [Shiraishi arXiv:2611.07337v1, supplement §I.3.2](https://arxiv.org/abs/2611.07337) / OQP PU2 in the stated open-square model. Uses the Arad–Santha–Sundaram–Zhang quantum 2-SAT singles/dimers theorem and exhaustive classification of projective product relations. Three independent internal hard mathematical audits; rolling last-90-day source/topic and direct registry gate provisionally clear. No local dimensions d≥3, odd periodic, general 1D or experimental claim.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** internally audited mathematical proof, not external peer review or absolute priority determination. Qubit case only.

[Dimension-independent qubit open-hypercube frustration-freeness cutoff four](../Shiraishi-QubitFrustrationFreeness-AllSpatialDimensions-ExactOpenCutoffFour-20261229/README.md).

[Dimension-independent qubit periodic-hypercube cutoff three and parity classification](../Shiraishi-QubitFrustrationFreeness-AllSpatialDimensions-ExactPeriodicCutoffThree-20261229/README.md).

[Lean verification of qubit binary extension, odd torus rigidity and literal sharp product kernels](Lean-Binary-Core-And-Sharp-Kernels/README.md). 18 actual declarations (36 reports in independent fresh full module and importer: 28 standard triplet, six propext/Quot.sound, two no axioms), zero warnings/errors/admissions. Formalizes all 16 binary relation tables, arbitrary spatial dimension open [4]^D to an infinite period-two binary assignment, arbitrary odd finite torus existence of a common constant binary ray via cyclic step injection, and explicit rank-two product-kernel arcs, sharp three-chain/no-four-chain witness and cross-only periodic lower. Quantum 2-SAT product reduction, nonbinary Möbius/clause cases and full geometric/projective argument remain prose. No fully formalized Hamiltonian theorem claim.
