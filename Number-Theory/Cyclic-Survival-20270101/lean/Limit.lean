import Refinement

/-!
# Geometric convergence of the two joint residue fractions

All inequalities are cross-multiplied in the integers. The deviation of any
coordinate of the five-cycle walk obeys a Fibonacci-type recurrence. We bound
its growth by 13/8 since 8² + 8·13 ≤ 13². Dividing the walk by 2 per step
therefore gives a geometric factor 13/16.
-/

namespace MirrorRefinement

def Band (x e : Int) : Prop := -e ≤ x ∧ x ≤ e

theorem scale {x e k : Int} (h : Band x e) (hk : 0 ≤ k) :
    Band (k*x) (k*e) := by
  have hm := Int.mul_le_mul_of_nonneg_left h.1 hk
  rw [Int.mul_neg] at hm
  exact ⟨hm, Int.mul_le_mul_of_nonneg_left h.2 hk⟩

theorem walk_mass (n : Nat) :
    (state n).a + 2*(state n).b + 2*(state n).c = 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [state, step, Int.pow_succ]
    omega

theorem coordinates (n : Nat) :
    (0 ≤ (state n).a ∧ (state n).a ≤ 2^n) ∧
    (0 ≤ (state n).b ∧ (state n).b ≤ 2^n) ∧
    (0 ≤ (state n).c ∧ (state n).c ≤ 2^n) := by
  by_cases h : 2 ≤ n
  · have := walk_mass n
    have := state_positive n h
    omega
  · have : n = 0 ∨ n = 1 := by omega
    rcases this with rfl | rfl <;> decide

def deviation (f : Triple → Int) (n : Nat) : Int :=
  5 * f (state n) - 2^n

def FibonacciLaw (d : Nat → Int) : Prop :=
  ∀ n, d (n+2) = d n - d (n+1)

theorem three_laws :
    FibonacciLaw (deviation Triple.a) ∧
    FibonacciLaw (deviation Triple.b) ∧
    FibonacciLaw (deviation Triple.c) := by
  unfold FibonacciLaw
  refine ⟨?_,?_,?_⟩ <;> intro n <;>
    have ht := walk_mass n <;>
    simp only [deviation, state, step, Int.pow_succ] <;> omega

theorem grow (d : Nat → Int) (rec : FibonacciLaw d)
    (h₀ : Band (d 0) 4) (h₁ : Band (8*d 1) 52) (n : Nat) :
    Band (8^n*d n) (4*13^n) := by
  let P (m : Nat) := Band (8^m*d m) (4*13^m)
  suffices P n ∧ P (n+1) from this.1
  induction n with
  | zero => simpa [P] using And.intro h₀ h₁
  | succ n ih =>
    refine ⟨ih.2,?_⟩
    have hx : (8 : Int)^(n+2)*d (n+2) =
        64*(8^n*d n)-8*(8^(n+1)*d (n+1)) := by
      rw [rec n]
      simp only [Int.pow_succ]
      grind
    have hpow : 0 ≤ (13 : Int)^n := Int.pow_nonneg (by decide)
    change Band (8^(n+2)*d (n+2)) (4*13^(n+2))
    rw [hx]
    unfold P Band at ih
    unfold Band
    rw [Int.pow_succ (13 : Int), Int.pow_succ (13 : Int)]
    rw [Int.pow_succ (13 : Int)] at ih
    omega

theorem walk_bounds (n : Nat) :
    Band (8^n*(5*(state n).a-2^n)) (4*13^n) ∧
    Band (8^n*(5*(state n).b-2^n)) (4*13^n) ∧
    Band (8^n*(5*(state n).c-2^n)) (4*13^n) := by
  obtain ⟨a,b,c⟩ := three_laws
  exact ⟨grow _ a (by unfold Band; decide) (by unfold Band; decide) n, grow _ b (by unfold Band; decide) (by unfold Band; decide) n,
    grow _ c (by unfold Band; decide) (by unfold Band; decide) n⟩

theorem pair_bound {s t e x y : Int}
    (hx : Band (s*(5*x-t)) e) (hy : Band (s*(5*y-t)) e)
    (yrange : 0 ≤ y ∧ y ≤ t) :
    Band (s*(25*(x*y)-t*t)) (6*(t*e)) := by
  have ht : 0 ≤ t := by omega
  have he : 0 ≤ e := by unfold Band at hx; omega
  have h1 := scale hx yrange.1
  have h2 := scale hy ht
  have h3 := Int.mul_le_mul_of_nonneg_right yrange.2 he
  rw [show s*(25*(x*y)-t*t) = 5*(y*(s*(5*x-t)))+t*(s*(5*y-t)) by grind]
  unfold Band at h1 h2 ⊢
  omega


theorem poly_bounds {s t e : Int} (u : Triple)
    (ha : Band (s*(5*u.a-t)) e) (hb : Band (s*(5*u.b-t)) e)
    (hc : Band (s*(5*u.c-t)) e)
    (ra : 0 ≤ u.a ∧ u.a ≤ t) (rb : 0 ≤ u.b ∧ u.b ≤ t)
    (rc : 0 ≤ u.c ∧ u.c ≤ t) :
    Band (s*(25*poly1 u-16*(t*t))) (96*(t*e)) ∧
    Band (s*(25*poly3 u-16*(t*t))) (96*(t*e)) := by
  have aa := pair_bound ha ha ra
  have ab := pair_bound ha hb rb
  have ac := pair_bound ha hc rc
  have bb := pair_bound hb hb rb
  have bc := pair_bound hb hc rc
  have cc := pair_bound hc hc rc
  let z := fun x y : Int => s*(25*(x*y)-t*t)
  have p1 : s*(25*poly1 u-16*(t*t)) =
      4*(z u.a u.b + 2*z u.b u.c + z u.c u.c) := by
    unfold z poly1
    grind
  have p3 : s*(25*poly3 u-16*(t*t)) =
      2*(z u.a u.b + 2*z u.b u.c + z u.c u.c +
         z u.a u.a + z u.a u.c + 2*z u.b u.b) := by
    unfold z poly3
    grind
  rw [p1,p3]
  unfold z
  unfold Band at aa ab ac bb bc cc ⊢
  omega

