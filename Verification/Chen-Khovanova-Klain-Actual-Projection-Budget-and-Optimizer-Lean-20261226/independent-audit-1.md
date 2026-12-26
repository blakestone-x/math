# ChenShadow exact Lean actual projection and polynomial optimum — independent standalone PASS
Root staged local temporary path SHA7f2ae55530244fdc8cca9021183bf0c3f044e44d836764cd1af85d78d8981755 matches fresh local temporary path source. Actual object1374536B SHA69392ed190f59537b16111f2dac18eabe4117909ec0570bec65e989758407b08. Check954B SHAe996197534331aadb373932681d7136c1de89e6d627a581574938f1fd5235bf6. Root fresh module completed. Independent actual standalone import pinned Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, pinned Mathlib scratch simplex-pegden-cold, EXIT0 all10 axiom reports strictly standard propext, Classical.choice, Quot.sound. No writes.

## Semantic scope
Primary CCK arXiv1109.1619 §7 p16 Eq14 conjectured c3 and fixed tetrahedron; prose proof independently audited exact18497B SHAaf87e3af... (earlier receipt). Actual P predicate is finite coordinates sum=0, every individual x_i≥−a, all distinct pair sums≥−b. Hidden uses literal every nonzero sum-zero direction w, ∃common c with sum1, ∀x∈P ∃pointwise τ with all x_i+c_i+τw_i≥0. This matches projection containment after translating simplex normalization; actual affine and geometric bridge prose. New direct feasibility avoids auxiliary Minkowski asymmetry/truncated supports: S=sum max(w_i,0)>0 and equal negative mass by w sum0, v=2a−b≥0, slack=(1−ma+v)/m≥0. Choose c_i=a−v max(w_i,0)/S+slack; sum1. For zero w_i, x_i+c_i≥slack≥0. For opposite signs w_i=p>0, w_j=−q<0, p,q≤S, nonnegative x_i+a,x_j+a and their sum≥v, so q(x_i+a)+p(x_j+a)≥min(p,q)v≥pqv/S. Hence pair lower-upper interval condition exact, slack nonnegative strengthens. Actual finite_interval chooses maximal lower bound among positive directions and meets zero/negative conditions. Formal result even allows vacuous empty P and only b≤2a, budget; proof valid and no unstated additional positivity. Rational witness m4 a9/32 b7/16 actual hidden.

Objective k=m−2≥1 is literally source-derived scalar polynomial F_m(λ), derivative exact, real r root constructed via rpow and harmonic equation, strict increasing left/decreasing right by derivative sign, unique maximizer l=2(1−r)/(2−r) in (0,1), exact maximum ((k+1)/k)/(2−r)^k; rational objective k2 λ1/4 exact597/512. This formalizes scalar objective optimization and actual hidden feasibility, not Euclidean volume integral identification, arbitrary convex body symmetrization (BM), nor full geometric uniqueness. No unsupported claim full proof currently formalized.

## Exact standalone importer output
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
EXIT:0
```
