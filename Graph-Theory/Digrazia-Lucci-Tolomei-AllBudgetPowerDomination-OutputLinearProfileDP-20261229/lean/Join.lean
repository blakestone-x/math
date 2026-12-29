import Selection
import Mathlib.Algebra.Order.BigOperators.Group.Finset

open Finset
open scoped BigOperators
namespace P4Profile

def joinFeasible (g j : ℕ → ℕ) (u w q a b : ℕ) : Prop :=
  a ≤ u ∧ b ≤ w ∧ q ≤ a+b ∧ g (q-b) ≤ a ∧ j (q-a) ≤ b

def threeCases (Q q a b : ℕ) : Prop :=
  (a ≤ Q ∧ b ≤ Q) ∨ (q ≤ a ∧ b ≤ q) ∨ (q ≤ b ∧ a ≤ q)

theorem join_three_cases {g j : ℕ → ℕ} {Q u w q a b : ℕ}
    (hg : g 0 = 0) (hj : j 0 = 0) (hq : q ≤ Q)
    (hab : joinFeasible g j u w q a b) :
    ∃ a' b', joinFeasible g j u w q a' b' ∧
      threeCases Q q a' b' ∧ a'+b' ≤ a+b := by
  rcases hab with ⟨hau,hbw,hqsum,hga,hjb⟩
  by_cases hs : a ≤ Q ∧ b ≤ Q
  · exact ⟨a,b,⟨hau,hbw,hqsum,hga,hjb⟩,Or.inl hs,le_rfl⟩
  by_cases ha : q ≤ a
  · by_cases hb : b ≤ q
    · exact ⟨a,b,⟨hau,hbw,hqsum,hga,hjb⟩,Or.inr (Or.inl ⟨ha,hb⟩),le_rfl⟩
    · refine ⟨q,q,?_,Or.inl ⟨hq,hq⟩,by omega⟩
      simp only [joinFeasible,Nat.sub_self,hg,hj,Nat.zero_le,and_true]
      omega
  · have hb : q ≤ b := by
      have ha' : a ≤ Q := by omega
      have : Q < b := by omega
      omega
    exact ⟨a,b,⟨hau,hbw,hqsum,hga,hjb⟩,Or.inr (Or.inr ⟨hb,by omega⟩),le_rfl⟩

theorem large_join_cost_exact {g j : ℕ → ℕ} {u w q a b : ℕ}
    (hj : j 0 = 0) (hab : joinFeasible g j u w q a b)
    (ha : q ≤ a) (hb : b ≤ q) :
    let d := q-b
    joinFeasible g j u w q (max q (g d)) (q-d) ∧
    largeCost g q d ≤ a+b := by
  dsimp
  rcases hab with ⟨hau,hbw,_,hga,hjb⟩
  have h1 : max q (g (q-b)) ≤ a := max_le ha hga
  have h2 : q-(q-b) = b := by omega
  have h3 : q-max q (g (q-b)) = 0 := by omega
  rw [h2]
  refine ⟨⟨h1.trans hau,hbw,by omega,le_max_right ..,?_⟩,?_⟩
  · rw [h3,hj]
    exact Nat.zero_le _
  · unfold largeCost
    rw [h2]
    omega

theorem large_join_capacity {g j : ℕ → ℕ} {u w q d : ℕ}
    (hj : j 0 = 0) (hq : q ≤ u) (hd : d ≤ q) (hl : q-w ≤ d)
    (hg : g d ≤ u) :
    joinFeasible g j u w q (max q (g d)) (q-d) := by
  have h1 : q-(q-d)=d := by omega
  have h2 : q-max q (g d)=0 := by omega
  refine ⟨max_le hq hg,by omega,by omega,?_,?_⟩
  · rw [h1]
    exact le_max_right ..
  · rw [h2,hj]
    exact Nat.zero_le _

theorem first_fill_exact {F : ℕ → ℕ → Prop} {s q : ℕ}
    (h : ∀ t < s, ¬ F t q) (hs : F s q) :
    F s q ∧ ∀ t, F t q → s ≤ t := by
  refine ⟨hs,?_⟩
  intro t ht
  by_contra! hlt
  exact h t hlt ht

theorem monotone_increment_sum (p : ℕ → ℕ) (hp : Monotone p) (N : ℕ) :
    ∑ i ∈ range N, (p (i+1)-p i) = p N-p 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ,ih]
    have h0 := hp (Nat.zero_le N)
    have h1 : p N ≤ p (N+1) := hp (Nat.le_succ N)
    change p N-p 0 + (p (N+1)-p N) = p (N+1)-p 0
    omega

theorem pivot_scan_bound (u w : ℕ) (f g : ℕ → ℕ) (hg : Monotone g) :
    ∑ s ∈ range (u+w), (pivot u w f g (s+1)-pivot u w f g s) ≤ u+1 := by
  rw [monotone_increment_sum _ (fun _ _ h => pivot_mono hg h)]
  have h := (pivot_bounds (f:=f) (g:=g) (le_refl (u+w))).2
  unfold hi at h
  omega

end P4Profile

#print axioms P4Profile.join_three_cases
#print axioms P4Profile.large_join_cost_exact
#print axioms P4Profile.large_join_capacity
#print axioms P4Profile.first_fill_exact
#print axioms P4Profile.monotone_increment_sum
#print axioms P4Profile.pivot_scan_bound
