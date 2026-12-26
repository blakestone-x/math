import Mathlib.Algebra.Field.Basic

/-! The scalar inverse steps of Section 3 over an arbitrary field.
All response equalities are written with denominators cleared.
The analytic and graph inputs are explicit hypotheses. -/
namespace Response

variable {K : Type*} [Field K]

/-- A known nonzero path weight makes elimination reversible. -/
theorem peel {w p x y : K} (hw : w ≠ 0) (hx : p - x ≠ 0) (hy : p - y ≠ 0)
    (h : w / (p - x) = w / (p - y)) : x = y := by
  have eqn := (div_eq_div_iff hx hy).mp h
  exact (sub_right_inj.mp (mul_left_cancel₀ hw eqn)).symm

/-- Two readings recover both the squared magnitude and the diagonal.
The conclusion explicitly includes the zero-edge exception. -/
theorem terminal {w v d e a b h k : K} (hab : a ≠ b)
    (ha : h * (d + a) = w) (hb : k * (d + b) = w)
    (ha' : h * (e + a) = v) (hb' : k * (e + b) = v) :
    w = v ∧ (w = 0 ∨ d = e) := by
  by_cases heq : h = k
  · subst k
    have ht : h = 0 := by
      by_contra nz
      have := mul_left_cancel₀ nz (ha.trans hb.symm)
      exact hab (add_left_cancel this)
    rw [ht, zero_mul] at ha ha'
    exact ⟨ha.symm.trans ha', Or.inl ha.symm⟩
  · have ha'' : h * (d - e) = w - v := by
      rw [← add_sub_add_right_eq_sub d e a, mul_sub, ha, ha']
    have hb'' : k * (d - e) = w - v := by
      rw [← add_sub_add_right_eq_sub d e b, mul_sub, hb, hb']
    have hd : d = e := by
      by_contra hne
      exact heq (mul_right_cancel₀ (sub_ne_zero.mpr hne) (ha''.trans hb''.symm))
    subst e
    exact ⟨ha.symm.trans ha', Or.inr rfl⟩

/-- D = p*q, N = q*c₁²+p*c₂², c = 2*c₁*c₂. -/
def fork (D N c h x : K) : Prop :=
  h * (D - x * x) = N - c * x

/-- If two different off-diagonals give the same reading, their sum
times the reading must equal the cross coefficient. -/
theorem fork_identity {D N c h x y : K} (ne : x ≠ y)
    (hx : fork D N c h x) (hy : fork D N c h y) :
    h * (x + y) = c := by
  apply mul_right_cancel₀ (sub_ne_zero.mpr ne)
  calc
    h * (x + y) * (x - y)
        = h * (x * x - y * y) := by rw [mul_assoc, mul_self_sub_mul_self]
    _ = h * ((D - y * y) - (D - x * x)) := by rw [sub_sub_sub_cancel_left]
    _ = (N - c * y) - (N - c * x) := by rw [mul_sub, hy, hx]
    _ = c * (x - y) := by rw [sub_sub_sub_cancel_left, mul_sub]

/-- Equal candidate sums at two settings and distinct true gains exclude
a collision at both settings. This covers a fixed missing edge and also
the two effective couplings w ± η(z) from a chorded cycle. -/
theorem two_profiles {D₁ D₂ N₁ N₂ c h k x y u v : K}
    (cross : c ≠ 0) (different : h ≠ k) (sum : x + y = u + v)
    (hx : fork D₁ N₁ c h x) (hy : fork D₁ N₁ c h y)
    (ku : fork D₂ N₂ c k u) (kv : fork D₂ N₂ c k v) :
    x = y ∨ u = v := by
  by_cases xy : x = y
  · exact Or.inl xy
  right
  by_contra uv
  have first := fork_identity xy hx hy
  have second := fork_identity uv ku kv
  rw [← sum] at second
  have nz : x + y ≠ 0 := by
    intro eqn
    rw [eqn, mul_zero] at first
    exact cross first.symm
  exact different (mul_right_cancel₀ nz (first.trans second.symm))

theorem same_layer_unique {D₁ D₂ N₁ N₂ c h k x y : K}
    (cross : c ≠ 0) (different : h ≠ k)
    (hx : fork D₁ N₁ c h x) (hy : fork D₁ N₁ c h y)
    (kx : fork D₂ N₂ c k x) (ky : fork D₂ N₂ c k y) :
    x = y :=
  (two_profiles cross different rfl hx hy kx ky).elim id id

theorem chorded_cycle_separation {D₁ D₂ N₁ N₂ c h k w a b : K}
    (cross : c ≠ 0) (different : h ≠ k)
    (da : w + a ≠ w - a) (db : w + b ≠ w - b)
    (ha : fork D₁ N₁ c h (w + a)) (kb : fork D₂ N₂ c k (w + b)) :
    ¬ (fork D₁ N₁ c h (w - a) ∧ fork D₂ N₂ c k (w - b)) := by
  rintro ⟨ha', kb'⟩
  have s : w + a + (w - a) = w + b + (w - b) := by
    rw [add_add_sub_cancel, add_add_sub_cancel]
  exact (two_profiles cross different s ha ha' kb kb').elim da db

#print axioms peel
#print axioms terminal
#print axioms fork_identity
#print axioms two_profiles
#print axioms same_layer_unique
#print axioms chorded_cycle_separation
end Response
