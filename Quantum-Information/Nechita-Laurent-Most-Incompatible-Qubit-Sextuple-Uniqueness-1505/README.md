# Unique most incompatible sextuple of dichotomic qubit measurements

**Status:** candidate full answer to Nechita–Laurent's first Section 6 open question (also Remark 5.6), two independent completed mathematical audits. External peer review and exhaustive priority verification pending.

[Nechita and Laurent, arXiv:2612.36545v1](https://arxiv.org/abs/2612.36545), had established the optimal white-noise compatibility degree sqrt(10)/6 and an optimizer for six dichotomic qubit settings. This note proves that every optimizing sextuple is equivalent, up to simultaneous unitary conjugation, setting permutations and individual outcome relabeling, to six **sharp** measurements along the edge lines of a regular tetrahedron.

The rigidity mechanism is an elementary finite-coordinate perturbation of a cut-polytope witness: every nonzero off-diagonal entry must lie in a tight triangular hypermetric constraint. The resulting Gram alphabet {0, ±1/2} and tight-frame identity force the tetrahedral lines. The constant, optimizer existence, classical facets and contraction are prior inputs, explicitly credited. It does not determine the five-setting optimum or assert laboratory/hardware performance.

- [Paper PDF](paper.pdf), [LaTeX](paper.tex)
- [Prior-art check](prior-art.md)
- [Independent mathematical audit 1](audit-1.md), [audit 2](audit-2.md)
- Verify files with `sha256sum -c SHA256SUMS`.

Five-page PDF compiled from the exact independently audited source.
