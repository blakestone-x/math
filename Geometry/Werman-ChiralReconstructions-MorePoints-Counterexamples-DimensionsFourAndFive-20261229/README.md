# Shared subset Radon partitions do not guarantee chiral reconstruction: rational examples in dimensions four and five

Negative answer to Werman arXiv:2612.43391v1 §6 third (more points) universal question. Explicit generic rational two-image configurations with d+3 points in dimensions d=4 and d=5, each deleted-point d+2 subset sharing a Radon sign partition across both images, and explicit ordinary finite-camera reconstruction with proper positive determinants, but no chiral reconstruction even allowing nongeneric scenes. Dimension4 uses exact rank-seven Gale pencil with only one real singular direction; dimension5 exact rank-eight unique skew form. Two independent cold audits and exact standard-library Fraction checkers replayed separately, source and PST2022 antecedents credited, rolling90d source/author/topic WRS no exact matching witness. This manuscript does not claim dimension3 or minimal dimension; priority provisional.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact d=4 checker](check_d4.py) · [Exact d=5 checker](check_d5.py)

PDF SHA-256: `b83e3975bfff38a1e69319e01fd6295365723a4d913b44384ad4549da5335759`.

Substantial AI assistance disclosed; no external peer review.


[Stronger dimension-three companion](../Werman-ChiralReconstructions-DimensionThree-SixPoints-FullCounterexample-AntipodalGaleSignGraph-20261229/README.md) with d2 affirmative construction and smallest failing dimension.

## Lean finite algebra supplement

[Lean verification of Werman dimension-four exact finite algebra and data](Lean-D4-Exact-Algebra/README.md). 28 actual declarations and 56 axiom reports (54 standard three axioms, two propext-only), six mathematical modules and successful standalone importer in two independent fresh pinned builds. Kernel checks seven literal Gale pencil equations, unique singular line, impossibility of positive real rank-two factor, exact integer/real Gale annihilation and all sorted triple minors, all seven Radon dependency agreements and exact scaled camera products, positive homogenizers and mixed depth signs. Camera rank minors, geometric equivalence with reconstruction, Radon uniqueness and the full higher-dimensional chirality theorem remain prose; no claim of full Lean proof of the geometric theorem.
