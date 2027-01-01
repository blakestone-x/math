import FiniteSieve

namespace Translation675
open Finset
variable {I:Type*} [DecidableEq I]
noncomputable def elementaryMass (w:I→ℝ) (S:Finset I) (r:ℕ) : ℝ :=
    ∑ J∈S.powersetCard r,∏ i∈J,w i
theorem elementaryMass_insert (w:I→ℝ) (S:Finset I) (x:I) (hx:x∉S) (r:ℕ) :
    elementaryMass w (insert x S) (r+1)=elementaryMass w S (r+1)+w x*elementaryMass w S r := by
  unfold elementaryMass
  rw [powersetCard_succ_insert hx,sum_union]
  · rw [sum_image]
    · rw [mul_sum]
      congr 1
      apply sum_congr rfl
      intro J hJ
      rw [prod_insert (fun h=>hx ((mem_powersetCard.mp hJ).1 h))]
    · intro A hA B hB he
      have ha:x∉A:=fun hh=>hx ((mem_powersetCard.mp hA).1 hh)
      have hb:x∉B:=fun hh=>hx ((mem_powersetCard.mp hB).1 hh)
      have he':(insert x A).erase x=(insert x B).erase x:=congrArg (fun T:Finset I=>T.erase x) he
      simpa [erase_insert,ha,hb] using he'
  · apply disjoint_left.mpr
    intro J hJ hJ'
    obtain ⟨A,hA,rfl⟩:=mem_image.mp hJ'
    exact hx ((mem_powersetCard.mp hJ).1 (mem_insert_self _ _))
omit [DecidableEq I] in theorem elementaryMass_nonneg (w:I→ℝ) (hw:∀ i,0≤w i) (S:Finset I) (r:ℕ) :
    0≤elementaryMass w S r :=
  sum_nonneg fun _ _=>prod_nonneg fun i _=>hw i
theorem factorial_elementaryMass_bound (w:I→ℝ) (hw:∀ i,0≤w i) (S:Finset I) (r:ℕ) :
    (r.factorial:ℝ)*elementaryMass w S r≤(∑ i∈S,w i)^r := by
  induction S using Finset.induction_on generalizing r with
  | empty=>
    cases r with
    | zero=>simp [elementaryMass]
    | succ r=>
      rw [elementaryMass,show (∅:Finset I).powersetCard (r+1)=∅ from powersetCard_eq_empty.mpr (by simp)]
      simp
  | @insert x S hx ih=>
    cases r with
    | zero=>simp [elementaryMass]
    | succ r=>
      rw [elementaryMass_insert w S x hx r,sum_insert hx]
      have h1:=ih (r+1)
      have h2:=ih r
      have h3:=mul_le_mul_of_nonneg_left h2 (mul_nonneg (Nat.cast_nonneg (r+1)) (hw x))
      have h4:=pow_add_mul_le_add_pow (sum_nonneg fun i _=>hw i : 0≤∑ i∈S,w i)
        (add_nonneg (mul_nonneg (by norm_num) (sum_nonneg fun i _=>hw i)) (hw x)) (r+1)
      rw [Nat.factorial_succ,Nat.cast_mul] at h1 ⊢
      simp only [Nat.cast_succ,Nat.add_one_sub_one] at h4 h3 h1 ⊢
      rw [add_comm (w x) _]
      nlinarith
theorem elementaryMass_le_power_div_factorial (w:I→ℝ) (hw:∀ i,0≤w i) (S:Finset I) (r:ℕ) :
    elementaryMass w S r≤(∑ i∈S,w i)^r/(r.factorial:ℝ) := by
  apply (le_div_iff₀ (by positivity)).mpr
  simpa [mul_comm] using factorial_elementaryMass_bound w hw S r
end Translation675

#print axioms Translation675.elementaryMass
#print axioms Translation675.elementaryMass_insert
#print axioms Translation675.elementaryMass_nonneg
#print axioms Translation675.factorial_elementaryMass_bound
#print axioms Translation675.elementaryMass_le_power_div_factorial
