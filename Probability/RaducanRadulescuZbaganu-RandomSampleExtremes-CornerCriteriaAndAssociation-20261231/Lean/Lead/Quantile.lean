import Lead.Criterion
namespace Lead
open MeasureTheory Set Filter
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω J : Type*} [MeasurableSpace Ω] [Fintype J]

def quantileSet (μ : Measure Ω) (f : Ω → ℝ) (p : ℝ) : Set ℝ := {r | ENNReal.ofReal p ≤ μ {x | f x≤r}}

noncomputable def quantile (μ : Measure Ω) (f : Ω → ℝ) (p : ℝ) : ℝ := sInf (quantileSet μ f p)

theorem quantileSet_nonempty (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ) (p : ℝ) (hp : p<1) :
    (quantileSet μ f p).Nonempty := by
  by_contra H
  have hmono : Monotone (fun r : ℝ => {x | f x≤r}) := fun a b hab x hx => le_trans hx hab
  have hU : (⋃ r : ℝ, {x | f x≤r}) = Set.univ := by ext x; simp; exact ⟨f x,le_rfl⟩
  have hsup := hmono.measure_iUnion (μ:=μ)
  rw [hU,measure_univ] at hsup
  have hh : (⨆ r : ℝ, μ {x | f x≤r}) ≤ ENNReal.ofReal p := by
    apply iSup_le
    intro r
    exact le_of_lt (lt_of_not_ge (fun hr => H ⟨r,hr⟩))
  rw [← hsup] at hh
  have H' := (ENNReal.ofReal_lt_ofReal_iff (by norm_num : 0<(1:ℝ))).mpr hp
  rw [ENNReal.ofReal_one] at H'
  exact (not_lt_of_ge hh) H'

