import Std

/-!
The support argument in Section 4, over any scalar system satisfying just
the three displayed zero laws. For matrices, take 'nodes' to list every
index exactly once. A list with repetitions also satisfies these statements.
-/
namespace Response

variable {ι R : Type} [Zero R] [Add R] [Mul R]

structure ZeroLaws (R : Type) [Zero R] [Add R] [Mul R] : Prop where
  addZero : (0 : R) + 0 = 0
  zeroMul : ∀ x : R, 0 * x = 0
  mulZero : ∀ x : R, x * 0 = 0

def inner (u v : ι → R) : List ι → R
  | [] => 0
  | i :: rest => u i * v i + inner u v rest

def propagate (nodes : List ι) (H : ι → ι → R) (g : ι → R) : Nat → ι → R
  | 0 => g
  | j + 1 => fun i => inner (H i) (propagate nodes H g j) nodes

/-- With ordinary scalars this is gᵀ H^j g. -/
def moment (nodes : List ι) (H : ι → ι → R) (g : ι → R) (j : Nat) :=
  inner g (propagate nodes H g j) nodes

/-- The bank of nonzero source coordinates is in the first layer.
Every nonzero transition changes depth by at most one. -/
structure Layered (d : ι → Nat) (H : ι → ι → R) (g : ι → R) : Prop where
  initial : ∀ i, g i ≠ 0 → d i = 1
  near : ∀ i k, H i k ≠ 0 → d i ≤ d k + 1 ∧ d k ≤ d i + 1

/-- The entrywise conclusion provided by the breadth-first certificate. -/
def Certified (d : ι → Nat) (L : Nat) (A B : ι → ι → R) : Prop :=
  ∀ i k, d i + d k + 1 < L → A i k = B i k

theorem inner_congr {u v x y : ι → R} (nodes : List ι)
    (h : ∀ i, u i * v i = x i * y i) : inner u v nodes = inner x y nodes := by
  induction nodes with
  | nil => rfl
  | cons i rest ih => rw [inner, inner, h i, ih]

theorem inner_zero (law : ZeroLaws R) {u v : ι → R}
    (nodes : List ι) (h : ∀ i, u i * v i = 0) : inner u v nodes = 0 := by
  induction nodes with
  | nil => rfl
  | cons i rest ih => rw [inner, h i, ih, law.addZero]

theorem finite_speed (law : ZeroLaws R) {d : ι → Nat} {H : ι → ι → R}
    {g : ι → R} (a : Layered d H g) (nodes : List ι) (j : Nat)
    (i : ι) (h : j + 1 < d i) : propagate nodes H g j i = 0 := by
  induction j generalizing i with
  | zero =>
    rw [propagate]
    by_cases hv : g i = 0
    · exact hv
    · have := a.initial i hv
      omega
  | succ j ih =>
    rw [propagate]
    apply inner_zero law
    intro k
    by_cases hH : H i k = 0
    · rw [hH, law.zeroMul]
    · have := a.near i k hH
      rw [ih k (by omega), law.mulZero]

theorem matching_wave (law : ZeroLaws R) {d : ι → Nat}
    {A B : ι → ι → R} {L : Nat} {g : ι → R}
    (a : Layered d A g) (b : Layered d B g) (c : Certified d L A B)
    (nodes : List ι) (j : Nat) (i : ι) (h : j + 1 + d i < L) :
    propagate nodes A g j i = propagate nodes B g j i := by
  induction j generalizing i with
  | zero => rfl
  | succ j ih =>
    rw [propagate, propagate]
    apply inner_congr
    intro k
    by_cases far : j + 1 < d k
    · rw [finite_speed law a nodes j k far, finite_speed law b nodes j k far,
        law.mulZero, law.mulZero]
    · have same := c i k (by omega)
      rw [← same]
      by_cases empty : A i k = 0
      · rw [empty, law.zeroMul, law.zeroMul]
      · have := a.near i k empty
        rw [ih k (by omega)]

/-- All moments strictly before the first undetermined return agree. -/
theorem moment_cutoff (law : ZeroLaws R) {d : ι → Nat}
    {A B : ι → ι → R} {L : Nat} {g : ι → R}
    (a : Layered d A g) (b : Layered d B g) (c : Certified d L A B)
    (nodes : List ι) (j : Nat) (h : j + 2 < L) :
    moment nodes A g j = moment nodes B g j := by
  apply inner_congr
  intro k
  by_cases empty : g k = 0
  · rw [empty, law.zeroMul, law.zeroMul]
  · have := a.initial k empty
    rw [matching_wave law a b c nodes j k (by omega)]

#print axioms finite_speed
#print axioms matching_wave
#print axioms moment_cutoff
end Response
