# Every countable Baer termination ordinal at GK dimension two

This manuscript gives affirmative answers to [Chebotar–Lee–Puczyłowski (2010), Questions 8 and 9, p. 331](https://doi.org/10.1007/s00013-010-0172-7).

For every countable ordinal α, every field, and any positive eventually nondecreasing function g(n) tending to infinity, the construction gives a two-generated unital connected graded monomial algebra with:

- exact Baer termination ordinal α, including all countable limits;
- every successive layer a nonnilpotent orthogonal direct sum of nilpotent ideals with unbounded indices;
- locally nilpotent nonnilpotent Jacobson radical (x), strictly larger than the prime radical;
- Gelfand–Kirillov dimension two and cumulative growth O(n²g(n)), with growth/n² diverging.

Question 8 follows at the desired limit α. For Question 9 with parameter η choose α=η+1. The proof uses a single countable fair scheduling of repeated word blocks with sparse numerical gaps carrying ordinal labels, a confinement lemma, and exact coefficient isolation for arbitrary inhomogeneous elements.

## Scope and credit

Amitsur already constructed arbitrary termination ordinals for unrestricted algebras; the 2010 source already provides two-generated unital affine examples of every countable successor height (Theorem 7), and countable-dimensional examples for all countable heights (Theorem 5/Corollary 6). It explicitly leaves the two questions stated above open. Gubarev's [arXiv:2612.50077v1](https://arxiv.org/abs/2612.50077v1), dated December 31, 2026, proves the height-two quadratic example and optimal dimension/generator bound for nonnilpotent prime radical. Classical monomial radical and nonsemiprimitive prime examples are cited in the manuscript. We do not claim novelty for those prior statements.

No exact quadratic growth, finite-presentation or P=J result across all countable heights is claimed. The theorem is existential for arbitrary α and g. The two answers are treated as a single result package. Independent reviews are internal mathematical checks, not external journal peer review or a guarantee of priority.

## Files

- `paper.tex`: manuscript and full proof.
- `paper.pdf`: rendered manuscript (when bundled).
- `VERIFICATION.md`: proof/audit scope and prior checks.
- `checker.js`: exact finite-prefix diagnostic; run with `node checker.js`.
- `checker-output.txt`: observed diagnostic output.

The diagnostic checks finite stages, not actual transfinite termination; that conclusion follows from the proof.

## Companion: prescribed radical thresholds and finite principal Baer heights

[Read companion](Gubarev-Arbitrary-Radical-Power-Thresholds-Finite-Principal-Baer-Heights/README.md): Gubarev companion: arbitrary integer $t\ge3$ prescribed $W=P^t$ at GK dimension two, exact lacunary growth asymptotic and component nilpotence indices; separately arbitrary finite Baer heights with $P=J=(x)$ and slow superquadratic growth. Source t=2 and classical radical theory, CLP Theorem7 two-generated successor prior credited. Principal radical forces nilpotent final successor, not Q9. Dual independent math and final fidelity PASS; exact checks replayed.
