import BPS.HessSigns
open scoped BigOperators
open Polynomial
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

abbrev Directions (ι : Type*) := (ι→ℝ)×(ι→ℝ)×(ι→ℝ)
noncomputable def fromUVW (u v w : ι→ℝ) : Directions ι :=
  (fun i=>w i/3+u i/2+v i/6,fun i=>w i/3-u i/2+v i/6,fun i=>w i/3-v i/3)
def toUVW (p : Directions ι) : Directions ι :=
  (fun i=>p.1 i-p.2.1 i,fun i=>p.1 i+p.2.1 i-2*p.2.2 i,fun i=>p.1 i+p.2.1 i+p.2.2 i)

omit [Fintype ι] [DecidableEq ι] in
theorem UVW_inverse_left (u v w : ι→ℝ) : toUVW (fromUVW u v w)=(u,v,w) := by
  apply Prod.ext
  · funext i; unfold fromUVW toUVW; ring
  · apply Prod.ext <;> funext i <;> unfold fromUVW toUVW <;> ring

omit [Fintype ι] [DecidableEq ι] in
theorem UVW_inverse_right (p : Directions ι) : fromUVW (toUVW p).1 (toUVW p).2.1 (toUVW p).2.2=p := by
  apply Prod.ext
  · funext i; unfold fromUVW toUVW; ring
  · apply Prod.ext <;> funext i <;> unfold fromUVW toUVW <;> ring

noncomputable def hessQ (t : ℝ) (s : ι→ℝ) (p : Directions ι) : ℝ :=
  directionalHessian t s (fromUVW p.1 p.2.1 p.2.2).1 (fromUVW p.1 p.2.1 p.2.2).2.1 (fromUVW p.1 p.2.1 p.2.2).2.2

noncomputable def linearWeight (s w : ι→ℝ) := ∑ i,2*s i*w i/q (s i)

