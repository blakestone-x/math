# AldousFourPoint exact author direct Lean elaboration PASS

Actual direct source and exact combined source/checker (with importer line removed only for author stdin check) EXIT0. 65+65 standard axiom subsets, no sorryAx or new axioms; all pinned dependencies. Exact source 37081B SHA31ccca49951f2b400bcacfd4616f75c0b4ec7a0b9e19033301e7c6c2fa8df422; checker5378B SHA5acd898289e3b1f81b47846c6597cb2f54b8ecaa35928e5dc546794eaae6c16e; wrapper1650B SHA5b52506443ac796aebe4a900281be65b9a5fbc830ac39e0286735e0747e89612. Module AldousFourPoint, ALDOUS_FOUR_POINT_DEPS. Nine pinned dependencies and Lean 4.30.0-rc1. Current sandbox read-only; director fresh wrapper plus standalone checker to follow.

Scope: actual finite four-point distance values, symmetry/positive/triangle/distinct pair and exact rank order XOR table; transition using actual CDF prefix differences and row summation; uniform fixed theorem; direct row/column Walsh Fourier coefficient identities; exact F66 polynomial from binomial tail sum and actual HasDerivAt derivative from finite term differentiation; exact rational values computed via kernel reduction on rational polynomial with provable fast factorial coefficient equivalence; real cast bridge and exact eigenvalue bounds. Actual scalar curve tangent differentiation of stationary identity, zero-sum and Parseval, full Fréchet tangent contraction for any locally normalized stationary map differentiable at U; actual radial local contraction (using hder.isLittleO), invariant positive-simplex ball, all iterates normalize and remain positive, geometric squared-norm decay and Tendsto convergence. The map's differentiable local existence via Cramer's rule is not proved in this object, explicitly assumed by hγ/hd/hstat/hnorm in final theorem; no full original conjecture Lean label. No formal finite stochastic interpretation of rank CDF formula or Euclidean Gram realization or asymptotic family. The strict attraction mechanism, not merely arithmetic, is formalized.

