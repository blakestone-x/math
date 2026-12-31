import Lead.Joint
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω J : Type*} [MeasurableSpace Ω] [Fintype J]

theorem quantiles_order (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j))
    (t : ℝ) (ht : 0<t) (ht2 : t<1/2) (j : J) : lowerQ μ z t j ≤ upperQ μ z t j :=
  quantile_mono μ _ (hz j) _ _ ht (by linarith) (by linarith)

theorem lowerQ_left_real (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j))
    (t : ℝ) (ht : 0<t) (ht2 : t<1/2) (j : J) : μ.real {x | z x j < lowerQ μ z t j} ≤ t :=
  (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) ht.le).mp (quantile_lt_left μ _ (hz j) t ht (by linarith))

theorem disjoint_corners (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j))
    {t s : ℝ} (ht : 0<t) (hts : t≤s) (hs : s<1/2) (j : J) (hgap : lowerQ μ z s j < upperQ μ z s j) :
    Disjoint (upper z (upperQ μ z t)) (lower z (lowerQ μ z t)) := by
  have h₁ := quantile_mono μ (fun x => z x j) (hz j) t s ht (by linarith) hts
  have h₂ := quantile_mono μ (fun x => z x j) (hz j) (1-s) (1-t) (by linarith) (by linarith) (by linarith)
  exact Set.disjoint_left.mpr (fun x hx hy => (not_le_of_gt hgap) (le_trans h₂ (le_trans (hx j) (le_trans (hy j) h₁))))