theorem quantileSet_bddBelow (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ) (hf : Measurable f) (p : ℝ) (hp : 0<p) :
    BddBelow (quantileSet μ f p) := by
  have hanti : Antitone (fun r : ℝ => {x | f x≤-r}) := by
    intro a b hab x hx
    change f x≤-b at hx
    change f x≤-a
    linarith
  have hI : (⋂ r : ℝ, {x | f x≤-r}) = ∅ := by
    ext x; simp; exact ⟨-f x+1,by linarith⟩
  have hinf := hanti.measure_iInter (μ:=μ) (fun r => (measurableSet_le hf measurable_const).nullMeasurableSet) ⟨0,measure_ne_top μ _⟩
  rw [hI,measure_empty] at hinf
  have hex : ∃ r : ℝ, μ {x | f x≤-r} < ENNReal.ofReal p := by
    by_contra H; push Not at H
    have hh := le_iInf H
    rw [← hinf] at hh
    have hp' : 0<ENNReal.ofReal p := by simpa using hp
    exact (not_le_of_gt hp') hh
  obtain ⟨r,hr⟩ := hex
  refine ⟨-r,fun s hs => le_of_not_gt ?_⟩
  intro hsr
  have hmono : μ {x | f x≤s} ≤ μ {x | f x≤-r} := measure_mono (fun x hx => le_trans hx hsr.le)
  exact (not_le_of_gt hr) (le_trans hs hmono)

theorem quantile_lt_left (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ) (hf : Measurable f) (p : ℝ)
    (hp : 0<p) (_hp1 : p<1) : μ {x | f x<quantile μ f p} ≤ ENNReal.ofReal p := by
  let q := quantile μ f p
  have hmono : Monotone (fun n : ℕ => {x | f x≤q-1/((n:ℝ)+1)}) := by
    intro n m hnm x hx
    simp only [Set.mem_setOf_eq] at hx ⊢
    apply le_trans hx
    have hh : (n:ℝ)+1≤(m:ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hnm
    exact sub_le_sub_left (one_div_le_one_div_of_le (by positivity) hh) _
  have hU : (⋃ n : ℕ, {x | f x≤q-1/((n:ℝ)+1)}) = {x | f x<q} := by
    ext x; simp only [mem_iUnion,mem_setOf_eq]
    constructor
    · rintro ⟨n,hn⟩
      have hh : 0<1/((n:ℝ)+1) := by positivity
      linarith
    · intro hx
      obtain ⟨n,hn⟩ := exists_nat_gt (1/(q-f x))
      refine ⟨n,?_⟩
      have h : 1/((n:ℝ)+1) ≤ q-f x := (div_le_iff₀ (by positivity : 0<(n:ℝ)+1)).mpr (by
        have hh := (div_lt_iff₀ (sub_pos.mpr hx)).mp hn
        nlinarith)
      linarith
  rw [← hU,hmono.measure_iUnion]
  apply iSup_le
  intro n
  by_contra H; push Not at H
  have hmem : q-1/((n:ℝ)+1) ∈ quantileSet μ f p := H.le
  have hh := csInf_le (quantileSet_bddBelow μ f hf p hp) hmem
  have hpos : 0<1/((n:ℝ)+1) := by positivity
  change q≤q-1/((n:ℝ)+1) at hh
  linarith

theorem quantile_right (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ) (hf : Measurable f) (p : ℝ)
    (hp : 0<p) (hp1 : p<1) : ENNReal.ofReal p ≤ μ {x | f x≤quantile μ f p} := by
  let q := quantile μ f p
  have hanti : Antitone (fun n : ℕ => {x | f x≤q+1/((n:ℝ)+1)}) := by
    intro n m hnm x hx
    simp only [Set.mem_setOf_eq] at hx ⊢
    apply le_trans hx
    have hh : (n:ℝ)+1≤(m:ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hnm
    exact add_le_add_right (one_div_le_one_div_of_le (by positivity) hh) _
  have hI : (⋂ n : ℕ, {x | f x≤q+1/((n:ℝ)+1)}) = {x | f x≤q} := by
    ext x; simp only [mem_iInter,mem_setOf_eq]
    constructor
    · intro hx; by_contra H; push Not at H
      obtain ⟨n,hn⟩ := exists_nat_gt (1/(f x-q))
      have h : 1/((n:ℝ)+1) < f x-q := (div_lt_iff₀ (by positivity : 0<(n:ℝ)+1)).mpr (by
        have hh := (div_lt_iff₀ (sub_pos.mpr H)).mp hn; nlinarith)
      have hh := hx n; linarith
    · intro hx n
      have h : 0≤1/((n:ℝ)+1) := by positivity
      linarith
  rw [← hI,hanti.measure_iInter (fun n => (measurableSet_le hf measurable_const).nullMeasurableSet) ⟨0,measure_ne_top μ _⟩]
  apply le_iInf
  intro n
  have hpos : q<q+1/((n:ℝ)+1) := by
    have h : 0<1/((n:ℝ)+1) := by positivity
    linarith
  obtain ⟨r,hr,hr'⟩ := (csInf_lt_iff (quantileSet_bddBelow μ f hf p hp) (quantileSet_nonempty μ f p hp1)).mp hpos
  exact le_trans hr (measure_mono (fun x hx => le_trans hx hr'.le))

theorem quantile_mono (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ) (hf : Measurable f) (p q : ℝ)
    (hp : 0<p) (hq : q<1) (hpq : p≤q) : quantile μ f p ≤ quantile μ f q := by
  apply le_csInf (quantileSet_nonempty μ f q hq)
  intro r hr
  exact csInf_le (quantileSet_bddBelow μ f hf p hp) (le_trans (ENNReal.ofReal_le_ofReal hpq) hr)

noncomputable def upperQ (μ : Measure Ω) (z : Ω → J → ℝ) (t : ℝ) (j : J) : ℝ := quantile μ (fun x => z x j) (1-t)

theorem upperQ_valid (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) : upperQuantile μ z (upperQ μ z) := by
  refine ⟨?_,?_,?_⟩
  · intro t ht ht2 j
    have H := quantile_lt_left μ (fun x => z x j) (hz j) (1-t) (by linarith) (by linarith)
    exact (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) (by linarith)).mp H
  · intro t ht ht2 j
    have H := quantile_right μ (fun x => z x j) (hz j) (1-t) (by linarith) (by linarith)
    have hC : {x | upperQ μ z t j < z x j} = {x | z x j≤upperQ μ z t j}ᶜ := by ext x; simp
    rw [hC,measureReal_def,measure_compl (measurableSet_le (hz j) measurable_const) (measure_ne_top μ _),measure_univ]
    have hh := tsub_le_tsub_left H (1:ℝ≥0∞)
    have H' := ENNReal.toReal_mono (ENNReal.sub_ne_top (by simp : (1:ℝ≥0∞) ≠ ⊤)) hh
    rw [← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ (by linarith : 0≤1-t)] at H'
    simpa [upperQ,ENNReal.toReal_ofReal ht.le,show 1-(1-t)=t by ring] using H'
  · intro s t hs hst ht2
    apply ENNReal.toReal_mono (measure_ne_top μ _)
    apply measure_mono
    intro x hx j
    exact le_trans (quantile_mono μ (fun x => z x j) (hz j) (1-t) (1-s) (by linarith) (by linarith) (by linarith)) (hx j)

theorem quantile_leader_iff (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) :
    leaderProperty μ z ↔ cornerProperty μ z (upperQ μ z) := leader_corner_iff μ z _ hz (upperQ_valid μ z hz)

end Lead

#print axioms Lead.quantileSet
#print axioms Lead.quantile
#print axioms Lead.quantileSet_nonempty
#print axioms Lead.quantileSet_bddBelow
#print axioms Lead.quantile_lt_left
#print axioms Lead.quantile_right
#print axioms Lead.quantile_mono
#print axioms Lead.upperQ
#print axioms Lead.upperQ_valid
#print axioms Lead.quantile_leader_iff
