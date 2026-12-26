# Actual arbitrary finite tropical partition theorem in Lean

Lean 4.30.0-rc1 and pinned Mathlib: for a surjective finite partition into at least three nonempty blocks, the explicit tropical sites have global sharp strong error bound F(x) ≥ m ε + d_tr(x,w), F(w)=m ε, a unique median up to common constants, exact separation 2ε for distinct sites, strict deleted-objective essentiality, and perturbation stability d_tr(x,w)≤2Ση_i. The exact author module and standalone importer have independently compiled and all inspected theorems report only the standard axioms. No sorry or admit.

This formalizes the central finite deterministic tropical-metric mechanism, not the matroid-flat topology classification or the full inverse theorem.

[Proof](TropicalMedianPartition.lean) · [Standalone importer](Check.lean) · [Build](build.sh) · [Root replay](root-build.txt) · [Checksums](SHA256SUMS) · [Parent proof](../../Geometry/Lin-Yoshida-Tropical-FermatWeber-Essential-Unique-Median-Matroid-Inverse-Classification-20261226/README.md).

Set TROPICAL_MEDIAN_PARTITION_DEPS to the pinned compiled Lean packages and LEAN_BIN to the pinned Lean.
