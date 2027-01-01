# No universal linear flag pulling for hypergraphic polytopes

**Negative answers to Backman–Santos Questions 1.2(1) and (2)** (arXiv:2612.49341v1). We construct an explicit 19-dimensional hypergraphic polytope, the sum of 45 distinct standard simplices of dimensions 2 or 3, for which no regular fine mixed subdivision admits a flag pulling refinement ordered by a single ambient linear functional.

The construction uses 15 exposed selector faces sharing five core coordinates. Each face is a relabelled translate of the source's known local obstruction, Example 4.10. Every generic ambient linear order has a median core weight and a partition of the other four into lower and upper pairs. Its corresponding selector face has a missing triangle in either possible fine mixed subdivision. Restriction to that face preserves both the mixed structure and the pulling order, and the missing triangle remains missing globally.

The source's local example and witnesses are prior; the new result is the simultaneous obstruction for every subdivision and every ambient linear direction. We do not claim a counterexample to arbitrary flag pulling or quadratic triangulations: **Question 1.2(3) remains open.**

Our [prior cactus-incidence theorem](https://github.com/blakestone-x/math/tree/de6ead9eaa08cfed9aea1f753a0e714053c2cc86/Combinatorics/Kelvin-Backman-Santos-Incidence-Cactus-Hypergraphic-Quadratic-Triangulations-20270101) uses different summand-specific orders rather than one ambient linear functional, so is compatible with this result.

- `paper.tex`: complete analytic proof.
- `checker.js`, `checker-output.txt`: exact supplementary witness verification, 15 gadgets, 20 coordinates, 45 distinct summands, 120 core orders, 240 chains and 720 pair checks. Run `node checker.js`.
- `VERIFICATION.md`: exact review and prior scope.

No absolute priority or external referee acceptance is claimed.
[Compiled paper](paper.pdf).
