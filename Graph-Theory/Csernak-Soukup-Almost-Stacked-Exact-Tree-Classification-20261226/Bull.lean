import Std

/-! Direct move semantics for the five-vertex bull.
The graph has path a-b-c-d and triangle b-c-e. The finite computations
use kernel reduction only. -/
namespace Bull

structure Board where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving DecidableEq, Repr

def size (x : Board) := x.a + x.b + x.c + x.d + x.e

def children : Board → List Board
  | ⟨a,b,c,d,e⟩ =>
    (if 2 ≤ a then [⟨a-2,b+1,c,d,e⟩] else []) ++
    (if 2 ≤ b then [⟨a+1,b-2,c,d,e⟩, ⟨a,b-2,c+1,d,e⟩, ⟨a,b-2,c,d,e+1⟩] else []) ++
    (if 2 ≤ c then [⟨a,b+1,c-2,d,e⟩, ⟨a,b,c-2,d+1,e⟩, ⟨a,b,c-2,d,e+1⟩] else []) ++
    (if 2 ≤ d then [⟨a,b,c+1,d-2,e⟩] else []) ++
    (if 2 ≤ e then [⟨a,b+1,c,d,e-2⟩, ⟨a,b,c+1,d,e-2⟩] else [])

def clear (x : Board) : Bool := size x == 1
def stacked (x : Board) : Bool :=
  0 < size x && [x.a,x.b,x.c,x.d,x.e].contains (size x)

def almost (x : Board) : Prop :=
  (x.b ≤ 1 ∧ x.c ≤ 1 ∧ x.d ≤ 1 ∧ x.e ≤ 1) ∨
  (x.a ≤ 1 ∧ x.c ≤ 1 ∧ x.d ≤ 1 ∧ x.e ≤ 1) ∨
  (x.a ≤ 1 ∧ x.b ≤ 1 ∧ x.d ≤ 1 ∧ x.e ≤ 1) ∨
  (x.a ≤ 1 ∧ x.b ≤ 1 ∧ x.c ≤ 1 ∧ x.e ≤ 1) ∨
  (x.a ≤ 1 ∧ x.b ≤ 1 ∧ x.c ≤ 1 ∧ x.d ≤ 1)

inductive Wins (p : Board → Bool) : Board → Prop
  | done {x} : p x = true → Wins p x
  | step {x y} : y ∈ children x → Wins p y → Wins p x

def test (p : Board → Bool) : Nat → Board → Bool
  | 0, x => p x
  | k+1, x => p x || (children x).any (test p k)

theorem sound {p : Board → Bool} {x : Board} {k : Nat}
    (h : test p k x = true) : Wins p x := by
  induction k generalizing x with
  | zero => exact .done h
  | succ k ih =>
    simp only [test, Bool.or_eq_true, List.any_eq_true] at h
    rcases h with h|⟨y,mem,w⟩
    · exact .done h
    · exact .step mem (ih w)

theorem decreases {x y : Board} (m : y ∈ children x) : size y + 1 = size x := by
  cases x
  simp only [children, List.mem_append] at m
  rcases m with (((m | m) | m) | m) | m
  all_goals split at m <;> simp at m
  · subst y; simp only [size]; omega
  · rcases m with rfl|rfl|rfl <;> simp only [size] <;> omega
  · rcases m with rfl|rfl|rfl <;> simp only [size] <;> omega
  · subst y; simp only [size]; omega
  · rcases m with rfl|rfl <;> simp only [size] <;> omega

theorem complete {p : Board → Bool} {x : Board} (h : Wins p x) :
    ∀ k, size x ≤ k → test p k x = true := by
  induction h with
  | done h =>
    intro k _
    cases k <;> simp [test,h]
  | @step x y m _ ih =>
    intro k le
    have := decreases m
    cases k with
    | zero => omega
    | succ k =>
      simp only [test, Bool.or_eq_true, List.any_eq_true]
      exact Or.inr ⟨y,m,ih k (by omega)⟩

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

theorem nineThree : ¬ Wins stacked ⟨9,0,0,3,0⟩ := by
  intro h
  have no : test stacked 12 ⟨9,0,0,3,0⟩ = false := by decide +kernel
  have := complete h 12 (by decide)
  simp [no] at this

