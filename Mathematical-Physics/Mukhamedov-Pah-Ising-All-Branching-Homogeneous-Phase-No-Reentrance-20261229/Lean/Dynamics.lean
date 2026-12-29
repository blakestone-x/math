import Hyperbolic
namespace Ising

theorem monotone_double_fixed (h:ℝ→ℝ) (hm:StrictMono h) (x:ℝ):
    h (h x)=x ↔ h x=x :=by
  constructor
  · intro he
    rcases lt_trichotomy (h x) x with hh|hh|hh
    · have hlt:=hm hh
      rw [he] at hlt
      linarith
    · exact hh
    · have hlt:=hm hh
      rw [he] at hlt
      linarith
  · intro he; rw [he,he]

theorem odd_decreasing_two_cycle (g:ℝ→ℝ) (ho:∀ x,g (-x)=-g x) (hm:StrictAnti g) (x:ℝ):
    g (g x)=x ↔ g x=-x:=by
  let h (x:ℝ):ℝ:=-g x
  have hs:StrictMono h:=by intro a b hab; exact neg_lt_neg (hm hab)
  have he:h (h x)=g (g x):=by dsimp [h]; rw [ho,neg_neg]
  rw [←he,monotone_double_fixed h hs x]
  dsimp [h]
  constructor <;> intro hh <;> linarith

theorem odd_decreasing_only_fixed_zero (g:ℝ→ℝ) (ho:∀ x,g (-x)=-g x) (hm:StrictAnti g) (x:ℝ):
    g x=x ↔ x=0:=by
  have hz:g 0=0:=by have h:=ho 0; simp at h; linarith
  constructor
  · intro h
    rcases lt_trichotomy x 0 with h'|h'|h'
    · have hh:=hm h'; rw [hz,h] at hh; linarith
    · exact h'
    · have hh:=hm h'; rw [hz,h] at hh; linarith
  · intro h; subst x; exact hz

end Ising

#print axioms Ising.monotone_double_fixed
#print axioms Ising.odd_decreasing_two_cycle
#print axioms Ising.odd_decreasing_only_fixed_zero
