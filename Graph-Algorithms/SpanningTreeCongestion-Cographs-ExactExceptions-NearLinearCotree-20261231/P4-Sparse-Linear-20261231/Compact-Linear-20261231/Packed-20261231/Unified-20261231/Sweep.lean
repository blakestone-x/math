import Bracket
namespace Compact.Engine
open List Packed
abbrev Runs := List (Nat × RowR)

def downR (x : Input) : Nat → RowR → Runs
| 0,r => [(0,r)]
| j+1,r => (j+1,r)::downR x j (seek x j 4 (2*r.limit-6) (2*r.limit+8))

def rounded (x : Input) : Runs :=
  downR x (firstLevel x) (seek x (firstLevel x) 4 0 6)

def GoodRun (x : Input) (s : Runs) :=
  ∀ p ∈ s, RowOK x p.1 4 p.2

def levelsR : Nat → List Nat
| 0 => [0]
| j+1 => (j+1)::levelsR j

theorem down_ok (x : Input) (_ok : ConnectedRoot x) (j : Nat) (r : RowR) (h : RowOK x j 4 r) :
    GoodRun x (downR x j r) ∧ (downR x j r).map Prod.fst = levelsR j := by
  induction j generalizing r with
  | zero =>
    rw [downR]
    refine ⟨?_,rfl⟩
    intro p m
    rw [mem_singleton] at m
    subst p;exact h
  | succ j ih =>
    obtain ⟨a,b⟩ := ih _ (seek_ok x j 4 _ _ (refineR h.exactness) (by omega))
    rw [downR]
    refine ⟨?_,by rw [map_cons,b];rfl⟩
    intro p m
    rcases mem_cons.mp m with rfl|u
    · exact h
    exact a p u

theorem generated (x : Input) (ok : ConnectedRoot x) :
    GoodRun x (rounded x) ∧ (rounded x).map Prod.fst = levelsR (firstLevel x) :=
  down_ok x ok _ _ (seek_ok _ _ 4 _ _ (startR x ok) (by decide))

def lastR (s : Runs) := ((s.getLast?).getD (0,⟨0,[]⟩)).2

theorem getEnd (x : Input) (j : Nat) (r : RowR) :
    (0,lastR (downR x j r)) ∈ downR x j r := by
  induction j generalizing r with
  | zero => exact .head _
  | succ j ih =>
    rw [downR]
    have e (a : Nat × RowR) (v : RowR) :
        lastR (a::downR x j v) = lastR (downR x j v) := by
      cases j <;> rw [downR] <;> rfl
    rw [e]
    exact mem_cons_of_mem _ (ih _)

theorem optimizerR (x : Input) (ok : ConnectedRoot x) :
    let a := lastR (rounded x)
    yes x a.limit ∧ (∀ i, yes x i → a.limit ≤ i) ∧
      ∃ z, (a.limit,z) ∈ a.trace ∧ z.hits ≠ [] := by
  let a := lastR (rounded x)
  have h : RowOK x 0 4 a := (generated x ok).1 _ (getEnd x _ _)
  have k (i : Nat) : hit x 0 i ↔ yes x i := by
    unfold hit yes;rw [unit_rate,exact_rate]
  exact ⟨(k _).mp h.exactness.high,fun i u => h.exactness.low i ((k i).mpr u),
    _,h.last,(measured_round x 0 _).1.mpr h.exactness.high⟩

def rapid (x : Input) (j : Nat) (z : Report) :=
  z.ticks + z.forks + 1 + if 2^j ≤ bitsR x then z.closed+1 else 0
def steady (x : Input) (j : Nat) (z : Report) :=
  if 2^j ≤ bitsR x then 0 else z.closed+1

theorem unit_cost (x : Input) (j k : Nat) (sizeG : 2^j ≤ vertices x) :
    let z := probeR x j k
    2^j*rapid x j z ≤ (j+2)*(61450*vertices x) ∧
    bitsR x*steady x j z ≤ 5*vertices x := by
  intro z
  obtain ⟨w,t,f,m⟩ : Valid j (portionR x j) (widthQ x) (vertices x) (vertices x) z :=
    (measured_round x j k).2
  have y := decision w (q_fits x).1 (q_fits x).2
  rw [Nat.max_eq_left sizeG,Nat.add_mul,Nat.one_mul,Nat.mul_comm z.forks] at f
  have u := Nat.mul_le_mul_left (2^j) t
  rw [Nat.mul_add,Nat.mul_left_comm _ 2,Nat.mul_left_comm (2^j) 4] at u
  have c : portionR x j ≤ 2^j := Nat.min_le_left _ _
  have r := Nat.mul_le_mul_right z.forks c
  rw [Nat.mul_assoc] at m
  have e : portionR x j * (z.closed+1) ≤ 5*vertices x := by
    rw [Nat.mul_add,Nat.mul_one];omega
  have step : 2*(j*(1280*24*vertices x)) ≤ j*(61450*vertices x) := by
    rw [Nat.mul_left_comm,←Nat.mul_assoc 2];exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by decide))
  unfold rapid steady
  unfold portionR at e
  split
  · next h =>
    rw [Nat.min_eq_left h,Nat.mul_add,Nat.mul_one] at e
    simp only [Nat.mul_add,Nat.mul_one,Nat.add_mul,Nat.mul_zero] at y ⊢
    constructor <;> omega
  · next h =>
    rw [Nat.min_eq_right (by omega),Nat.mul_add,Nat.mul_one] at e
    simp only [Nat.mul_add,Nat.mul_one,Nat.add_mul,Nat.mul_zero] at y ⊢
    constructor <;> omega

end Compact.Engine
#print axioms Compact.Engine.optimizerR
