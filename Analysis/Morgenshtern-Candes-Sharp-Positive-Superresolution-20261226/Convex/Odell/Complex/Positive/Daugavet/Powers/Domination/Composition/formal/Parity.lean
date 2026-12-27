import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Orthogonality and the uniform obstruction for disjoint parity blocks. -/
noncomputable section
open Finset

namespace Composition

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def bit (b : Bool) : ℝ := if b then -1 else 1

def parity (S : Finset ι) (x : ι → Bool) : ℝ := ∏ i ∈ S, bit (x i)

def flip (i : ι) (x : ι → Bool) : ι → Bool :=
  fun j => if j = i then !(x j) else x j

omit [Fintype ι] in
theorem flip_twice (i : ι) (x : ι → Bool) : flip i (flip i x) = x := by
  funext j
  by_cases hj : j = i <;> simp [flip, hj]

omit [Fintype ι] [DecidableEq ι] in
theorem abs_parity (S : Finset ι) (x : ι → Bool) : |parity S x| = 1 := by
  unfold parity
  rw [Finset.abs_prod]
  apply Finset.prod_eq_one
  intro i _
  cases h : x i <;> simp [bit]

omit [Fintype ι] in
theorem omit_flip (S : Finset ι) (i : ι) (hi : i ∉ S) (x : ι → Bool) :
    parity S (flip i x) = parity S x := by
  apply Finset.prod_congr rfl
  intro j hj
  have h : j ≠ i := fun e => hi (e ▸ hj)
  simp [flip, h]

theorem flip_full (i : ι) (x : ι → Bool) :
    parity univ (flip i x) = - parity univ x := by
  have h : bit (flip i x i) = - bit (x i) := by
    cases e : x i <;> simp [bit, flip, e]
  have ho := omit_flip (univ.erase i) i (notMem_erase _ _) x
  unfold parity at *
  rw [← mul_prod_erase _ _ (mem_univ i), ← mul_prod_erase _ (fun j => bit (x j)) (mem_univ i)]
  rw [h, ho, neg_mul]

theorem cancel (q : (ι → Bool) → ℝ) (i : ι) (hq : ∀ x, q (flip i x) = q x) :
    ∑ x, parity univ x * q x = 0 := by
  let e : (ι → Bool) ≃ (ι → Bool) := ⟨flip i, flip i, flip_twice i, flip_twice i⟩
  have h := Equiv.sum_comp e (fun x => parity univ x * q x)
  change (∑ x, parity univ (flip i x) * q (flip i x)) = ∑ x, parity univ x * q x at h
  simp only [flip_full, hq, neg_mul, sum_neg_distrib] at h
  linarith

/-- Every sum of terms on proper subsets has zero full Walsh coefficient. -/
theorem orthogonal {κ : Type*} [Fintype κ]
    (q : κ → (ι → Bool) → ℝ)
    (h : ∀ k, ∃ i, ∀ x, q k (flip i x) = q k x) :
    ∑ x, parity univ x * (∑ k, q k x) = 0 := by
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_eq_zero
  intro k _
  obtain ⟨i, hi⟩ := h k
  exact cancel (q k) i hi

theorem obstruction {κ : Type*} [Fintype κ]
    (q : κ → (ι → Bool) → ℝ)
    (h : ∀ k, ∃ i, ∀ x, q k (flip i x) = q k x) :
    ∃ x, parity univ x * (∑ k, q k x) ≤ 0 := by
  by_contra! hneg
  have hpos := sum_pos (s := univ) (fun x _ => hneg x) univ_nonempty
  exact (ne_of_gt hpos) (orthogonal q h)

/-- The lower bound allows a uniform perturbation of the target parity. -/
theorem uniform_gap {κ : Type*} [Fintype κ] (c ε : ℝ)
    (f : (ι → Bool) → ℝ) (hf : ∀ x, |f x - c * parity univ x| ≤ ε)
    (q : κ → (ι → Bool) → ℝ)
    (h : ∀ k, ∃ i, ∀ x, q k (flip i x) = q k x) :
    ∃ x, c - ε ≤ |f x - ∑ k, q k x| := by
  obtain ⟨x, hx⟩ := obstruction q h
  refine ⟨x, ?_⟩
  have he : parity univ x ^ 2 = 1 := by
    rw [← sq_abs, abs_parity, one_pow]
  have ha := neg_le_abs (parity univ x * (f x - c * parity univ x))
  rw [abs_mul, abs_parity, one_mul] at ha
  have hb := le_abs_self (parity univ x * (f x - ∑ k, q k x))
  rw [abs_mul, abs_parity, one_mul] at hb
  linarith [hf x, congrArg (fun z : ℝ => c * z) he]

/-- All low-degree Walsh polynomials miss the full parity. -/
theorem blocks {α κ : Type*} [Fintype α] [Fintype κ]
    (B : α → Finset ι) (hd : (↑(univ : Finset α) : Set α).PairwiseDisjoint B)
    (hc : univ.biUnion B = univ)
    (c ε : ℝ) (f : (ι → Bool) → ℝ)
    (hf : ∀ x, |f x - c * ∏ a, parity (B a) x| ≤ ε)
    (S : κ → Finset ι) (u : κ → ℝ) (h : ∀ j, (S j).card < Fintype.card ι) :
    ∃ x, c - ε ≤ |f x - ∑ j, u j * parity (S j) x| := by
  apply uniform_gap c ε f _ (fun j x => u j * parity (S j) x)
  · intro j
    have hj : (S j).card < (univ : Finset ι).card := by simpa using h j
    obtain ⟨i, _, hi⟩ := exists_mem_notMem_of_card_lt_card hj
    exact ⟨i, fun x => by simp only [omit_flip _ _ hi]⟩
  · intro x
    have hp : parity univ x = ∏ a, parity (B a) x := by
      unfold parity
      conv => lhs; rw [← hc]
      exact prod_biUnion hd
    rw [hp]
    exact hf x

#print axioms Composition.flip_twice
#print axioms Composition.abs_parity
#print axioms Composition.omit_flip
#print axioms Composition.flip_full
#print axioms Composition.cancel
#print axioms Composition.orthogonal
#print axioms Composition.obstruction
#print axioms Composition.uniform_gap
#print axioms Composition.blocks
end Composition
