# Aaronson separable mixed-state order gap: actual all-dimensional finite joint-law optimization formal proof, author-local fresh-wrapper PASS (December 25, 2026)

Source reviewed v4 SHA256 5b146d49b1e8415a4aecc8105e04f27ed85b8ddcb59debc2808776823a4a5a1e. This formalizes the exact sharp Theorem3 finite stochastic joint-law optimization after the manuscript's algebraic Fourier/Born-marginal reduction, including explicit cyclic doubly stochastic witness, total variation as half of the L1 difference between actual reference and reversed joint tables, positive gap in every dimension and exact qubit constant. It does not formalize quantum density matrices/unity/Born marginals nor the full-rank perturbation Theorem2/Section8; no complete quantum model theorem formalized or external priority claim. For uniform observed marginals, the source's AB joint table is q^-3 1_{a'=b}, BA joint table is q^-2 X_a(j,b) R_j(a',a). The module proves both total masses one under precise row-stochastic conditions. Nonnegativity follows directly from formulas and required nonnegative kernel entries. It derives the overlap by restricting to matching entries, proves TV=1−overlap, proves sharp cap-simplex bound via explicit finite-set induction (no optimization compactness or existential extremizer assumed), uses finite Cauchy-Schwarz to bound every pair row overlap, constructs the k-filled coordinates and remainder in actual ZMod q via Fin↔ZMod equivalence, and verifies all four local rows/columns for the feasible cyclic assignment. Final `exact_joint_TV` states all q≥2, k=Nat.sqrt q, D=1−[k/q+(1−k/√q)^2], every admissible pair has TV≥D and an admissible doubly stochastic pair achieves equality. Upper bound only needs the relevant row sums as in source; equality verifies all row and column constraints. `gap_positive` proves D>0 every q≥2, `two_dimensional_gap` proves D2=√2−1. No sorry, admit or custom axioms; all 23 source +4 importer axiom reports standard [propext, Classical.choice, Quot.sound].

Actual Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Wrapper verifies all nine dependency git pins, uses existing official dependency object cache and fresh proof object directory, separately runs modern public-import standalone Check.lean. Author source EXIT0 then independent *fresh objects* author wrapper EXIT0; no independent public checkout review yet. For public package clean rebuild from folder with included lean-toolchain and manifest, `lake update`, `lake exe cache get`, `bash build.sh`; or point AARONSON_DEPS and LEAN_BIN at compatible pinned cache/toolchain. 

Exact durable notes the corresponding research note Export as corresponding filename. SHA256:
```
543134b69ddf4ee87bac30325b5592108476e008ff4d86f735506fcdd3a8fa27  AaronsonCap.lean
ce1e3edfdae890de86aee93b836e0c18def84ebdf53cc6dca27c55ca70850a4b  Check.lean
f81b8e59d0e05faed01553224e59faca07d736ce4cf6c3d0cf22a8a1820620fe  build.sh
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
6a787562bc71dcbcee4480836685db3042446d89269cbe0cde88ef5633a4a280  lakefile.lean
81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0  lake-manifest.json
```
Actual local wrapper:
```sh
ROOT=the local working directory
cd "$ROOT/aaronson-cap-lean-r4"
AARONSON_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" bash build.sh
```
Objects and complete log hashes:
```
c62504852ed1e3e51c363aaeff7e4974b0e6b8d0f33eb24e4a62bac0c4474914  the fresh proof directory
6d1720ef2320e1f70c16d9079a7bc69d407e53050842e43e2268bf571cdffe84  the fresh proof directory
d6749f3a129fca97a63e118edb051dd30c9e95d2457eb4aa937dba1a86ea303e  the fresh proof directory
```
Actual source axiom reports and standalone importer propositions:
```
'AaronsonCap.gap_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.two_dimensional_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.referenceJoint_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.reverseJoint_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.jointTV_overlap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.reference_reverse_overlap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.exact_joint_TV' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.overlap_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.overlap_cyclic_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.sqrt_cap_arithmetic' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.optimalOverlap_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.exact_cyclic_optimization' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.profile_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.profile_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.profile_sum_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cyclicProfile_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cyclicProfile_sum_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cyclicKernel_stochastic' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cyclicKernel_overlap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cap_unit_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cap_unit_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.cap_mass_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.capped_overlap_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 AaronsonCap
AaronsonCap.exact_joint_TV (q : ℕ) [NeZero q] (hq : 2 ≤ q) :
  have k := q.sqrt;
  have D := 1 - (↑k / ↑q + (1 - ↑k / √↑q) ^ 2);
  (∀ (X R : ZMod q → ZMod q → ZMod q → ℝ),
      (∀ (a j b : ZMod q), 0 ≤ X a j b) →
        (∀ (j b a : ZMod q), 0 ≤ R j b a) →
          (∀ (a j : ZMod q), ∑ b, X a j b = 1) →
            (∀ (j a : ZMod q), ∑ b, R j b a = 1) →
              D ≤ AaronsonCap.jointTV q (AaronsonCap.referenceJoint q) (AaronsonCap.reverseJoint q X R)) ∧
    ∃ X R,
      (∀ (a j b : ZMod q), 0 ≤ X a j b) ∧
        (∀ (j b a : ZMod q), 0 ≤ R j b a) ∧
          (∀ (a j : ZMod q), ∑ b, X a j b = 1) ∧
            (∀ (a b : ZMod q), ∑ j, X a j b = 1) ∧
              (∀ (j a : ZMod q), ∑ b, R j b a = 1) ∧
                (∀ (j b : ZMod q), ∑ a, R j b a = 1) ∧
                  AaronsonCap.jointTV q (AaronsonCap.referenceJoint q) (AaronsonCap.reverseJoint q X R) = D
AaronsonCap.exact_cyclic_optimization (q : ℕ) [NeZero q] (hq : 2 ≤ q) :
  have c := 1 / √↑q;
  have k := q.sqrt;
  (∀ (X R : ZMod q → ZMod q → ZMod q → ℝ),
      (∀ (a j b : ZMod q), 0 ≤ X a j b) →
        (∀ (j b a : ZMod q), 0 ≤ R j b a) →
          (∀ (a j : ZMod q), ∑ b, X a j b = 1) →
            (∀ (j a : ZMod q), ∑ b, R j b a = 1) → AaronsonCap.overlap q c X R ≤ ↑k / ↑q + (1 - ↑k / √↑q) ^ 2) ∧
    ∃ X R,
      (∀ (a j b : ZMod q), 0 ≤ X a j b) ∧
        (∀ (j b a : ZMod q), 0 ≤ R j b a) ∧
          (∀ (a j : ZMod q), ∑ b, X a j b = 1) ∧
            (∀ (a b : ZMod q), ∑ j, X a j b = 1) ∧
              (∀ (j a : ZMod q), ∑ b, R j b a = 1) ∧
                (∀ (j b : ZMod q), ∑ a, R j b a = 1) ∧ AaronsonCap.overlap q c X R = ↑k / ↑q + (1 - ↑k / √↑q) ^ 2
AaronsonCap.gap_positive (q : ℕ) [NeZero q] (hq : 2 ≤ q) : 0 < 1 - (↑q.sqrt / ↑q + (1 - ↑q.sqrt / √↑q) ^ 2)
AaronsonCap.two_dimensional_gap : 1 - (↑(Nat.sqrt 2) / 2 + (1 - ↑(Nat.sqrt 2) / √2) ^ 2) = √2 - 1
'AaronsonCap.exact_joint_TV' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.exact_cyclic_optimization' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.gap_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.two_dimensional_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS proof module and standalone importer; logs and objects the fresh proof directory
```
