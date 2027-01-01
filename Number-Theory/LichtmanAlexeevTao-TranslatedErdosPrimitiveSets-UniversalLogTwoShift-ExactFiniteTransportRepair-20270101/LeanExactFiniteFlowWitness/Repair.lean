import Witness
import Mathlib.Data.Real.Basic
namespace PrimitiveFlow
open scoped BigOperators
noncomputable def probability (n m:V):ℝ:=(flow arcs n m:ℝ)/(supply n:ℝ)

theorem probability_nonneg (n m:V):0≤probability n m:=by unfold probability; exact div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)

theorem probability_row (n:V) (hn:0<supply n):∑m:V,probability n m=1:=by
  simp only [probability,←Finset.sum_div,←Nat.cast_sum,actual_row]
  apply div_self
  exact_mod_cast Nat.ne_of_gt hn

theorem probability_support (n m:V) (h:probability n m≠0):2≤m.val ∧ m.val<n.val ∧ m.val∣n.val:=by
  apply actual_support n m
  intro he
  exact h (by rw [probability,he,Nat.cast_zero,zero_div])

theorem repaired_column (w:V→ℝ) (hw:∀n,0≤w n ∧ w n≤(supply n:ℝ)/10^16) (m:V):
    ∑n:V,w n*probability n m≤(capped m:ℝ)/10^16:=by
  calc
    _ ≤ ∑n:V,(flow arcs n m:ℝ)/10^16:=by
      apply Finset.sum_le_sum
      intro n _
      by_cases hu:supply n=0
      · rw [probability,hu,Nat.cast_zero,div_zero,mul_zero]
        exact div_nonneg (Nat.cast_nonneg _) (by norm_num)
      · have hp:0<(supply n:ℝ):=by exact_mod_cast Nat.pos_of_ne_zero hu
        calc
          _ ≤ ((supply n:ℝ)/10^16)*probability n m:=mul_le_mul_of_nonneg_right (hw n).2 (probability_nonneg n m)
          _ = _ :=by
            unfold probability
            generalize he:(supply n:ℝ)=u at hp ⊢
            generalize he':(flow arcs n m:ℝ)=f
            field_simp
    _ ≤ _:=by
      rw [←Finset.sum_div,←Nat.cast_sum]
      exact div_le_div_of_nonneg_right (by exact_mod_cast actual_col m) (by norm_num)

theorem repaired_strict_column (w:V→ℝ) (hw:∀n,0≤w n ∧ w n≤(supply n:ℝ)/10^16)
    (m:V)(B:ℝ) (hB:((capped m:ℝ)+10^8)/10^16≤B):
    ∑n:V,w n*probability n m≤B-1/10^8:=by
  apply (repaired_column w hw m).trans
  have he:(capped m:ℝ)/10^16=((capped m:ℝ)+10^8)/10^16-1/10^8:=by
    generalize h:(capped m:ℝ)=c
    ring
  rw [he]
  exact sub_le_sub_right hB _

end PrimitiveFlow
#print axioms PrimitiveFlow.probability_nonneg
#print axioms PrimitiveFlow.probability_row
#print axioms PrimitiveFlow.probability_support
#print axioms PrimitiveFlow.repaired_column
#print axioms PrimitiveFlow.repaired_strict_column
