import Intersection
namespace Translation675
open Finset
theorem partial_alternating_choose (h R:ℕ) :
    (∑ j∈range (R+1),((-1:ℤ)^j*(h.choose j:ℤ)))=
      if h=0 then 1 else (-1:ℤ)^R*((h-1).choose R:ℤ) := by
  cases h with
  | zero=>
    induction R with
    | zero=>simp
    | succ R ih=>rw [sum_range_succ,ih]; simp
  | succ h=>simpa using Int.alternating_sum_range_choose_eq_choose (n:=h) (m:=R)
theorem partial_even_upper (h R:ℕ) (he:Even R) :
    (if h=0 then (1:ℤ) else 0)≤∑ j∈range (R+1),((-1:ℤ)^j*(h.choose j:ℤ)) := by
  rw [partial_alternating_choose]
  split
  · rfl
  · rw [he.neg_one_pow]
    positivity
theorem partial_odd_lower (h R:ℕ) (ho:Odd R) :
    (∑ j∈range (R+1),((-1:ℤ)^j*(h.choose j:ℤ))) ≤ (if h=0 then 1 else 0) := by
  rw [partial_alternating_choose]
  split
  · rfl
  · rw [ho.neg_one_pow]
    have h:0≤((h-1).choose R:ℤ):=by positivity
    linarith
variable {I X:Type*} [Fintype I] [DecidableEq I] [DecidableEq X]
def occurred (E:I→Finset X) (x:X) : Finset I := univ.filter fun i=>x∈E i
def avoiding (E:I→Finset X) (A:Finset X) : Finset X := A.filter fun x=>∀ i,x∉E i
def simultaneous (E:I→Finset X) (A:Finset X) (J:Finset I) : Finset X := A.filter fun x=>∀ i∈J,x∈E i
omit [DecidableEq I] in theorem occurred_empty_iff (E:I→Finset X) (x:X) : (occurred E x).card=0↔∀ i,x∉E i := by
  rw [card_eq_zero]
  simp [occurred,Finset.filter_eq_empty_iff]
theorem simultaneous_mem_iff (E:I→Finset X) (A:Finset X) (J:Finset I) (x:X) :
    x∈simultaneous E A J↔x∈A∧J⊆occurred E x := by
  simp [simultaneous,occurred,Finset.subset_iff]
theorem choose_as_event_sets (E:I→Finset X) (x:X) (j:ℕ) :
    (occurred E x).card.choose j =
      (((univ:Finset I).powersetCard j).filter (fun J=>J⊆occurred E x)).card := by
  rw [←card_powersetCard]
  congr 1
  ext J
  simp [mem_powersetCard,and_comm]
theorem intersection_sum_choose (E:I→Finset X) (A:Finset X) (j:ℕ) :
    ∑ J∈(univ:Finset I).powersetCard j,(simultaneous E A J).card =
      ∑ x∈A,(occurred E x).card.choose j := by
  simp_rw [simultaneous,card_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  rw [choose_as_event_sets E x j,card_filter]
  apply sum_congr rfl
  intro J _
  have h : (∀ i∈J,x∈E i)↔J⊆occurred E x:=by simp [occurred,Finset.subset_iff]
  simp [h]
def truncation (E:I→Finset X) (A:Finset X) (R:ℕ) : ℤ :=
    ∑ j∈range (R+1),(-1:ℤ)^j * ∑ J∈(univ:Finset I).powersetCard j,((simultaneous E A J).card:ℤ)
theorem truncation_point_sum (E:I→Finset X) (A:Finset X) (R:ℕ) :
    truncation E A R=∑ x∈A,∑ j∈range (R+1),(-1:ℤ)^j*((occurred E x).card.choose j:ℤ) := by
  unfold truncation
  rw [sum_comm]
  apply sum_congr rfl
  intro j _
  rw [←Nat.cast_sum,intersection_sum_choose,Nat.cast_sum,mul_sum]
theorem bonferroni_upper (E:I→Finset X) (A:Finset X) (R:ℕ) (he:Even R) :
    ((avoiding E A).card:ℤ)≤truncation E A R := by
  rw [truncation_point_sum,avoiding,card_filter,Nat.cast_sum]
  apply sum_le_sum
  intro x _
  simpa [←occurred_empty_iff E x] using partial_even_upper (occurred E x).card R he
theorem bonferroni_lower (E:I→Finset X) (A:Finset X) (R:ℕ) (ho:Odd R) :
    truncation E A R≤((avoiding E A).card:ℤ) := by
  rw [truncation_point_sum,avoiding,card_filter,Nat.cast_sum]
  apply sum_le_sum
  intro x _
  simpa [←occurred_empty_iff E x] using partial_odd_lower (occurred E x).card R ho
end Translation675

#print axioms Translation675.partial_alternating_choose
#print axioms Translation675.partial_even_upper
#print axioms Translation675.partial_odd_lower
#print axioms Translation675.occurred
#print axioms Translation675.avoiding
#print axioms Translation675.simultaneous
#print axioms Translation675.occurred_empty_iff
#print axioms Translation675.simultaneous_mem_iff
#print axioms Translation675.choose_as_event_sets
#print axioms Translation675.intersection_sum_choose
#print axioms Translation675.truncation
#print axioms Translation675.truncation_point_sum
#print axioms Translation675.bonferroni_upper
#print axioms Translation675.bonferroni_lower
