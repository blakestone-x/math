import Ortiz.Gram

open scoped BigOperators Matrix
namespace Ortiz
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β] [DecidableEq β]

noncomputable def act (M : Matrix ι ι ℝ) (v : ι → ℂ) : ι → ℂ :=
  fun i => ∑ j, (M i j : ℂ)*v j

noncomputable def ip (v w : ι → ℂ) : ℂ :=
  ∑ i, star (v i)*w i

noncomputable def nSq (v : ι → ℂ) : ℝ := ∑ i, Complex.normSq (v i)

theorem ip_self (v : ι → ℂ) : ip v v = (nSq v : ℂ) := by
  simp [ip,nSq,Complex.normSq_eq_conj_mul_self]

theorem ip_act_real (M : Matrix ι ι ℝ) (hM : ∀ i j,M i j=M j i) (v : ι → ℂ) :
    (ip v (act M v)).im=0 := by
  have h : star (ip v (act M v)) = ip v (act M v) := by
    simp only [ip,act,Finset.mul_sum,map_sum,star_mul,Complex.star_def,Complex.conj_ofReal]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    rw [hM j i]
    simp; ring
  have he := congrArg Complex.im h
  simp at he
  linarith

noncomputable def form (M : Matrix ι ι ℝ) : (ι → ℂ) →+ (ι → ℂ) →+ ℝ where
  toFun v :=
    {toFun := fun w => (ip v (act M w)).re
     map_zero' := by simp [ip,act]
     map_add' := by intro x y; simp [ip,act,mul_add,Finset.sum_add_distrib]}
  map_zero' := by ext w; simp [ip,act]
  map_add' := by intro x y; ext w; simp [ip,act,add_mul,Finset.sum_add_distrib]

noncomputable def cut (B : ι → β) (v : ι → ℂ) (b : β) : ι → ℂ :=
  fun i => if B i=b then v i else 0

theorem cut_sum (B : ι → β) (v : ι → ℂ) : ∑ b,cut B v b=v := by
  funext i
  simp [cut,Finset.sum_apply]

theorem cut_norm (B : ι → β) (v : ι → ℂ) :
    ∑ b,nSq (cut B v b)=nSq v := by
  simp only [nSq,cut]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [apply_ite Complex.normSq,Complex.normSq_zero]
  simp

theorem cut_form (B : ι → β) (M : Matrix ι ι ℝ) (v : ι → ℂ) :
    ∑ b,form M (cut B v b) (cut B v b) = form (blockPart B M) v v := by
  change (∑ b,(ip (cut B v b) (act M (cut B v b))).re) = _
  change _=(ip v (act (blockPart B M) v)).re
  rw [← Complex.re_sum]
  congr 1
  simp only [ip,act,cut,blockPart,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  simp only [apply_ite star,star_zero,apply_ite Complex.ofReal,Complex.ofReal_zero]
  by_cases h : B i=B j
  · simp_rw [←h]
    simp [ite_mul,mul_ite]
  · rw [if_neg h]
    simp only [zero_mul,mul_zero]
    apply Finset.sum_eq_zero
    intro b hb
    by_cases hbi : B i=b
    · have hbj : B j≠b := by intro hh; exact h (hbi.trans hh.symm)
      simp [hbi,hbj]
    · simp [hbi]


theorem form_identity (v : ι → ℂ) : form (1 : Matrix ι ι ℝ) v v = nSq v := by
  have h : act (1 : Matrix ι ι ℝ) v=v := by
    funext i
    simp [act,Matrix.one_apply,apply_ite Complex.ofReal,ite_mul]
  change (ip v (act (1 : Matrix ι ι ℝ) v)).re=_
  rw [h,ip_self]
  simp

theorem gram_matrix (B : ι → β) (M : Matrix ι ι ℝ) (a b : ℝ)
    (hlo : ∀ v,a*nSq v ≤ form M v v)
    (hhi : ∀ v,form M v v ≤ b*nSq v) (v : ι → ℂ) :
    a*nSq v ≤ form (blockPart B M) v v ∧
    form (blockPart B M) v v ≤ b*nSq v ∧
    form M v v-a*nSq v ≤ (Fintype.card β:ℝ)*(form (blockPart B M) v v-a*nSq v) ∧
    b*nSq v-form M v v ≤ (Fintype.card β:ℝ)*(b*nSq v-form (blockPart B M) v v) := by
  have hlo' := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hlo (cut B v i))
  have hhi' := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hhi (cut B v i))
  rw [← Finset.mul_sum,cut_norm,cut_form] at hlo'
  rw [← Finset.mul_sum,cut_norm,cut_form] at hhi'
  refine ⟨hlo',hhi',?_,?_⟩
  · let F : (ι→ℂ) →+ (ι→ℂ) →+ ℝ := form M - a • form (1 : Matrix ι ι ℝ)
    have he (w : ι → ℂ) : F w w = form M w w-a*nSq w := by
      simp [F,AddMonoidHom.sub_apply,form_identity]
    have hh := gram_sum F (fun w=>by rw [he]; linarith [hlo w]) (cut B v)
    rw [cut_sum,he] at hh
    simp_rw [he,Finset.sum_sub_distrib,←Finset.mul_sum,cut_form,cut_norm] at hh
    exact hh
  · let F : (ι→ℂ) →+ (ι→ℂ) →+ ℝ := b • form (1 : Matrix ι ι ℝ)-form M
    have he (w : ι → ℂ) : F w w = b*nSq w-form M w w := by
      simp [F,AddMonoidHom.sub_apply,form_identity]
    have hh := gram_sum F (fun w=>by rw [he]; linarith [hhi w]) (cut B v)
    rw [cut_sum,he] at hh
    simp_rw [he,Finset.sum_sub_distrib,←Finset.mul_sum,cut_form,cut_norm] at hh
    exact hh
end Ortiz

#print axioms Ortiz.ip_self
#print axioms Ortiz.ip_act_real
#print axioms Ortiz.cut_sum
#print axioms Ortiz.cut_norm
#print axioms Ortiz.cut_form
#print axioms Ortiz.form_identity
#print axioms Ortiz.gram_matrix
