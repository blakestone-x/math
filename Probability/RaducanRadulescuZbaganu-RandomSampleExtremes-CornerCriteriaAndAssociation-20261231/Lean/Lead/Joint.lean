import Lead.Quantile
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

noncomputable def lowerQ (μ : Measure Ω) (z : Ω → J → ℝ) (t : ℝ) (j : J) : ℝ := quantile μ (fun x => z x j) t

noncomputable def antiProb (μ : Measure Ω) (z : Ω → J → ℝ) (n : ℕ) : ℝ := (iid (I:=Fin n) μ).real (antileader z)
noncomputable def bothProb (μ : Measure Ω) (z : Ω → J → ℝ) (n : ℕ) : ℝ := (iid (I:=Fin n) μ).real (extremes z)

def antiProperty (μ : Measure Ω) (z : Ω → J → ℝ) : Prop := ∃ ε>0, ∃ N : ℕ, ∀ n≥N, ε≤antiProb μ z n

def bothProperty (μ : Measure Ω) (z : Ω → J → ℝ) : Prop := ∃ ε>0, ∃ N : ℕ, ∀ n≥N, ε≤bothProb μ z n

def lowerCornerProperty (μ : Measure Ω) (z : Ω → J → ℝ) (l : ℝ → J → ℝ) : Prop :=
  ∃ c>0, ∃ δ>0, ∀ t, 0<t → t<δ → c*t≤μ.real (lower z (l t))

theorem lowerQ_valid (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) :
    upperQuantile μ (fun x j => - z x j) (fun t j => - lowerQ μ z t j) := by
  refine ⟨?_,?_,?_⟩
  · intro t ht ht2 j
    have H := quantile_right μ (fun x => z x j) (hz j) t ht (by linarith)
    have he : {x | -z x j < -lowerQ μ z t j} = {x | z x j≤lowerQ μ z t j}ᶜ := by ext x; simp
    rw [he,measureReal_def,measure_compl (measurableSet_le (hz j) measurable_const) (measure_ne_top μ _),measure_univ]
    have hh := tsub_le_tsub_left H (1:ℝ≥0∞)
    have H' := ENNReal.toReal_mono (ENNReal.sub_ne_top (by simp : (1:ℝ≥0∞)≠⊤)) hh
    rw [← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ ht.le] at H'
    simpa [lowerQ,ENNReal.toReal_ofReal (by linarith : 0≤1-t)] using H'
  · intro t ht ht2 j
    have H := quantile_lt_left μ (fun x => z x j) (hz j) t ht (by linarith)
    simpa [lowerQ,measureReal_def] using (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) ht.le).mp H
  · intro s t hs hst ht2
    apply ENNReal.toReal_mono (measure_ne_top μ _)
    apply measure_mono
    intro x hx j
    have H := quantile_mono μ (fun x => z x j) (hz j) s t hs (by linarith) hst
    exact le_trans (neg_le_neg H) (hx j)

theorem quantile_antileader_iff (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) :
    antiProperty μ z ↔ lowerCornerProperty μ z (lowerQ μ z) := by
  have hL (n : ℕ) : antileader (I:=Fin n) z = leader (fun x j => - z x j) := by ext x; simp [leader,antileader]
  have hC (t : ℝ) : lower z (lowerQ μ z t) = upper (fun x j => - z x j) (fun j => -lowerQ μ z t j) := by ext x; simp [lower,upper]
  simpa [leaderProperty,cornerProperty,antiProperty,lowerCornerProperty,leaderProb,antiProb,← hL,← hC] using
    (leader_corner_iff μ (fun x j => -z x j) (fun t j => -lowerQ μ z t j) (fun j => (hz j).neg) (lowerQ_valid μ z hz))