def scenarios (a b c d : Nat) :=
  let k := 12-(a+b+c+d)
  [Board.mk k a b c d, ⟨a,k,b,c,d⟩, ⟨a,b,k,c,d⟩, ⟨a,b,c,k,d⟩, ⟨a,b,c,d,k⟩]

def suite := [0,1].flatMap fun a => [0,1].flatMap fun b =>
  [0,1].flatMap fun c => [0,1].flatMap fun d => scenarios a b c d

theorem good : suite.all (test clear 11) = true := by decide +kernel


theorem covered {x : Board} (s : size x = 12) (h : almost x) : x ∈ suite := by
  have bit : ∀ z : Nat, z ≤ 1 → z ∈ [0,1] := by
    intro z hz
    simp
    omega
  obtain ⟨a,b,c,d,e⟩ := x
  simp only [size, almost] at h s
  simp only [suite, List.mem_flatMap]
  rcases h with ⟨p,q,r,t⟩ | ⟨p,q,r,t⟩ | ⟨p,q,r,t⟩ | ⟨p,q,r,t⟩ | ⟨p,q,r,t⟩
  all_goals
    refine ⟨_, bit _ p, _, bit _ q, _, bit _ r, _, bit _ t, ?_⟩
    simp [scenarios]
    omega

theorem twelve {x : Board} (s : size x = 12) (h : almost x) : Wins clear x :=
  sound (List.all_eq_true.mp good x (covered s h))

theorem stack_of_clear {x : Board} (h : Wins clear x) : Wins stacked x := by
  induction h with
  | @done x h =>
    apply Wins.done
    cases x
    simp [clear, size] at h
    simp [stacked, List.contains_iff_mem, size]
    omega
  | step m _ ih => exact .step m ih

def exampleAt : Nat → Board
  | 12 => ⟨9,0,0,3,0⟩
  | 11 => ⟨7,1,0,3,0⟩
  | 10 => ⟨5,2,0,3,0⟩
  | 9 => ⟨3,3,0,3,0⟩
  | 8 => ⟨1,4,0,3,0⟩
  | 7 => ⟨2,2,0,3,0⟩
  | 6 => ⟨0,3,0,3,0⟩
  | 5 => ⟨1,1,0,3,0⟩
  | 4 => ⟨1,1,1,1,0⟩
  | 3 => ⟨1,1,1,0,0⟩
  | _ => ⟨1,1,0,0,0⟩

theorem obstruction (t : Nat) (lo : 2 ≤ t) (hi : t ≤ 12) :
    size (exampleAt t) = t ∧ ¬ Wins stacked (exampleAt t) := by
  have cert : size (exampleAt t) = t ∧ test stacked t (exampleAt t) = false := by
    have h : t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨
        t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide +kernel
  refine ⟨cert.1, fun w => ?_⟩
  have := complete w t (Nat.le_of_eq cert.1)
  rw [cert.2] at this
  contradiction

/-- There is no size that is simultaneously the first almost success and
    a universal success. This refutes either threshold equality. -/
def Coincide (p : Board → Bool) :=
  ∃ t : Nat, 2 ≤ t ∧ (∀ x, size x = t → Wins p x) ∧
    ∀ k : Nat, 2 ≤ k → (∀ x, size x = k → almost x → Wins p x) → t ≤ k

theorem both : ¬ Coincide stacked ∧ ¬ Coincide clear := by
  constructor
  · rintro ⟨t,lo,w,minimal⟩
    have hi := minimal 12 (by decide) (fun _ s h => stack_of_clear (twelve s h))
    obtain ⟨s,bad⟩ := obstruction t lo hi
    exact bad (w _ s)
  · rintro ⟨t,lo,w,minimal⟩
    have hi := minimal 12 (by decide) (fun _ s h => twelve s h)
    obtain ⟨s,bad⟩ := obstruction t lo hi
    exact bad (stack_of_clear (w _ s))

#print axioms nineThree
#print axioms twelve
#print axioms both
end Bull