theorem hessQ_formula {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (u v w : ι→ℝ) :
    hessQ t s (u,v,w) =
      2*((∑ i,(transCoefficient t s i*((u i)^2/2+(v i)^2/6)+longCoefficient t s i*(w i)^2))+
          globalCoefficient t s*(linearWeight s w)^2) := by
  unfold hessQ
  rw [actual_directional_decomposition ht ht2 _ _ _ _ hs]
  have hTrans (i : ι) : transverse ((fromUVW u v w).1 i) ((fromUVW u v w).2.1 i) ((fromUVW u v w).2.2 i)=(u i)^2/2+(v i)^2/6 := by
    rw [transverse_identity]
    unfold fromUVW
    ring
  have hS (i : ι) : S ((fromUVW u v w).1 i) ((fromUVW u v w).2.1 i) ((fromUVW u v w).2.2 i)=w i := by unfold fromUVW S; ring
  simp only [hTrans,hS,n1,linearWeight]

def inactive (s : ι→ℝ) := {i : ι // s i=0}

theorem hessQ_positive_on_complement {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (u v w : ι→ℝ)
    (hw : ∀i,s i=0 → w i=0) (hn : (u,v,w)≠(0:Directions ι)) :
    0<hessQ t s (u,v,w) := by
  rw [hessQ_formula ht ht2 s hs]
  have htrans (i : ι) : 0≤transCoefficient t s i*((u i)^2/2+(v i)^2/6) :=
     mul_nonneg (trans_coefficient_positive ht ht2 s hs i).le (by positivity)
  have hlong (i : ι) : 0≤longCoefficient t s i*(w i)^2 := by
    by_cases hi : s i=0
    · rw [hw i hi]; simp
    · exact mul_nonneg (long_positive_active ht ht2 s hs i hi).le (sq_nonneg _)
  have hglob := mul_nonneg (global_coefficient_positive ht ht2 s hs).le (sq_nonneg (linearWeight s w))
  have he : ∃i,u i≠0 ∨ v i≠0 ∨ w i≠0 := by
    by_contra! H
    apply hn
    exact Prod.ext (funext (fun i=>(H i).1)) (Prod.ext (funext (fun i=>(H i).2.1)) (funext (fun i=>(H i).2.2)))
  obtain ⟨i,hi⟩ := he
  have hp : 0<transCoefficient t s i*((u i)^2/2+(v i)^2/6)+longCoefficient t s i*(w i)^2 := by
    rcases hi with hi|hi|hi
    · have hq := div_pos (sq_pos_of_ne_zero hi) (by norm_num : (0:ℝ)<2)
      have hpos := mul_pos (trans_coefficient_positive ht ht2 s hs i) (add_pos_of_pos_of_nonneg hq (show 0≤(v i)^2/6 by positivity))
      exact add_pos_of_pos_of_nonneg hpos (hlong i)
    · have hq := div_pos (sq_pos_of_ne_zero hi) (by norm_num : (0:ℝ)<6)
      have hpos := mul_pos (trans_coefficient_positive ht ht2 s hs i) (add_pos_of_nonneg_of_pos (show 0≤(u i)^2/2 by positivity) hq)
      exact add_pos_of_pos_of_nonneg hpos (hlong i)
    · have hin : s i≠0 := fun H=>hi (hw i H)
      have hpos := mul_pos (long_positive_active ht ht2 s hs i hin) (sq_pos_of_ne_zero hi)
      exact add_pos_of_nonneg_of_pos (htrans i) hpos
  have Hsum := Finset.single_le_sum (s:=Finset.univ) (fun j _=>add_nonneg (htrans j) (hlong j)) (Finset.mem_univ i)
  have hsump := hp.trans_le Hsum
  linarith

theorem hessQ_negative_on_inactive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (w : ι→ℝ)
    (hw : ∀i,s i≠0 → w i=0) (hn : w≠0) :
    hessQ t s (0,0,w)<0 := by
  rw [hessQ_formula ht ht2 s hs]
  have hW : linearWeight s w=0 := by
    unfold linearWeight
    apply Finset.sum_eq_zero
    intro i _
    by_cases H : s i=0
    · simp [H]
    · simp [hw i H]
  rw [hW]
  simp only [Pi.zero_apply,zero_pow (by norm_num : 2≠(0:ℕ)),zero_div,add_zero,mul_zero,zero_add]
  have hlong (i : ι) : longCoefficient t s i*(w i)^2≤0 := by
    by_cases hi : s i=0
    · exact mul_nonpos_of_nonpos_of_nonneg (long_negative_inactive ht ht2 s hs i hi).le (sq_nonneg _)
    · simp [hw i hi]
  have he : ∃i,w i≠0 := by by_contra! H; exact hn (funext H)
  obtain ⟨i,hi⟩ := he
  have hs0 : s i=0 := by by_contra H; exact hi (hw i H)
  have hneg := mul_neg_of_neg_of_pos (long_negative_inactive ht ht2 s hs i hs0) (sq_pos_of_ne_zero hi)
  have Hsum := Finset.single_le_sum (s:=Finset.univ) (fun j _=>neg_nonneg.mpr (hlong j)) (Finset.mem_univ i)
  simp only [Finset.sum_neg_distrib] at Hsum
  linarith

noncomputable def activePart (s w : ι→ℝ) (i : ι) : ℝ := if s i=0 then 0 else w i
noncomputable def inactivePart (s w : ι→ℝ) (i : ι) : ℝ := if s i=0 then w i else 0
omit [Fintype ι] [DecidableEq ι] in
theorem parts_add (s w : ι→ℝ) : activePart s w+inactivePart s w=w := by
  funext i; by_cases h : s i=0 <;> simp [activePart,inactivePart,Pi.add_apply,h]

theorem hessQ_orthogonal_split {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (u v w : ι→ℝ) :
    hessQ t s (u,v,w)=hessQ t s (u,v,activePart s w)+hessQ t s (0,0,inactivePart s w) := by
  simp only [hessQ_formula ht ht2 s hs]
  have hweight : linearWeight s (activePart s w)=linearWeight s w := by
    unfold linearWeight
    apply Finset.sum_congr rfl
    intro i _
    by_cases h : s i=0 <;> simp [activePart,h]
  have hzero : linearWeight s (inactivePart s w)=0 := by
    unfold linearWeight
    apply Finset.sum_eq_zero
    intro i _
    by_cases h : s i=0 <;> simp [inactivePart,h]
  rw [hweight,hzero]
  have hL : (∑i,longCoefficient t s i*(w i)^2) =
      (∑i,longCoefficient t s i*(activePart s w i)^2)+(∑i,longCoefficient t s i*(inactivePart s w i)^2) := by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    by_cases h : s i=0 <;> simp [activePart,inactivePart,h]
  simp only [Pi.zero_apply,zero_pow (by norm_num : 2≠(0:ℕ)),zero_div,add_zero,mul_zero,zero_add,Finset.sum_add_distrib]
  rw [hL]
  ring

end BPS

#print axioms BPS.UVW_inverse_left
#print axioms BPS.UVW_inverse_right
#print axioms BPS.hessQ_formula
#print axioms BPS.hessQ_positive_on_complement
#print axioms BPS.hessQ_negative_on_inactive
#print axioms BPS.parts_add
#print axioms BPS.hessQ_orthogonal_split