theorem joint_from_separation (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j))
    (hL : leaderProperty μ z) (hB : antiProperty μ z) (s : ℝ) (hs0 : 0<s) (hs2 : s<1/2)
    (j : J) (hgap : lowerQ μ z s j < upperQ μ z s j) : bothProperty μ z := by
  obtain ⟨c₁,hc₁,δ₁,hδ₁,h₁⟩ := (quantile_leader_iff μ z hz).mp hL
  obtain ⟨c₂,hc₂,δ₂,hδ₂,h₂⟩ := (quantile_antileader_iff μ z hz).mp hB
  let D := (Fintype.card J : ℝ)+(Fintype.card J : ℝ)+c₁+c₂
  have hD : 0≤D := by dsimp [D]; positivity
  refine ⟨c₁*c₂/2*Real.exp (-2*D),by positivity,?_⟩
  obtain ⟨N,hN⟩ := exists_nat_gt (max 2 (max (2*D) (max (1/s) (max (1/δ₁) (1/δ₂)))))
  refine ⟨N,fun n hn => ?_⟩
  have hn' : max 2 (max (2*D) (max (1/s) (max (1/δ₁) (1/δ₂)))) < (n:ℝ) := lt_of_lt_of_le hN (by exact_mod_cast hn)
  have hn2 : (2:ℝ)<n := lt_of_le_of_lt (le_max_left _ _) hn'
  have hn0 : 0<(n:ℝ) := by linarith
  have hDn : 2*D≤(n:ℝ) := le_of_lt (lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hn')
  have hsn : 1/s<(n:ℝ) := lt_of_le_of_lt (le_trans (le_max_left _ _) (le_trans (le_max_right _ _) (le_max_right _ _))) hn'
  have hδ₁n : 1/δ₁<(n:ℝ) := lt_of_le_of_lt (le_trans (le_max_left _ _) (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn'
  have hδ₂n : 1/δ₂<(n:ℝ) := lt_of_le_of_lt (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn'
  have ht : 0<1/(n:ℝ) := by positivity
  have ht2 : 1/(n:ℝ)<1/2 := (div_lt_iff₀ hn0).mpr (by linarith)
  have hts : 1/(n:ℝ)<s := (div_lt_iff₀ hn0).mpr (by have := (div_lt_iff₀ hs0).mp hsn; nlinarith)
  have htδ₁ : 1/(n:ℝ)<δ₁ := (div_lt_iff₀ hn0).mpr (by have := (div_lt_iff₀ hδ₁).mp hδ₁n; nlinarith)
  have htδ₂ : 1/(n:ℝ)<δ₂ := (div_lt_iff₀ hn0).mpr (by have := (div_lt_iff₀ hδ₂).mp hδ₂n; nlinarith)
  have H := both_real (I:=Fin n) μ z (lowerQ μ z (1/n)) (upperQ μ z (1/n)) (1/n) (c₁/n) (c₂/n) hz
    (quantiles_order μ z hz _ ht ht2) ht.le (div_pos hc₁ hn0) (div_pos hc₂ hn0)
    (by simp only [mul_one_div,← add_div]; exact (div_le_iff₀ hn0).mpr (by dsimp [D] at *; linarith))
    ((upperQ_valid μ z hz).2.1 _ ht ht2) (lowerQ_left_real μ z hz _ ht ht2)
    (disjoint_corners μ z hz ht hts.le hs2 j hgap)
    (by simpa [mul_one_div] using h₁ _ ht htδ₁) (by simpa [mul_one_div] using h₂ _ ht htδ₂)
  simp only [Fintype.card_fin] at H
  rw [mul_one_div,←add_div,←add_div,←add_div] at H
  have hn1 : 1≤n := by exact_mod_cast (show (1:ℝ)≤n by linarith)
  rw [Nat.cast_mul,Nat.cast_sub hn1,Nat.cast_one] at H
  have hco : c₁*c₂/2 ≤ (n:ℝ)*((n:ℝ)-1)*(c₁/n)*(c₂/n) := by
    have h : 1/2≤((n:ℝ)-1)/n := (le_div_iff₀ hn0).mpr (by linarith)
    calc
      _ = c₁*c₂*(1/2) := by ring
      _ ≤ c₁*c₂*((n:ℝ)-1)/n := by rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left h (by positivity)
      _ = _ := by field_simp
  have HE := exp_lower_power D n (n-2) hD hn0 hDn (Nat.sub_le _ _)
  exact le_trans (mul_le_mul hco HE (Real.exp_pos _).le (le_trans (by positivity) hco)) H

-- If no separated lower and upper quantiles exist, the marginal is concentrated at its median.
theorem no_gap_constant (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j))
    (hgap : ∀ t, 0<t → t<1/2 → ∀ j, ¬lowerQ μ z t j < upperQ μ z t j) :
    ∀ j, μ {x | z x j = quantile μ (fun x => z x j) (1/2)} = 1 := by
  intro j
  let m := quantile μ (fun x => z x j) (1/2)
  have hEq (t : ℝ) (ht : 0<t) (ht2 : t<1/2) : lowerQ μ z t j=m ∧ upperQ μ z t j=m := by
    have h₁ := quantile_mono μ (fun x => z x j) (hz j) t (1/2) ht (by norm_num) ht2.le
    have h₂ := quantile_mono μ (fun x => z x j) (hz j) (1/2) (1-t) (by norm_num) (by linarith) (by linarith)
    exact ⟨le_antisymm h₁ (le_trans h₂ (le_of_not_gt (hgap t ht ht2 j))), le_antisymm (le_trans (le_of_not_gt (hgap t ht ht2 j)) h₁) h₂⟩
  have hlt : μ {x | z x j<m} = 0 := by
    by_contra h0
    have hr := ENNReal.toReal_pos h0 (measure_ne_top μ _)
    let t := min (1/4) (μ.real {x | z x j<m}/2)
    have ht : 0<t := by dsimp [t,measureReal_def]; positivity
    have ht2 : t<1/2 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
    have H := lowerQ_left_real μ z hz t ht ht2 j
    rw [(hEq t ht ht2).1] at H
    have hle : t≤ μ.real {x | z x j<m}/2 := min_le_right _ _
    change 0< μ.real {x | z x j<m} at hr
    linarith
  have hgt : μ {x | m<z x j} = 0 := by
    by_contra h0
    have hr := ENNReal.toReal_pos h0 (measure_ne_top μ _)
    let t := min (1/4) (μ.real {x | m<z x j}/2)
    have ht : 0<t := by dsimp [t,measureReal_def]; positivity
    have ht2 : t<1/2 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
    have H := (upperQ_valid μ z hz).2.1 t ht ht2 j
    rw [(hEq t ht ht2).2] at H
    have hle : t≤ μ.real {x | m<z x j}/2 := min_le_right _ _
    change 0< μ.real {x | m<z x j} at hr
    linarith
  have he : {x | z x j=m}ᶜ = {x | z x j<m} ∪ {x | m<z x j} := by ext x; simp only [mem_compl_iff,mem_setOf_eq,mem_union]; exact ne_iff_lt_or_gt
  have hn : μ {x | z x j=m}ᶜ = 0 := by rw [he]; apply le_antisymm _ bot_le; exact le_trans (measure_union_le _ _) (by rw [hlt,hgt,add_zero]; rfl)
  have hmeas := (measurableSet_eq_fun (hz j) measurable_const : MeasurableSet {x | z x j=m})
  have H := measure_compl (μ:=μ) hmeas.compl (measure_ne_top μ _)
  rw [compl_compl,measure_univ,hn,tsub_zero] at H
  exact H

theorem constant_vector_both (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (m : J → ℝ)
    (hz : ∀ j, Measurable (fun x => z x j)) (h : ∀ j, μ {x | z x j=m j} = 1) : bothProperty μ z := by
  let A : Set Ω := {x | ∀ j, z x j=m j}
  have hA : MeasurableSet A := by
    rw [show A = ⋂ j, {x | z x j=m j} by ext x; simp [A]]
    exact MeasurableSet.iInter (fun j => measurableSet_eq_fun (hz j) measurable_const)
  have hAc : μ Aᶜ=0 := by
    rw [show Aᶜ = ⋃ j, {x | z x j≠m j} by ext x; simp [A]]
    apply le_antisymm _ bot_le
    refine le_trans (by simpa [tsum_fintype] using measure_iUnion_le (μ:=μ) (fun j => {x | z x j≠m j})) ?_
    apply le_of_eq
    apply Finset.sum_eq_zero
    intro j _
    rw [show {x | z x j≠m j} = {x | z x j=m j}ᶜ by ext x; rfl,measure_compl (measurableSet_eq_fun (hz j) measurable_const) (measure_ne_top μ _),measure_univ,h,tsub_self]
  have hA1 := measure_compl (μ:=μ) hA.compl (measure_ne_top μ _)
  rw [compl_compl,measure_univ,hAc,tsub_zero] at hA1
  refine ⟨1,by norm_num,1,fun n hn => ?_⟩
  letI : IsProbabilityMeasure (iid (I:=Fin n) μ) := by unfold iid; infer_instance
  have hl : {x : Fin n → Ω | ∀ i, x i ∈ A} ⊆ extremes z := by
    intro x hx
    let i : Fin n := ⟨0,by omega⟩
    exact ⟨⟨i,fun k j => by rw [hx k j,hx i j]⟩,⟨i,fun k j => by rw [hx i j,hx k j]⟩⟩
  have H := measure_mono (μ:=iid (I:=Fin n) μ) hl
  rw [all_measure,hA1,one_pow] at H
  simpa [bothProb,measureReal_def] using ENNReal.toReal_mono (measure_ne_top _ _) H

theorem extremes_iff (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) :
    bothProperty μ z ↔ leaderProperty μ z ∧ antiProperty μ z := by
  refine ⟨both_implies_each μ z,?_⟩
  rintro ⟨hL,hB⟩
  by_cases h : ∃ t, 0<t ∧ t<1/2 ∧ ∃ j, lowerQ μ z t j<upperQ μ z t j
  · obtain ⟨s,hs,hs2,j,hj⟩ := h
    exact joint_from_separation μ z hz hL hB s hs hs2 j hj
  · push Not at h
    exact constant_vector_both μ z (fun j => quantile μ (fun x => z x j) (1/2)) hz (no_gap_constant μ z hz (fun t ht ht2 j => not_lt_of_ge (h t ht ht2 j)))

end Lead

#print axioms Lead.quantiles_order
#print axioms Lead.lowerQ_left_real
#print axioms Lead.disjoint_corners
#print axioms Lead.joint_from_separation
#print axioms Lead.no_gap_constant
#print axioms Lead.constant_vector_both
#print axioms Lead.extremes_iff
