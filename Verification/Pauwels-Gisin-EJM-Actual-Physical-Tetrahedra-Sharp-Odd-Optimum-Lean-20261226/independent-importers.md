Exact source and checker bytes match root fresh triple; actual object fe3bd01dbafdf28b344a8f67914545a836483660194b4973d3b31573f04f77f9; proof c35b6166c63edc84935d3a794175b881dad0994486e55a7451f67da09101ea70; Check14b5582cb8be1de65639f2432a0ca548d7b85b2a55e89c848677ff5ba293488a. Standalone importer 16 standard reports. Scope exact actual local Bloch vectors, four signed points, equal squared pair distances and radius. No experimental or hierarchy claim.
EJMOrbitGeometry.all_n_physical_tetrahedra (n : ℕ) (hn : 5 ≤ n) :
  ∃ s,
    s 0 = false ∧
      ∀ (j : Fin n) (θ : ℝ),
        have p := EJMOrbitGeometry.localVec ⋯ j (EJMPhysical.U ⋯ (EJMFinite.perturbedAmp s θ));
        have r := 2 * Real.cos θ / 2 ^ n;
        p.1 ^ 2 = r ^ 2 ∧
          p.2.1 ^ 2 = r ^ 2 ∧
            p.2.2 ^ 2 = r ^ 2 ∧
              (∀ (c : EJMFinite.Q n),
                  EJMOrbitGeometry.sqNorm (EJMOrbitGeometry.localVec ⋯ j (EJMPhysical.U ⋯ (EJMFinite.orbitAmp s θ c))) =
                    3 * r ^ 2) ∧
                (∀ (a b : ZMod 2),
                    ∃ c,
                      EJMOrbitGeometry.localVec ⋯ j (EJMPhysical.U ⋯ (EJMFinite.orbitAmp s θ c)) =
                        EJMOrbitGeometry.signedPoint p.1 p.2.1 p.2.2 a b) ∧
                  ∀ (a b c d : ZMod 2),
                    (a, b) ≠ (c, d) →
                      EJMOrbitGeometry.sqDist (EJMOrbitGeometry.signedPoint p.1 p.2.1 p.2.2 a b)
                          (EJMOrbitGeometry.signedPoint p.1 p.2.1 p.2.2 c d) =
                        8 * r ^ 2
EJMOrbitGeometry.orbit_expectation {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (axis : EJMFinite.Axis) (s : EJMFinite.Q n → Bool)
  (θ : ℝ) (c : EJMFinite.Q n) :
  EJMPhysical.inner (EJMPhysical.U hn (EJMFinite.orbitAmp s θ c))
      (EJMPhysical.physical j axis (EJMPhysical.U hn (EJMFinite.orbitAmp s θ c))) =
    ↑(EJMFinite.char c (EJMFinite.row n hn j axis).a) *
      EJMPhysical.inner (EJMPhysical.U hn (EJMFinite.perturbedAmp s θ))
        (EJMPhysical.physical j axis (EJMPhysical.U hn (EJMFinite.perturbedAmp s θ)))
EJMOrbitGeometry.all_four_sign_patterns {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (a b : ZMod 2) :
  ∃ c,
    EJMFinite.char c (EJMFinite.row n hn j EJMFinite.Axis.X).a = EJMFinite.sign2 a ∧
      EJMFinite.char c (EJMFinite.row n hn j EJMFinite.Axis.Y).a = EJMFinite.sign2 (a + b) ∧
        EJMFinite.char c (EJMFinite.row n hn j EJMFinite.Axis.Z).a = EJMFinite.sign2 b
'EJMOrbitGeometry.Z_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.inner_scalar_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.P_Z' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.orbit_expectation' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.v_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.row_a_X' depends on axioms: [propext, Quot.sound]
'EJMOrbitGeometry.row_a_Y' depends on axioms: [propext, Quot.sound]
'EJMOrbitGeometry.row_a_Z' depends on axioms: [propext, Quot.sound]
'EJMOrbitGeometry.all_four_sign_patterns' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.sign_pattern_relation' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.sign2_real_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.tetra_radius' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.tetra_distance' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.orbit_local_vec' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.orbit_local_vec_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMOrbitGeometry.all_n_physical_tetrahedra' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0


Exact module and Check bytes match root fresh three-module independent verifiery <fresh build independent verifiery> Object 772d500471af04f8bb491ed5c1a91683a98f10ddd034673ffd2f811336afb37f, proof log9cfa86f3fd061ee3771cf10674c908061dd9f0558f51cacd2c02edd7d399befd, Check log7297df65279688cbe6a7bdb50e5fba63829388a75e1e3894bb788d4a1a4199f7. Scope actual complement pair iff, universal upper for both parities, majority construction exact Z and XY layer formula; polygon attainment separately. Importer standard reports.
EJMRadius.pair_iff_in_ansatz {n : ℕ} (hn : 2 ≤ n) (g : EJMPhysical.Amp n) :
  EJMRadius.PairCondition g ↔ ∃ f, EJMRadius.Flat f ∧ EJMPhysical.U hn f = g
EJMRadius.sharp_odd_upper (h : ℕ) (hh : 2 ≤ h) (f : EJMPhysical.Amp (2 * h + 1)) (hf : EJMRadius.Flat f) (a : ℝ)
  (ha :
    ∀ (j : Fin (2 * h + 1)),
      |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.Z (EJMFinite.unit j) (EJMPhysical.U ⋯ f))).re| = a) :
  a ≤ ↑((2 * h).choose h) / 2 ^ (2 * h)
