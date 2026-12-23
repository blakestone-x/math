import Radix

namespace Lewis
open Finset
set_option maxHeartbeats 1200000

abbrev ArrayS (p : J → ℕ) := (j : J) → Finset (ℤ × ZMod (p j))
abbrev V (p : J → ℕ) := (j : J) → ZMod (p j)
abbrev W (p : J → ℕ) := (j : J) → ℤ × ZMod (p j)
def base (p : J → ℕ) (j : J) := (p j : ℤ) - 1
def small (t : ℤ) := max (-3) (min 3 t)
def centered (r s : ℤ) := (s + r/2) / r

private theorem normDigit (r d x e : ℤ) (hr : 10 ≤ r) (hd : 0 ≤ d ∧ d < r)
    (hx : 0 ≤ x ∧ x < r) (he : |e| ≤ 3) (b : Prop) [Decidable b] :
    |centered r (d-x+if b then 0 else e)| ≤ 3 ∧
    2*|d-x+e-r*centered r (d-x+if b then 0 else e)| ≤ r+8 := by
  have aux (s : ℤ) (hs : -r-3 ≤ s ∧ s ≤ r+3) :
      |centered r s| ≤ 3 ∧ 2*|s-r*centered r s| ≤ r+1 := by
    unfold centered
    have h1 : -3 ≤ (s+r/2)/r := (Int.le_ediv_iff_mul_le (by omega)).mpr (by linarith [show 0 ≤ r/2 by omega])
    have h2 : (s+r/2)/r < 4 := (Int.ediv_lt_iff_lt_mul (by omega)).mpr (by omega)
    have := Int.emod_add_mul_ediv (s+r/2) r
    have := Int.emod_nonneg (s+r/2) (by omega : r ≠ 0)
    have := Int.emod_lt_of_pos (s+r/2) (by omega : 0 < r)
    rw [abs_le] at *
    simp only [abs_eq_max_neg]
    omega
  rw [abs_le] at he
  split
  · have h := aux (d-x+0) (by omega)
    simp only [abs_eq_max_neg] at *
    omega
  · have h := aux (d-x+e) (by omega)
    exact ⟨h.1,by linarith [h.2]⟩

-- The exponent digit on b is known without the previous ordinary digit.
-- Compute the carry there without its incoming correction. The latter is
-- then absorbed in y_b alone, whose coefficient in the next row vanishes.
theorem mixed (p : J → ℕ) (H : ℤ)
    (hr : ∀ j, 10 ≤ base p j) (hh : ∀ j, base p j+8 ≤ 2*H)
    (S : ArrayS p)
    (hs : ∀ j, ∀ z : ZMod (p j), ∃ x : ℤ, (0 ≤ x ∧ x < base p j) ∧ (x,z) ∈ S j)
    (c : J → ℤ) (hb : ∃ b : J, c (prev b) = 0 ∧ c b = 0) (m : ℤ) (z : V p) :
    ∃ (X : W p) (y : J → ℤ), (∀ j, X j ∈ S j) ∧ (∀ j, |y j| ≤ H) ∧
      R (base p) ∣ m - (hor (base p) (fun j => (X j).1) + hor (base p) y) ∧
      ∀ j, (X j).2 + ((c (prev j)*y (prev j) : ℤ) : ZMod (p j)) = z j := by
  obtain ⟨b,hb',hb⟩ := hb
  let r := base p
  obtain ⟨d,hd,hd'⟩ := digits r (fun j => by have := hr j; unfold r; omega) m
  choose sel hsel using hs
  let Z := fun (j : J) (s : ℤ × ℤ) => z j - ((c (prev j)*s.2 : ℤ) : ZMod (p j))
  let x := fun j s => sel j (Z j s)
  let E := fun j (s : ℤ × ℤ) => inc 0 j (small s.1)
  let A := fun j s => centered (r j) (d j - x j s + if j=b then 0 else E j s)
  let B := fun j s => d j - x j s + E j s - r j*A j s
  let F := fun j s => (A j s,if j=b then (0:ℤ) else B j s)
  obtain ⟨u,hu⟩ := closeCycle b F (centered (r b) (d b - sel b (z b) + 0),0)
    (by intro s; simp [F,A,x,Z,hb'])
  let X : W p := fun j => (x j (u (prev j)), Z j (u (prev j)))
  let y := fun j => B j (u (prev j))
  have bounds (j : J) : |(u j).1| ≤ 3 ∧ 2*|y j| ≤ r j+8 := by
    rw [hu j]
    exact normDigit (r j) (d j) (X j).1 (E j (u (prev j))) (hr j) (hd j)
      (hsel j _).1 (by unfold E inc small; rw [abs_le]; split <;> omega) (j=b)
  refine ⟨X,y,fun j => (hsel j _).2,fun j => by
    have := (bounds j).2
    have h := hh j
    unfold r at *
    omega, ?_, ?_⟩
  · have he := telescope r (fun j => (X j).1 + y j - d j) (fun j => (u j).1) 0 (by
      intro j
      have ht : small (u (prev j)).1 = (u (prev j)).1 := by
        have := abs_le.mp (bounds (prev j)).1
        unfold small; omega
      change inc 0 j (u (prev j)).1 = (X j).1 + y j - d j + r j * (u j).1
      have hA : (u j).1 = A j (u (prev j)) := congrArg Prod.fst (hu j)
      rw [hA]
      simp only [X,y,B,E,ht]
      ring)
    change R r ∣ m - (hor r (fun j => (X j).1) + hor r y)
    convert dvd_add hd' he using 1
    simp only [hor,mul_sub,mul_add,sum_sub_distrib,sum_add_distrib]
    ring
  · intro j
    have hv : c (prev j) * (u (prev j)).2 = c (prev j)*y (prev j) := by
      rw [hu (prev j)]
      by_cases h : prev j = b
      · rw [h,hb]; simp
      · simp [F,y,h]
    change Z j (u (prev j)) + _ = _
    unfold Z
    rw [hv,sub_add_cancel]
#print axioms mixed
end Lewis
