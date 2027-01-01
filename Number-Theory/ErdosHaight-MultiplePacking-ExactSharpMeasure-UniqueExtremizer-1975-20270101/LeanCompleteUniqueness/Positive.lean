import DualMeasure
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
theorem admissible_mono {S T:Set ℝ} (hS:Admissible S) (h:T⊆S) : Admissible T :=
  fun x hx m n hm hn hmx hnx=>hS x hx m n hm hn (h hmx) (h hnx)
def positiveExtremizer : Set ℝ := Ioc 0 1 ∪ extremizer
theorem positive_extremizer_measurable : MeasurableSet positiveExtremizer :=
  measurableSet_Ioc.union extremizer_measurable
theorem positive_extremizer_subset : positiveExtremizer⊆Ioi 0 := by
  rintro x (hx|hx)
  · exact hx.1
  · exact lt_trans (by norm_num) (extremizer_subset hx).1
theorem positive_extremizer_admissible : Admissible positiveExtremizer := by
  intro x hx m n hm hn hmx hnx
  have Hm : (1:ℝ)<(m:ℝ)*x := by
    have hm' : (1:ℝ)≤m := by exact_mod_cast hm
    nlinarith [mul_le_mul_of_nonneg_right hm' (by linarith : 0≤x)]
  have Hn : (1:ℝ)<(n:ℝ)*x := by
    have hn' : (1:ℝ)≤n := by exact_mod_cast hn
    nlinarith [mul_le_mul_of_nonneg_right hn' (by linarith : 0≤x)]
  exact extremizer_admissible x hx m n hm hn
    (hmx.resolve_left (fun h=>not_lt_of_ge h.2 Hm))
    (hnx.resolve_left (fun h=>not_lt_of_ge h.2 Hn))
theorem positive_extremizer_volume : volume positiveExtremizer=ENNReal.ofReal (1861/720:ℝ) := by
  have hd : Disjoint (Ioc (0:ℝ) 1) extremizer := Set.disjoint_left.mpr fun x hx he=>not_lt_of_ge hx.2 (extremizer_subset he).1
  rw [positiveExtremizer,measure_union hd extremizer_measurable,Real.volume_Ioc,extremizer_volume]
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num
theorem sharp_positive {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 0) :
    volume S≤ENNReal.ofReal (1861/720:ℝ) := by
  let A:=S∩Iic 1
  let B:=S∩Ioi 1
  have he : S=A∪B := by
    ext x
    simp only [A,B,mem_union,mem_inter_iff,mem_Iic,mem_Ioi]
    constructor
    · intro h
      rcases le_or_gt x 1 with H|H
      · exact Or.inl ⟨h,H⟩
      · exact Or.inr ⟨h,H⟩
    · rintro (h|h) <;> exact h.1
  have hd : Disjoint A B := Set.disjoint_left.mpr fun x ha hb=>not_lt_of_ge (show x≤1 from ha.2) (show 1<x from hb.2)
  have hA : volume A≤ENNReal.ofReal (1:ℝ) := by
    have hs : A⊆Ioc (0:ℝ) 1 := fun x h=>⟨hsub h.1,h.2⟩
    exact (measure_mono hs).trans_eq (by rw [Real.volume_Ioc];norm_num)
  have hB := sharp_upper (hm.inter measurableSet_Ioi) (admissible_mono hS Set.inter_subset_left) Set.inter_subset_right
  change volume B≤_ at hB
  rw [he,measure_union hd (hm.inter measurableSet_Ioi)]
  refine (add_le_add hA hB).trans_eq ?_
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num
theorem sharp_positive_attained :
    (∀ S:Set ℝ, MeasurableSet S → Admissible S → S⊆Ioi 0 → volume S≤ENNReal.ofReal (1861/720:ℝ)) ∧
    MeasurableSet positiveExtremizer ∧ Admissible positiveExtremizer ∧ positiveExtremizer⊆Ioi 0 ∧
    volume positiveExtremizer=ENNReal.ofReal (1861/720:ℝ) :=
  ⟨fun _=>sharp_positive,positive_extremizer_measurable,positive_extremizer_admissible,positive_extremizer_subset,positive_extremizer_volume⟩
def AdmissibleAbove (a:ℝ) (S:Set ℝ) : Prop :=
  ∀ x:ℝ,a<x → ∀ m n:ℕ,0<m → 0<n → (m:ℝ)*x∈S → (n:ℝ)*x∈S → m=n
theorem scaled_admissible {a:ℝ} (ha:0<a) {S:Set ℝ} (h:AdmissibleAbove a S) :
    Admissible ((a*·)⁻¹'S) := by
  intro x hx m n hm hn hmx hnx
  exact h (a*x) (by nlinarith [mul_lt_mul_of_pos_left hx ha]) m n hm hn
    (by simpa only [Set.mem_preimage,mul_left_comm] using hmx)
    (by simpa only [Set.mem_preimage,mul_left_comm] using hnx)
theorem upper_scaled {a:ℝ} (ha:0<a) {S:Set ℝ} (hm:MeasurableSet S)
    (hS:AdmissibleAbove a S) (hsub:S⊆Ioi a) :
    volume S≤ENNReal.ofReal (a*(1141/720):ℝ) := by
  have hs : (a*·)⁻¹'S⊆Ioi (1:ℝ) := by
    intro x hx
    have H:=hsub hx
    change a<a*x at H
    exact (lt_of_mul_lt_mul_left (by simpa using H) ha.le)
  have H:=sharp_upper (hm.preimage (measurable_const.mul measurable_id)) (scaled_admissible ha hS) hs
  change volume ((a*·)⁻¹'S)≤_ at H
  rw [Real.volume_preimage_mul_left ha.ne',abs_of_nonneg (inv_nonneg.mpr ha.le)] at H
  have he : ENNReal.ofReal a*ENNReal.ofReal a⁻¹=1 := by
    rw [← ENNReal.ofReal_mul ha.le,mul_inv_cancel₀ ha.ne',ENNReal.ofReal_one]
  have H' := mul_le_mul_right H (ENNReal.ofReal a)
  rw [← mul_assoc,he,one_mul,← ENNReal.ofReal_mul ha.le] at H'
  exact H'
def scaledExtremizer (a:ℝ) : Set ℝ := (a⁻¹*·)⁻¹' extremizer
theorem scaled_extremizer_measurable (a:ℝ) : MeasurableSet (scaledExtremizer a) :=
  extremizer_measurable.preimage (measurable_const.mul measurable_id)
theorem scaled_extremizer_subset {a:ℝ} (ha:0<a) : scaledExtremizer a⊆Ioi a := by
  intro x hx
  have H: a⁻¹*x∈extremizer := hx
  have h := (extremizer_subset H).1
  apply (lt_of_mul_lt_mul_left (a:=a⁻¹) ?_ (inv_nonneg.mpr ha.le))
  rwa [inv_mul_cancel₀ ha.ne']
theorem scaled_extremizer_admissible {a:ℝ} (ha:0<a) : AdmissibleAbove a (scaledExtremizer a) := by
  intro x hx m n hm hn hmx hnx
  have h : (1:ℝ)<a⁻¹*x := by
    have H := mul_lt_mul_of_pos_left hx (inv_pos.mpr ha)
    rwa [inv_mul_cancel₀ ha.ne'] at H
  exact extremizer_admissible (a⁻¹*x) h m n hm hn
    (by simpa only [scaledExtremizer,Set.mem_preimage,mul_left_comm] using hmx)
    (by simpa only [scaledExtremizer,Set.mem_preimage,mul_left_comm] using hnx)
theorem scaled_extremizer_volume {a:ℝ} (ha:0<a) : volume (scaledExtremizer a)=ENNReal.ofReal (a*(1141/720):ℝ) := by
  rw [scaledExtremizer,Real.volume_preimage_mul_left (inv_ne_zero ha.ne'),inv_inv,abs_of_pos ha,extremizer_volume,ENNReal.ofReal_mul ha.le]
theorem sharp_scaled_attained {a:ℝ} (ha:0<a) :
    (∀ S:Set ℝ, MeasurableSet S → AdmissibleAbove a S → S⊆Ioi a → volume S≤ENNReal.ofReal (a*(1141/720):ℝ)) ∧
    MeasurableSet (scaledExtremizer a) ∧ AdmissibleAbove a (scaledExtremizer a) ∧ scaledExtremizer a⊆Ioi a ∧
    volume (scaledExtremizer a)=ENNReal.ofReal (a*(1141/720):ℝ) :=
  ⟨fun _=>upper_scaled ha,scaled_extremizer_measurable a,scaled_extremizer_admissible ha,scaled_extremizer_subset ha,scaled_extremizer_volume ha⟩
end Haight

#print axioms Haight.admissible_mono
#print axioms Haight.positiveExtremizer
#print axioms Haight.positive_extremizer_measurable
#print axioms Haight.positive_extremizer_subset
#print axioms Haight.positive_extremizer_admissible
#print axioms Haight.positive_extremizer_volume
#print axioms Haight.sharp_positive
#print axioms Haight.sharp_positive_attained
#print axioms Haight.AdmissibleAbove
#print axioms Haight.scaled_admissible
#print axioms Haight.upper_scaled
#print axioms Haight.scaledExtremizer
#print axioms Haight.scaled_extremizer_measurable
#print axioms Haight.scaled_extremizer_subset
#print axioms Haight.scaled_extremizer_admissible
#print axioms Haight.scaled_extremizer_volume
#print axioms Haight.sharp_scaled_attained
