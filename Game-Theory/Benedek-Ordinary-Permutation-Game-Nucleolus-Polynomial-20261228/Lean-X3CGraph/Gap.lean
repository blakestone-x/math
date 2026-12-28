import Coalition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Push
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.Order.BigOperators.Group.Finset

open scoped BigOperators
namespace CloneChain

variable {I : Type*} [Fintype I] [DecidableEq I] (len : I → ℕ)

theorem exact_scaled_slack (K : ℚ) (x : I → ℚ)
    (hk : ∀ i, ((len i+1 : ℕ) : ℚ) = K * x i)
    (T : Finset (CloneOwner len)) (v : ℚ) :
    4 * (T.card : ℚ) - 4*K*v =
      4*K*((∑ i ∈ completeOwners len T, x i)-v) + 4*(partialCount len T : ℚ) := by
  rw [clone_cardinality len T]
  push_cast
  have hk' : ∀ i, (len i : ℚ)+1 = K*x i := by intro i; simpa using hk i
  simp_rw [hk']
  rw [← Finset.mul_sum]
  ring

theorem proper_complete (T : Finset (CloneOwner len)) (ht : T ≠ Finset.univ) :
    completeOwners len T ≠ Finset.univ := by
  intro h
  apply ht
  ext c
  rcases c with ⟨i,j⟩
  have hi : i ∈ completeOwners len T := by rw [h]; exact Finset.mem_univ _
  simp [(mem_complete len T i).mp hi j]

theorem singleton_no_complete (c : CloneOwner len) (h : ∀ i, 1 ≤ len i) :
    completeOwners len ({c} : Finset (CloneOwner len)) = ∅ := by
  ext i
  constructor
  · intro hi
    have hh := (mem_complete len _ i).mp hi
    let j0 : Fin (len i+1) := ⟨0,by omega⟩
    let j1 : Fin (len i+1) := ⟨1,by have := h i; omega⟩
    have e0 := Finset.mem_singleton.mp (hh j0)
    have e1 := Finset.mem_singleton.mp (hh j1)
    have he := congrArg (fun c : CloneOwner len => c.2.val) (e0.trans e1.symm)
    change 0 = 1 at he
    omega
  · simp

theorem positive_clone_slack (K : ℚ) (hK : 0 < K) (x : I → ℚ)
    (hk : ∀ i, ((len i+1 : ℕ) : ℚ) = K * x i)
    (T : Finset (CloneOwner len)) (hn : T.Nonempty) (hp : T ≠ Finset.univ)
    (value : Finset I → ℚ) (h0 : value ∅ = 0)
    (hg : ∀ S : Finset I, S.Nonempty → S ≠ Finset.univ →
      1/K ≤ (∑ i ∈ S,x i) - value S) :
    4 ≤ 4*(T.card : ℚ)-4*K*value (completeOwners len T) := by
  rw [exact_scaled_slack len K x hk]
  by_cases h : completeOwners len T = ∅
  · have hr : 1 ≤ partialCount len T := by
      have hc := clone_cardinality len T
      rw [h] at hc
      simp at hc
      rw [← hc]
      exact Finset.card_pos.mpr hn
    have hrq : (1 : ℚ) ≤ partialCount len T := by exact_mod_cast hr
    rw [h,h0]
    simp
    linarith
  · have hs := hg _ (Finset.nonempty_iff_ne_empty.mpr h) (proper_complete len T hp)
    have hprod := mul_le_mul_of_nonneg_left hs (show 0 ≤ 4*K by positivity)
    have he : 4*K*(1/K) = 4 := by field_simp [ne_of_gt hK]
    rw [he] at hprod
    have hr : (0 : ℚ) ≤ partialCount len T := by positivity
    linarith

-- This is the uniqueness of the first excess-level optimizer in the NO case.
omit [DecidableEq I] in
theorem efficient_equal_forced (y : CloneOwner len → ℚ)
    (heff : (∑ c, y c) = 4 * (Fintype.card (CloneOwner len) : ℚ))
    (hsingle : ∀ c, 4 ≤ y c) : ∀ c, y c = 4 := by
  have hsum : ∑ c, (y c - 4) = 0 := by rw [Finset.sum_sub_distrib,heff]; simp; ring
  have hnone : ∀ c ∈ (Finset.univ : Finset (CloneOwner len)), 0 ≤ y c-4 := by
    intro c hc
    linarith [hsingle c]
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnone).mp hsum
  intro c
  have := hz c (Finset.mem_univ _)
  linarith

theorem positive_residual_link (K : ℚ) (_hK : 0 < K) (n : ℕ) (hn : (n:ℚ)<3*K) :
    K < 4*K-(n:ℚ) := by linarith


end CloneChain

#print axioms CloneChain.exact_scaled_slack
#print axioms CloneChain.proper_complete
#print axioms CloneChain.singleton_no_complete
#print axioms CloneChain.positive_clone_slack
#print axioms CloneChain.efficient_equal_forced
#print axioms CloneChain.positive_residual_link
