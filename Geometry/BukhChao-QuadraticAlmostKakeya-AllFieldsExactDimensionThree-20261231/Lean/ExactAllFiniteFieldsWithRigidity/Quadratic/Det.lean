import Quadratic.Count
import Mathlib.Tactic.LinearCombination
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def det (h z : V F) : F := h.1*z.2-h.2*z.1

theorem slope_zero (P : V F→V F) (w : V F) : slopeCount F P w 0=Fintype.card F := by
  simp [slopeCount,diffCondition]

omit [Fintype F] [DecidableEq F] in
theorem coord_nonzero {h : V F} (hh : h≠0) : h.1≠0 ∨ h.2≠0 := by
  by_contra! hn
  exact hh (Prod.ext hn.1 hn.2)

omit [Fintype F] [DecidableEq F] in
theorem slope_first_iff (P : V F→V F) (w h : V F) (s : F) (hh : h.1≠0) :
    diffCondition F P s w h ↔
      s= -(P (w+h)-P w).1/h.1 ∧ det F h (P (w+h)-P w)=0 := by
  let z := P (w+h)-P w
  unfold diffCondition
  rw [add_sub_assoc]
  change s•h+z=0 ↔ s= -z.1/h.1 ∧ det F h z=0
  rw [eq_div_iff hh]
  unfold det
  constructor
  · intro he
    have h1 : s*h.1+z.1=0 := congrArg Prod.fst he
    have h2 : s*h.2+z.2=0 := congrArg Prod.snd he
    exact ⟨by linear_combination h1,by linear_combination h.1*h2-h.2*h1⟩
  · rintro ⟨he,hd⟩
    apply Prod.ext
    · change s*h.1+z.1=0
      linear_combination he
    · change s*h.2+z.2=0
      apply (mul_left_cancel₀ hh)
      linear_combination h.2*he+hd

omit [Fintype F] [DecidableEq F] in
theorem slope_second_iff (P : V F→V F) (w h : V F) (s : F) (hh : h.2≠0) :
    diffCondition F P s w h ↔
      s= -(P (w+h)-P w).2/h.2 ∧ det F h (P (w+h)-P w)=0 := by
  let z := P (w+h)-P w
  unfold diffCondition
  rw [add_sub_assoc]
  change s•h+z=0 ↔ s= -z.2/h.2 ∧ det F h z=0
  rw [eq_div_iff hh]
  unfold det
  constructor
  · intro he
    have h1 : s*h.1+z.1=0 := congrArg Prod.fst he
    have h2 : s*h.2+z.2=0 := congrArg Prod.snd he
    exact ⟨by linear_combination h2,by linear_combination h.1*h2-h.2*h1⟩
  · rintro ⟨he,hd⟩
    apply Prod.ext
    · change s*h.1+z.1=0
      apply (mul_left_cancel₀ hh)
      linear_combination h.1*he-hd
    · change s*h.2+z.2=0
      linear_combination he

theorem slope_count_nonzero (P : V F→V F) (w h : V F) (hh : h≠0) :
    slopeCount F P w h=if det F h (P (w+h)-P w)=0 then 1 else 0 := by
  unfold slopeCount
  rcases coord_nonzero F hh with h1|h2
  · simp_rw [slope_first_iff F P w h _ h1]
    by_cases he : det F h (P (w+h)-P w)=0 <;> simp [he]
  · simp_rw [slope_second_iff F P w h _ h2]
    by_cases he : det F h (P (w+h)-P w)=0 <;> simp [he]

theorem affine_count (a b k : F) (hab : a≠0 ∨ b≠0) :
    (∑ w : V F,if a*w.1+b*w.2=k then 1 else 0)=Fintype.card F := by
  simp only [←Finset.univ_product_univ,Finset.sum_product]
  rcases hab with ha|hb
  · rw [Finset.sum_comm]
    have he (y : F) : (∑ x : F,if a*x+b*y=k then 1 else 0)=1 := by
      have h (x : F) : a*x+b*y=k ↔ x=(k-b*y)/a := by
        rw [eq_div_iff ha]
        constructor <;> intro hh <;> linear_combination hh
      simp_rw [h]
      simp
    simp_rw [he]
    simp
  · have he (x : F) : (∑ y : F,if a*x+b*y=k then 1 else 0)=1 := by
      have h (y : F) : a*x+b*y=k ↔ y=(k-a*x)/b := by
        rw [eq_div_iff hb]
        constructor <;> intro hh <;> linear_combination hh
      simp_rw [h]
      simp
    simp_rw [he]
    simp

theorem det_zero_count (c : V F) (hc : c≠0) :
    (∑ h : V F,if det F h c=0 then 1 else 0)=Fintype.card F := by
  have hh := coord_nonzero F hc
  have he : ∀ h : V F, det F h c=c.2*h.1+(-c.1)*h.2 := by intro h;unfold det;ring
  simp_rw [he]
  apply affine_count F
  rcases hh with h|h
  · exact Or.inr (neg_ne_zero.mpr h)
  · exact Or.inl h

end Quadratic

#print axioms Quadratic.det
#print axioms Quadratic.slope_zero
#print axioms Quadratic.coord_nonzero
#print axioms Quadratic.slope_first_iff
#print axioms Quadratic.slope_second_iff
#print axioms Quadratic.slope_count_nonzero
#print axioms Quadratic.affine_count
#print axioms Quadratic.det_zero_count
