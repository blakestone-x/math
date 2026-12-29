# Matricial dimension is computable for every additive submonoid of the nonnegative integers

**Full algorithmic result.** Given any finite generators of an additive submonoid and any input number field, a single terminating algorithm determines the least matrix size whose integral powers occur at exactly those exponents, and produces a minimum-size representing matrix. Unlike the numerical-semigroup paper, this covers infinitely many omitted exponents, including entire residue classes. The submonoid {0} is also covered.

**Original question and exact prior.** The introduction of Chinn–Feng–Garcia–Jiang, [Numerical semigroups from rational matrices IV](https://arxiv.org/abs/2510.15209), Bulletin Australian Math. Soc. 114 (2026) 333–348, asks for general determination of matricial dimension. [Chhabra–Garcia–O'Neill](https://arxiv.org/abs/2407.15571), Corollary 3.6, already proves the multiplicity upper bound for all nonzero additive submonoids; that existence bound is not new. The December 2026 [number-field paper](https://arxiv.org/abs/2612.41322) gives a full dimension-two classification and field-dependence examples. The present work does not claim either of those results.

**New mechanism.** For an integral m-th power B, the canonical local Fitting projection E(B) is the limit of factorial powers. Finite-monoid periodicity proves continuity and a finite ring-formula characterization. The existence of any integral matrix power in a given residue class is then exactly equivalent to integrality of A^r E(B) at every finite place. This converts all absent residue classes into finitely many first-order conditions. The numerical companion supplies the established adele interpretation and open-integrality descent; the new projection predicate is continuous, so the same approximation argument applies.

**Scope and credit.** Numerical companion: [research repository](https://github.com/blakestone-x/math), manuscript “Computability of matricial dimension over number fields via finite adeles,” December 29, 2026. The main paper credits the general adelic model theory of Weispfenning and Derakhshan–Macintyre, uniform valuation definitions of Cluckers–Derakhshan–Leenknegt–Macintyre, and the classical Fitting splitting. It proves exact computability, not a practical complexity bound, a closed-form classification, or unrestricted field independence. It additionally establishes sufficient invariance under isomorphic finite adele rings. The result received two independent internal hard cold audits and director review; external expert review and an exhaustive priority determination remain outstanding. Indexed exact searches found no prior decision application, but direct WRS search was unavailable in the final gate.

Standalone TeX and PDF accompany the proof packet. No software implementation or Lean formalization is claimed.


**Companion:** [Numerical-semigroup decision method](../Chinn-Feng-Garcia-Jiang-MatricialDimension-AllNumberFields-20261229/README.md).

Root compiled both manuscripts twice and inspected every page. Independent cold reviews passed; external peer review and priority remain provisional.
