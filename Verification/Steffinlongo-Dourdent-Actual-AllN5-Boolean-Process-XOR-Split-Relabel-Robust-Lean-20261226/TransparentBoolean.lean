import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Bitwise
import Mathlib.Tactic

namespace TransparentBoolean
abbrev State (n : ℕ) := Fin n → Bool
abbrev Ops (n : ℕ) := Fin n → Bool → Bool
def code {n : ℕ} (a : State n) : ℕ :=
  ∑ i : Fin n, if a i then 2^i.val else 0
def mask (i : Fin 5) : ℕ :=
  #[0x1615,0x7f4f,0x4c0d,0xfcff,0x000c][i]
def deleteBit (a : ℕ) (i : Fin 5) : ℕ :=
  (a % 2^i.val) + (a / 2^(i.val+1)) * 2^i.val
def base (a : State 5) (i : Fin 5) : Bool :=
  (mask i).testBit (deleteBit (code a) i)
abbrev fixed {n : ℕ} (w : State n → State n) (F : Ops n) (a : State n) : Prop :=
  ∀ i, a i = F i (w a i)
abbrev logicallyConsistent {n : ℕ} (w : State n → State n) : Prop :=
  ∀ F : Ops n, ∃! a : State n, fixed w F a
abbrev robust {n : ℕ} (w : State n → State n) : Prop :=
  ∀ i : Fin n, ∀ v : Bool, ∃ a b : State n,
    a i ≠ b i ∧ (∀ j ≠ i, a j = b j) ∧
    w a i = v ∧ w b i = v ∧ w a ≠ w b

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem base_robust : robust base := by
  decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem base_pairs : ∀ a b : State 5, a ≠ b → ∃ i : Fin 5, a i ≠ b i ∧ base a i = base b i := by decide

theorem pair_unique (a b : State 5) (F : Ops 5)
    (ha : fixed base F a) (hb : fixed base F b) : a = b := by
  by_contra hne
  obtain ⟨i, h, eq⟩ := base_pairs a b hne
  exact h ((ha i).trans ((congrArg (F i) eq).trans (hb i).symm))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 20000000 in
theorem base_exists : ∀ F : Ops 5, ∃ a : State 5, fixed base F a := by
  decide

theorem base_consistent : logicallyConsistent base := by
  intro F
  obtain ⟨a, ha⟩ := base_exists F
  exact ⟨a, ha, fun b hb => pair_unique b a F hb ha⟩

#print axioms base_robust
#print axioms base_pairs
#print axioms base_exists
#print axioms base_consistent
end TransparentBoolean
