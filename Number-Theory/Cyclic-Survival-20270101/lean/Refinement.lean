import Std

/-!
# Comparing the two joint residue counts

This file proves the weight-37 reversal from the finite walk sum for the two
counts.  Here `L n j` counts n steps of ±1 from residue j to zero mod 5.
The inputs to the comparison are the eight explicit residue pairs in Q1 and
Q3, including the two possible assignments of the interior parities.
The derivation of the residue pairs and the bijection from gap words to the
walk sum are separate combinatorial arguments in the manuscript.

The proof uses integer recurrences only. The two auxiliary sequences X and
Y separate an alternating term from a positive term of slower growth.
-/

namespace MirrorRefinement

/-- Walk on the five residues, with one clockwise and one anticlockwise step. -/
def L : Nat → Nat → Int
  | 0, j => if j % 5 = 0 then 1 else 0
  | n + 1, j => L n ((j+4) % 5) + L n ((j+1) % 5)

/-- One target residue pair, with both parity assignments. -/
def pair (h i j : Nat) : Int :=
  L h i * L (h-1) j + L (h-1) i * L h j

/-- The residue-pair sum for total exponent congruent to 1 mod 4.
The residues 3 and 4 stand for −2 and −1 modulo 5. -/
def Q1 (h : Nat) : Int :=
  (2 : Int)^(h-1) * (pair h 3 3 + pair h 4 1 + pair h 1 4 + pair h 2 2)

/-- The residue-pair sum for total exponent congruent to 3 mod 4. -/
def Q3 (h : Nat) : Int :=
  (2 : Int)^(h-1) * (pair h 3 2 + pair h 4 0 + pair h 0 1 + pair h 1 4)

structure Triple where
  a : Int
  b : Int
  c : Int

def step (t : Triple) : Triple :=
  ⟨2*t.b, t.a+t.c, t.b+t.c⟩

def state : Nat → Triple
  | 0 => ⟨1,0,0⟩
  | n+1 => step (state n)

/-- Circular symmetry reduces the five independent entries to three. -/
theorem walk_reduction (n : Nat) :
    L n 0 = (state n).a ∧ L n 1 = (state n).b ∧ L n 2 = (state n).c ∧
    L n 3 = (state n).c ∧ L n 4 = (state n).b := by
  induction n with
  | zero => decide
  | succ n ih =>
    change L n 4 + L n 1 = 2 * (state n).b ∧
           L n 0 + L n 2 = (state n).a + (state n).c ∧
           L n 1 + L n 3 = (state n).b + (state n).c ∧
           L n 2 + L n 4 = (state n).b + (state n).c ∧
           L n 3 + L n 0 = (state n).a + (state n).c
    omega


/-- The two separate evaluation polynomials. -/
def poly1 (t : Triple) : Int :=
  4 * (t.a*t.b + 2*t.b*t.c + t.c*t.c)

def poly3 (t : Triple) : Int :=
  2 * (t.a*t.b + 2*t.b*t.c + t.c*t.c + t.a*t.a + t.a*t.c + 2*t.b*t.b)

theorem evaluate_Q1 (n : Nat) : Q1 (n+1) = (2 : Int)^n * poly1 (state n) := by
  obtain ⟨a,b,c,d,e⟩ := walk_reduction n
  obtain ⟨a',b',c',d',e'⟩ := walk_reduction (n+1)
  simp only [Q1, pair, Nat.add_sub_cancel, b,c,d,e,b',c',d',e',
    state, step, poly1]
  grind

theorem evaluate_Q3 (n : Nat) : Q3 (n+1) = (2 : Int)^n * poly3 (state n) := by
  obtain ⟨a,b,c,d,e⟩ := walk_reduction n
  obtain ⟨a',b',c',d',e'⟩ := walk_reduction (n+1)
  simp only [Q3, pair, Nat.add_sub_cancel, a,b,c,d,e,a',b',c',d',e',
    state, step, poly3]
  grind

/-- The shared sixth-order recurrence on positive indices.
Its characteristic polynomial factors as
(x−8)(x+2)(x²+4x−16)(x²−6x+4). -/
def SatisfiesRecurrence (Q : Nat → Int) : Prop :=
  ∀ h : Nat, 1 ≤ h →
    Q (h+6) = 8*Q (h+5) + 40*Q (h+4) - 360*Q (h+3)
             + 160*Q (h+2) + 1408*Q (h+1) - 1024*Q h