EJMRadius.sharp_even_upper (h : ℕ) (hh : 2 ≤ h) (f : EJMPhysical.Amp (2 * h)) (hf : EJMRadius.Flat f) (a : ℝ)
  (ha :
    ∀ (j : Fin (2 * h)),
      |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.Z (EJMFinite.unit j) (EJMPhysical.U ⋯ f))).re| = a) :
  a ≤ ↑((2 * h).choose h) / 2 ^ (2 * h)
EJMRadius.majority_in_ansatz (h : ℕ) (hh : 1 ≤ h) (u : ℕ → ℂ) (hu : EJMRadius.unitPhases u) :
  ∃ f, EJMRadius.Flat f ∧ EJMPhysical.U ⋯ f = EJMRadius.majorityState h u
EJMRadius.Z_majority_exact (h : ℕ) (u : ℕ → ℂ) (hu : EJMRadius.unitPhases u) (j : Fin (2 * h + 1)) :
  (EJMPhysical.inner (EJMRadius.majorityState h u)
        (EJMPhysical.Z (EJMFinite.unit j) (EJMRadius.majorityState h u))).re =
    ↑((2 * h).choose h) / 2 ^ (2 * h)
EJMRadius.majority_XY_exact (h : ℕ) (u : ℕ → ℂ) (j : Fin (2 * h + 1)) :
  EJMPhysical.inner (EJMRadius.majorityState h u)
        (EJMPhysical.physical j EJMFinite.Axis.X (EJMRadius.majorityState h u)) +
      Complex.I *
        EJMPhysical.inner (EJMRadius.majorityState h u)
          (EJMPhysical.physical j EJMFinite.Axis.Y (EJMRadius.majorityState h u)) =
    (4 * ∑ w ∈ Finset.range h, ↑((2 * h).choose w) * (starRingEnd ℂ) (u w) * u (w + 1)) / 2 ^ (2 * h + 1)
'EJMRadius.mass_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.mass_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.alpha_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.H_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.U_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.pair_flat_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.pair_iff_in_ansatz' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.signedMagnet_translate' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.signedMagnet_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.Z_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.signed_Z_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.pair_score_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.absolute_Z_sum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.physical_upper_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.ones_fromSet' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.fromSet_ones' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.weight_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.magnet_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.card_weight_fiber' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.magnet_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.sum_abs_eq_twice_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.positive_weight_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.choose_telescope' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.odd_abs_magnet' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.even_abs_magnet' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.sharp_odd_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.sharp_even_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.weight_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.majority_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.majority_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.majority_in_ansatz' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.weight_perm' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.Z_majority_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.majority_saturates_score' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.Z_majority_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.weight_flip_other' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.card_zero_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.XY_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMRadius.majority_XY_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0


Exact source and Check byte compare from root <fresh build independent verifiery>, actual object EJMPolygon.olean 8dae6c14141027969f6ab926b8bd6a4b31970eb37f4364f83635857cac8d082a; proof log c3b27542707873cb570f273d75ff32ccb597f58451afbf5948a4dd27f543048c; Check log1480fec594c340202b576964dee2b87ddea5e1eb342a64e51af43f175206a53e. Complete odd sharp optimum actual all local means, standard axioms only. Even upper separately no full even attainment.
EJMPolygon.polygon_resultant (L : ℕ → ℝ) (n : ℕ) (hL : ∀ (k : ℕ), 0 ≤ L k) (z : ℂ)
  (hl : 2 * EJMPolygon.maxLen L n - EJMPolygon.sumLen L n ≤ ‖z‖) (hu : ‖z‖ ≤ EJMPolygon.sumLen L n) :
  ∃ q, (∀ k < n, ‖q k‖ = L k) ∧ ∑ k ∈ Finset.range n, q k = z
EJMPolygon.target_polygon (h : ℕ) (hh : 2 ≤ h) :
  ∃ q,
    (∀ k < h, ‖q k‖ = EJMPolygon.lengths h k) ∧
      ∑ k ∈ Finset.range h, q k = ↑(EJMPolygon.central h / 2) * (1 + Complex.I)
EJMPolygon.odd_sharp_attainment (h : ℕ) (hh : 2 ≤ h) :
  ∃ f,
    EJMRadius.Flat f ∧
      ∀ (j : Fin (2 * h + 1)) (axis : EJMFinite.Axis),
        (EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re =
          EJMPolygon.coeff h
EJMPolygon.odd_sharp_optimum (h : ℕ) (hh : 2 ≤ h) :
  (∃ f,
      EJMRadius.Flat f ∧
        ∀ (j : Fin (2 * h + 1)) (axis : EJMFinite.Axis),
          (EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re =
            EJMPolygon.coeff h) ∧
    ∀ (f : EJMPhysical.Amp (2 * h + 1)) (a : ℝ),
      EJMRadius.Flat f →
        (∀ (j : Fin (2 * h + 1)) (axis : EJMFinite.Axis),
            |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re| = a) →
          a ≤ EJMPolygon.coeff h
'EJMPolygon.norm_of_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.two_vectors_real' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.two_vectors' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.maxLen_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.maxLen_le_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.polygon_resultant' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.lengths_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.central_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.length_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.choose_inc_to_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.choose_precentral_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.maxLen_le_precentral' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.precentral_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.central_recurrence' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_decrease' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_2' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_3' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.coeff_4' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.polygon_coeff_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.polygon_coeff_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.target_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.target_polygon' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.increments_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.phaseSeq_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.phaseSeq_increment' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.odd_attainment_complex' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.X_mean_real' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.Y_mean_real' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.odd_sharp_attainment' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMPolygon.odd_sharp_optimum' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
