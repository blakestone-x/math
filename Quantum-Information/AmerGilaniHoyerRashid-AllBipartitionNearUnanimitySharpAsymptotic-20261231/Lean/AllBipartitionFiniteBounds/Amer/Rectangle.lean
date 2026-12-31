import Mathlib.Tactic

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]

def target (d : ℕ) (D : Finset V) : Bool := decide (D.card ≤ d)

def parity (S : Finset V) (a b : Finset V → Bool) (D : Finset V) : Bool :=
  Bool.xor (a (D ∩ S)) (b (D ∩ Sᶜ))

def err (d : ℕ) (S : Finset V) (a b : Finset V → Bool) (D : Finset V) : ℝ :=
  if parity S a b D = target d D then 0 else 1

theorem err_nonneg (d : ℕ) (S : Finset V) (a b : Finset V → Bool) (D : Finset V) :
    0 ≤ err d S a b D := by
  unfold err
  split <;> norm_num

structure Rectangle (S : Finset V) (d : ℕ) where
  D : Finset V
  i : V
  B : Finset V
  cardD : D.card = d
  memS : i ∈ S
  notD : i ∉ D
  Bnonempty : B.Nonempty
  Bsubset : B ⊆ Sᶜ
  Bdisjoint : Disjoint D B

def Rectangle.X {S : Finset V} {d : ℕ} (R : Rectangle S d) : Finset V := insert R.i R.D
def Rectangle.Y {S : Finset V} {d : ℕ} (R : Rectangle S d) : Finset V := R.D ∪ R.B
def Rectangle.Z {S : Finset V} {d : ℕ} (R : Rectangle S d) : Finset V := insert R.i (R.D ∪ R.B)

theorem Rectangle.notB {S : Finset V} {d : ℕ} (R : Rectangle S d) : R.i ∉ R.B := by
  intro h
  exact (Finset.mem_compl.mp (R.Bsubset h)) R.memS

theorem Rectangle.cards {S : Finset V} {d : ℕ} (R : Rectangle S d) :
    R.X.card = d+1 ∧ R.Y.card = d+R.B.card ∧ R.Z.card = d+R.B.card+1 := by
  have hx : R.i ∉ R.D ∪ R.B := by simp [R.notD,R.notB]
  simp [Rectangle.X,Rectangle.Y,Rectangle.Z,Finset.card_insert_of_notMem,
    R.notD,hx,Finset.card_union_of_disjoint R.Bdisjoint,R.cardD]

theorem Rectangle.targets {S : Finset V} {d : ℕ} (R : Rectangle S d) :
    target d R.D = true ∧ target d R.X = false ∧ target d R.Y = false ∧ target d R.Z = false := by
  obtain ⟨hx,hy,hz⟩ := R.cards
  have hp := Finset.card_pos.mpr R.Bnonempty
  simp only [target,decide_eq_true_eq,decide_eq_false_iff_not,R.cardD,hx,hy,hz]
  omega

theorem Rectangle.restrictions {S : Finset V} {d : ℕ} (R : Rectangle S d) :
    R.X ∩ Sᶜ = R.D ∩ Sᶜ ∧ R.Y ∩ S = R.D ∩ S ∧
      R.Z ∩ S = R.X ∩ S ∧ R.Z ∩ Sᶜ = R.Y ∩ Sᶜ := by
  have hB (v : V) (hv : v ∈ R.B) : v ∉ S := Finset.mem_compl.mp (R.Bsubset hv)
  have hi := R.memS
  constructor
  · ext v; simp [Rectangle.X]; aesop
  constructor
  · ext v; simp [Rectangle.Y]; aesop
  constructor
  · ext v; simp [Rectangle.Z,Rectangle.X]; aesop
  · ext v; simp [Rectangle.Z,Rectangle.Y]; aesop

theorem xor_four (a a' b b' : Bool) :
    Bool.xor (Bool.xor (Bool.xor (Bool.xor a b) (Bool.xor a' b)) (Bool.xor a b')) (Bool.xor a' b') = false := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> decide

theorem xor_error_four (a a' b b' : Bool) :
    (if Bool.xor a b = true then 0 else 1 : ℝ) +
    (if Bool.xor a' b = false then 0 else 1) +
    (if Bool.xor a b' = false then 0 else 1) +
    (if Bool.xor a' b' = false then 0 else 1) ≥ 1 := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> norm_num

theorem source_rectangle {S : Finset V} {d : ℕ} (R : Rectangle S d) (a b : Finset V → Bool) :
    1 ≤ err d S a b R.D + err d S a b R.X + err d S a b R.Y + err d S a b R.Z := by
  obtain ⟨hx,hy,hz,hz'⟩ := R.restrictions
  obtain ⟨hd,hdx,hdy,hdz⟩ := R.targets
  simp only [err,parity,hd,hdx,hdy,hdz,hx,hy,hz,hz']
  exact xor_error_four _ _ _ _

end Amer
#print axioms Amer.err_nonneg
#print axioms Amer.Rectangle.notB
#print axioms Amer.Rectangle.cards
#print axioms Amer.Rectangle.targets
#print axioms Amer.Rectangle.restrictions
#print axioms Amer.xor_four
#print axioms Amer.xor_error_four
#print axioms Amer.source_rectangle
