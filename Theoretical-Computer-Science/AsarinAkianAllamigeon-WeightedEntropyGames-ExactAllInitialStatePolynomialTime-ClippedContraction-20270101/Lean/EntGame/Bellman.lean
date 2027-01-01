import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Group.Finset
import Mathlib.Tactic
open scoped BigOperators
namespace EntGame
noncomputable section
open Classical
structure Game (D T P : Type*) [Fintype D] where
  minMoves : D → Finset T
  maxMoves : T → Finset P
  min_nonempty : ∀ i,(minMoves i).Nonempty
  max_nonempty : ∀ t,(maxMoves t).Nonempty
  weight : P → D → ℝ
  weight_nonneg : ∀ p j,0≤weight p j
  row_nonzero : ∀ p, ∃ j,0<weight p j
variable {D T P : Type*} [Fintype D]
variable (g : Game D T P)
def row (p : P) (x : D→ℝ) : ℝ := ∑ j, g.weight p j * Real.exp (x j)
def score (p : P) (x : D→ℝ) : ℝ := Real.log (row g p x)
def maxScore (t : T) (x : D→ℝ) : ℝ := (g.maxMoves t).sup' (g.max_nonempty t) (fun p => score g p x)
def bellman (x : D→ℝ) (i : D) : ℝ := (g.minMoves i).inf' (g.min_nonempty i) (fun t => maxScore g t x)
theorem row_pos (p : P) (x : D→ℝ) : 0<row g p x := by
  obtain ⟨j,hj⟩ := g.row_nonzero p
  unfold row
  exact (mul_pos hj (Real.exp_pos _)).trans_le
    (Finset.single_le_sum (fun a _ => mul_nonneg (g.weight_nonneg p a) (Real.exp_pos _).le) (Finset.mem_univ j))
theorem row_mono (p : P) {x y : D→ℝ} (h : ∀ j,x j≤y j) : row g p x≤row g p y := by
  exact Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (h j)) (g.weight_nonneg _ _)
theorem score_mono (p : P) {x y : D→ℝ} (h : ∀ j,x j≤y j) : score g p x≤score g p y :=
  Real.log_le_log (row_pos g p x) (row_mono g p h)