set_option maxHeartbeats 800000 in
theorem Q1_recurrence : SatisfiesRecurrence Q1 := by
  intro h hh
  cases h with
  | zero => omega
  | succ n =>
    change Q1 (n+6+1) = 8*Q1 (n+5+1) + 40*Q1 (n+4+1) - 360*Q1 (n+3+1)
             + 160*Q1 (n+2+1) + 1408*Q1 (n+1+1) - 1024*Q1 (n+1)
    rw [evaluate_Q1 (n+6), evaluate_Q1 (n+5), evaluate_Q1 (n+4), evaluate_Q1 (n+3),
      evaluate_Q1 (n+2), evaluate_Q1 (n+1), evaluate_Q1 n]
    simp only [state, step, poly1, Int.pow_succ]
    grind

set_option maxHeartbeats 800000 in
theorem Q3_recurrence : SatisfiesRecurrence Q3 := by
  intro h hh
  cases h with
  | zero => omega
  | succ n =>
    change Q3 (n+6+1) = 8*Q3 (n+5+1) + 40*Q3 (n+4+1) - 360*Q3 (n+3+1)
             + 160*Q3 (n+2+1) + 1408*Q3 (n+1+1) - 1024*Q3 (n+1)
    rw [evaluate_Q3 (n+6), evaluate_Q3 (n+5), evaluate_Q3 (n+4), evaluate_Q3 (n+3),
      evaluate_Q3 (n+2), evaluate_Q3 (n+1), evaluate_Q3 n]
    simp only [state, step, poly3, Int.pow_succ]
    grind

theorem starting_window :
    [Q1 1,Q1 2,Q1 3,Q1 4,Q1 5,Q1 6] = [0,0,16,224,1920,18560] ∧
    [Q3 1,Q3 2,Q3 3,Q3 4,Q3 5,Q3 6] = [2,8,56,400,2944,22976] := by
  decide +kernel

theorem state_positive (n : Nat) (hn : 2 ≤ n) :
    0 ≤ (state n).a ∧ 0 ≤ (state n).b ∧ 0 < (state n).c := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  induction m with
  | zero => decide
  | succ m ih =>
    change 0 ≤ 2*(state (2+m)).b ∧
      0 ≤ (state (2+m)).a + (state (2+m)).c ∧
      0 < (state (2+m)).b + (state (2+m)).c
    omega

theorem positive_polys (t : Triple) (ha : 0 ≤ t.a) (hb : 0 ≤ t.b) (hc : 0 < t.c) :
    0 < poly1 t ∧ 0 < poly3 t := by
  have hc' : 0 ≤ t.c := by omega
  have hab := Int.mul_nonneg ha hb
  have hbc := Int.mul_nonneg hb hc'
  have hac := Int.mul_nonneg ha hc'
  have hcc := Int.mul_pos hc hc
  have haa := Int.mul_nonneg ha ha
  have hbb := Int.mul_nonneg hb hb
  simp only [poly1, poly3, Int.mul_assoc]
  omega

theorem existence (h : Nat) (hh : 1 ≤ h) :
    (0 < Q1 h ↔ 3 ≤ h) ∧ 0 < Q3 h := by
  cases h with
  | zero => omega
  | succ n =>
    by_cases h : 2 ≤ n
    · obtain ⟨ha,hb,hc⟩ := state_positive n h
      obtain ⟨pos₁,pos₃⟩ := positive_polys (state n) ha hb hc
      have hp : 0 < (2 : Int)^n := Int.pow_pos (by decide)
      rw [evaluate_Q1, evaluate_Q3]
      exact ⟨iff_of_true (Int.mul_pos hp pos₁) (by omega), Int.mul_pos hp pos₃⟩
    · have two : n = 0 ∨ n = 1 := by omega
      rcases two with rfl | rfl <;> decide

def quad (t : Triple) : Int :=
  t.a*t.a - t.a*t.b + t.a*t.c + 2*t.b*t.b - 2*t.b*t.c - t.c*t.c

def D (n : Nat) : Int := quad (state n)

/-- The exact polynomial expressing the difference of the two counts. -/
theorem difference (n : Nat) :
    Q3 (n+1) - Q1 (n+1) = (2 : Int)^(n+1) * D n := by
  obtain ⟨a,b,c,d,e⟩ := walk_reduction n
  obtain ⟨a',b',c',d',e'⟩ := walk_reduction (n+1)
  simp only [Q3, Q1, pair, Nat.add_sub_cancel, a,b,c,d,e,a',b',c',d',e',
    D, state, step, quad, Int.pow_succ]
  grind

