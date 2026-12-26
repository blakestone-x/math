# ChenShadow both actual modules independent standalone PASS
Integrated root fresh local temporary path combined module wrapper EXIT0. Source ChenShadow10697B SHA7f2ae55530244fdc8cca9021183bf0c3f044e44d836764cd1af85d78d8981755; ChenShadowGeometry11641B SHA970b3cc259a5aa6dcfc6ef1832dde8934a4fd41975b002753b18278e99398546; Check1774B SHA0405c61085e58a2e83fd43cfa69d713e806e3cd2c4811f83781de87d755bffa9. Actual objects ChenShadow1374536B SHA69392ed190f59537b16111f2dac18eabe4117909ec0570bec65e989758407b08; Geometry1540448B SHAdf967b3a3d94f806c2d82a4fd2524337164148db2262c676afada052addd8b6a. Independent actual standalone Check import Lean4.30.0-rc1 against exact root objects and pinned deps EXIT0, 18 standard-only reports (root combined 36 counts both direct and standalone, independent standalone 18). Separately previously independently direct-elaborated new Geometry exact source EXIT0 8 reports and first standalone10. No writes.

Semantic review receipts Chen-Khovanova-Klain-Actual-Hidden-Polynomial-Optimum-Independent-Standalone-Recovery3-PASS-20261226.md and Chen-Khovanova-Klain-Actual-Projection-Budget-Strict-Enlargement-Independent-Direct-Recovery3-PASS-20261226.md. Actual normalized simplex all-direction hidden geometry, support attainment and budget iff, actual strict hiding enlargement of interpolation, and scalar polynomial sharp unique optimization. Exact source Euclidean volume identity, affine bridge and full BM/geometric uniqueness remain prose. No full arbitrary container result.

