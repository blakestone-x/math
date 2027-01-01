import Positive
import Choices
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
theorem positive_extremizer_unique_ae {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 0)
    (he:volume S=ENNReal.ofReal (1861/720:ℝ)) : S=ᵐ[(volume:Measure ℝ)]positiveExtremizer := by
  let A:=S∩Iic 1
  let B:=S∩Ioi 1
  have hpartition : S=A∪B := by
    ext x
    simp only [A,B,mem_union,mem_inter_iff,mem_Iic,mem_Ioi]
    constructor
    · intro h
      rcases le_or_gt x 1 with H|H
      · exact Or.inl ⟨h,H⟩
      · exact Or.inr ⟨h,H⟩
    · rintro (h|h) <;> exact h.1
  have hAm : MeasurableSet A := hm.inter measurableSet_Iic
  have hBm : MeasurableSet B := hm.inter measurableSet_Ioi
  have hd : Disjoint A B := Set.disjoint_left.mpr fun x ha hb=>not_lt_of_ge (show x≤1 from ha.2) (show 1<x from hb.2)
  have hAs : A⊆Ioc (0:ℝ) 1 := fun x h=>⟨hsub h.1,h.2⟩
  have hA : volume A≤ENNReal.ofReal (1:ℝ) := (measure_mono hAs).trans_eq (by rw [Real.volume_Ioc];norm_num)
  have hB : volume B≤ENNReal.ofReal (1141/720:ℝ) := sharp_upper hBm (admissible_mono hS Set.inter_subset_left) Set.inter_subset_right
  have hsum : volume A+volume B=ENNReal.ofReal (1:ℝ)+ENNReal.ofReal (1141/720:ℝ) := by
    rw [← measure_union hd hBm,← hpartition,he,← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num
  have hAE : volume A=ENNReal.ofReal (1:ℝ) := by
    apply le_antisymm hA
    by_contra! H
    have hbfinite : volume B≠∞ := ne_of_lt (hB.trans_lt ENNReal.ofReal_lt_top)
    have hlt := ENNReal.add_lt_add_of_lt_of_le hbfinite H hB
    rw [hsum] at hlt
    exact (lt_irrefl _ hlt).elim
  have hBE : volume B=ENNReal.ofReal (1141/720:ℝ) := by
    apply le_antisymm hB
    by_contra! H
    have hafinite : volume A≠∞ := ne_of_lt (hA.trans_lt ENNReal.ofReal_lt_top)
    have hlt := ENNReal.add_lt_add_of_le_of_lt hafinite hA H
    rw [hsum] at hlt
    exact (lt_irrefl _ hlt).elim
  have hAdiff : volume (Ioc (0:ℝ) 1 \ A)=0 := by
    rw [measure_diff hAs hAm.nullMeasurableSet (by rw [hAE];exact ENNReal.ofReal_ne_top),hAE,Real.volume_Ioc]
    norm_num
  have hAae : A=ᵐ[(volume:Measure ℝ)]Ioc (0:ℝ) 1 := hAs.eventuallyLE.antisymm (ae_le_set.mpr hAdiff)
  have hBae : B=ᵐ[(volume:Measure ℝ)]extremizer :=
    extremizer_unique_ae hBm (admissible_mono hS Set.inter_subset_left) Set.inter_subset_right hBE
  rw [hpartition,positiveExtremizer]
  exact ae_eq_set_union hAae hBae
theorem scaled_extremizer_unique_ae {a:ℝ} (ha:0<a) {S:Set ℝ} (hm:MeasurableSet S)
    (hS:AdmissibleAbove a S) (hsub:S⊆Ioi a)
    (he:volume S=ENNReal.ofReal (a*(1141/720):ℝ)) : S=ᵐ[(volume:Measure ℝ)]scaledExtremizer a := by
  let T := (a*·)⁻¹'S
  have hTs : T⊆Ioi (1:ℝ) := by
    intro x hx
    have H:=hsub hx
    change a<a*x at H
    exact lt_of_mul_lt_mul_left (by simpa using H) ha.le
  have hTm : MeasurableSet T := hm.preimage (measurable_const.mul measurable_id)
  have hTv : volume T=ENNReal.ofReal (1141/720:ℝ) := by
    rw [show T=(a*·)⁻¹'S by rfl,Real.volume_preimage_mul_left ha.ne',abs_of_nonneg (inv_nonneg.mpr ha.le),he,ENNReal.ofReal_mul ha.le,← mul_assoc,← ENNReal.ofReal_mul (inv_nonneg.mpr ha.le),inv_mul_cancel₀ ha.ne',ENNReal.ofReal_one,one_mul]
  have H := extremizer_unique_ae hTm (scaled_admissible ha hS) hTs hTv
  have H' := ae_mul_preserve H (inv_ne_zero ha.ne')
  filter_upwards [H'] with y hy
  change ((a*(a⁻¹*y))∈S)=(a⁻¹*y∈extremizer) at hy
  rw [← mul_assoc,mul_inv_cancel₀ ha.ne',one_mul] at hy
  exact hy
end Haight

#print axioms Haight.positive_extremizer_unique_ae
#print axioms Haight.scaled_extremizer_unique_ae
