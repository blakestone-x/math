import Perm.Quadratic
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

noncomputable def minor (as : List (I → F)) (S : Finset I) : F := by
  classical
  exact ∑ f : Fin as.length → I, if Function.Injective f ∧ Finset.univ.image f = S then
      ∏ r : Fin as.length, as.get r (f r) else 0

theorem image_cons (i : I) (f : Fin n → I) : Finset.univ.image (Fin.cons i f) = insert i (Finset.univ.image f) := by
  ext x
  simp only [Finset.mem_image,Finset.mem_univ,true_and,Finset.mem_insert]
  constructor
  · rintro ⟨k,rfl⟩
    refine Fin.cases ?_ (fun l => ?_) k
    · simp
    · exact Or.inr ⟨l,by simp⟩
  · rintro (rfl|⟨k,rfl⟩)
    · exact ⟨0,Fin.cons_zero _ _⟩
    · exact ⟨k.succ,Fin.cons_succ _ _ _⟩

theorem cons_condition (i : I) (f : Fin n → I) (S : Finset I) :
    (Function.Injective (Fin.cons i f) ∧ Finset.univ.image (Fin.cons i f) = S) ↔
      i ∈ S ∧ Function.Injective f ∧ Finset.univ.image f = S.erase i := by
  rw [Fin.cons_injective_iff,image_cons]
  have H : i ∉ Set.range f ↔ i ∉ Finset.univ.image f := by simp [Set.mem_range,Finset.mem_image]
  rw [H]
  constructor
  · rintro ⟨⟨hi,hf⟩,rfl⟩
    exact ⟨Finset.mem_insert_self _ _,hf,by simp [hi]⟩
  · rintro ⟨hi,hf,hS⟩
    exact ⟨⟨by simp [hS],hf⟩,by rw [hS,Finset.insert_erase hi]⟩

theorem expansion (as : List (I → F)) (S : Finset I) : product as S = minor as S := by
  classical
  induction as generalizing S with
  | nil => simp [product,unit,minor,Function.Injective,eq_comm]
  | cons a as ih =>
    rw [product]
    simp only [row,mulX,mul_ite,mul_zero]
    simp only [minor,List.length_cons]
    let E := Fin.consEquiv (fun _ : Fin (as.length+1) => I)
    rw [← Fintype.sum_equiv E _ _ (fun _ => rfl), Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro i _
    have hE (j : I) (f : Fin as.length → I) : E (j,f) = Fin.cons j f := rfl
    simp only [hE, cons_condition,Fin.prod_univ_succ,Fin.cons_zero,Fin.cons_succ,List.get_cons_zero,List.get_cons_succ]
    by_cases hi : i ∈ S
    · simp only [hi,true_and,if_true,ih,minor,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro f _
      split <;> simp_all
    · simp [hi]
end Perm

#print axioms Perm.minor
#print axioms Perm.image_cons
#print axioms Perm.cons_condition
#print axioms Perm.expansion
