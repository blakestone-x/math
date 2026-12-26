/-
  Contiguous block lower bound for the Derrida–Retaux recursion.
  The function f lists nonnegative integer leaf values, left to right.
  All heights, arities and block sizes are variables.
-/
import Std

namespace DualBlock

def pref (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => pref f n + f n

def step (m : Nat) (f : Nat → Nat) (j : Nat) : Nat :=
  pref (fun i => f (j * m + i)) m - 1

def level (m : Nat) (f : Nat → Nat) : Nat → Nat → Nat
  | 0 => f
  | n + 1 => step m (level m f n)

theorem pref_mono (f : Nat → Nat) {n q : Nat} (h : n ≤ q) :
    pref f n ≤ pref f q := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => rw [pref]; omega

theorem pref_add (f : Nat → Nat) (x y : Nat) :
    pref f (x + y) = pref f x + pref (fun i => f (x+i)) y := by
  induction y with
  | zero => simp [pref]
  | succ y ih => rw [Nat.add_succ, pref, pref.eq_2 _ y, ih, Nat.add_assoc]

theorem prefix_to_parents (f : Nat → Nat) (m q : Nat) :
    pref f (q*m) ≤ pref (step m f) q + q := by
  induction q with
  | zero => simp [pref]
  | succ q ih =>
    rw [Nat.succ_mul, pref_add, pref.eq_2 _ q]
    unfold step at *
    omega

theorem ceil_data {m r u : Nat} (hm : 2 ≤ m) (hr : r ≤ u*m) :
    ∃ q, q ≤ u ∧ r ≤ q*m ∧ q*m ≤ r+(m-1) := by
  let q := (r+(m-1))/m
  have hp : 0 < m := by omega
  have hup : q < u+1 := by
    apply (Nat.div_lt_iff_lt_mul hp).mpr
    rw [Nat.succ_mul]
    omega
  have hlo := Nat.div_mul_le_self (r+(m-1)) m
  have hrem := Nat.mod_lt (r+(m-1)) hp
  have heq := Nat.mod_add_div (r+(m-1)) m
  rw [Nat.mul_comm m] at heq
  exact ⟨q, by omega, by unfold q; omega, hlo⟩

/-- Every level pays exactly one unit at each occupied ancestor at most.
    Multiplication by m−1 clears the geometric-series denominator. -/
theorem root_estimate (f : Nat → Nat) {m d r : Nat}
    (hm : 2 ≤ m) (hr : r ≤ m^d) :
    (m-1) * pref f r ≤ (m-1) * (level m f d 0 + d) + r := by
  induction d generalizing f r with
  | zero =>
    simp only [Nat.pow_zero] at hr
    have h := pref_mono f hr
    simp [pref] at h
    simp only [level, Nat.add_zero]
    exact Nat.le_trans (Nat.mul_le_mul_left _ h) (Nat.le_add_right _ _)
  | succ d ih =>
    rw [Nat.pow_succ] at hr
    obtain ⟨q,hq,hrq,he⟩ := ceil_data hm hr
    have hx := pref_mono f hrq
    have hy := prefix_to_parents f m q
    have hz := Nat.mul_le_mul_left (m-1) (Nat.le_trans hx hy)
    rw [Nat.mul_add] at hz
    have hi := ih (step m f) hq
    have hs : level m f (d+1) = level m (step m f) d := by
      clear hr hx hy hz hi ih hq
      induction d with
      | zero => rfl
      | succ d hd => rw [level, hd, ← level]
    rw [hs, ← Nat.add_assoc, Nat.mul_add _ _ 1, Nat.mul_one]
    have ha : (m-1)*q + q = q*m := by
      rw [Nat.mul_comm (m-1), ← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega : 1 ≤ m)]
    omega

theorem shifted_level (m d s : Nat) (f : Nat → Nat) :
    level m (fun i => f (s * m^d + i)) d 0 = level m f d s := by
  suffices h : ∀ x y : Nat,
      level m (fun i => f (x * m^d + i)) d y = level m f d (x+y) from by
    simpa using h s 0
  induction d with
  | zero => simp [level]
  | succ d ih =>
    intro x y
    rw [level, level]
    unfold step
    congr 2
    funext i
    rw [Nat.pow_succ, Nat.mul_comm (m^d) m, ← Nat.mul_assoc, ih,
        Nat.add_mul, Nat.add_assoc]

theorem level_add (m d e : Nat) (f : Nat → Nat) :
    level m f (d+e) = level m (level m f d) e := by
  induction e with
  | zero => rfl
  | succ e ih => rw [Nat.add_succ, level, ih, ← level]

theorem descendant (f : Nat → Nat) {m e s : Nat} (hm : 2 ≤ m) (hs : s < m^e) :
    f s ≤ level m f e 0 + e := by
  induction e generalizing f s with
  | zero =>
    simp only [Nat.pow_zero] at hs
    have : s = 0 := by omega
    simp [this,level]
  | succ e ih =>
    rw [Nat.pow_succ] at hs
    have hp : 0 < m := by omega
    have hs' := (Nat.div_lt_iff_lt_mul hp).mpr hs
    have h := ih (step m f) hs'
    have hpre := @pref_mono (fun i => f ((s/m)*m+i)) (s%m+1) m
      (Nat.succ_le_of_lt (Nat.mod_lt s hp))
    rw [pref.eq_2 _ (s%m), Nat.mul_comm (s/m), Nat.add_comm (m*(s/m)),
        Nat.mod_add_div] at hpre
    rw [Nat.add_comm e 1,level_add]
    change f s ≤ level m (step m f) e 0 + (1+e)
    unfold step at h ⊢
    rw [Nat.mul_comm m (s/m)] at hpre
    omega

/-- Any one aligned block of r sufficiently large leaves causes survival.
    The proof includes partial last groups, arbitrary placement of the block,
    and all remaining generations between that block and the final root. -/
theorem survives {m d e r s k : Nat} (f : Nat → Nat) (hm : 2 ≤ m)
    (hr : r ≤ m^d) (hs : s < m^e)
    (hseed : ∀ i, i < r → k ≤ f (s * m^d + i))
    (hcost : (m-1)*(d+e+1) + r ≤ (m-1)*(r*k)) :
    0 < level m f (d+e) 0 := by
  have hp : ∀ n ≤ r, n*k ≤ pref (fun i => f (s * m^d + i)) n := by
    intro n hn
    induction n with
    | zero => simp [pref]
    | succ n ih =>
      rw [Nat.succ_mul,pref]
      exact Nat.add_le_add (ih (by omega)) (hseed n hn)
  have h1 := root_estimate (fun i => f (s * m^d + i)) hm hr
  rw [shifted_level] at h1
  have h2 := Nat.le_trans hcost (Nat.le_trans (Nat.mul_le_mul_left _ (hp r (by omega))) h1)
  have h3 := Nat.le_of_mul_le_mul_left (Nat.le_of_add_le_add_right h2) (by omega)
  have h4 := descendant (level m f d) hm hs
  rw [level_add]
  omega

#print axioms root_estimate
#print axioms survives

end DualBlock
