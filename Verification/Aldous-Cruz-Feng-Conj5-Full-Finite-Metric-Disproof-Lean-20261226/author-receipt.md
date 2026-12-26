# AldousSamples actual finite iid order-statistic stationary Conjecture 5 disproof — author direct Lean PASS

Actual direct source plus exact combined source/checker (removed importer line for author stdin only) EXIT0 against actual root fresh triple objects the fresh build directory, all pinned dependency objects Lean4.30.0-rc1, 36+36 standard axiom subsets only, no sorryAx or added axioms. Source26446B SHA6ed8ee66a684fe033618fdbec393e0bc97d803c30a325e432ae85aaf1d9b20ad; checker3251B SHAc76627ccadd51f906cfd3d7f736e29f7ac3620b14172bb873ca84a05f83a2363; wrapper1686B SHAefab3fafd0379d953bd8e241feeffc2dd06afefce2e4efcc5004a6aecb5c2f71. Four modules AldousFourPoint AldousStationary AldousProb AldousSamples, ALDOUS_SAMPLES_DEPS. Author read-only; root four-module wrapper and standalone importer still to replay.

Scope: original finite metric-space conjecture's actual counterexample k=66, j=40. Earlier module proves explicit four-point distance symmetry, triangle inequality and positive off-diagonal, pair distinctness, true near-order XOR. Current module finite iid sample space (all functions Fin k→Fin4), sample-weight products, total normalization and nonnegativity. Weighted hit-set factorization via Finset.pi product sums and exact binomial count via powerset cardinal. Exact tail at least 40 of 66 equals F66. The selected rank is actual first cumulative count reaching 40, equivalence with adjacent prefix event, repeated samples counted separately. Actual weighted categorical jump event exactly equals F66 prefix transition, strictly positive and row stochastic. Prior modules construct genuine local Cramer stationary map, uniqueness of any normalized stationary solution, positive full-support attracting ball with all iterates converging U. Current module exact affine chart bijective onto normalized hyperplane, explicit open 3d box in basin, positive Lebesgue volume, measurable box, finite positive coordinate simplex volume and explicit normalized chart-uniform simplex probability measure. This is natural uniform measure under affine chart (constant Jacobian; measure defined explicitly on chart). Actual point-mass or uniform pair support ≤2, U support4, unique limits. Final theorem conjecture5_false_for_any_stationary_mapping quantifies arbitrary Γ satisfying genuine stationary normalization/equation for positive input, proves Γ agrees with Cramer map along every local trajectory; negation of a.e. point-mass/pair limit for normalized uniform simplex measure. Thus genuine formal finite-space counterexample to Conjecture5's universal assertion, without asserting Cramer map valid outside local basin. No Euclidean tetrahedron or asymptotic family Lean claim. Source model and chart coordinate convention clear. External priority and peer review still separate.

Exact author output:
```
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
              Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) atTop (𝓝 AldousFourPoint.U)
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
          Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) atTop (𝓝 y)
AldousSamples.conjecture5_false :
  ¬∀ᵐ (z : AldousStationary.Coords) ∂AldousSamples.uniformSimplex,
      ∃ y,
        AldousSamples.PointOrUniformPair y ∧
          Tendsto (fun n => AldousStationary.stationaryMap^[n] (AldousSamples.chart z)) atTop (𝓝 y)
AldousSamples.conjecture5_false_for_any_stationary_mapping (Γ : AldousFourPoint.Vec → AldousFourPoint.Vec)
  (hΓ :
    ∀ (x : AldousFourPoint.Vec),
      AldousFourPoint.sum4 x = 1 →
        (∀ (t : Fin 4), 0 < x t) →
          AldousFourPoint.sum4 (Γ x) = 1 ∧ AldousFourPoint.rowAction (Γ x) (AldousSamples.actualJumpWeight x) = Γ x) :
  ¬∀ᵐ (z : AldousStationary.Coords) ∂AldousSamples.uniformSimplex,
      ∃ y, AldousSamples.PointOrUniformPair y ∧ Tendsto (fun n => Γ^[n] (AldousSamples.chart z)) atTop (𝓝 y)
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

```
