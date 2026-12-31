import Toric.SideTwo
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Topology.Instances.Real.Lemmas

namespace Toric
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false

def cubic (A H B lam : ℝ) : ℝ :=
  (8*A-lam)*((2*A+2*B+4*H-lam)*(8*B-lam)-8*A*B)-8*A*B*(8*B-lam)

def Side2Eigen (A H B lam : ℝ) (x : Fin 3 → ℝ) : Prop :=
  ∀ i,(M2 A H B).mulVec x i=lam*x i

theorem side2_eigen_first_nonzero (A H B lam : ℝ) (hA : 0<A) (hB : 0<B)
    (x : Fin 3 → ℝ) (hx : x≠0) (he : Side2Eigen A H B lam x) : x 0≠0 := by
  intro h0
  have hc : 0<Real.sqrt (8*A*B) := Real.sqrt_pos.2 (by positivity)
  have h1 := he 0
  rw [M2_apply] at h1
  have h1' : Real.sqrt (8*A*B)*x 1=0 := by
    change 8*A*x 0-Real.sqrt (8*A*B)*x 1=lam*x 0 at h1
    rw [h0] at h1
    linarith
  have h_1 := (mul_eq_zero.mp h1').resolve_left hc.ne'
  have h2 := he 1
  rw [M2_apply] at h2
  change -Real.sqrt (8*A*B)*x 0+(2*A+2*B+4*H)*x 1-Real.sqrt (8*A*B)*x 2=lam*x 1 at h2
  rw [h0,h_1] at h2
  have h_2 : x 2=0 := by
    have hh : Real.sqrt (8*A*B)*x 2=0 := by linarith
    exact (mul_eq_zero.mp hh).resolve_left hc.ne'
  apply hx
  funext i
  fin_cases i
  · exact h0
  · exact h_1
  · exact h_2

theorem cubic_of_eigen (A H B lam : ℝ) (hA : 0<A) (hB : 0<B)
    (x : Fin 3 → ℝ) (hx : x≠0) (he : Side2Eigen A H B lam x) :
    cubic A H B lam=0 := by
  let c := Real.sqrt (8*A*B)
  have hc : 0<c := Real.sqrt_pos.2 (by positivity)
  have hcs : c^2=8*A*B := Real.sq_sqrt (by positivity)
  have h0 := side2_eigen_first_nonzero A H B lam hA hB x hx he
  have he0 := he 0
  have he1 := he 1
  have he2 := he 2
  rw [M2_apply] at he0 he1 he2
  change 8*A*x 0-c*x 1=lam*x 0 at he0
  change -c*x 0+(2*A+2*B+4*H)*x 1-c*x 2=lam*x 1 at he1
  change -c*x 1+8*B*x 2=lam*x 2 at he2
  have h1 : c*x 1 = (8*A-lam)*x 0 := by linarith
  have h2 : c^2*x 2 = ((2*A+2*B+4*H-lam)*(8*A-lam)-c^2)*x 0 := by
    linear_combination (2*A+2*B+4*H-lam)*h1 - c*he1
  have h3 : ((8*B-lam)*((2*A+2*B+4*H-lam)*(8*A-lam)-c^2)-c^2*(8*A-lam))*x 0=0 := by
    linear_combination -(8*B-lam)*h2 + c^2*he2 + c^2*h1
  apply (mul_eq_zero.mp ?_).resolve_right h0
  unfold cubic
  rw [← hcs]
  -- expand both cubic expressions
  convert h3 using 1 <;> ring

theorem eigen_of_cubic (A H B lam : ℝ) (hA : 0<A) (hB : 0<B)
    (hroot : cubic A H B lam=0) :
    ∃ x : Fin 3 → ℝ, Side2Eigen A H B lam x ∧ x 0≠0 := by
  let c := Real.sqrt (8*A*B)
  have hc : 0<c := Real.sqrt_pos.2 (by positivity)
  have hcs : c^2=8*A*B := Real.sq_sqrt (by positivity)
  let x : Fin 3 → ℝ := ![c^2,c*(8*A-lam),(2*A+2*B+4*H-lam)*(8*A-lam)-c^2]
  refine ⟨x,?_,?_⟩
  · intro i
    rw [M2_apply]
    fin_cases i
    · change 8*A*c^2-c*(c*(8*A-lam))=lam*c^2
      ring
    · change -c*c^2+(2*A+2*B+4*H)*(c*(8*A-lam))-
        c*((2*A+2*B+4*H-lam)*(8*A-lam)-c^2)=lam*(c*(8*A-lam))
      ring
    · change -c*(c*(8*A-lam))+8*B*((2*A+2*B+4*H-lam)*(8*A-lam)-c^2) =
        lam*((2*A+2*B+4*H-lam)*(8*A-lam)-c^2)
      unfold cubic at hroot
      rw [← hcs] at hroot
      linear_combination hroot
  · change c^2≠0
    positivity

theorem cubic_visible_iff (A H B lam : ℝ) (hA : 0<A) (hB : 0<B) :
    cubic A H B lam=0 ↔ ∃ x : Fin 3 → ℝ, Side2Eigen A H B lam x ∧ x 0≠0 := by
  constructor
  · exact eigen_of_cubic A H B lam hA hB
  · rintro ⟨x,he,hx⟩
    exact cubic_of_eigen A H B lam hA hB x (fun h => hx (by rw [h]; rfl)) he


theorem cubic_zero_eval (A H B : ℝ) :
    cubic A H B 0 = 64*A*B*(A+B+4*H) := by unfold cubic; ring

theorem cubic_top_eval (A H B : ℝ) :
    cubic A H B (8*A) = -64*A*B*(B-A) := by unfold cubic; ring

theorem cubic_root_below (A H B : ℝ) (hA : 0<A) (hAH : A≤H) (hHB : H≤B) :
    ∃ lam : ℝ, 0<lam ∧ lam<8*A ∧ cubic A H B lam=0 := by
  have hB : 0<B := hA.trans_le (hAH.trans hHB)
  by_cases he : A=B
  · have hh : H=A := by linarith
    subst B; subst H
    exact ⟨4*A,by positivity,by linarith,by unfold cubic; ring⟩
  have hlt : A<B := lt_of_le_of_ne (hAH.trans hHB) he
  have h0 : 0<cubic A H B 0 := by
    rw [cubic_zero_eval]
    positivity [hA.trans_le hAH]
  have htop : cubic A H B (8*A)<0 := by
    rw [cubic_top_eval]
    nlinarith [mul_pos (mul_pos hA hB) (sub_pos.mpr hlt)]
  have hcont : Continuous (cubic A H B) := by unfold cubic; fun_prop
  have hh := intermediate_value_Icc' (show (0:ℝ)≤8*A by positivity) hcont.continuousOn
    (show 0 ∈ Set.Icc (cubic A H B (8*A)) (cubic A H B 0) from ⟨htop.le,h0.le⟩)
  obtain ⟨lam,hl,hr⟩ := hh
  refine ⟨lam,?_,?_,hr⟩
  · exact lt_of_le_of_ne hl.1 (fun e => h0.ne' (e.symm ▸ hr))
  · exact lt_of_le_of_ne hl.2 (fun e => htop.ne (e ▸ hr))

open Polynomial in
noncomputable def cubicPoly (A H B : ℝ) : ℝ[X] :=
  (C (8*A)-X)*((C (2*A+2*B+4*H)-X)*(C (8*B)-X)-C (8*A*B))-C (8*A*B)*(C (8*B)-X)

theorem cubicPoly_eval (A H B lam : ℝ) :
    (cubicPoly A H B).eval lam = cubic A H B lam := by
  simp [cubicPoly,cubic]

theorem cubic_finite (A H B : ℝ) (hA : 0<A) (hAH : A≤H) (hHB : H≤B) :
    Set.Finite {lam : ℝ | cubic A H B lam=0} := by
  have hB : 0<B := hA.trans_le (hAH.trans hHB)
  have hne : cubicPoly A H B≠0 := by
    intro h
    have hh := cubicPoly_eval A H B 0
    rw [h,Polynomial.eval_zero,cubic_zero_eval] at hh
    exact (show 0<64*A*B*(A+B+4*H) by positivity [hA.trans_le hAH]).ne' hh.symm
  have hf := Polynomial.finite_setOf_isRoot hne
  convert hf using 1
  ext lam
  simp [Polynomial.IsRoot,cubicPoly_eval]

theorem source_side2_least_visible (A H B : ℝ) (hA : 0<A) (hAH : A≤H) (hHB : H≤B) :
    ∃ lam : ℝ, lam<8*A ∧
      (∃ x : Fin 3 → ℝ,Side2Eigen A H B lam x ∧ x 0≠0) ∧
      ∀ lam' x, x≠0 → Side2Eigen A H B lam' x → lam≤lam' := by
  classical
  have hB : 0<B := hA.trans_le (hAH.trans hHB)
  obtain ⟨r,hr0,hr,hrroot⟩ := cubic_root_below A H B hA hAH hHB
  let F := (cubic_finite A H B hA hAH hHB).toFinset
  have hm : r∈F := by simpa [F] using hrroot
  let lam := F.min' ⟨r,hm⟩
  have hmem : lam∈F := Finset.min'_mem _ _
  have hroot : cubic A H B lam=0 := by simpa [F] using hmem
  refine ⟨lam,(Finset.min'_le F r hm).trans_lt hr,eigen_of_cubic A H B lam hA hB hroot,?_⟩
  intro lam' x hx he
  have hp := cubic_of_eigen A H B lam' hA hB x hx he
  exact Finset.min'_le F lam' (by simpa [F] using hp)


#print axioms Toric.side2_eigen_first_nonzero
#print axioms Toric.cubic_of_eigen
#print axioms Toric.eigen_of_cubic
#print axioms Toric.cubic_visible_iff
#print axioms Toric.cubic_zero_eval
#print axioms Toric.cubic_top_eval
#print axioms Toric.cubic_root_below
#print axioms Toric.cubicPoly_eval
#print axioms Toric.cubic_finite
#print axioms Toric.source_side2_least_visible

end Toric