def alt (t : Triple) : Int :=
  (2*t.a + t.b - 3*t.c)*(t.a + 2*t.b + 2*t.c)

def slow (t : Triple) : Int :=
  (3*t.a - 4*t.b + t.c)*(t.a - 2*t.b + t.c)

def X (n : Nat) : Int := alt (state n)
def Y (n : Nat) : Int := slow (state n)

theorem split_difference (n : Nat) : 5*D n = X n + Y n := by
  simp only [D, quad, X, Y, alt, slow]
  grind

theorem alternating_rec (n : Nat) : X (n+2) = 4*X n - 2*X (n+1) := by
  simp only [X, state, step, alt]
  grind

theorem slower_rec (n : Nat) : Y (n+2) = 3*Y (n+1) - Y n := by
  simp only [Y, state, step, slow]
  grind

/-- The absolute size of X grows by a factor in [3,4].  It dominates Y,
which grows by a factor at most 3. The sign of X tracks n modulo 2. -/
def Dominates (n : Nat) : Prop :=
  0 < Y n ∧ Y n < Y (n+1) ∧ Y (n+1) ≤ 3 * Y n ∧
  ((n % 2 = 0 ∧ Y n < X n ∧ 3 * X n ≤ -X (n+1) ∧ -X (n+1) ≤ 4 * X n) ∨
   (n % 2 = 1 ∧ Y n < -X n ∧ 3 * -X n ≤ X (n+1) ∧ X (n+1) ≤ 4 * -X n))

theorem propagate (n : Nat) (h : Dominates n) : Dominates (n+1) := by
  have hX := alternating_rec n
  have hY := slower_rec n
  change X (n+1+1) = 4 * X n - 2 * X (n+1) at hX
  change Y (n+1+1) = 3 * Y (n+1) - Y n at hY
  unfold Dominates at h ⊢
  omega

theorem start_dominance : Dominates 17 := by
  unfold Dominates
  decide +kernel

theorem permanent (n : Nat) (hn : 17 ≤ n) : Dominates n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  induction m with
  | zero => exact start_dominance
  | succ m ih => exact propagate (17 + m) ih

theorem before_reversal (n : Nat) (hn : n < 17) : 0 < D n := by
  have finite : ∀ i : Fin 17, 0 < D i.val := by decide +kernel
  exact finite ⟨n,hn⟩

theorem sign_D (n : Nat) :
    (0 < D n ↔ n < 17 ∨ n % 2 = 0) ∧
    (D n < 0 ↔ 17 ≤ n ∧ n % 2 = 1) := by
  by_cases h : n < 17
  · have := before_reversal n h
    omega
  · have hdom := permanent n (by omega)
    have hsplit := split_difference n
    unfold Dominates at hdom
    omega

/-- Corollary 2, with h starting at one and weight 2h+1. -/
theorem weight_37_reversal (h : Nat) (hh : 1 ≤ h) :
    (Q1 h < Q3 h ↔ 2*h+1 < 37 ∨ h % 2 = 1) ∧
    (Q3 h < Q1 h ↔ 37 ≤ 2*h+1 ∧ h % 2 = 0) := by
  cases h with
  | zero => omega
  | succ n =>
    have hd := difference n
    have hD := sign_D n
    have hp : 0 < (2 : Int)^(n+1) := Int.pow_pos (by decide)
    by_cases p : 0 < D n
    · have := Int.mul_pos hp p
      omega
    · have hn : D n < 0 := by omega
      have hneg := Int.mul_pos hp (Int.neg_pos_of_neg hn)
      rw [Int.mul_neg] at hneg
      omega

theorem no_ties (h : Nat) (hh : 1 ≤ h) : Q1 h ≠ Q3 h := by
  have := weight_37_reversal h hh
  omega

theorem first_reversal :
    Q3 18 < Q1 18 ∧ (∀ h : Nat, 1 ≤ h → h < 18 → Q1 h < Q3 h) := by
  constructor
  · exact (weight_37_reversal 18 (by decide)).2.mpr (by decide)
  · intro h h1 h2
    exact (weight_37_reversal h h1).1.mpr (by omega)

end MirrorRefinement
