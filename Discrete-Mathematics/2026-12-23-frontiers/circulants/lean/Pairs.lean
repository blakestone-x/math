import MixedPair
import Rows

namespace Lewis
open Finset

def high (p : J → ℕ) (i : I) (y : J → ℤ) : V p :=
  fun j => ((node i (prev j) * y (prev j) : ℤ) : ZMod (p j))

theorem ordinary (x : ℕ) (hx : 10^25 ≤ x) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ 10^20*x < p j ∧ p j ≤ (10^20+1)*x)
    (H : ℤ) (hh : (10^20+10^11)*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (m : ℤ) (z : V p) :
    ∃ a b : J → ℤ, (∀ j, |a j| ≤ H) ∧ (∀ j, |b j| ≤ H) ∧
      R (base p) ∣ m - (hor (base p) a + hor (base p) b) ∧
      high p i a + high p k b = z := by
  choose A B E hsol using fun j s => digit x hx p hp H hh i k h j s (z (nextJ j))
  obtain ⟨e,he⟩ := closeCycle 0 (fun j u => E j (inc m j u)) (E 0 m) (by intro; rfl)
  let s := fun j => inc m j (e (prev j))
  let a := fun j => A j (s j)
  let b := fun j => B j (s j)
  refine ⟨a,b,fun j => (hsol j _).1,fun j => (hsol j _).2.1,?_,?_⟩
  · have ht := telescope (base p) (fun j => a j + b j) e m (by
      intro j
      rw [he j]
      exact (hsol j (s j)).2.2.1)
    simpa only [hor,mul_add,sum_add_distrib] using ht
  · funext j
    obtain ⟨l,rfl⟩ : ∃ l, j = nextJ l := ⟨prev j,(np j).symm⟩
    simp only [Pi.add_apply,high,pn]
    rw [← Int.cast_add]
    exact (hsol l (s l)).2.2.2

def Axis (p : J → ℕ) (S : ArrayS p) :=
  ∀ j, ∀ u : ℤ, ∀ z : ZMod (p j), ∃ a ∈ S j, ∃ b ∈ S j,
    (a.1-b.1-u) % base p j = 0 ∧ a.2-b.2 = z

theorem same (p : J → ℕ) (S : ArrayS p) (hs : Axis p S)
    (m : ℤ) (z : V p) :
    ∃ a b : W p, (∀ j, a j ∈ S j) ∧ (∀ j, b j ∈ S j) ∧
      R (base p) ∣ m - (hor (base p) (fun j => (a j).1) - hor (base p) (fun j => (b j).1)) ∧
      ∀ j, (a j).2 - (b j).2 = z j := by
  have aux (j : J) (u : ℤ) : ∃ (a b : ℤ × ZMod (p j)) (e : ℤ),
      a ∈ S j ∧ b ∈ S j ∧ u = a.1-b.1 + base p j*e ∧ a.2-b.2 = z j := by
    obtain ⟨a,ha,b,hb,he,h⟩ := hs j u (z j)
    obtain ⟨t,ht⟩ := Int.dvd_iff_emod_eq_zero.mpr he
    exact ⟨a,b,-t,ha,hb,by linear_combination -ht,h⟩
  choose A B E hsol using aux
  obtain ⟨e,he⟩ := closeCycle 0 (fun j u => E j (inc m j u)) (E 0 m) (by intro; rfl)
  let s := fun j => inc m j (e (prev j))
  refine ⟨fun j => A j (s j), fun j => B j (s j),
    fun j => (hsol j _).1,fun j => (hsol j _).2.1,?_, fun j => (hsol j _).2.2.2⟩
  have ht := telescope (base p) (fun j => (A j (s j)).1 - (B j (s j)).1) e m (by
    intro j
    rw [he j]
    exact (hsol j (s j)).2.2.1)
  simpa only [hor,mul_sub,sum_sub_distrib] using ht

#print axioms ordinary
#print axioms same
end Lewis
