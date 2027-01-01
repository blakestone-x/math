# Exact relative Dao numbers and Ratliff–Rush stability from residue modules of parameter reductions

This note gives an exact finite criterion for Miranda-Neto, Queiroz and Trajano's Question 3.3 (arXiv:2612.03737v1) in two broad classes: arbitrary primary monomial ideals admitting a pure-power parameter reduction, in any dimension, and arbitrary homogeneous primary ideals admitting an equal-degree homogeneous parameter reduction in a standard graded Cohen–Macaulay algebra.

Write P for the reduction of Q and r for its reduction number. Split Q^r into fixed finite graded modules over the polynomial parameter subring. For each module, compute the highest socle degrees of the quotients by its degree-prefix submodules. Their maximum excess K gives exact third relative Dao number r+max(0,K−1), so equality with the reduction number holds exactly when K≤1. In two variables this is an explicit maximum of visible staircase gaps. The formula includes a strict example Q=(y^19,x²y^18,x^16y^10,x^19y²,x^20), P=(y^19,x^20), with r=8, s=11 and relative third Dao number 10. All field characteristics are allowed for the weak-colon formula; first relative Dao equality uses the source's infinite-field assumptions.

The standard source reduction-number identity (Proposition 2.8), earlier Ratliff–Rush algorithms, and the companion homogeneous-prefix result are credited. We claim no full answer to Question 3.3 for arbitrary local ideals, no mixed-degree nonmonomial parameter formula, and no external acceptance. The adjacent 2026 Al-Ayyoub–Tout paper on higher-dimensional monomial closure algorithms was checked through its publisher abstract and bibliography; full text was not accessible, so priority for closure computation itself is not asserted.

Main companion: [immutable repository version 9799f0d6f9c45db6ad86a89911114838c4a87696](https://github.com/blakestone-x/math/tree/9799f0d6f9c45db6ad86a89911114838c4a87696/Algebra/Kelvin-Ficarra-Exact-Homogeneous-Dao-Degree-Prefix-Socles-Caviglia-Quadratic-Counterexample-20270101).

## Files

- `paper.tex`: complete proof.
- `checker.js`, `checker-output.txt`: exact monomial example diagnostic (finite arithmetic, not the proof of the theorem).
- `VERIFICATION.md`: verification and scope.

Run with `node checker.js`.

[Compiled paper](paper.pdf).
