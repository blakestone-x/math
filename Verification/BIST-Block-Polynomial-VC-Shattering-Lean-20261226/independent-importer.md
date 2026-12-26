# BISTBlockVC exact cold object import PASS

Director cold fresh directory the fresh build directory Separate importer fed frozen Check source directly via stdin after byte comparison of frozen proof and checker to actual root objects. LEAN_PATH fresh object directory and exact nine pinned dependency build libraries, Lean 4.30.0-rc1. All nine signatures and standard axioms. Object and logs verified below. Both direct source and separate importer EXIT0; dependency objects reused, not fresh bootstrap. Author also verifier of importer; separate director cold build and geometry mathematical audit provide independence. No public replay yet.

```
a26d4faee5389dbc3bb2151fef30393c018c5faa2db550212e28f849b7e33c47  the fresh build directory
a909c20f40be5b11864653c8e5d1230d6f0d6d432f76bf3c2be12f1602fb5e37  the fresh build directory
50da78025c276d701370ad4e0cb1b90fe3b113000b9dc4bf13fe79aae217b3f3  the fresh build directory
94471d2f981b226cec170532a5ede307014e0b76e1e3fb932e3223e18c455cf3  the fresh build directory
fa31c67408de68c4a4b8a51a08f687d2345e0a0fb3f3802b23cb3a9cd9a7193e  the fresh build directory
BISTBlockVC.shattering_bound.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (X : Set (σ → F)) (D : ℕ)
  (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ D)
  (hs : ∀ (S : Finset I), ∃ z ∈ X, ∀ (i : I), i ∈ S ↔ ∃ j, (MvPolynomial.eval z) (P i j) ≠ 0) :
  2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (Fintype.card σ)
BISTBlockVC.witness_nonzero.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) (S : Finset I) (i : I) (hi : i ∈ S) :
  (MvPolynomial.eval (x S)) (P i (BISTBlockVC.witness P x h S i)) ≠ 0
BISTBlockVC.diagonal.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ] [Fintype I]
  [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) (S : Finset I) : (MvPolynomial.eval (x S)) (BISTBlockVC.product P x h S) ≠ 0
BISTBlockVC.off_diagonal.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) (S T : Finset I) (hst : ¬S ⊆ T) :
  (MvPolynomial.eval (x T)) (BISTBlockVC.product P x h S) = 0
BISTBlockVC.product_degree.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) (D : ℕ) (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ D) (S : Finset I) :
  (BISTBlockVC.product P x h S).totalDegree ≤ D * Fintype.card I
BISTBlockVC.independent.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) : LinearIndependent F (BISTBlockVC.product P x h)
BISTBlockVC.pad_injective.{u_2} {σ : Type u_2} [Fintype σ] (m : ℕ) : Function.Injective (BISTBlockVC.pad m)
BISTBlockVC.block_bound.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F] [Fintype σ]
  [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
  (h : BISTBlockVC.Shatters P x) (D : ℕ) (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ D) :
  2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (D * Fintype.card I)
BISTBlockVC.block_bound_variables.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F]
  [Fintype σ] [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F)
  (x : Finset I → σ → F) (h : BISTBlockVC.Shatters P x) (D : ℕ) (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ D) :
  2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (Fintype.card σ)
'BISTBlockVC.shattering_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.witness_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.off_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.product_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.independent' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.pad_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.block_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.block_bound_variables' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
```