theorem both_real (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (l u : J → ℝ) (t c₁ c₂ : ℝ)
    (hz : ∀ j, Measurable (fun x => z x j)) (hlu : ∀ j,l j≤u j) (ht : 0≤t) (hc₁ : 0<c₁) (hc₂ : 0<c₂)
    (hsmall : (Fintype.card J : ℝ)*t+(Fintype.card J : ℝ)*t+c₁+c₂≤1)
    (hu : ∀ j, μ.real {x | u j < z x j}≤t) (hl : ∀ j, μ.real {x | z x j < l j}≤t)
    (hdis : Disjoint (upper z u) (lower z l)) (hc₁a : c₁≤μ.real (upper z u)) (hc₂a : c₂≤μ.real (lower z l)) :
    ((Fintype.card I*(Fintype.card I-1):ℕ):ℝ)*c₁*c₂*(1-((Fintype.card J : ℝ)*t+(Fintype.card J : ℝ)*t+c₁+c₂))^(Fintype.card I-2) ≤ (iid (I:=I) μ).real (extremes z) := by
  have hc₁0 : ENNReal.ofReal c₁ ≠ 0 := by intro he; have H:=congrArg ENNReal.toReal he; simp [ENNReal.toReal_ofReal hc₁.le] at H; linarith
  have hc₂0 : ENNReal.ofReal c₂ ≠ 0 := by intro he; have H:=congrArg ENNReal.toReal he; simp [ENNReal.toReal_ofReal hc₂.le] at H; linarith
  have H := both_bound (I:=I) μ z l u (ENNReal.ofReal t) (ENNReal.ofReal c₁) (ENNReal.ofReal c₂) hz hlu
    (fun j => (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) ht).mpr (hu j))
    (fun j => (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) ht).mpr (hl j)) hdis hc₁0 hc₂0
    ((ENNReal.ofReal_le_iff_le_toReal (measure_ne_top μ _)).mpr hc₁a) ((ENNReal.ofReal_le_iff_le_toReal (measure_ne_top μ _)).mpr hc₂a)
  letI : IsProbabilityMeasure (iid (I:=I) μ) := by unfold iid; infer_instance
  have H' := ENNReal.toReal_mono (measure_ne_top _ _) H
  have he : (Fintype.card J : ℝ≥0∞)*ENNReal.ofReal t+(Fintype.card J : ℝ≥0∞)*ENNReal.ofReal t+ENNReal.ofReal c₁+ENNReal.ofReal c₂ =
      ENNReal.ofReal ((Fintype.card J : ℝ)*t+(Fintype.card J : ℝ)*t+c₁+c₂) := by
    rw [ENNReal.ofReal_add (by positivity) hc₂.le,ENNReal.ofReal_add (by positivity) hc₁.le,ENNReal.ofReal_add (by positivity) (by positivity)]
    simp [ENNReal.ofReal_mul (by positivity : 0≤(Fintype.card J : ℝ))]
  rw [he,← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ (by positivity : 0≤(Fintype.card J : ℝ)*t+(Fintype.card J : ℝ)*t+c₁+c₂)] at H'
  simpa only [measureReal_def,ENNReal.toReal_mul,ENNReal.toReal_pow,ENNReal.toReal_natCast,ENNReal.toReal_ofReal hc₁.le,ENNReal.toReal_ofReal hc₂.le,ENNReal.toReal_ofReal (sub_nonneg.mpr hsmall)] using H'

theorem both_implies_each (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (h : bothProperty μ z) : leaderProperty μ z ∧ antiProperty μ z := by
  obtain ⟨ε,he,N,hN⟩ := h
  constructor
  · refine ⟨ε,he,N,fun n hn => le_trans (hN n hn) ?_⟩
    letI : IsProbabilityMeasure (iid (I:=Fin n) μ) := by unfold iid; infer_instance
    exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono inter_subset_left)
  · refine ⟨ε,he,N,fun n hn => le_trans (hN n hn) ?_⟩
    letI : IsProbabilityMeasure (iid (I:=Fin n) μ) := by unfold iid; infer_instance
    exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono inter_subset_right)

end Lead

#print axioms Lead.lowerQ
#print axioms Lead.antiProb
#print axioms Lead.bothProb
#print axioms Lead.antiProperty
#print axioms Lead.bothProperty
#print axioms Lead.lowerCornerProperty
#print axioms Lead.lowerQ_valid
#print axioms Lead.quantile_antileader_iff
#print axioms Lead.both_real
#print axioms Lead.both_implies_each
