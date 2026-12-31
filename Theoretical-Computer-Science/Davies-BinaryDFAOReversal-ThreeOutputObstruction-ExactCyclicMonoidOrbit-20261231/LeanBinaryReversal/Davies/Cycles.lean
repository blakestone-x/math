import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Tactic
open Equiv Equiv.Perm
namespace Davies
set_option linter.unusedSectionVars false
noncomputable section
variable {Q : Type*} [Fintype Q] [DecidableEq Q]
def orbit (b : Perm Q) (x : Q) : Finset Q :=
  Finset.univ.filter (b.SameCycle x)
theorem mem_orbit (b : Perm Q) (x y : Q) : y ∈ orbit b x ↔ b.SameCycle x y := by simp [orbit]
theorem orbit_eq (b : Perm Q) {x y : Q} (h : b.SameCycle x y) : orbit b x = orbit b y := by
  ext z
  simp only [mem_orbit]
  exact ⟨h.symm.trans, h.trans⟩
theorem orbit_cycle (b : Perm Q) (x : Q) : b.IsCycleOn (orbit b x : Set Q) := by
  refine ⟨⟨?_, b.injective.injOn, ?_⟩, ?_⟩
  · intro y hy
    exact (mem_orbit ..).2 ((mem_orbit ..).1 hy).apply_right
  · intro y hy
    exact ⟨b.symm y, (mem_orbit ..).2 ((mem_orbit ..).1 hy).symm_apply_right, b.apply_symm_apply y⟩
  · intro y hy z hz
    exact ((mem_orbit ..).1 hy).symm.trans ((mem_orbit ..).1 hz)
def rep (b : Perm Q) (x : Q) : Q :=
  (Quotient.mk (SameCycle.setoid b) x).out
theorem rep_same (b : Perm Q) (x : Q) : b.SameCycle x (rep b x) := by
  apply Quotient.exact (s := SameCycle.setoid b)
  exact (Quotient.out_eq (Quotient.mk (SameCycle.setoid b) x)).symm
theorem rep_eq (b : Perm Q) {x y : Q} (h : b.SameCycle x y) : rep b x = rep b y :=
  congrArg Quotient.out (Quotient.sound (s := SameCycle.setoid b) h)
def length (b : Perm Q) (x : Q) : ℕ := (orbit b x).card
theorem rank_exists (b : Perm Q) (x : Q) : ∃ n < length b x, (b ^ n) (rep b x) = x :=
  (orbit_cycle b x).exists_pow_eq ((mem_orbit ..).2 (rep_same b x)) ((mem_orbit ..).2 (SameCycle.refl b x))
def rank (b : Perm Q) (x : Q) : ℕ := Nat.find (rank_exists b x)
theorem rank_lt (b : Perm Q) (x : Q) : rank b x < length b x := (Nat.find_spec (rank_exists b x)).1
theorem rank_spec (b : Perm Q) (x : Q) : (b ^ rank b x) (rep b x) = x := (Nat.find_spec (rank_exists b x)).2
theorem length_apply (b : Perm Q) (x : Q) : length b (b x) = length b x :=
  congrArg Finset.card (orbit_eq b (SameCycle.refl b x).apply_right).symm
theorem rank_apply (b : Perm Q) (x : Q) : rank b (b x) = (rank b x + 1) % length b x := by
  have he := rep_eq b (SameCycle.refl b x).apply_right
  have hEq : (b ^ rank b (b x)) (rep b x) = (b ^ (rank b x + 1)) (rep b x) := by
    rw [pow_succ', mul_apply, rank_spec, he, rank_spec]
  have hmod := ((orbit_cycle b x).pow_apply_eq_pow_apply ((mem_orbit ..).2 (rep_same b x))).mp hEq
  change rank b (b x) % length b x = (rank b x + 1) % length b x at hmod
  rw [Nat.mod_eq_of_lt (by rw [← length_apply b x]; exact rank_lt b (b x))] at hmod
  exact hmod
theorem length_ge_two (b : Perm Q) (x : Q) (h : b x ≠ x) : 2 ≤ length b x := by
  have := Finset.one_lt_card.mpr ⟨x, (mem_orbit ..).2 (SameCycle.refl b x), b x,
    (mem_orbit ..).2 (SameCycle.refl b x).apply_right, Ne.symm h⟩
  exact this
def color (b : Perm Q) (x : Q) : ℕ :=
  if length b x % 2 = 0 then rank b x % 2
  else if rank b x = 0 then 2 else (rank b x - 1) % 2
theorem color_lt (b : Perm Q) (x : Q) : color b x < 3 := by
  unfold color
  split <;> try omega
  split <;> omega
theorem color_proper (b : Perm Q) (x : Q) (h : b x ≠ x) : color b x ≠ color b (b x) := by
  have hn := length_ge_two b x h
  have hr := rank_lt b x
  unfold color
  rw [length_apply, rank_apply]
  by_cases he : length b x % 2 = 0
  · rw [if_pos he, if_pos he]
    by_cases ht : rank b x + 1 < length b x
    · rw [Nat.mod_eq_of_lt ht]; omega
    · have heq : rank b x + 1 = length b x := by omega
      rw [heq,Nat.mod_self]; omega
  · rw [if_neg he, if_neg he]
    by_cases ht : rank b x + 1 < length b x
    · rw [Nat.mod_eq_of_lt ht]; split <;> split <;> omega
    · have heq : rank b x + 1 = length b x := by omega
      rw [heq,Nat.mod_self]; split <;> split <;> omega
theorem color_two_successor (b : Perm Q) (x : Q) (h : b x ≠ x) (hc : color b x = 2) :
    color b (b x) = 0 := by
  have hn := length_ge_two b x h
  unfold color at hc ⊢
  rw [length_apply, rank_apply]
  split at hc
  · omega
  · rename_i he
    split at hc
    · rename_i hr
      rw [if_neg he, hr]
      simp [Nat.mod_eq_of_lt (show 1 < length b x by omega)]
    · omega
end
end Davies

#print axioms Davies.orbit
#print axioms Davies.mem_orbit
#print axioms Davies.orbit_eq
#print axioms Davies.orbit_cycle
#print axioms Davies.rep
#print axioms Davies.rep_same
#print axioms Davies.rep_eq
#print axioms Davies.length
#print axioms Davies.rank_exists
#print axioms Davies.rank
#print axioms Davies.rank_lt
#print axioms Davies.rank_spec
#print axioms Davies.length_apply
#print axioms Davies.rank_apply
#print axioms Davies.length_ge_two
#print axioms Davies.color
#print axioms Davies.color_lt
#print axioms Davies.color_proper
#print axioms Davies.color_two_successor