Author output:
```
'AldousFourPoint.distance_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_distinct' depends on axioms: [propext]
'AldousFourPoint.rank_orders' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.rank_involution' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sum_univ4' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.reconstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.transition_row_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.uniform_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row0' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow0' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.aCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.aCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.bCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.bCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.cCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.cCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.term_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_cast' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_cast' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_line' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.transition_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_transition_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_tangent_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_tangent_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_e_denoms' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_v_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.tangent_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.parseval' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.square_scale_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_tangent_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_curve_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.line_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.line_normalization' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.frechet_tangent_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.norm_sq_le_sqNorm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_le_four_norm_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_add_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.local_radial_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sum4_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.positive_of_small_sqNorm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.local_attracting_ball' depends on axioms: [propext, Classical.choice, Quot.sound]
AldousFourPoint.distance_symm (s t : Fin 4) : AldousFourPoint.distances s t = AldousFourPoint.distances t s
AldousFourPoint.distance_zero (s t : Fin 4) : AldousFourPoint.distances s t = 0 ↔ s = t
AldousFourPoint.distance_triangle (s t u : Fin 4) :
  AldousFourPoint.distances s u ≤ AldousFourPoint.distances s t + AldousFourPoint.distances t u
AldousFourPoint.distance_distinct (s t u v : Fin 4) :
  s < t → u < v → AldousFourPoint.distances s t = AldousFourPoint.distances u v → s = u ∧ t = v
AldousFourPoint.rank_orders (s r q : Fin 4) :
  AldousFourPoint.distances s (AldousFourPoint.rankXor s r) <
      AldousFourPoint.distances s (AldousFourPoint.rankXor s q) ↔
    r < q
AldousFourPoint.rank_involution (s t : Fin 4) : AldousFourPoint.rankXor s (AldousFourPoint.rankXor s t) = t
AldousFourPoint.sum_univ4 (x : Fin 4 → ℝ) : ∑ s, x s = AldousFourPoint.sum4 x
AldousFourPoint.reconstruction (x : AldousFourPoint.Vec) (hx : AldousFourPoint.sum4 x = 0) (t : Fin 4) :
  x t =
    AldousFourPoint.aCoeff x * AldousFourPoint.A t + AldousFourPoint.bCoeff x * AldousFourPoint.B t +
      AldousFourPoint.cCoeff x * AldousFourPoint.C t
AldousFourPoint.pref_uniform (s : Fin 4) (i : Fin 5) : AldousFourPoint.pref AldousFourPoint.U s i = ↑↑i / 4
AldousFourPoint.transition_row_sum (F : ℝ → ℝ) (x : AldousFourPoint.Vec) (s : Fin 4) (hx : AldousFourPoint.sum4 x = 1)
  (h0 : F 0 = 0) (h1 : F 1 = 1) : ∑ t, AldousFourPoint.transition F x s t = 1
AldousFourPoint.uniform_fixed (F : ℝ → ℝ) (h0 : F 0 = 0) (h1 : F 1 = 1) (t : Fin 4) :
  AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.transition F AldousFourPoint.U) t = AldousFourPoint.U t
AldousFourPoint.row0 (F : ℝ → ℝ) (x : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U) 0 =
    x 0 * (F (1 / 4) - F 0) + x 1 * (F (1 / 2) - F (1 / 4)) + x 2 * (F (3 / 4) - F (1 / 2)) + x 3 * (F 1 - F (3 / 4))
AldousFourPoint.row1 (F : ℝ → ℝ) (x : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U) 1 =
    x 0 * (F (1 / 2) - F (1 / 4)) + x 1 * (F (1 / 4) - F 0) + x 2 * (F 1 - F (3 / 4)) + x 3 * (F (3 / 4) - F (1 / 2))
AldousFourPoint.row2 (F : ℝ → ℝ) (x : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U) 2 =
    x 0 * (F (3 / 4) - F (1 / 2)) + x 1 * (F 1 - F (3 / 4)) + x 2 * (F (1 / 4) - F 0) + x 3 * (F (1 / 2) - F (1 / 4))
AldousFourPoint.row3 (F : ℝ → ℝ) (x : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U) 3 =
    x 0 * (F 1 - F (3 / 4)) + x 1 * (F (3 / 4) - F (1 / 2)) + x 2 * (F (1 / 2) - F (1 / 4)) + x 3 * (F (1 / 4) - F 0)
AldousFourPoint.drow0 (f : ℝ → ℝ) (h : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) 0 =
    1 / 4 * (f (1 / 4) * h 0 - f 0 * 0) + 1 / 4 * (f (1 / 2) * (h 1 + h 0) - f (1 / 4) * h 1) +
        1 / 4 * (f (3 / 4) * (h 2 + h 3 + h 0) - f (1 / 2) * (h 2 + h 3)) +
      1 / 4 * (f 1 * (h 3 + h 2 + h 1 + h 0) - f (3 / 4) * (h 3 + h 2 + h 1))
AldousFourPoint.drow1 (f : ℝ → ℝ) (h : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) 1 =
    1 / 4 * (f (1 / 2) * (h 0 + h 1) - f (1 / 4) * h 0) + 1 / 4 * (f (1 / 4) * h 1 - f 0 * 0) +
        1 / 4 * (f 1 * (h 2 + h 3 + h 0 + h 1) - f (3 / 4) * (h 2 + h 3 + h 0)) +
      1 / 4 * (f (3 / 4) * (h 3 + h 2 + h 1) - f (1 / 2) * (h 3 + h 2))
AldousFourPoint.drow2 (f : ℝ → ℝ) (h : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) 2 =
    1 / 4 * (f (3 / 4) * (h 0 + h 1 + h 2) - f (1 / 2) * (h 0 + h 1)) +
          1 / 4 * (f 1 * (h 1 + h 0 + h 3 + h 2) - f (3 / 4) * (h 1 + h 0 + h 3)) +
        1 / 4 * (f (1 / 4) * h 2 - f 0 * 0) +
      1 / 4 * (f (1 / 2) * (h 3 + h 2) - f (1 / 4) * h 3)
AldousFourPoint.drow3 (f : ℝ → ℝ) (h : AldousFourPoint.Vec) :
  AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) 3 =
    1 / 4 * (f 1 * (h 0 + h 1 + h 2 + h 3) - f (3 / 4) * (h 0 + h 1 + h 2)) +
          1 / 4 * (f (3 / 4) * (h 1 + h 0 + h 3) - f (1 / 2) * (h 1 + h 0)) +
        1 / 4 * (f (1 / 2) * (h 2 + h 3) - f (1 / 4) * h 2) +
      1 / 4 * (f (1 / 4) * h 3 - f 0 * 0)
AldousFourPoint.aCoeff_transition (F : ℝ → ℝ) (x : AldousFourPoint.Vec) (h0 : F 0 = 0) (h1 : F 1 = 1) :
  AldousFourPoint.aCoeff (AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U)) =
    AldousFourPoint.eA F * AldousFourPoint.aCoeff x
AldousFourPoint.aCoeff_dTransition (f : ℝ → ℝ) (h : AldousFourPoint.Vec) (h0 : f 0 = 0) (h1 : f 1 = 0) :
  AldousFourPoint.aCoeff (AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h)) =
    AldousFourPoint.bA f * AldousFourPoint.aCoeff h
AldousFourPoint.bCoeff_transition (F : ℝ → ℝ) (x : AldousFourPoint.Vec) (h0 : F 0 = 0) (h1 : F 1 = 1) :
  AldousFourPoint.bCoeff (AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U)) =
    AldousFourPoint.eB F * AldousFourPoint.bCoeff x
AldousFourPoint.bCoeff_dTransition (f : ℝ → ℝ) (h : AldousFourPoint.Vec) (h0 : f 0 = 0) (h1 : f 1 = 0) :
  AldousFourPoint.bCoeff (AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h)) =
    AldousFourPoint.bB f * AldousFourPoint.bCoeff h
AldousFourPoint.cCoeff_transition (F : ℝ → ℝ) (x : AldousFourPoint.Vec) (h0 : F 0 = 0) (h1 : F 1 = 1) :
  AldousFourPoint.cCoeff (AldousFourPoint.rowAction x (AldousFourPoint.transition F AldousFourPoint.U)) =
    AldousFourPoint.eC F * AldousFourPoint.cCoeff x
AldousFourPoint.cCoeff_dTransition (f : ℝ → ℝ) (h : AldousFourPoint.Vec) (h0 : f 0 = 0) (h1 : f 1 = 0) :
  AldousFourPoint.cCoeff (AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h)) =
    AldousFourPoint.bC f * AldousFourPoint.cCoeff h
AldousFourPoint.term_hasDerivAt (a : ℝ) (v w : ℕ) (t : ℝ) :
  HasDerivAt (fun z => a * z ^ v * (1 - z) ^ w) (a * (↑v * t ^ (v - 1) * (1 - t) ^ w - t ^ v * ↑w * (1 - t) ^ (w - 1)))
    t
AldousFourPoint.F66_hasDerivAt (t : ℝ) : HasDerivAt AldousFourPoint.F66 (AldousFourPoint.f66 t) t
AldousFourPoint.F66_cast (t : ℚ) : AldousFourPoint.F66 ↑t = ↑(AldousFourPoint.F66Q t)
AldousFourPoint.f66_cast (t : ℚ) : AldousFourPoint.f66 ↑t = ↑(AldousFourPoint.f66Q t)
AldousFourPoint.F66Q_zero : AldousFourPoint.F66Q 0 = 0
AldousFourPoint.F66Q_one : AldousFourPoint.F66Q 1 = 1
AldousFourPoint.f66Q_zero : AldousFourPoint.f66Q 0 = 0
AldousFourPoint.f66Q_one : AldousFourPoint.f66Q 1 = 0
AldousFourPoint.F66Q_values :
  AldousFourPoint.F66Q (1 / 4) = 5309808287155508992984350880240 / 5444517870735015415413993718908291383296 ∧
    AldousFourPoint.F66Q (1 / 2) = 296336844041332410334036940137997271040 / 5444517870735015415413993718908291383296 ∧
      AldousFourPoint.F66Q (3 / 4) = 5426636484977372286387735465507728144112 / 5444517870735015415413993718908291383296
AldousFourPoint.f66Q_values :
  AldousFourPoint.f66Q (1 / 4) = 672794914275871999071892094234880 / 5444517870735015415413993718908291383296 ∧
    AldousFourPoint.f66Q (1 / 2) = 9765169710707482068589918221828662231040 / 5444517870735015415413993718908291383296 ∧
      AldousFourPoint.f66Q (3 / 4) = 1072652406113051073176296219356836586240 / 5444517870735015415413993718908291383296
AldousFourPoint.pref_line (h : AldousFourPoint.Vec) (z : ℝ) (s : Fin 4) (i : Fin 5) :
  AldousFourPoint.pref (AldousFourPoint.line h z) s i =
    AldousFourPoint.pref AldousFourPoint.U s i + z * AldousFourPoint.pref h s i
AldousFourPoint.pref_hasDerivAt (h : AldousFourPoint.Vec) (s : Fin 4) (i : Fin 5) :
  HasDerivAt (fun z => AldousFourPoint.pref (AldousFourPoint.line h z) s i) (AldousFourPoint.pref h s i) 0
AldousFourPoint.transition_hasDerivAt (F f : ℝ → ℝ) (hf : ∀ (t : ℝ), HasDerivAt F (f t) t) (h : AldousFourPoint.Vec)
  (s t : Fin 4) :
  HasDerivAt (fun z => AldousFourPoint.transition F (AldousFourPoint.line h z) s t)
    (AldousFourPoint.dTransition f h s t) 0
AldousFourPoint.F66_transition_hasDerivAt (h : AldousFourPoint.Vec) (s t : Fin 4) :
  HasDerivAt (fun z => AldousFourPoint.transition AldousFourPoint.F66 (AldousFourPoint.line h z) s t)
    (AldousFourPoint.dTransition AldousFourPoint.f66 h s t) 0
AldousFourPoint.stationary_tangent_identity (F f : ℝ → ℝ) (hf : ∀ (t : ℝ), HasDerivAt F (f t) t)
  (h g : AldousFourPoint.Vec) (γ : ℝ → AldousFourPoint.Vec) (hγ : γ 0 = AldousFourPoint.U)
  (hder : ∀ (t : Fin 4), HasDerivAt (fun z => γ z t) (g t) 0)
  (hstat :
    ∀ᶠ (z : ℝ) in 𝓝 0,
      ∀ (t : Fin 4),
        AldousFourPoint.rowAction (γ z) (AldousFourPoint.transition F (AldousFourPoint.line h z)) t = γ z t)
  (t : Fin 4) :
  g t - AldousFourPoint.rowAction g (AldousFourPoint.transition F AldousFourPoint.U) t =
    AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) t
AldousFourPoint.stationary_tangent_sum (g : AldousFourPoint.Vec) (γ : ℝ → AldousFourPoint.Vec)
  (hder : ∀ (t : Fin 4), HasDerivAt (fun z => γ z t) (g t) 0) (hnorm : ∀ᶠ (z : ℝ) in 𝓝 0, ∑ t, γ z t = 1) :
  AldousFourPoint.sum4 g = 0
AldousFourPoint.F66_zero : AldousFourPoint.F66 0 = 0
AldousFourPoint.F66_one : AldousFourPoint.F66 1 = 1
AldousFourPoint.f66_zero : AldousFourPoint.f66 0 = 0
AldousFourPoint.f66_one : AldousFourPoint.f66 1 = 0
AldousFourPoint.F66_values :
  AldousFourPoint.F66 (1 / 4) = 5309808287155508992984350880240 / 5444517870735015415413993718908291383296 ∧
    AldousFourPoint.F66 (1 / 2) = 296336844041332410334036940137997271040 / 5444517870735015415413993718908291383296 ∧
      AldousFourPoint.F66 (3 / 4) = 5426636484977372286387735465507728144112 / 5444517870735015415413993718908291383296
AldousFourPoint.f66_values :
  AldousFourPoint.f66 (1 / 4) = 672794914275871999071892094234880 / 5444517870735015415413993718908291383296 ∧
    AldousFourPoint.f66 (1 / 2) = 9765169710707482068589918221828662231040 / 5444517870735015415413993718908291383296 ∧
      AldousFourPoint.f66 (3 / 4) = 1072652406113051073176296219356836586240 / 5444517870735015415413993718908291383296
AldousFourPoint.exact_e_denoms :
  0 < 1 - AldousFourPoint.eA AldousFourPoint.F66 ∧
    0 < 1 - AldousFourPoint.eB AldousFourPoint.F66 ∧ 0 < 1 - AldousFourPoint.eC AldousFourPoint.F66
AldousFourPoint.exact_v_bounds :
  (0 < AldousFourPoint.vA AldousFourPoint.F66 AldousFourPoint.f66 ∧
      AldousFourPoint.vA AldousFourPoint.F66 AldousFourPoint.f66 < 86 / 100) ∧
    (0 < AldousFourPoint.vB AldousFourPoint.F66 AldousFourPoint.f66 ∧
        AldousFourPoint.vB AldousFourPoint.F66 AldousFourPoint.f66 < 95 / 100) ∧
      0 < AldousFourPoint.vC AldousFourPoint.F66 AldousFourPoint.f66 ∧
        AldousFourPoint.vC AldousFourPoint.F66 AldousFourPoint.f66 < 5 / 100
AldousFourPoint.tangent_diagonal (F f : ℝ → ℝ) (h g : AldousFourPoint.Vec) (F0 : F 0 = 0) (F1 : F 1 = 1) (f0 : f 0 = 0)
  (f1 : f 1 = 0) (e1 : 0 < 1 - AldousFourPoint.eA F) (e2 : 0 < 1 - AldousFourPoint.eB F)
  (e3 : 0 < 1 - AldousFourPoint.eC F)
  (hstat :
    ∀ (t : Fin 4),
      g t - AldousFourPoint.rowAction g (AldousFourPoint.transition F AldousFourPoint.U) t =
        AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition f h) t) :
  AldousFourPoint.aCoeff g = AldousFourPoint.vA F f * AldousFourPoint.aCoeff h ∧
    AldousFourPoint.bCoeff g = AldousFourPoint.vB F f * AldousFourPoint.bCoeff h ∧
      AldousFourPoint.cCoeff g = AldousFourPoint.vC F f * AldousFourPoint.cCoeff h
AldousFourPoint.parseval (x : AldousFourPoint.Vec) (hx : AldousFourPoint.sum4 x = 0) :
  AldousFourPoint.sqNorm x =
    4 * (AldousFourPoint.aCoeff x ^ 2 + AldousFourPoint.bCoeff x ^ 2 + AldousFourPoint.cCoeff x ^ 2)
AldousFourPoint.square_scale_bound (a q x : ℝ) (ha : 0 ≤ a) (hq : a ≤ q) : (a * x) ^ 2 ≤ q ^ 2 * x ^ 2
AldousFourPoint.exact_tangent_contraction (h g : AldousFourPoint.Vec) (hh : AldousFourPoint.sum4 h = 0)
  (hg : AldousFourPoint.sum4 g = 0)
  (hstat :
    ∀ (t : Fin 4),
      g t - AldousFourPoint.rowAction g (AldousFourPoint.transition AldousFourPoint.F66 AldousFourPoint.U) t =
        AldousFourPoint.rowAction AldousFourPoint.U (AldousFourPoint.dTransition AldousFourPoint.f66 h) t) :
  AldousFourPoint.sqNorm g ≤ (95 / 100) ^ 2 * AldousFourPoint.sqNorm h
AldousFourPoint.stationary_curve_contraction (h g : AldousFourPoint.Vec) (γ : ℝ → AldousFourPoint.Vec)
  (hh : AldousFourPoint.sum4 h = 0) (hγ : γ 0 = AldousFourPoint.U)
  (hder : ∀ (t : Fin 4), HasDerivAt (fun z => γ z t) (g t) 0)
  (hstat :
    ∀ᶠ (z : ℝ) in 𝓝 0,
      ∀ (t : Fin 4),
        AldousFourPoint.rowAction (γ z) (AldousFourPoint.transition AldousFourPoint.F66 (AldousFourPoint.line h z)) t =
          γ z t)
  (hnorm : ∀ᶠ (z : ℝ) in 𝓝 0, ∑ t, γ z t = 1) : AldousFourPoint.sqNorm g ≤ (95 / 100) ^ 2 * AldousFourPoint.sqNorm h
AldousFourPoint.line_hasDerivAt (h : AldousFourPoint.Vec) : HasDerivAt (AldousFourPoint.line h) h 0
AldousFourPoint.line_normalization (h : AldousFourPoint.Vec) (hh : AldousFourPoint.sum4 h = 0) (z : ℝ) :
  AldousFourPoint.sum4 (AldousFourPoint.line h z) = 1
AldousFourPoint.frechet_tangent_contraction (Γ : AldousFourPoint.Vec → AldousFourPoint.Vec)
  (L : AldousFourPoint.Vec →L[ℝ] AldousFourPoint.Vec) (hγ : Γ AldousFourPoint.U = AldousFourPoint.U)
  (hd : HasFDerivAt Γ L AldousFourPoint.U)
  (hstat :
    ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U,
      AldousFourPoint.sum4 x = 1 →
        ∀ (t : Fin 4), AldousFourPoint.rowAction (Γ x) (AldousFourPoint.transition AldousFourPoint.F66 x) t = Γ x t)
  (hnorm : ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U, AldousFourPoint.sum4 x = 1 → ∑ t, Γ x t = 1)
  (h : AldousFourPoint.Vec) (hh : AldousFourPoint.sum4 h = 0) :
  AldousFourPoint.sqNorm (L h) ≤ (95 / 100) ^ 2 * AldousFourPoint.sqNorm h
AldousFourPoint.sqNorm_nonneg (x : AldousFourPoint.Vec) : 0 ≤ AldousFourPoint.sqNorm x
AldousFourPoint.norm_sq_le_sqNorm (x : AldousFourPoint.Vec) : ‖x‖ ^ 2 ≤ AldousFourPoint.sqNorm x
AldousFourPoint.sqNorm_le_four_norm_sq (x : AldousFourPoint.Vec) : AldousFourPoint.sqNorm x ≤ 4 * ‖x‖ ^ 2
AldousFourPoint.sqNorm_add_bound (x y : AldousFourPoint.Vec) :
  AldousFourPoint.sqNorm (x + y) ≤ 101 / 100 * AldousFourPoint.sqNorm x + 101 * AldousFourPoint.sqNorm y
AldousFourPoint.local_radial_contraction (Γ : AldousFourPoint.Vec → AldousFourPoint.Vec)
  (L : AldousFourPoint.Vec →L[ℝ] AldousFourPoint.Vec) (hγ : Γ AldousFourPoint.U = AldousFourPoint.U)
  (hd : HasFDerivAt Γ L AldousFourPoint.U)
  (hstat :
    ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U,
      AldousFourPoint.sum4 x = 1 →
        ∀ (t : Fin 4), AldousFourPoint.rowAction (Γ x) (AldousFourPoint.transition AldousFourPoint.F66 x) t = Γ x t)
  (hnorm : ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U, AldousFourPoint.sum4 x = 1 → ∑ t, Γ x t = 1) :
  ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U,
    AldousFourPoint.sum4 x = 1 →
      AldousFourPoint.sqNorm (Γ x - AldousFourPoint.U) ≤ (98 / 100) ^ 2 * AldousFourPoint.sqNorm (x - AldousFourPoint.U)
AldousFourPoint.sum4_U : AldousFourPoint.sum4 AldousFourPoint.U = 1
AldousFourPoint.positive_of_small_sqNorm (x : AldousFourPoint.Vec) (r : ℝ) (hr : 0 < r) (hr' : r ≤ 1 / 8)
  (hx : AldousFourPoint.sqNorm (x - AldousFourPoint.U) < r ^ 2) (t : Fin 4) : 0 < x t
AldousFourPoint.local_attracting_ball (Γ : AldousFourPoint.Vec → AldousFourPoint.Vec)
  (L : AldousFourPoint.Vec →L[ℝ] AldousFourPoint.Vec) (hγ : Γ AldousFourPoint.U = AldousFourPoint.U)
  (hd : HasFDerivAt Γ L AldousFourPoint.U)
  (hstat :
    ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U,
      AldousFourPoint.sum4 x = 1 →
        ∀ (t : Fin 4), AldousFourPoint.rowAction (Γ x) (AldousFourPoint.transition AldousFourPoint.F66 x) t = Γ x t)
  (hnorm : ∀ᶠ (x : AldousFourPoint.Vec) in 𝓝 AldousFourPoint.U, AldousFourPoint.sum4 x = 1 → ∑ t, Γ x t = 1) :
  ∃ r,
    0 < r ∧
      r ≤ 1 / 8 ∧
        ∀ (x : AldousFourPoint.Vec),
          AldousFourPoint.sum4 x = 1 →
            AldousFourPoint.sqNorm (x - AldousFourPoint.U) < r ^ 2 →
              (∀ (n : ℕ),
                  AldousFourPoint.sum4 (Γ^[n] x) = 1 ∧
                    (∀ (t : Fin 4), 0 < Γ^[n] x t) ∧
                      AldousFourPoint.sqNorm (Γ^[n] x - AldousFourPoint.U) ≤
                        ((98 / 100) ^ 2) ^ n * AldousFourPoint.sqNorm (x - AldousFourPoint.U)) ∧
                Tendsto (fun n => Γ^[n] x) atTop (𝓝 AldousFourPoint.U)
'AldousFourPoint.distance_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.distance_distinct' depends on axioms: [propext]
'AldousFourPoint.rank_orders' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.rank_involution' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sum_univ4' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.reconstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.transition_row_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.uniform_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row0' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.row3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow0' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.drow3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.aCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.aCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.bCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.bCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.cCoeff_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.cCoeff_dTransition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.term_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_cast' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_cast' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66Q_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66Q_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_line' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.pref_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.transition_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_transition_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_tangent_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_tangent_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.F66_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.f66_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_e_denoms' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_v_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.tangent_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.parseval' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.square_scale_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.exact_tangent_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.stationary_curve_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.line_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.line_normalization' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.frechet_tangent_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.norm_sq_le_sqNorm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_le_four_norm_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sqNorm_add_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.local_radial_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.sum4_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.positive_of_small_sqNorm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousFourPoint.local_attracting_ball' depends on axioms: [propext, Classical.choice, Quot.sound]

```
