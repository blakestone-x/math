# AldousSamples final exact four-module independent fresh-object importer PASS

Root actual four-module fresh pinned build the fresh build directory I independently compared every exact frozen source byte of AldousFourPoint/AldousStationary/AldousProb/AldousSamples and exact Check.lean with fresh directory contents via cmp (all five PASS), verified SHA256 of each source, object, and log, and ran exact final standalone Check via stdin against actual fresh objects and pinned dependency libraries. EXIT0; 36 standard-only reports, no sorryAx. Root fresh build 65+50+7+36+36=194 reports. This is local pinned dependency reuse, not public immutable source replay or fresh Mathlib bootstrap.

Objects: AldousFourPoint ef5558219a1c551105477f7905adb1b9e685bde7540153519bebc3e397246671; AldousStationary df9392259e08d266e0e506e3fb1a22932617074e4f4a55c0e537945b7062c1e2; AldousProb d98a6d06a86d94a6be6bebf94a122b1fcce4f4463ea2fd1a09767014415dd575; AldousSamples 6a42d2360827d9bf4ece96bb2a5f88a87480ea5ffa6cf155b763e24e1b21795b. Last proof log52cf66153969d218f44e185742fbf04b53649fdcc48b3042ae93ce7b276f2c22; standalone check log779b469a827672dab2cdc3d9db755dbf8c1e945f5a596fa83703925ce2f1da96. Exact final theorem conjecture5_false_for_any_stationary_mapping: arbitrary genuine stationary selection Γ of actual 40th-nearest of 66 iid samples on the explicit four-point metric, no a.e. point-mass or uniform-pair limit under normalized chart uniform simplex measure. Euclidean tetrahedron and asymptotic family excluded from formal claim.