Exact importer output:
```
ChenShadow.tetrahedron_rational_witness : ChenShadow.Hidden (ChenShadow.P (9 / 32) (7 / 16))
'ChenShadow.tetrahedron_rational_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.positive_direction {m : ℕ} (w : Fin m → ℝ) (hs : ∑ i, w i = 0) (hn : w ≠ 0) : ∃ i, 0 < w i
'ChenShadow.positive_direction' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.finite_interval {m : ℕ} (w y : Fin m → ℝ) (hp : ∃ i, 0 < w i) (hz : ∀ (i : Fin m), w i = 0 → 0 ≤ y i)
  (hpair : ∀ (i j : Fin m), 0 < w i → w j < 0 → 0 ≤ -w j * y i + w i * y j) : ∃ τ, ∀ (i : Fin m), 0 ≤ y i + τ * w i
'ChenShadow.finite_interval' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.actual_polytope_hidden {m : ℕ} (hm : 3 ≤ m) (a b : ℝ) (hab : b ≤ 2 * a) (budget : (↑m - 2) * a + b ≤ 1) :
  ChenShadow.Hidden (ChenShadow.P a b)
'ChenShadow.actual_polytope_hidden' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.exact_root_properties (k : ℕ) (hk : 0 < k) :
  0 < ChenShadow.exactRoot k ∧ ChenShadow.exactRoot k < 1 ∧ (↑k + 2) * ChenShadow.exactRoot k ^ k = ↑k + 1
'ChenShadow.exact_root_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.exact_all_dimensions_polynomial_optimum (k : ℕ) (hk : 0 < k) :
  have r := ChenShadow.exactRoot k;
  have l := 2 * (1 - r) / (2 - r);
  l ∈ Set.Ioo 0 1 ∧
    ChenShadow.objective k l = (↑k + 1) / ↑k / (2 - r) ^ k ∧
      ∀ x ∈ Set.Icc 0 1, x ≠ l → ChenShadow.objective k x < ChenShadow.objective k l
'ChenShadow.exact_all_dimensions_polynomial_optimum' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.objective_deriv (k : ℕ) (x : ℝ) :
  deriv (ChenShadow.objective k) x = (↑k + 1) / ↑k * (-(↑k + 1) * (1 - x / 2) ^ k + (↑k + 2) * (1 - x) ^ k)
'ChenShadow.objective_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.exact_polynomial_unique_maximizer (k : ℕ) (hk : 0 < k) (r : ℝ) (hr0 : 0 < r) (hr1 : r < 1)
  (hr : (↑k + 2) * r ^ k = ↑k + 1) :
  have l := 2 * (1 - r) / (2 - r);
  l ∈ Set.Ioo 0 1 ∧ ∀ x ∈ Set.Icc 0 1, x ≠ l → ChenShadow.objective k x < ChenShadow.objective k l
'ChenShadow.exact_polynomial_unique_maximizer' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.exact_polynomial_max_value (k : ℕ) (hk : 0 < k) (r : ℝ) (hr1 : r < 1) (hr : (↑k + 2) * r ^ k = ↑k + 1) :
  ChenShadow.objective k (2 * (1 - r) / (2 - r)) = (↑k + 1) / ↑k / (2 - r) ^ k
'ChenShadow.exact_polynomial_max_value' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.rational_witness_objective : ChenShadow.objective 2 (1 / 4) = 597 / 512
'ChenShadow.rational_witness_objective' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.simplex_upper_pair {m : ℕ} (hm : 3 ≤ m) (y : Fin m → ℝ) (hsum : ∑ k, y k = 0)
  (hy : ∀ (k : Fin m), -(1 / ↑m) ≤ y k) (i j : Fin m) (hij : i ≠ j) : y i + y j ≤ (↑m - 2) / ↑m
'ChenShadow.simplex_upper_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.interpolation_subset_polytope {m : ℕ} (hm : 3 ≤ m) (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) :
  have a := (u + (↑m - 1) * v) / ↑m;
  have b := (2 * u + (↑m - 2) * v) / ↑m;
  ∀ (z : Fin m → ℝ), ChenShadow.Interpolation u v z → ChenShadow.P a b z
'ChenShadow.interpolation_subset_polytope' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.actual_strict_hidden_interpolation_enlargement {m : ℕ} (hm : 4 ≤ m) (u v : ℝ) (hu : 0 ≤ u) (hv : 0 < v)
  (hbudget : u + (↑m - 2) * v ≤ 1) :
  have a := (u + (↑m - 1) * v) / ↑m;
  have b := (2 * u + (↑m - 2) * v) / ↑m;
  ChenShadow.Hidden (ChenShadow.P a b) ∧
    (∀ (z : Fin m → ℝ), ChenShadow.Interpolation u v z → ChenShadow.P a b z) ∧
      ∃ z, ChenShadow.P a b z ∧ ¬ChenShadow.Interpolation u v z
'ChenShadow.actual_strict_hidden_interpolation_enlargement' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.simplex_upper_coordinate {m : ℕ} (hm : 3 ≤ m) (x : Fin m → ℝ) (hxsum : ∑ k, x k = 0)
  (hx : ∀ (k : Fin m), -(1 / ↑m) ≤ x k) (i : Fin m) : x i ≤ (↑m - 1) / ↑m
'ChenShadow.simplex_upper_coordinate' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.strict_interpolation_witness {m : ℕ} (hm : 4 ≤ m) (u v : ℝ) (hu : 0 ≤ u) (hv : 0 < v) :
  have a := (u + (↑m - 1) * v) / ↑m;
  have b := (2 * u + (↑m - 2) * v) / ↑m;
  ∃ z, ChenShadow.P a b z ∧ ¬ChenShadow.Interpolation u v z
'ChenShadow.strict_interpolation_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.hidden_support_budget {m : ℕ} (hm : 3 ≤ m) (K : (Fin m → ℝ) → Prop) (a b : ℝ) (hK : ChenShadow.Hidden K)
  (ha : ∀ (i : Fin m), ∃ x, K x ∧ x i = -a) (hb : ∀ (i j : Fin m), i ≠ j → ∃ x, K x ∧ x i + x j = -b) :
  (↑m - 2) * a + b ≤ 1
'ChenShadow.hidden_support_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.polytope_support_attainment {m : ℕ} (hm : 3 ≤ m) (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : b ≤ 2 * a)
  (hl : (↑m - 2) * a ≤ (↑m - 1) * b) (i j : Fin m) (hij : i ≠ j) : ∃ x, ChenShadow.P a b x ∧ x i = -a ∧ x i + x j = -b
'ChenShadow.polytope_support_attainment' depends on axioms: [propext, Classical.choice, Quot.sound]
ChenShadow.actual_polytope_hidden_iff_budget {m : ℕ} (hm : 3 ≤ m) (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : b ≤ 2 * a)
  (hl : (↑m - 2) * a ≤ (↑m - 1) * b) : ChenShadow.Hidden (ChenShadow.P a b) ↔ (↑m - 2) * a + b ≤ 1
'ChenShadow.actual_polytope_hidden_iff_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT:0
```
