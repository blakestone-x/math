import Lean

namespace KelvinSpanner

universe u v
variable {A : Type u} {B : Type v}

/-- Quotient coordinate line: every coordinate other than its direction
    is fixed to the current itinerary state. -/
def OnLine (direction : Nat → A) (state : Nat → A → B)
    (j : Nat) (x : A → B) : Prop :=
  ∀ c, c ≠ direction j → x c = state j c

/-- A coordinate that does not change along a consecutive interval
    agrees at its two endpoints. -/
theorem interval_const (state : Nat → A → B) (c : A) (a b : Nat)
    (hab : a ≤ b)
    (h : ∀ i, a ≤ i → i < b → state (i+1) c = state i c) :
    state b c = state a c := by
  induction b generalizing a with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    rfl
  | succ b ih =>
    by_cases ha : a = b+1
    · subst a
      rfl
    · have hab' : a ≤ b := by omega
      have hlast : state (b+1) c = state b c := h b hab' (by omega)
      rw [hlast]
      apply ih a hab'
      intro i hai hib
      exact h i hai (by omega)

variable (direction : Nat → A) (state : Nat → A → B) (n : Nat)

/-- Nonconsecutive quotient lines in an itinerary with distinct changing
directions are disjoint. No algebra or finiteness assumption on symbols
is needed. -/
theorem nonconsecutive_disjoint
    (hd : ∀ i j, i < n → j < n → direction i = direction j → i = j)
    (hs : ∀ i, i < n → ∀ c, c ≠ direction i → state (i+1) c = state i c)
    (hm : ∀ i, i < n → state (i+1) (direction i) ≠ state i (direction i))
    (j k : Nat) (hjk : j+1 < k) (hk : k < n) :
    ¬ ∃ x, OnLine direction state j x ∧ OnLine direction state k x := by
  rintro ⟨x, hxj, hxk⟩
  let c := direction (j+1)
  have hcj : c ≠ direction j := by
    intro heq
    have he := hd (j+1) j (by omega) (by omega) heq
    omega
  have hck : c ≠ direction k := by
    intro heq
    have he := hd (j+1) k (by omega) hk heq
    omega
  have hbefore : state (j+1) c = state j c :=
    hs j (by omega) c hcj
  have hafter : state k c = state (j+2) c := by
    apply interval_const state c (j+2) k (by omega)
    intro i hi hik
    apply hs i (by omega) c
    intro heq
    have he := hd (j+1) i (by omega) (by omega) heq
    omega
  have hsame : state j c = state k c := (hxj c hcj).symm.trans (hxk c hck)
  have hc : state (j+2) c = state (j+1) c :=
    hafter.symm.trans (hsame.symm.trans hbefore.symm)
  exact hm (j+1) (by omega) hc

/-- Two consecutive lines meet at exactly their shared itinerary
endpoint. -/
theorem consecutive_intersection
    (hd : ∀ i j, i < n → j < n → direction i = direction j → i = j)
    (hs : ∀ i, i < n → ∀ c, c ≠ direction i → state (i+1) c = state i c)
    (j : Nat) (hj : j+1 < n) (x : A → B) :
    (OnLine direction state j x ∧ OnLine direction state (j+1) x) ↔
      x = state (j+1) := by
  constructor
  · rintro ⟨hxj, hxnext⟩
    funext c
    by_cases hc : c = direction j
    · have hh : c ≠ direction (j+1) := by
        intro he
        have heq : direction j = direction (j+1) := hc.symm.trans he
        have hn := hd j (j+1) (by omega) hj heq
        omega
      exact hxnext c hh
    · exact (hxj c hc).trans (hs j (by omega) c hc).symm
  · intro hx
    subst x
    constructor
    · intro c hc
      exact hs j (by omega) c hc
    · intro c hc
      rfl

/-- A quotient point cannot belong to three distinct chronological
lines. This is the local degree-two mechanism of the spanner. -/
theorem no_three_lines
    (hd : ∀ i j, i < n → j < n → direction i = direction j → i = j)
    (hs : ∀ i, i < n → ∀ c, c ≠ direction i → state (i+1) c = state i c)
    (hm : ∀ i, i < n → state (i+1) (direction i) ≠ state i (direction i))
    (i j k : Nat) (hij : i < j) (hjk : j < k) (hk : k < n) (x : A → B) :
    ¬ (OnLine direction state i x ∧ OnLine direction state j x ∧
      OnLine direction state k x) := by
  rintro ⟨hi, _, hK⟩
  exact nonconsecutive_disjoint direction state n hd hs hm i k (by omega) hk
    ⟨x, hi, hK⟩

#print axioms interval_const
#print axioms nonconsecutive_disjoint
#print axioms consecutive_intersection
#print axioms no_three_lines

end KelvinSpanner
