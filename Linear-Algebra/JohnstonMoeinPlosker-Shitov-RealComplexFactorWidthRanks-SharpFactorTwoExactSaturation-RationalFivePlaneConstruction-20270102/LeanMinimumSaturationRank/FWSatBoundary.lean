import FWSatScalar

noncomputable section
open scoped Matrix

namespace FactorWidthSaturation

theorem finite_boundary {J : Type*} [Fintype J] (a b c : J→ℝ)
    (hn : ∃ j, a j≠0 ∨ b j≠0 ∨ c j≠0) :
    ∃ j0 : J, ∃ t : ℝ, t≠0 ∧
      (∀ j,0≤1+t*a j ∧ 0≤1+t*b j ∧ 0≤(1+t*a j)*(1+t*b j)-(t*c j)^2) ∧
      (1+t*a j0)*(1+t*b j0)-(t*c j0)^2=0 := by
  classical
  obtain ⟨j,hj⟩ := hn
  obtain ⟨j0,_,hm⟩ := Finset.exists_max_image Finset.univ (fun j=>radius (a j) (b j) (c j)) ⟨j,Finset.mem_univ j⟩
  let R := radius (a j0) (b j0) (c j0)
  have hr (l : J) : radius (a l) (b l) (c l)≤R := hm l (Finset.mem_univ l)
  have hR : 0<R := (radius_pos_of_nonzero _ _ _ hj).trans_le (hr j)
  let s : ℝ := if 0≤a j0+b j0 then -1 else 1
  have hs : s=1∨s= -1 := by dsimp [s]; split <;> simp
  have htrace : s*(a j0+b j0)= -|a j0+b j0| := by
    dsimp [s]
    split <;> simp_all [abs_of_nonneg,abs_of_neg]
  have hsne : s≠0 := by rcases hs with h|h <;> rw [h] <;> norm_num
  have ht (x : ℝ) : (R+s*x)/R=1+(s/R)*x := by field_simp
  have ht' (x : ℝ) : s*x/R=(s/R)*x := by ring
  refine ⟨j0,s/R,div_ne_zero hsne hR.ne',?_,?_⟩
  · intro l
    have hh := scaled_block_psd (a l) (b l) (c l) R s hR hs (hr l)
    simpa [ht,ht'] using hh
  · have hh := scaled_block_singular (a j0) (b j0) (c j0) R s hR hs htrace rfl
    simpa [ht,ht'] using hh

theorem finite_two_column_perturbation {J : Type*} [Fintype J] (a b c : J→ℝ)
    (hn : ∃ j, a j≠0 ∨ b j≠0 ∨ c j≠0) :
    ∃ j0 : J, ∃ t : ℝ, ∃ F : J→Fin 2→Fin 2→ℝ,
      t≠0 ∧ F j0 1=0 ∧
      (∀ j,(∑ l : Fin 2,F j l 0 ^2)=1+t*a j ∧
        (∑ l : Fin 2,F j l 1 ^2)=1+t*b j ∧
        (∑ l : Fin 2,F j l 0*F j l 1)=t*c j) := by
  obtain ⟨j0,t,ht,hp,hs⟩ := finite_boundary a b c hn
  exact ⟨j0,t,(fun j=>upperFactor (1+t*a j) (1+t*b j) (t*c j)),ht,
    upperFactor_singular _ _ _ (hp j0).1 (hp j0).2.1 hs,
    fun j=>upperFactor_gram _ _ _ (hp j).1 (hp j).2.1 (hp j).2.2⟩

end FactorWidthSaturation

#print axioms FactorWidthSaturation.finite_boundary
#print axioms FactorWidthSaturation.finite_two_column_perturbation
