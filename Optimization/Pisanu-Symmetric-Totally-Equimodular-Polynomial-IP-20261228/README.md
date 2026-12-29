# Polynomial-time integer programming for symmetric totally equimodular matrices

**Affirmative answer to Pisanu §6 (second open question).** Given a rational symmetric totally equimodular constraint matrix A, rational objective c and RHS b, integer optimization over Ax≤b has a deterministic polynomial binary-input-time algorithm, including feasibility, unboundedness and finite optimizer. More generally any rational rectangular A for which BOTH A and its transpose are totally equimodular has the same property. This does not claim polynomial IP for unrestricted TE matrices, which is NP-hard in general.

[Full proof and constructive algorithm](proof.md) · [Two independent cold audits](audit.md) · [Exact primary source](https://arxiv.org/html/2612.34857v1#S6)

The source's signed graph classification is essential and credited. Components reduce to TU LP, determinant-two parity-box optimization, thin complete two-branch TU LP, or fixed-dimensional Lenstra optimization. Signed duplicate objective differences handle kernel directions and unboundedness explicitly. Free variables as in the stated source question; constraints nonnegative only if explicitly encoded in A. No claim of strong polynomiality. Internal audits not external peer review; priority provisional.


[Actual Lean parity/thin TU/duplicate core](Lean-Actual-Parity-Thin-TU/README.md), exact independently replayed finite mathematics; complete IP complexity remains prose.
