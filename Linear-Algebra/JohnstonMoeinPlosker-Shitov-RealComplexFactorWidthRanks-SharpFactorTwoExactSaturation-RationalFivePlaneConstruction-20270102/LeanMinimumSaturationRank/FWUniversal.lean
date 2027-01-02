import FWPSD

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix
variable {n m : Type*} [Fintype n] [Fintype m]

def realification (Q : Matrix n m ℂ) : Matrix n (m × Bool) ℝ :=
  fun a l=>if l.2 then (Q a l.1).im else (Q a l.1).re

omit [Fintype n] in
theorem realification_gram (Q : Matrix n m ℂ) (A : Matrix n n ℝ)
    (h : Q*Qᴴ=A.map Complex.ofReal) : realification Q*(realification Q)ᵀ=A := by
  ext a b
  have hh := congrArg Complex.re (congrFun (congrFun h a) b)
  change (∑ l : m,Q a l*star (Q b l)).re = A a b at hh
  simp only [Complex.re_sum,Complex.mul_re,Complex.star_def,Complex.conj_re,Complex.conj_im,mul_neg,sub_neg_eq_add] at hh
  change (∑ l : m × Bool,realification Q a l*realification Q b l)=_
  rw [Fintype.sum_prod_type]
  simpa [realification, Fintype.sum_bool,add_comm] using hh

omit [Fintype m] in
theorem width_realification_le (Q : Matrix n m ℂ) (l : m × Bool) :
    width (fun a=>realification Q a l)≤width (fun a=>Q a l.1) := by
  classical
  rw [width_eq_support,width_eq_support]
  apply Finset.card_le_card
  intro a ha
  have hh := (Finset.mem_filter.mp ha).2
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
  intro hz
  exact hh (by simp [realification,hz])

theorem realification_width_bound (Q : Matrix n m ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (h : Q*Qᴴ=A.map Complex.ofReal) (hw : ∀ l,width (fun a=>Q a l)≤k) :
    ∃ R : Matrix n (m × Bool) ℝ,R*Rᵀ=A ∧ ∀ l,width (fun a=>R a l)≤k :=
  ⟨realification Q,realification_gram Q A h,fun l=>(width_realification_le Q l).trans (hw l.1)⟩


omit [Fintype n] in
theorem complexification_gram (Q : Matrix n m ℝ) (A : Matrix n n ℝ)
    (h : Q*Qᵀ=A) : (Q.map Complex.ofReal)*(Q.map Complex.ofReal)ᴴ=A.map Complex.ofReal := by
  ext a b
  have hh := congrFun (congrFun h a) b
  change ∑ l : m,Q a l*Q b l=A a b at hh
  change (∑ l : m,(Q a l:ℂ)*star (Q b l:ℂ))=(A a b:ℂ)
  simp [← Complex.ofReal_mul,← Complex.ofReal_sum,hh]

omit [Fintype m] in
theorem width_complexification_eq (Q : Matrix n m ℝ) (l : m) :
    width (fun a=>(Q a l:ℂ))=width (fun a=>Q a l) := by
  classical
  simp [width]

theorem complexification_width_bound (Q : Matrix n m ℝ) (A : Matrix n n ℝ) (k : ℕ)
    (h : Q*Qᵀ=A) (hw : ∀ l,width (fun a=>Q a l)≤k) :
    ∃ R : Matrix n m ℂ,R*Rᴴ=A.map Complex.ofReal ∧ ∀ l,width (fun a=>R a l)≤k :=
  ⟨Q.map Complex.ofReal,complexification_gram Q A h,fun l=>by simpa [Matrix.map_apply,width_complexification_eq] using hw l⟩

end FactorWidth

#print axioms FactorWidth.realification
#print axioms FactorWidth.realification_gram
#print axioms FactorWidth.width_realification_le
#print axioms FactorWidth.realification_width_bound
#print axioms FactorWidth.complexification_gram
#print axioms FactorWidth.width_complexification_eq
#print axioms FactorWidth.complexification_width_bound
