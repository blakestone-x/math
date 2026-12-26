# Determinant-free polynomial binary-input algorithm for maximal Graver walks with IP oracle

**Status:** Independent internal mathematical audits passed. Publication priority and external review remain provisional.

Full source §4 Open Question2: one auxiliary bounded IP per maximal Graver step, O(n log gap) oracle steps and binary-polynomial coefficients independent of numerical determinant. Additive normalized density and minimality mechanism; companion same-A oracle. No oracle-free or strongly polynomial claim.

[Proof](manuscript.md) · [PDF](paper.pdf) · [Independent audit](independent-audit.md) · [Director audit](director-audit.md) · [Source](https://arxiv.org/abs/2410.00656v1)

## Companion

- [Same-matrix oracle](same-matrix/README.md)

## Actual finite walk in Lean

[Complete finite walk and real multiplier maximality](../../Verification/Onn-Graver-Actual-Real-Maximal-Complete-Finite-Walk-Lean-20261226/README.md) now checks the exact density oracle formulation, bound on steps and maximality even among real multipliers with integer endpoints. Oracle execution complexity remains in the prose.
