# Fractional nonpartitionability of simplicial balls

**Internally audited research draft.** We give a negative answer to Karim Adiprasito's 2023 [MathOverflow Question 454551](https://mathoverflow.net/questions/454551/), which asks whether a signed face-weight function on a triangulated ball that is nonnegative on every facet-topped Boolean interval must have nonnegative total weight.

Using Yirong Yang's [December 2026 preprint](https://arxiv.org/abs/2612.45827v1), we prove that his known constructible PL 3-ball B25,84 is not even fractionally partitionable. A linearized local obstruction has four leaf blocks demanding at least four units of fractional coverage across only three vertices. It produces an explicit integer signed certificate: 95 nonzero weights in {−1,+1}, total −1, and all 1,344 facet-topped intervals have nonnegative sums. A second independent 63-face certificate also gives total −1. Both certificates replay exactly without a solver.

The same argument applies to Yang's infinite family; link restriction and coning give infinitely many examples in every dimension d≥3. Yang's ordinary nonpartitionability results and the ball construction are prior, and Sanyal's accepted MathOverflow answer for general Cohen–Macaulay complexes is also prior. We address the literal ball question left open on its public page. No sphere result, smallest-size result, certificate optimality, formal proof-assistant validation, or external peer acceptance is claimed.

Run `python checker.py` and `python independent-checker.py` to reproduce the exact certificates. See manuscript.tex for the complete proof and VERIFICATION.md for audit scope.
