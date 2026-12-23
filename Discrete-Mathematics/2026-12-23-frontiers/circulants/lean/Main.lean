import Bound
import Cluster
import Cyclic
import Graph

/-! Arbitrarily large degrees with CC(d,2) > (2/5) d². In particular
the asymptotic coefficient cannot be the 3/8 suggested by Lewis. -/
namespace Lewis
open Finset

theorem cyc (x : ℕ) (hx : 10000 ≤ x) (p : J → ℕ)
    (hinj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ 10^20*x < p i ∧ p i ≤ (10^20+1)*x) :
    IsAddCyclic (Plane p) := by
  have h := cyclic x hx p hinj hp
  have hn : N p = 130 * ∏ j, (p j - 1) := by rw [N]
  rw [← hn] at h
  exact h

theorem above_two_fifths (D : ℕ) :
    ∃ n d : ℕ, D ≤ d ∧ 2*d^2 < 5*n ∧ ExactTwo n d := by
  obtain ⟨x,p,hx,hinj,hp⟩ := cluster 19 (10^20) (max D (10^25)) (by decide) (by decide)
  obtain ⟨hd,hx⟩ := max_le_iff.mp hx
  have h0 (j : J) : 0 < p j := (hp j).1.pos
  have h1 : 0 < N p := by
    rw [N]
    apply Nat.mul_pos (by decide)
    exact prod_pos (fun j _ => by have := (hp j).1.two_le; omega)
  let : NeZero (N p) := ⟨h1.ne'⟩
  let : ∀ j, NeZero (p j) := fun j => ⟨(h0 j).ne'⟩
  let : IsAddCyclic (Plane p) := cyc x (le_trans (by decide : 10000 ≤ 10^25) hx) p hinj hp
  obtain ⟨S,hcard,hs,hc⟩ := build x hx p hp
  have size : Fintype.card (Plane p) = (130 * ∏ j, (p j - 1)) * ∏ j, p j := by
    rw [Fintype.card_prod, ZMod.card, Fintype.card_pi]
    simp only [ZMod.card]; rw [N]
  obtain ⟨n,d,hle,hgt,hex⟩ := graph x (le_trans (by decide : 10 ≤ 10^25) hx) S hs hc
    (by rw [size]; exact compare x hx p hp _ hcard)
  exact ⟨n,d,hd.trans hle,hgt,hex⟩

theorem beyond_three_eighths (D : ℕ) :
    ∃ n d : ℕ, D ≤ d ∧ 3*d^2 < 8*n ∧ ExactTwo n d := by
  obtain ⟨n,d,hd,hn,h⟩ := above_two_fifths D
  exact ⟨n,d,hd,by omega,h⟩

#print axioms above_two_fifths
#print axioms beyond_three_eighths
end Lewis
