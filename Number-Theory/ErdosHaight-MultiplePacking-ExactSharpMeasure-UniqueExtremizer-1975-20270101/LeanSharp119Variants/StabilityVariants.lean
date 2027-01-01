import StabilityTheorem
import Positive
import ExtensionsUnique
set_option maxHeartbeats 2000000
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (Admissible extremizer AdmissibleAbove scaledExtremizer positiveExtremizer)
theorem scaled_complete_stability {a:ℝ} (ha:0<a) (S:Set ℝ) (hm:MeasurableSet S)
    (hS:AdmissibleAbove a S) (hsub:S⊆Ioi a) :
    (volume (symmDiff S (scaledExtremizer a))).toReal ≤ 119*(a*(1141/720)-(volume S).toReal) ∧
    ((volume (symmDiff S (scaledExtremizer a))).toReal = 119*(a*(1141/720)-(volume S).toReal) ↔
      ∃ T:Set ℝ, MeasurableSet T ∧ T⊆swapInterval ∧ S=ᵐ[(volume:Measure ℝ)] (a⁻¹*·)⁻¹'(exchange T)) := by
  let U:=(a*·)⁻¹'S
  have hUm : MeasurableSet U := hm.preimage (measurable_const.mul measurable_id)
  have hUs : U⊆Ioi (1:ℝ) := by
    intro x hx
    have H:=hsub hx
    change a<a*x at H
    exact lt_of_mul_lt_mul_left (by simpa using H) ha.le
  have hUa : Admissible U := Haight.scaled_admissible ha hS
  have hvol (A:Set ℝ) : (volume ((a*·)⁻¹'A)).toReal=a⁻¹*(volume A).toReal := by
    rw [Real.volume_preimage_mul_left ha.ne',abs_of_nonneg (inv_nonneg.mpr ha.le),ENNReal.toReal_mul,ENNReal.toReal_ofReal (inv_nonneg.mpr ha.le)]
  have hUvol : (volume U).toReal=a⁻¹*(volume S).toReal := hvol S
  have hsd : (a*·)⁻¹'(symmDiff S (scaledExtremizer a))=symmDiff U extremizer := by
    rw [preimage_symmDiff]
    congr 1
    ext x
    simp only [scaledExtremizer,mem_preimage]
    rw [←mul_assoc,inv_mul_cancel₀ ha.ne',one_mul]
  have hsdvol : (volume (symmDiff U extremizer)).toReal=a⁻¹*(volume (symmDiff S (scaledExtremizer a))).toReal := by
    rw [←hsd,hvol]
  have H := complete_stability U hUm hUa hUs
  have hi:=H.1
  rw [hUvol,hsdvol] at hi
  have hmul : a*a⁻¹=1 := mul_inv_cancel₀ ha.ne'
  have hmain : (volume (symmDiff S (scaledExtremizer a))).toReal ≤ 119*(a*(1141/720)-(volume S).toReal) := by
    have hi' := mul_le_mul_of_nonneg_left hi ha.le
    rw [←mul_assoc,hmul,one_mul] at hi'
    nlinarith [hmul]
  refine ⟨hmain,?_⟩
  constructor
  · intro he
    have hu : (volume (symmDiff U extremizer)).toReal=119*(1141/720-(volume U).toReal) := by
      rw [hUvol,hsdvol,he]
      have hmul' : a⁻¹*a=1 := inv_mul_cancel₀ ha.ne'
      nlinarith [hmul']
    obtain ⟨T,hmT,hT,hAE⟩:=H.2.mp hu
    have hAE' := Haight.ae_mul_preserve hAE (inv_ne_zero ha.ne')
    refine ⟨T,hmT,hT,?_⟩
    filter_upwards [hAE'] with x hx
    change ((a*(a⁻¹*x))∈S)=(a⁻¹*x∈exchange T) at hx
    rw [←mul_assoc,hmul,one_mul] at hx
    exact hx
  · rintro ⟨T,hmT,hT,hAE⟩
    have h' := Haight.ae_mul_preserve hAE ha.ne'
    have hu : U=ᵐ[(volume:Measure ℝ)] exchange T := by
      filter_upwards [h'] with x hx
      change (a*x∈S)=(a⁻¹*(a*x)∈exchange T) at hx
      rwa [←mul_assoc,inv_mul_cancel₀ ha.ne',one_mul] at hx
    have he := H.2.mpr ⟨T,hmT,hT,hu⟩
    rw [hUvol,hsdvol] at he
    have he' := congrArg (fun x:ℝ=>a*x) he
    change _ = _ at he'
    nlinarith [hmul]
theorem positive_complete_stability (S:Set ℝ) (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 0) :
    (volume (symmDiff S positiveExtremizer)).toReal ≤119*(1861/720-(volume S).toReal) ∧
    ((volume (symmDiff S positiveExtremizer)).toReal =119*(1861/720-(volume S).toReal) ↔
      ∃ T:Set ℝ, MeasurableSet T ∧ T⊆swapInterval ∧
        S=ᵐ[(volume:Measure ℝ)] ((Ioc 0 1 ∪ exchange T):Set ℝ)) := by
  classical
  let L : Set ℝ := Ioc 0 1
  let B : Set ℝ := S∩Ioi 1
  let A : Set ℝ := S∩L
  have hLm : MeasurableSet L := measurableSet_Ioc
  have hAm : MeasurableSet A := hm.inter hLm
  have hBm : MeasurableSet B := hm.inter measurableSet_Ioi
  have hA : A⊆L := inter_subset_right
  have hB : B⊆Ioi 1 := inter_subset_right
  have hLs : volume L=ENNReal.ofReal (1:ℝ) := by
    change volume (Ioc (0:ℝ) 1)=_
    rw [Real.volume_Ioc]
    norm_num
  have hAfinite : volume A≠∞ := ne_of_lt ((measure_mono hA).trans_lt (hLs ▸ ENNReal.ofReal_lt_top))
  have hBfinite : volume B≠∞ := ne_of_lt ((Haight.sharp_upper hBm (Haight.admissible_mono hS inter_subset_left) hB).trans_lt ENNReal.ofReal_lt_top)
  have hEf : volume extremizer≠∞ := by rw [Haight.extremizer_volume];exact ENNReal.ofReal_ne_top
  have hDfinite : volume (L\S)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt (hLs ▸ ENNReal.ofReal_lt_top))
  have hsdB : symmDiff B extremizer⊆Ioi 1 := by
    intro x hx
    rcases hx with h|h
    · exact hB h.1
    · exact (Haight.extremizer_subset h.1).1
  have hsdBf : volume (symmDiff B extremizer)≠∞ := by
    apply ne_of_lt
    have h : volume (symmDiff B extremizer) ≤ volume (B∪extremizer) := measure_mono (show symmDiff B extremizer⊆B∪extremizer from fun x hx=>by rcases hx with h|h;exact Or.inl h.1;exact Or.inr h.1)
    exact h.trans_lt ((measure_union_le _ _).trans_lt (ENNReal.add_lt_top.mpr ⟨hBfinite.lt_top,hEf.lt_top⟩))
  have hSa : S=A∪B := by
    ext x
    constructor
    · intro hx
      by_cases h:1<x
      · exact Or.inr ⟨hx,h⟩
      · exact Or.inl ⟨hx,⟨hsub hx,le_of_not_gt h⟩⟩
    · rintro (h|h) <;> exact h.1
  have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy=>not_lt_of_ge hx.2.2 hy.2
  have hSvol : (volume S).toReal=(volume A).toReal+(volume B).toReal := by
    rw [hSa,measure_union hAB hBm,ENNReal.toReal_add hAfinite hBfinite]
  have hdiff : L\S=L\A := by
    ext x
    change (x∈L ∧ x∉S) ↔ (x∈L ∧ ¬(x∈S ∧ x∈L))
    by_cases hx:x∈S <;> by_cases hL:x∈L <;> simp [hx,hL]
  have hvolD : (volume (L\S)).toReal=1-(volume A).toReal := by
    rw [hdiff,measure_diff hA hAm.nullMeasurableSet hAfinite,hLs]
    rw [ENNReal.toReal_sub_of_le (hLs ▸ measure_mono hA) ENNReal.ofReal_ne_top,ENNReal.toReal_ofReal (by norm_num)]
  have hsd : symmDiff S positiveExtremizer=(L\S)∪symmDiff B extremizer := by
    ext x
    have hLx : x∈L→¬1<x := fun h=>not_lt_of_ge h.2
    have hEx : x∈extremizer→1<x := fun h=>(Haight.extremizer_subset h).1
    have hSx : x∈S→0<x := fun h=>hsub h
    change (x∈S∧x∉L∪extremizer ∨ x∈L∪extremizer∧x∉S) ↔
      (x∈L∧x∉S) ∨ (x∈B∧x∉extremizer ∨ x∈extremizer∧x∉B)
    change (x∈S∧¬(x∈L∨x∈extremizer) ∨ (x∈L∨x∈extremizer)∧x∉S) ↔
      (x∈L∧x∉S) ∨ ((x∈S∧1<x)∧x∉extremizer ∨ x∈extremizer∧¬(x∈S∧1<x))
    by_cases hh:1<x
    · have hn:x∉L:=fun h=>hLx h hh
      by_cases hSx':x∈S <;> by_cases hEx':x∈extremizer <;> simp [hh,hn,hSx',hEx']
    · have hn:x∉extremizer:=fun h=>hh (hEx h)
      have hL:x∈S→x∈L:=fun h=>⟨hSx h,le_of_not_gt hh⟩
      by_cases hSx':x∈S
      · have hL':=hL hSx'
        simp [hh,hn,hSx',hL']
      · by_cases hL':x∈L <;> simp [hh,hn,hSx',hL']
  have hd : Disjoint (L\S) (symmDiff B extremizer) :=
    Set.disjoint_left.mpr fun x hx hy=>not_lt_of_ge hx.1.2 (hsdB hy)
  have hsdvol : (volume (symmDiff S positiveExtremizer)).toReal =
      (volume (L\S)).toReal+(volume (symmDiff B extremizer)).toReal := by
    rw [hsd,measure_union hd (hBm.symmDiff Haight.extremizer_measurable),ENNReal.toReal_add hDfinite hsdBf]
  have H:=complete_stability B hBm (Haight.admissible_mono hS inter_subset_left) hB
  have hmain : (volume (symmDiff S positiveExtremizer)).toReal≤119*(1861/720-(volume S).toReal) := by
    rw [hSvol,hsdvol,hvolD]
    have hnon : 0≤1-(volume A).toReal := by rw [←hvolD]; positivity
    linarith [H.1]
  refine ⟨hmain,?_⟩
  constructor
  · intro he
    rw [hSvol,hsdvol,hvolD] at he
    have hnon : 0≤1-(volume A).toReal := by rw [←hvolD]; positivity
    have hAeq : (volume A).toReal=1 := by linarith [H.1]
    have hBeq : (volume (symmDiff B extremizer)).toReal=119*(1141/720-(volume B).toReal) := by linarith
    obtain ⟨T,hmT,hT,hAE⟩:=H.2.mp hBeq
    have hAeq' : volume A=volume L := (ENNReal.toReal_eq_toReal_iff' hAfinite (by rw [hLs];exact ENNReal.ofReal_ne_top)).mp (by rw [hLs,ENNReal.toReal_ofReal (by norm_num)]; exact hAeq)
    have hzero : volume (L\A)=0 := by rw [measure_diff hA hAm.nullMeasurableSet hAfinite,hAeq',tsub_self]
    have hAae : A=ᵐ[(volume:Measure ℝ)]L := hA.eventuallyLE.antisymm (ae_le_set.mpr hzero)
    refine ⟨T,hmT,hT,?_⟩
    rw [hSa]
    exact ae_eq_set_union hAae hAE
  · rintro ⟨T,hmT,hT,hAE⟩
    have hX := exchange_sharp hT hmT
    have hsubX := exchange_subset hT
    have hAae : A=ᵐ[(volume:Measure ℝ)]L := by
      filter_upwards [hAE] with x hx
      apply propext
      change (x∈S∧x∈L) ↔ x∈L
      have hx':x∈S ↔ x∈L∨x∈exchange T := Iff.of_eq hx
      constructor
      · exact And.right
      · intro h; exact ⟨hx'.mpr (Or.inl h),h⟩
    have hBae : B=ᵐ[(volume:Measure ℝ)]exchange T := by
      filter_upwards [hAE] with x hx
      apply propext
      change (x∈S∧1<x) ↔ x∈exchange T
      have hx':x∈S ↔ x∈L∨x∈exchange T := Iff.of_eq hx
      have hLx : x∈L→¬1<x := fun h=>not_lt_of_ge h.2
      have hXx : x∈exchange T→1<x := fun h=>hsubX h
      constructor
      · rintro ⟨hs,hgt⟩
        exact (hx'.mp hs).resolve_left (fun h=>hLx h hgt)
      · intro h; exact ⟨hx'.mpr (Or.inr h),hXx h⟩
    have hAeq : volume A=volume L := measure_congr hAae
    have hBeq := H.2.mpr ⟨T,hmT,hT,hBae⟩
    rw [hSvol,hsdvol,hvolD,hAeq,hLs,ENNReal.toReal_ofReal (by norm_num)]
    linarith

theorem scaled_exchange_admissible {a:ℝ} (ha:0<a) {T:Set ℝ} (hT:T⊆swapInterval) :
    AdmissibleAbove a ((a⁻¹*·)⁻¹'(exchange T)) := by
  intro x hx m n hm hn hmx hnx
  have h : 1<a⁻¹*x := by
    have H := mul_lt_mul_of_pos_left hx (inv_pos.mpr ha)
    rwa [inv_mul_cancel₀ ha.ne'] at H
  exact exchange_admissible hT (a⁻¹*x) h m n hm hn
    (by simpa only [Set.mem_preimage,mul_left_comm] using hmx)
    (by simpa only [Set.mem_preimage,mul_left_comm] using hnx)
theorem positive_exchange_admissible {T:Set ℝ} (hT:T⊆swapInterval) :
    Admissible (Ioc 0 1 ∪ exchange T) := by
  intro x hx m n hm hn hmx hnx
  have Hm : (1:ℝ)<(m:ℝ)*x := by
    have hm' : (1:ℝ)≤m := by exact_mod_cast hm
    nlinarith [mul_le_mul_of_nonneg_right hm' (by linarith : 0≤x)]
  have Hn : (1:ℝ)<(n:ℝ)*x := by
    have hn' : (1:ℝ)≤n := by exact_mod_cast hn
    nlinarith [mul_le_mul_of_nonneg_right hn' (by linarith : 0≤x)]
  exact exchange_admissible hT x hx m n hm hn
    (hmx.resolve_left (fun h=>not_lt_of_ge h.2 Hm))
    (hnx.resolve_left (fun h=>not_lt_of_ge h.2 Hn))

theorem scaled_optimal_constant {a:ℝ} (ha:0<a) (C:ℝ) :
    (∀ S:Set ℝ,MeasurableSet S→AdmissibleAbove a S→S⊆Ioi a →
      (volume (symmDiff S (scaledExtremizer a))).toReal≤C*(a*(1141/720)-(volume S).toReal)) ↔ 119≤C := by
  constructor
  · intro H
    let T := swapInterval
    let S : Set ℝ := (a⁻¹*·)⁻¹'(exchange T)
    have hmT : MeasurableSet T := measurableSet_Ioo
    have hT : T⊆swapInterval := subset_rfl
    have hm : MeasurableSet S := (exchange_measurable hmT).preimage (measurable_const.mul measurable_id)
    have hS : AdmissibleAbove a S := scaled_exchange_admissible ha hT
    have hsub : S⊆Ioi a := by
      intro x hx
      have Hx:=exchange_subset hT hx
      change 1<a⁻¹*x at Hx
      apply lt_of_mul_lt_mul_left _ (inv_nonneg.mpr ha.le)
      rwa [inv_mul_cancel₀ ha.ne']
    have hAE : S=ᵐ[(volume:Measure ℝ)] (a⁻¹*·)⁻¹'(exchange T) := Filter.EventuallyEq.rfl
    have he := (scaled_complete_stability ha S hm hS hsub).2.mpr ⟨T,hmT,hT,hAE⟩
    have hvol : (volume S).toReal=a*(volume (exchange T)).toReal := by
      change (volume ((a⁻¹*·)⁻¹'(exchange T))).toReal=_
      rw [Real.volume_preimage_mul_left (inv_ne_zero ha.ne'),inv_inv,abs_of_pos ha,
        ENNReal.toReal_mul,ENNReal.toReal_ofReal ha.le]
    have hTvol : (volume T).toReal=1/12 := by
      change (volume swapInterval).toReal=_
      rw [swapInterval_volume,ENNReal.toReal_ofReal (by norm_num)]
    have hx := (exchange_sharp hT hmT).1
    have hdef : 0<a*(1141/720)-(volume S).toReal := by rw [hvol,hx,hTvol]; nlinarith
    have hh:=H S hm hS hsub
    rw [he] at hh
    exact le_of_mul_le_mul_right hh hdef
  · intro h S hm hS hsub
    have hdef : 0≤a*(1141/720)-(volume S).toReal := by
      have H:=ENNReal.toReal_mono ENNReal.ofReal_ne_top (Haight.upper_scaled ha hm hS hsub)
      rw [ENNReal.toReal_ofReal (by positivity)] at H
      linarith
    exact (scaled_complete_stability ha S hm hS hsub).1.trans (mul_le_mul_of_nonneg_right h hdef)
theorem positive_optimal_constant (C:ℝ) :
    (∀ S:Set ℝ,MeasurableSet S→Admissible S→S⊆Ioi 0 →
      (volume (symmDiff S positiveExtremizer)).toReal≤C*(1861/720-(volume S).toReal)) ↔ 119≤C := by
  constructor
  · intro H
    let T := swapInterval
    let S : Set ℝ := Ioc 0 1 ∪ exchange T
    have hmT : MeasurableSet T := measurableSet_Ioo
    have hT : T⊆swapInterval := subset_rfl
    have hm : MeasurableSet S := measurableSet_Ioc.union (exchange_measurable hmT)
    have hS : Admissible S := positive_exchange_admissible hT
    have hsub : S⊆Ioi 0 := by
      rintro x (hx|hx)
      · exact hx.1
      · have hx1 : 1<x := exchange_subset hT hx
        exact lt_trans (by norm_num : (0:ℝ)<1) hx1
    have hAE : S=ᵐ[(volume:Measure ℝ)] ((Ioc 0 1 ∪ exchange T):Set ℝ) := Filter.EventuallyEq.rfl
    have he := (positive_complete_stability S hm hS hsub).2.mpr ⟨T,hmT,hT,hAE⟩
    have hd : Disjoint (Ioc (0:ℝ) 1) (exchange T) :=
      Set.disjoint_left.mpr fun x hx hy=>not_lt_of_ge hx.2 (exchange_subset hT hy)
    have hfin : volume (exchange T)≠∞ := ne_of_lt ((Haight.sharp_upper (exchange_measurable hmT) (exchange_admissible hT) (exchange_subset hT)).trans_lt ENNReal.ofReal_lt_top)
    have hvol : (volume S).toReal=1+(volume (exchange T)).toReal := by
      change (volume (Ioc (0:ℝ) 1 ∪ exchange T)).toReal=_
      rw [measure_union hd (exchange_measurable hmT),Real.volume_Ioc,ENNReal.toReal_add ENNReal.ofReal_ne_top hfin,
        ENNReal.toReal_ofReal (by norm_num)]
      norm_num
    have hTvol : (volume T).toReal=1/12 := by
      change (volume swapInterval).toReal=_
      rw [swapInterval_volume,ENNReal.toReal_ofReal (by norm_num)]
    have hx := (exchange_sharp hT hmT).1
    have hdef : 0<1861/720-(volume S).toReal := by rw [hvol,hx,hTvol]; norm_num
    have hh:=H S hm hS hsub
    rw [he] at hh
    exact le_of_mul_le_mul_right hh hdef
  · intro h S hm hS hsub
    have hdef : 0≤1861/720-(volume S).toReal := by
      have H:=ENNReal.toReal_mono ENNReal.ofReal_ne_top (Haight.sharp_positive hm hS hsub)
      rw [ENNReal.toReal_ofReal (by norm_num)] at H
      linarith
    exact (positive_complete_stability S hm hS hsub).1.trans (mul_le_mul_of_nonneg_right h hdef)
end HaightStability

#print axioms HaightStability.scaled_complete_stability
#print axioms HaightStability.positive_complete_stability
#print axioms HaightStability.scaled_exchange_admissible
#print axioms HaightStability.positive_exchange_admissible
#print axioms HaightStability.scaled_optimal_constant
#print axioms HaightStability.positive_optimal_constant