```
AldousSamples.complement_mass (x : AldousFourPoint.Vec) (S : Finset (Fin 4)) (hx : AldousFourPoint.sum4 x = 1) :
  AldousSamples.mass x (Finset.univ \ S) = 1 - AldousSamples.mass x S
AldousSamples.hit_fiber_pi {k : ℕ} (S : Finset (Fin 4)) (T : Finset (Fin k)) :
  {f | AldousSamples.hitSet S f = T} = Fintype.piFinset fun i => if i ∈ T then S else Finset.univ \ S
AldousSamples.hit_fiber_weight {k : ℕ} (x : AldousFourPoint.Vec) (S : Finset (Fin 4)) (T : Finset (Fin k))
  (hx : AldousFourPoint.sum4 x = 1) :
  ∑ f with AldousSamples.hitSet S f = T, AldousSamples.sampleWeight x f =
    AldousSamples.mass x S ^ T.card * (1 - AldousSamples.mass x S) ^ (k - T.card)
AldousSamples.exact_count_weight {k : ℕ} (x : AldousFourPoint.Vec) (S : Finset (Fin 4)) (m : ℕ)
  (hx : AldousFourPoint.sum4 x = 1) :
  ∑ f with (AldousSamples.hitSet S f).card = m, AldousSamples.sampleWeight x f =
    ↑(k.choose m) * AldousSamples.mass x S ^ m * (1 - AldousSamples.mass x S) ^ (k - m)
AldousSamples.at_least40_weight (x : AldousFourPoint.Vec) (S : Finset (Fin 4)) (hx : AldousFourPoint.sum4 x = 1) :
  ∑ f with 40 ≤ (AldousSamples.hitSet S f).card, AldousSamples.sampleWeight x f =
    AldousFourPoint.F66 (AldousSamples.mass x S)
AldousSamples.near_mass (x : AldousFourPoint.Vec) (s : Fin 4) (i : Fin 5) :
  AldousSamples.mass x (AldousSamples.nearSet s i) = AldousFourPoint.pref x s i
AldousSamples.nearSet_mono (s : Fin 4) {i j : Fin 5} (h : i ≤ j) : AldousSamples.nearSet s i ⊆ AldousSamples.nearSet s j
AldousSamples.hitSet_mono {k : ℕ} {S T : Finset (Fin 4)} (h : S ⊆ T) (f : Fin k → Fin 4) :
  AldousSamples.hitSet S f ⊆ AldousSamples.hitSet T f
AldousSamples.hit_count_mono {k : ℕ} (s : Fin 4) {i j : Fin 5} (h : i ≤ j) (f : Fin k → Fin 4) :
  (AldousSamples.hitSet (AldousSamples.nearSet s i) f).card ≤ (AldousSamples.hitSet (AldousSamples.nearSet s j) f).card
AldousSamples.nearSet_zero (s : Fin 4) : AldousSamples.nearSet s 0 = ∅
AldousSamples.nearSet_four (s : Fin 4) : AldousSamples.nearSet s 4 = Finset.univ
AldousSamples.hit_count_zero (s : Fin 4) (f : Fin 66 → Fin 4) :
  (AldousSamples.hitSet (AldousSamples.nearSet s 0) f).card = 0
AldousSamples.hit_count_four (s : Fin 4) (f : Fin 66 → Fin 4) :
  (AldousSamples.hitSet (AldousSamples.nearSet s 4) f).card = 66
AldousSamples.selectedRank_spec (s : Fin 4) (f : Fin 66 → Fin 4) (r : Fin 4) :
  AldousSamples.selectedRank s f = r ↔
    40 ≤ AldousSamples.countNear s (AldousFourPoint.next r) f ∧
      AldousSamples.countNear s (AldousFourPoint.prev r) f < 40
AldousSamples.selectedPoint_spec (s t : Fin 4) (f : Fin 66 → Fin 4) :
  AldousSamples.selectedPoint s f = t ↔
    40 ≤ AldousSamples.countNear s (AldousFourPoint.next (AldousFourPoint.rankXor s t)) f ∧
      AldousSamples.countNear s (AldousFourPoint.prev (AldousFourPoint.rankXor s t)) f < 40
AldousSamples.rank_prev_next_mono (r : Fin 4) : AldousFourPoint.prev r ≤ AldousFourPoint.next r
AldousSamples.actualJumpWeight_eq_transition (x : AldousFourPoint.Vec) (s t : Fin 4) (hx : AldousFourPoint.sum4 x = 1) :
  AldousSamples.actualJumpWeight x s t = AldousFourPoint.transition AldousFourPoint.F66 x s t
AldousSamples.sampleWeight_total {k : ℕ} (x : AldousFourPoint.Vec) (hx : AldousFourPoint.sum4 x = 1) :
  ∑ f, AldousSamples.sampleWeight x f = 1
AldousSamples.sampleWeight_nonneg {k : ℕ} (x : AldousFourPoint.Vec) (hp : ∀ (t : Fin 4), 0 ≤ x t) (f : Fin k → Fin 4) :
  0 ≤ AldousSamples.sampleWeight x f
AldousSamples.actualJumpWeight_stochastic (x : AldousFourPoint.Vec) (hx : AldousFourPoint.sum4 x = 1)
  (hp : ∀ (t : Fin 4), 0 < x t) :
  (∀ (s t : Fin 4), 0 < AldousSamples.actualJumpWeight x s t) ∧
    ∀ (s : Fin 4), ∑ t, AldousSamples.actualJumpWeight x s t = 1
AldousSamples.chart_normalized (z : AldousStationary.Coords) : AldousFourPoint.sum4 (AldousSamples.chart z) = 1
AldousSamples.chart_bijective_on_normalized :
  Function.Injective AldousSamples.chart ∧
    ∀ (x : AldousFourPoint.Vec), AldousFourPoint.sum4 x = 1 → ∃ z, AldousSamples.chart z = x
AldousSamples.box_volume_pos (r : ℝ) (hr : 0 < r) : 0 < MeasureTheory.volume (AldousSamples.openBox r)
AldousSamples.box_in_euclidean_ball (r : ℝ) (hr : 0 < r) (z : AldousStationary.Coords)
  (hz : z ∈ AldousSamples.openBox r) : AldousFourPoint.sqNorm (AldousSamples.chart z - AldousFourPoint.U) < r ^ 2
AldousSamples.uniform_has_four_support : {i | AldousFourPoint.U i ≠ 0}.card = 4
AldousSamples.actual_order_statistic_open_basin :
  ∃ r,
    0 < r ∧
      r ≤ 1 / 8 ∧
        0 < MeasureTheory.volume (AldousSamples.openBox r) ∧
          ∀ z ∈ AldousSamples.openBox r,
            (∀ (n : ℕ),
                AldousFourPoint.sum4 (AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) = 1 ∧
                  (∀ (t : Fin 4), 0 < AldousStationary.stationaryMap^[n] (AldousSamples.chart z) t) ∧
                    (∀ (s t : Fin 4),
                        0 <
                          AldousSamples.actualJumpWeight (AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) s
                            t) ∧
                      AldousFourPoint.rowAction
                            (AldousStationary.stationaryMap
                              (AldousStationary.stationaryMap^[n] (AldousSamples.chart z)))
                            (AldousSamples.actualJumpWeight
                              (AldousStationary.stationaryMap^[n] (AldousSamples.chart z))) =
                          AldousStationary.stationaryMap (AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) ∧
                        ∀ (y : AldousFourPoint.Vec),
                          AldousFourPoint.sum4 y = 1 →
                            AldousFourPoint.rowAction y
                                  (AldousSamples.actualJumpWeight
                                    (AldousStationary.stationaryMap^[n] (AldousSamples.chart z))) =
                                y →
                              y =
                                AldousStationary.stationaryMap
                                  (AldousStationary.stationaryMap^[n] (AldousSamples.chart z))) ∧
              Filter.Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) Filter.atTop
                (nhds AldousFourPoint.U)
AldousSamples.openBox_subset_simplex (r : ℝ) (hr : 0 < r) (hr' : r ≤ 1 / 8) :
  AldousSamples.openBox r ⊆ AldousSamples.simplexCoords
AldousSamples.simplex_volume_pos : 0 < MeasureTheory.volume AldousSamples.simplexCoords
AldousSamples.simplex_volume_ne_top : MeasureTheory.volume AldousSamples.simplexCoords ≠ ⊤
AldousSamples.uniformSimplex_probability : MeasureTheory.IsProbabilityMeasure AldousSamples.uniformSimplex
AldousSamples.uniformSimplex_openBox_pos (r : ℝ) (hr : 0 < r) (hr' : r ≤ 1 / 8) :
  0 < AldousSamples.uniformSimplex (AldousSamples.openBox r)
AldousSamples.supportCount_U : AldousSamples.supportCount AldousFourPoint.U = 4
AldousSamples.point_or_pair_support (y : AldousFourPoint.Vec) (h : AldousSamples.PointOrUniformPair y) :
  AldousSamples.supportCount y ≤ 2
AldousSamples.not_ae_small_support_limit :
  ¬∀ᵐ (z : AldousStationary.Coords) ∂AldousSamples.uniformSimplex,
      ∃ y,
        AldousSamples.supportCount y ≤ 2 ∧
          Filter.Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) Filter.atTop (nhds y)
AldousSamples.conjecture5_false :
  ¬∀ᵐ (z : AldousStationary.Coords) ∂AldousSamples.uniformSimplex,
      ∃ y,
        AldousSamples.PointOrUniformPair y ∧
          Filter.Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) Filter.atTop (nhds y)
AldousSamples.conjecture5_false_for_any_stationary_mapping (Γ : AldousFourPoint.Vec → AldousFourPoint.Vec)
  (hΓ :
    ∀ (x : AldousFourPoint.Vec),
      AldousFourPoint.sum4 x = 1 →
        (∀ (t : Fin 4), 0 < x t) →
          AldousFourPoint.sum4 (Γ x) = 1 ∧ AldousFourPoint.rowAction (Γ x) (AldousSamples.actualJumpWeight x) = Γ x) :
  ¬∀ᵐ (z : AldousStationary.Coords) ∂AldousSamples.uniformSimplex,
      ∃ y,
        AldousSamples.PointOrUniformPair y ∧
          Filter.Tendsto (fun n => Γ^[n] (AldousSamples.chart z)) Filter.atTop (nhds y)
'AldousSamples.complement_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hit_fiber_pi' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hit_fiber_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.exact_count_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.at_least40_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.near_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.nearSet_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hitSet_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hit_count_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.nearSet_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.nearSet_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hit_count_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.hit_count_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.selectedRank_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.selectedPoint_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.rank_prev_next_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.actualJumpWeight_eq_transition' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.sampleWeight_total' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.sampleWeight_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.actualJumpWeight_stochastic' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.chart_normalized' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.chart_bijective_on_normalized' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.box_volume_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.box_in_euclidean_ball' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.uniform_has_four_support' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.actual_order_statistic_open_basin' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.openBox_subset_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.simplex_volume_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.simplex_volume_ne_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.uniformSimplex_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.uniformSimplex_openBox_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.supportCount_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.point_or_pair_support' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.not_ae_small_support_limit' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.conjecture5_false' depends on axioms: [propext, Classical.choice, Quot.sound]
'AldousSamples.conjecture5_false_for_any_stationary_mapping' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0

```