def denominator (h : Nat) : Int := 2^(3*h-1)

theorem denom_succ (n : Nat) :
    denominator (n+1) = 4*((2 : Int)^n*(2^n*2^n)) := by
  unfold denominator
  rw [show 3*(n+1)-1 = 2+(n+(n+n)) by omega,
    Int.pow_add, Int.pow_add, Int.pow_add]
  rfl

theorem factor (n : Nat) : (16 : Int)^n = 8^n * 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Int.pow_succ, ih]; grind

/-- Cross-multiplied bound for the absolute error in Q(h)/2^(3h-1):
(96/25) · (13/16)^(h-1). -/
def Geometric (h : Nat) (q : Int) : Prop :=
  Band (16^(h-1)*(25*q-4*denominator h)) (96*13^(h-1)*denominator h)

theorem convert_bound (n : Nat) (p : Int)
    (hb : Band (8^n*(25*p-16*((2 : Int)^n*2^n))) (96*(2^n*(4*13^n)))) :
    Geometric (n+1) (2^n*p) := by
  have hpow : 0 ≤ (2 : Int)^n := Int.pow_nonneg (by decide)
  have h := scale hb (Int.mul_nonneg hpow hpow)
  unfold Geometric
  rw [Nat.add_sub_cancel, denom_succ, factor]
  have change_band : ∀ {x y e f : Int}, Band x e → x = y → e = f → Band y f :=
    fun h hx he => hx ▸ he ▸ h
  apply change_band h <;> grind

theorem geometric_bounds (h : Nat) (hh : 1 ≤ h) :
    Geometric h (Q1 h) ∧ Geometric h (Q3 h) := by
  cases h with
  | zero => omega
  | succ n =>
    obtain ⟨a,b,c⟩ := walk_bounds n
    obtain ⟨ra,rb,rc⟩ := coordinates n
    obtain ⟨p,q⟩ := poly_bounds (state n) a b c ra rb rc
    rw [evaluate_Q1, evaluate_Q3]
    exact ⟨convert_bound n _ p, convert_bound n _ q⟩

/-- Linear minorant for (16/13)^n. -/
theorem linear_minorant (n : Nat) :
    ((n : Int)+5)*13^n ≤ 5*16^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have extra : 0 ≤ (n : Int)*13^n :=
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.pow_nonneg (by decide))
    have pow : 0 ≤ (13 : Int)^n := Int.pow_nonneg (by decide)
    rw [Int.natCast_succ, Int.pow_succ, Int.pow_succ]
    rw [Int.add_mul] at ih
    rw [Int.add_mul, Int.add_mul, ← Int.mul_assoc, ← Int.mul_assoc, ← Int.mul_assoc]
    omega

/-- Error < 1/k, after multiplication by 25·k·2^(3h-1). -/
def Within (k h : Nat) (q : Int) : Prop :=
  -(25*denominator h) < (k : Int)*(25*q-4*denominator h) ∧
    (k : Int)*(25*q-4*denominator h) < 25*denominator h

theorem small_error (k h : Nat) (q : Int) (hh : 20*k+1 ≤ h) (hg : Geometric h q) :
    Within k h q := by
  let n := h-1
  have h₁ : (96 : Int)*k < 5*((n : Int)+5) := by unfold n; omega
  have h₂ := Int.mul_lt_mul_of_pos_right h₁
    (show 0 < (13 : Int)^n from Int.pow_pos (by decide))
  have h₃ := linear_minorant n
  have h₄ : (k : Int)*(96*13^n) < 25*16^n := by
    rw [Int.mul_assoc, Int.mul_assoc (5 : Int)] at h₂
    rw [Int.mul_left_comm]
    omega
  have hd : 0 < denominator h := Int.pow_pos (by decide)
  have hl := Int.mul_lt_mul_of_pos_right h₄ hd
  have hb := scale hg (Int.natCast_nonneg k)
  change Band ((k : Int)*(16^n*(25*q-4*denominator h)))
    ((k : Int)*(96*13^n*denominator h)) at hb
  rw [Int.mul_left_comm, ← Int.mul_assoc (k : Int) (96*13^n)] at hb
  have hp : 0 ≤ (16 : Int)^n := Int.pow_nonneg (by decide)
  rw [Int.mul_comm (25 : Int), Int.mul_assoc ((16 : Int)^n)] at hl
  unfold Band at hb
  constructor
  · apply Int.lt_of_mul_lt_mul_left _ hp
    rw [Int.mul_neg]
    omega
  · apply Int.lt_of_mul_lt_mul_left _ hp
    omega

/-- For every positive k and every h ≥ 20k+1, both fractions differ
from 4/25 by less than 1/k. -/
theorem joint_limit (k h : Nat) (hh : 20*k+1 ≤ h) :
    Within k h (Q1 h) ∧ Within k h (Q3 h) := by
  obtain ⟨a,b⟩ := geometric_bounds h (by omega)
  exact ⟨small_error k h _ hh a, small_error k h _ hh b⟩

end MirrorRefinement
