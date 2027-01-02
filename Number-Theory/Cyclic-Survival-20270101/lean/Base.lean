import Rotations

/-!
# From base-B gap words to cyclic signs

The gaps g are a stream of natural numbers. For a k-periodic stream,
starting at index i and reading k gaps gives the rotation at cut i.
The congruence works for any starting index and any finite length.
-/

namespace GapBase

open Rotations

def modulus (B : Int) (m : Nat) : Int := B^(2^m : Nat) + 1

def aligned (g : Nat → Nat) (m : Nat) : Prop := ∀ i, (2^m : Nat) ∣ g i

def repeated (g : Nat → Nat) (k : Nat) : Prop := ∀ i, g (i+k) = g i

def signs (g : Nat → Nat) (m i : Nat) : Int := (-1)^(g i / 2^m)

/-- The actual integer 1 + B^gᵢ + B^(gᵢ+gᵢ₊₁) + ... . -/
def value (B : Int) (g : Nat → Nat) (i : Nat) : Nat → Int
  | 0 => 1
  | n+1 => 1 + B^(g i) * value B g (i+1) n

theorem parity (n : Nat) : (-1 : Int)^n = if n%2 = 1 then -1 else 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Int.pow_succ, ih, Int.mul_neg_one]
    split <;> split <;> omega

theorem signed (g : Nat → Nat) (m : Nat) : IsSigned (signs g m) := by
  intro i
  rw [signs, parity]
  split <;> simp

theorem periodic {g : Nat → Nat} {k : Nat} (hg : repeated g k) (m : Nat) :
    Periodic (signs g m) k := by
  intro i
  simp only [signs, hg i]

theorem has_negative (g : Nat → Nat) (m k : Nat) :
    (∃ i, i < k ∧ signs g m i = -1) ↔ (∃ i, i < k ∧ (g i / 2^m)%2 = 1) := by
  simp [signs, parity]

theorem base_step (B : Int) (m : Nat) :
    B^(2^m : Nat) % modulus B m = (-1) % modulus B m := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  exact ⟨1, by simp [modulus, Int.sub_eq_add_neg]⟩

theorem block (B : Int) (m d : Nat) :
    B^((2^m : Nat)*d) % modulus B m = (-1)^d % modulus B m := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.mul_succ, Int.pow_add, Int.pow_succ (-1 : Int), Int.mul_emod,
        ih, base_step, ← Int.mul_emod]

variable {g : Nat → Nat} {m : Nat}

theorem letter (B : Int) (hg : aligned g m) (i : Nat) :
    B^(g i) % modulus B m = signs g m i % modulus B m := by
  have h := block B m (g i / 2^m)
  rw [Nat.mul_div_cancel' (hg i)] at h
  exact h

/-- Each length-n segment agrees with its signed evaluation. -/
theorem segment (B : Int) (hg : aligned g m) (i n : Nat) :
    value B g i n % modulus B m = raw (signs g m) i n % modulus B m := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    rw [value, raw, Int.add_emod, Int.mul_emod, letter B hg i, ih (i+1),
      ← Int.mul_emod, ← Int.add_emod]

theorem at_cut (B : Int) (hg : aligned g m) (k i : Nat) :
    value B g i k % modulus B m = S (pref (signs g m)) k i % modulus B m := by
  rw [segment B hg, raw_eq_S (signed g m)]

/-- For periodic gaps this checks every cyclic cut. No primality assumption
on the divisor is required. -/
theorem all_cuts (B : Int) (hg : aligned g m) (k : Nat) :
    (∀ i, i < k → ¬ modulus B m ∣ value B g i k) ↔
      Survives (pref (signs g m)) k (modulus B m) := by
  simp only [Survives, Int.dvd_iff_emod_eq_zero, at_cut B hg]

/-- Choose one positive gap for each sign at scale 2^m. -/
def realize (e : Nat → Int) (m i : Nat) : Nat :=
  2^m * (if e i = -1 then 1 else 2)

theorem canonical {e : Nat → Int} {k : Nat} (he : IsSigned e) (hp : Periodic e k)
    (m : Nat) :
    repeated (realize e m) k ∧ aligned (realize e m) m ∧
    (∀ i, 0 < realize e m i) ∧ signs (realize e m) m = e := by
  refine ⟨?_,?_,?_,?_⟩
  · intro i
    simp only [realize, hp i]
  · intro i
    exact ⟨_, rfl⟩
  · intro i
    apply Nat.mul_pos (Nat.pow_pos (by decide))
    split <;> decide
  · funext i
    rw [signs, realize, Nat.mul_div_cancel_left _ (Nat.pow_pos (by decide))]
    rcases he i with hi|hi <;> rw [hi] <;> decide

theorem realizes_survival {e : Nat → Int} {k : Nat} (he : IsSigned e)
    (hp : Periodic e k) (B : Int) (m : Nat) :
    (∀ i, i < k → ¬ modulus B m ∣ value B (realize e m) i k) ↔
      Survives (pref e) k (modulus B m) := by
  obtain ⟨_,ha,_,hs⟩ := canonical he hp m
  rw [all_cuts B ha,hs]

end GapBase
