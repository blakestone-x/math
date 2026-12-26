# BISTBlockVCNumeric fresh exact combined object independent importer PASS

Root cold fresh combined pinned build in the fresh build directory Independent byte compare of both frozen source and exact Check against actual fresh objects. Standalone exact Check fed from frozen bytes (not local copy), imported fresh combined objects with existing pinned dependency libraries, EXIT0, five signatures and standard axiom sets. Root fresh base/numeric/check compilation 9+5+5 reports, no warnings/sorryAx. Not a fresh dependency bootstrap; author also separate importer verifier, director cold build and geometry cold source scope review are separate. No public immutable replay yet. Exact stronger degree-three arbitrary-block t<6V and source t<8V; no GL/PGL encoding or sampling claim.

```
exact_BISTBlockVCNumeric.lean
exact_Check.lean
exact_BISTBlockVC.lean
a26d4faee5389dbc3bb2151fef30393c018c5faa2db550212e28f849b7e33c47  the fresh build directory
a909c20f40be5b11864653c8e5d1230d6f0d6d432f76bf3c2be12f1602fb5e37  the fresh build directory
50da78025c276d701370ad4e0cb1b90fe3b113000b9dc4bf13fe79aae217b3f3  the fresh build directory
8942fbcc0f9a1a07fe537148287c961992527bf9b3aa9d51179f567d94fa2b47  the fresh build directory
0e0b78476346eef439d3503d900e93b97d33bdc35d00ed0ca9acb89575df7015  the fresh build directory
b7215450286a0ed8b534367c6cfef55f36a9762cf7926a8783542bb5ac66e3e0  the fresh build directory
49320d0f09d471dbd0fcb129e32f74fb5f206f45e5bbc46c9bf09cd0eb4650c1  the fresh build directory
ee77b100308065d7998cc985cb3dee818a0450ba979a032d84ed2ec716290e5b  the fresh build directory
BISTBlockVC.choose_weight_bound (n k : ℕ) (hk : k ≤ n) : ↑(n.choose k) ≤ 16 ^ k * (17 / 16) ^ n
BISTBlockVC.numerical_vc_six (V t : ℕ) (hV : 0 < V) (h : 2 ^ t ≤ (V + 3 * t).choose V) : t < 6 * V
BISTBlockVC.numerical_vc (V t : ℕ) (hV : 0 < V) (h : 2 ^ t ≤ (V + 3 * t).choose V) : t < 8 * V
BISTBlockVC.shattering_vc_degree_three_six.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F]
  [Fintype σ] [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (X : Set (σ → F))
  (hV : 0 < Fintype.card σ) (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ 3)
  (hs : ∀ (S : Finset I), ∃ z ∈ X, ∀ (i : I), i ∈ S ↔ ∃ j, (MvPolynomial.eval z) (P i j) ≠ 0) :
  Fintype.card I < 6 * Fintype.card σ
BISTBlockVC.shattering_vc_degree_three.{u_1, u_2, u_3, u_4} {F : Type u_1} {σ : Type u_2} {I : Type u_3} [Field F]
  [Fintype σ] [Fintype I] [DecidableEq I] {J : I → Type u_4} (P : (i : I) → J i → MvPolynomial σ F) (X : Set (σ → F))
  (hV : 0 < Fintype.card σ) (hD : ∀ (i : I) (j : J i), (P i j).totalDegree ≤ 3)
  (hs : ∀ (S : Finset I), ∃ z ∈ X, ∀ (i : I), i ∈ S ↔ ∃ j, (MvPolynomial.eval z) (P i j) ≠ 0) :
  Fintype.card I < 8 * Fintype.card σ
'BISTBlockVC.choose_weight_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.numerical_vc_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.numerical_vc' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.shattering_vc_degree_three_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTBlockVC.shattering_vc_degree_three' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
```
