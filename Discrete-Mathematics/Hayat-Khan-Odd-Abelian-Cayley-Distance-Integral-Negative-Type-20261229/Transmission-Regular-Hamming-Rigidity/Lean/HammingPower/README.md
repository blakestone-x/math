# Lean verification of literal prime-power covariance and binary-component structure

[Proof](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](root.log).

Nine declarations / 18 standard-only axioms reports. The literal prime-power covariance equation forces component size p^e and the two complementary marginal counts, using actual padicValNat factorization and valuations. Actual finite binary array classification forces uniformly one-hot or uniformly one-cold rows, then injective tuple cardinality yields bijection. Tight-frame/ADE/geodesic metric reduction and full spectral hypothesis identification remain prose. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, pinned cached dependencies HAMMINGPOWER_DEPS and LEAN_BIN. Both root proof and standalone importer exit0. Full SHA-256 16346ec55f92592dad94e6b77bc26d6f5accf0c703d59247a9115e23bc28dff2.