theorem maxScore_mono (t : T) {x y : D→ℝ} (h : ∀ j,x j≤y j) : maxScore g t x≤maxScore g t y := by
  unfold maxScore
  apply Finset.sup'_le
  intro p hp
  exact (score_mono g p h).trans (Finset.le_sup' (fun q => score g q y) hp)
theorem bellman_mono {x y : D→ℝ} (h : ∀ j,x j≤y j) (i : D) : bellman g x i≤bellman g y i := by
  unfold bellman
  apply Finset.le_inf'
  intro t ht
  exact (Finset.inf'_le _ ht).trans (maxScore_mono g t h)
theorem row_shift (p : P) (x : D→ℝ) (a : ℝ) :
    row g p (fun j=>x j+a)=Real.exp a*row g p x := by
  unfold row
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [Real.exp_add]
  ring
theorem score_shift (p : P) (x : D→ℝ) (a : ℝ) :
    score g p (fun j=>x j+a)=score g p x+a := by
  unfold score
  rw [row_shift,Real.log_mul (Real.exp_ne_zero a) (ne_of_gt (row_pos g p x)),Real.log_exp,add_comm]
theorem maxScore_shift (t : T) (x : D→ℝ) (a : ℝ) :
    maxScore g t (fun j=>x j+a)=maxScore g t x+a := by
  unfold maxScore
  simp_rw [score_shift]
  exact (Finset.sup'_add (g.maxMoves t) (fun p => score g p x) a (g.max_nonempty t)).symm
theorem bellman_shift (x : D→ℝ) (a : ℝ) (i : D) :
    bellman g (fun j=>x j+a) i=bellman g x i+a := by
  unfold bellman
  simp_rw [maxScore_shift]
  obtain ⟨t,ht,he⟩ := Finset.exists_mem_eq_inf' (g.min_nonempty i) (fun t => maxScore g t x)
  apply le_antisymm
  · rw [he]
    exact Finset.inf'_le (fun t => maxScore g t x+a) ht
  · apply Finset.le_inf'
    intro t ht
    linarith [Finset.inf'_le (fun t => maxScore g t x) ht]
theorem bellman_one_sided {x y : D→ℝ} {a : ℝ}
    (h : ∀ j,x j≤y j+a) (i : D) : bellman g x i≤bellman g y i+a := by
  rw [← bellman_shift]
  exact bellman_mono g h i
theorem bellman_abs_le {x y : D→ℝ} {a : ℝ}
    (h : ∀ j,|x j-y j|≤a) (i : D) : |bellman g x i-bellman g y i|≤a := by
  rw [abs_le]
  constructor
  · have h' := bellman_one_sided g (x:=y) (y:=x) (a:=a) (fun j => by have := (abs_le.mp (h j)).1; linarith) i
    linarith
  · have h' := bellman_one_sided g (x:=x) (y:=y) (a:=a) (fun j => by have := (abs_le.mp (h j)).2; linarith) i
    linarith
/-- Original positive-coordinate Bellman from the manuscript. -/
def multiplicative (X : D→ℝ) (i : D) : ℝ :=
  (g.minMoves i).inf' (g.min_nonempty i) (fun t =>
    (g.maxMoves t).sup' (g.max_nonempty t) (fun p => ∑ j,g.weight p j*X j))
theorem bellman_log_form (x : D→ℝ) (i : D) :
    bellman g x i=Real.log (multiplicative g (fun j=>Real.exp (x j)) i) := by
  let a := fun t : T => (g.maxMoves t).sup' (g.max_nonempty t) (fun p => row g p x)
  have ha : ∀ t, 0<a t := by
    intro t
    obtain ⟨p,hp⟩ := g.max_nonempty t
    exact (row_pos g p x).trans_le (Finset.le_sup' (fun q => row g q x) hp)
  have hmax : ∀ t,maxScore g t x=Real.log (a t) := by
    intro t
    obtain ⟨p,hp,he⟩ := Finset.exists_mem_eq_sup' (g.max_nonempty t) (fun p => row g p x)
    have he' : a t = row g p x := he
    unfold maxScore
    apply le_antisymm
    · apply Finset.sup'_le
      intro q hq
      exact Real.log_le_log (row_pos g q x) (Finset.le_sup' (fun q => row g q x) hq)
    · rw [he']
      exact Finset.le_sup' (fun p => score g p x) hp
  unfold bellman multiplicative
  change (g.minMoves i).inf' (g.min_nonempty i) (fun t => maxScore g t x)=
    Real.log ((g.minMoves i).inf' (g.min_nonempty i) a)
  simp_rw [hmax]
  obtain ⟨t,ht,he⟩ := Finset.exists_mem_eq_inf' (g.min_nonempty i) a
  apply le_antisymm
  · rw [he]
    exact Finset.inf'_le _ ht
  · apply Finset.le_inf'
    intro u hu
    exact Real.log_le_log (by rw [he]; exact ha _) (Finset.inf'_le _ hu)
end
end EntGame

#print axioms EntGame.Game
#print axioms EntGame.row
#print axioms EntGame.score
#print axioms EntGame.maxScore
#print axioms EntGame.bellman
#print axioms EntGame.row_pos
#print axioms EntGame.row_mono
#print axioms EntGame.score_mono
#print axioms EntGame.maxScore_mono
#print axioms EntGame.bellman_mono
#print axioms EntGame.row_shift
#print axioms EntGame.score_shift
#print axioms EntGame.maxScore_shift
#print axioms EntGame.bellman_shift
#print axioms EntGame.bellman_one_sided
#print axioms EntGame.bellman_abs_le
#print axioms EntGame.multiplicative
#print axioms EntGame.bellman_log_form
