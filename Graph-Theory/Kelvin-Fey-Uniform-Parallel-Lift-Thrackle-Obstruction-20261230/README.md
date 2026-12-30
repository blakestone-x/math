# A structural obstruction to uniform parallel lifts of planar thrackled cycles

**Status:** internally independently audited analytic theorem; external review and priority provisional.

Seth Fey ([arXiv:2612.45921v1](https://arxiv.org/abs/2612.45921), §3 and §5, Question 1) found planar thrackled cycles with crossing sums exceeding the parity-minimal values, and explicitly leaves general attainability and unboundedness open. Conway doubling is a known way to increase crossing sums once.

We prove that under an explicit uniform, all-forward local parallel-lift model with any number of sheets:

- Every pair of through-arcs in a vertex disk must cross exactly three times. All same-bundle crossings are forced into vertex neighborhoods.
- Every vertex reverses sheet order, every edge strip preserves it, and monodromy is reversal raised to the base cycle length. No connected local lift with three or more sheets exists.
- The lifted union obeys the winding bound `|Σ_all(e') − k Σ(e)| ≤ k−1`.
- Arbitrarily repeating these uniform local lifts and selecting components can only amplify a seed's maximum crossing magnitude once, by the classical odd-to-even doubling. The bound is M from even seeds, or 2M+1 from odd seeds.

The theorem is not a global restriction on arbitrary thrackles. Orientation-reversing, nonuniform and globally rerouted operations fall outside the stated model. We do not claim a solution of Fey's crossing-sum problem or Conway's conjecture. No numerical evidence is needed for the proof.

See manuscript.tex for complete definitions and proof, and VERIFICATION.md for review scope.


[Compiled manuscript](manuscript.pdf).
