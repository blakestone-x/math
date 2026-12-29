import FreeMultiplicity
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Data.Real.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
namespace Orthotope
variable {J : Type*} [Fintype J]

noncomputable def rationalUnitMap : ℚˣ →* ℝˣ := Units.map (algebraMap ℚ ℝ).toMonoidHom

noncomputable def rationalUnitSubgroup : Subgroup ℝˣ := rationalUnitMap.range

abbrev RealLineClass := ℝˣ ⧸ rationalUnitSubgroup

noncomputable def lineClass : ℝˣ →* RealLineClass := QuotientGroup.mk' rationalUnitSubgroup

theorem lineClass_eq_iff (a b : ℝˣ) :
    lineClass a=lineClass b ↔ ∃ q : ℚˣ,(a:ℝ)=(q:ℚ)*(b:ℝ) := by
  rw [lineClass,QuotientGroup.mk'_apply,QuotientGroup.mk'_apply,QuotientGroup.eq_iff_div_mem]
  rw [rationalUnitSubgroup,MonoidHom.mem_range]
  constructor
  · rintro ⟨q,hq⟩
    refine ⟨q,?_⟩
    have hv:=congrArg Units.val hq
    rw [Units.val_div_eq_div_val,rationalUnitMap,Units.coe_map] at hv
    change ((q:ℚ):ℝ)=(a:ℝ)/(b:ℝ) at hv
    exact (div_eq_iff b.ne_zero).mp hv.symm
  · rintro ⟨q,hq⟩
    refine ⟨q,Units.ext ?_⟩
    rw [Units.val_div_eq_div_val,rationalUnitMap,Units.coe_map]
    change ((q:ℚ):ℝ)=(a:ℝ)/(b:ℝ)
    exact (eq_div_iff b.ne_zero).mpr hq.symm

noncomputable def vectorLine (L : (J→ℚ)→ₗ[ℚ] ℝ) (v : J→ℚ) : RealLineClass :=
  if h:L v=0 then 1 else lineClass (Units.mk0 (L v) h)

theorem vectorLine_respects_factor (L : (J→ℚ)→ₗ[ℚ] ℝ) (v w : J→ℚ)
    (h : factorClass v=factorClass w) : vectorLine L v=vectorLine L w := by
  obtain ⟨q,hq,he⟩:=(same_factorClass v w).mp h
  have hvw : w=q • v := funext he
  have hL : L w=(q:ℝ)*L v := by rw [hvw,map_smul,Algebra.smul_def]; rfl
  by_cases hv : L v=0
  · simp [vectorLine,hv,hL]
  · have hw : L w≠0 := by rw [hL]; exact mul_ne_zero (by exact_mod_cast hq) hv
    simp only [vectorLine,dif_neg hv,dif_neg hw]
    symm
    exact (lineClass_eq_iff _ _).mpr ⟨Units.mk0 q hq,hL⟩

noncomputable def factorToLine (L : (J→ℚ)→ₗ[ℚ] ℝ) (p : MvPolynomial J ℚ) : RealLineClass := by
  classical
  exact if h:∃ v : J→ℚ,factorClass v=p then vectorLine L (Classical.choose h) else 1

theorem factorToLine_apply (L : (J→ℚ)→ₗ[ℚ] ℝ) (v : J→ℚ) :
    factorToLine L (factorClass v)=vectorLine L v := by
  unfold factorToLine
  let h : ∃ w : J→ℚ,factorClass w=factorClass v := ⟨v,rfl⟩
  rw [dif_pos h]
  exact vectorLine_respects_factor L _ v (Classical.choose_spec h)

theorem evaluated_product_lineClasses (L : (J→ℚ)→ₗ[ℚ] ℝ) (M N : Multiset (J→ℚ))
    (hM : ∀ v∈M,∃ j,v j≠0) (hN : ∀ v∈N,∃ j,v j≠0) (k : ℚ) (hk : k≠0)
    (H : ∀ z : J→ℚ, (M.map (fun v=>∑ j,v j*z j)).prod =
      k*(N.map (fun v=>∑ j,v j*z j)).prod) :
    M.map (vectorLine L)=N.map (vectorLine L) := by
  have he := evaluated_product_factorClasses M N hM hN k hk H
  have hh:=congrArg (Multiset.map (factorToLine L)) he
  rw [Multiset.map_map,Multiset.map_map] at hh
  have hfun : (factorToLine L ∘ factorClass)=vectorLine L := funext (factorToLine_apply L)
  rwa [hfun] at hh

omit [Fintype J] in theorem vectorLine_scaled (L : (J→ℚ)→ₗ[ℚ] ℝ) (r : ℝˣ) (v w : J→ℚ)
    (hv : L v≠0) (hw : L w=(r:ℝ)*L v) :
    vectorLine L w=lineClass r*vectorLine L v := by
  have hw0 : L w≠0 := by rw [hw]; exact mul_ne_zero r.ne_zero hv
  simp only [vectorLine,dif_neg hv,dif_neg hw0,←map_mul]
  congr 1
  apply Units.ext
  exact hw

end Orthotope
#print axioms Orthotope.rationalUnitMap
#print axioms Orthotope.rationalUnitSubgroup
#print axioms Orthotope.RealLineClass
#print axioms Orthotope.lineClass
#print axioms Orthotope.lineClass_eq_iff
#print axioms Orthotope.vectorLine
#print axioms Orthotope.vectorLine_respects_factor
#print axioms Orthotope.factorToLine
#print axioms Orthotope.factorToLine_apply
#print axioms Orthotope.evaluated_product_lineClasses
#print axioms Orthotope.vectorLine_scaled
