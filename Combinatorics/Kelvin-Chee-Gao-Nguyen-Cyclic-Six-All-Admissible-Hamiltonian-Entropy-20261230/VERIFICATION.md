# Verification

## Exact source and dependency
Chee–Gao–Nguyen arXiv:2612.45607v1 §8 explicitly identifies both order-six groups, together with C2², as their smallest outstanding entropy questions. Source Lemma 4.1 uniform subgroup bound, Theorem 4.2 order-three admissibility, Theorem 3.2 at-most-one-fixed-point restriction, Eq. 4 denominator entropy, and Glebov–Luria–Sudakov Theorem 1.3 are credited priors.

The earlier independently reviewed fixed-vertex theorem for C2×H (H odd) covers the odd n≡1 mod6 and even n≡2 mod6 cyclic-six cases; it is linked by immutable commit in the manuscript. The new result concerns only the missing no-fixed progression n=6m, both parities. The union establishes all asymptotically admissible orders.

## Independent analytical reviews
Two independent reviewers passed each new parity construction.
- Even m: exact invariant omitted matching, H-transversal and reserved cycle voltage, deletion incidence degrees, two simple regular quotient layers, shared inter-fibre edges for physical parity swaps, reflected/rotation lift and recoverability.
- Odd m: unpaired fibre matching avoids reserved offsets, degree compensation at this fibre, exclusive perfect matching across a fixed balanced split, regularity after transfer, guaranteed shared edge incident to unpaired fibre on every quotient Hamilton cycle, parity swap and recovery.
- Both: pseudorandom cut concentration, GLS counting, excess-group uniform bound, exact isomorphism count and admissibility restrictions.

The proofs are analytical; no formal verification or external journal acceptance is asserted. Targeted recent and older searches did not locate an equivalent full entropy theorem; no absolute priority guarantee.

## Supplementary finite diagnostic
Run `node checker.js`. The code checks finite no-fixed C6 fixtures at m=6,8,10,13,17,21, three successful deterministic parameter seeds per width; finite odd-width matching failures can be skipped because the proof establishes asymptotic high-probability existence. Actual JavaScript output:
```
{"cases":18,"edgeChecks":58671,"layerDegreeChecks":1368,"reservedCycleVertices":2700,"overlapChecks":1008,"matchingChecks":225}
```
The diagnostic checked host edge-orbit multiplicities, reserved-cycle connectivity, simple layer degrees, exclusive matching transfers and guaranteed parity-exchange overlaps. All passed; it is not an asymptotic entropy proof.

