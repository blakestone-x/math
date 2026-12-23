import Special
import OrdPair
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

/-! Linear carries and cyclic dependency order are separate. -/
namespace Lewis
open Finset

abbrev J := Fin 19
abbrev I := Fin 9
def prev (j : J) : J := ⟨(j.val+18)%19, by omega⟩
def nextJ (j : J) : J := ⟨(j.val+1)%19, by omega⟩
theorem pn : ∀ j : J, prev (nextJ j) = j := by decide
theorem np : ∀ j : J, nextJ (prev j) = j := by decide
def rank (b j : J) := (j.val + 19 - b.val) % 19

-- A deterministic cycle closes if the message at one position is constant.
theorem closeCycle {α : Type} (b : J) (F : J → α → α)
    (q : α) (h : ∀ a, F b a = q) :
    ∃ out : J → α, ∀ j, out j = F j (out (prev j)) := by
  let t : ℕ → J → α := Nat.rec (fun _ => q) (fun _ g j => F j (g (prev j)))
  have hr : ∀ i j : J, j ≠ i → rank i (prev j) + 1 = rank i j := by decide
  refine ⟨fun j => t (rank b j + 1) j, ?_⟩
  intro j
  change F j (t (rank b j) (prev j)) = _
  by_cases hj : j = b
  · subst j; rw [h,h]
  · dsimp only; rw [hr b j hj]

def R (r : J → ℤ) := ∏ j, r j
def rad (r : J → ℤ) (n : ℕ) := r ⟨n%19,by omega⟩
def place (r : J → ℤ) (n : ℕ) := ∏ k ∈ range n, rad r k
def hor (r a : J → ℤ) := ∑ j, place r j.val * a j
def inc (m : ℤ) (j : J) (u : ℤ) := if j.val = 0 then m else u

theorem telescope (r a e : J → ℤ) (m : ℤ)
    (h : ∀ j, inc m j (e (prev j)) = a j + r j * e j) :
    R r ∣ m - hor r a := by
  let t : ℕ → ℤ := fun n => if n = 0 then m else e ⟨(n-1)%19,by omega⟩
  have ht (j : J) : t j.val = inc m j (e (prev j)) := by
    unfold t inc
    split
    · rfl
    · congr 1; apply Fin.ext; simp only [prev]; omega
  have hs (j : J) : t (j.val+1) = e j := by
    simp [t, Nat.mod_eq_of_lt j.isLt]
  have hw (j : J) : place r (j.val+1) = place r j.val * r j := by
    simp [place,prod_range_succ,rad,Nat.mod_eq_of_lt j.isLt]
  have h19 : place r 19 = R r := by
    unfold place R
    rw [← Fin.prod_univ_eq_prod_range]
    apply prod_congr rfl
    intro j _
    simp [rad,Nat.mod_eq_of_lt j.isLt]
  have H : hor r a = m - R r * t 19 := by
    let v := fun n => place r n * t n
    calc
      _ = ∑ j : J, (v j.val - v (j.val+1)) := by
        apply sum_congr rfl
        intro j _
        unfold v
        rw [ht, hs, hw, h j]; ring
      _ = v 0 - v 19 := by
        rw [Fin.sum_univ_eq_sum_range (fun n => v n - v (n+1)) 19]
        exact sum_range_sub' v 19
      _ = _ := by simp [v,h19,show place r 0 = 1 by simp [place],t]
  exact ⟨t 19, by rw [H]; ring⟩

theorem digits (r : J → ℤ) (pos : ∀ j, 0 < r j) (m : ℤ) :
    ∃ a : J → ℤ, (∀ j, 0 ≤ a j ∧ a j < r j) ∧ R r ∣ m - hor r a := by
  obtain ⟨e,he⟩ := closeCycle 0 (fun j u => inc m j u / r j) (m / r 0) (by intro; rfl)
  refine ⟨fun j => inc m j (e (prev j)) % r j,
    fun j => ⟨Int.emod_nonneg _ (pos j).ne', Int.emod_lt_of_pos _ (pos j)⟩,
    telescope r _ e m ?_⟩
  intro j
  rw [he j]
  exact (Int.emod_add_mul_ediv _ _).symm

end Lewis
