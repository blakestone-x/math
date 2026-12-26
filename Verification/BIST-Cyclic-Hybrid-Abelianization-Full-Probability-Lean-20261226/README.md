# Cyclic prime-power hybrid reconstruction and finite-group abelianization in Lean

**Status:** eleven actual Lean 4.30.0-rc1 proof modules freshly built against nine pinned built dependencies, independent exact frozen checker import, and independent mathematical scope audit. Standard axioms only in checked declarations.

For every finite group of order n≥36, m=20480n iid uniform ordered-pair queries, failure≤2^(1−n) for actual recovered subgroup isomorphic to Abelianization G. Recovered subgroup order equals n iff G commutative. Hybrid ordinary/projective matrix target family plus all prime-power cyclic divisors recovers G/(R_T∩[G,G]), with explicit budget m=2560(6n(max D 1)^2+2n+ell+1). Cyclic groups represented as complex 1×1 matrices; no sharp local-ring VC bound, executable/runtime claim, unrestricted group isomorphism or formal lower bound.

[Hybrid proof](BISTHybrid.lean) · [Scope audit](scope-audit.md) · [Independent importer](independent-importer.md) · [Build](build.sh) · [Canonical matrix group layer](../BIST-Canonical-Named-Matrix-Groups-Full-Reconstruction-Lean-20261226/README.md)
