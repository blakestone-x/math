import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Tactic
open scoped Matrix
namespace RegularCograph
abbrev V := Fin 4 × Fin 12
def localAdj (b : Fin 4) (i j : Fin 12) : Bool :=
  if b.val < 2 then i != j && i.val / 3 == j.val / 3
  else i.val / 4 == j.val / 4 && i.val % 2 != j.val % 2
def mateP (b c : Fin 4) : Bool := b != c && b.val / 2 == c.val / 2
def mateR (b c : Fin 4) : Bool := b != c && b.val % 2 == c.val % 2
def adj (r : Bool) (x y : V) : Bool :=
  if x.1 = y.1 then localAdj x.1 x.2 y.2
  else if r then mateR x.1 y.1 else mateP x.1 y.1
theorem local_sym (b : Fin 4) (i j : Fin 12) : localAdj b i j = localAdj b j i := by
  apply Bool.eq_iff_iff.mpr
  simp only [localAdj]
  split <;> aesop
theorem local_loop (b : Fin 4) (i : Fin 12) : localAdj b i i = false := by simp [localAdj]
theorem adj_sym (r : Bool) (x y : V) : adj r x y = adj r y x := by
  by_cases h : x.1 = y.1
  · simp [adj, h, local_sym]
  · apply Bool.eq_iff_iff.mpr
    simp only [adj, if_neg h, if_neg (Ne.symm h), mateP, mateR]
    split <;> simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq] <;> aesop
theorem adj_loop (r : Bool) (x : V) : adj r x x = false := by simp [adj, local_loop]
def graph (r : Bool) : SimpleGraph V where
  Adj x y := adj r x y = true
  symm := by intro x y h; rw [←adj_sym]; exact h
  loopless := ⟨by intro x; simp [adj_loop]⟩
instance (r : Bool) : DecidableRel (graph r).Adj := fun x y => inferInstanceAs (Decidable (adj r x y = true))
def P := graph false
def R := graph true
def G := Pᶜ
def H := Rᶜ
theorem local_sum (b : Fin 4) (i : Fin 12) :
    (∑ j : Fin 12, if localAdj b i j then (1:ℕ) else 0) = 2 := by
  revert b i
  decide
theorem mate_sum (r : Bool) (b : Fin 4) :
    (∑ c : Fin 4, if (if r then mateR b c else mateP b c) then (1:ℕ) else 0) = 1 := by
  revert r b
  decide
theorem degree_graph (r : Bool) (x : V) : (graph r).degree x = 14 := by
  rw [SimpleGraph.degree, SimpleGraph.neighborFinset_eq_filter]
  change (Finset.univ.filter fun y : V => adj r x y = true).card = 14
  revert r x
  decide
theorem degree_complement (r : Bool) (x : V) : (graph r)ᶜ.degree x = 33 := by
  rw [SimpleGraph.degree_compl, degree_graph]
  decide
def compLabel (r : Bool) (b : Fin 4) : Nat := if r then b.val % 2 else b.val / 2
theorem diff_comp_nonadj (r : Bool) (x y : V)
    (h : compLabel r x.1 ≠ compLabel r y.1) : adj r x y = false := by
  have hn : x.1 ≠ y.1 := fun e => h (congrArg (compLabel r) e)
  cases r <;> simp_all [adj, compLabel, mateP, mateR]
theorem diff_comp_ne (r : Bool) (x y : V)
    (h : compLabel r x.1 ≠ compLabel r y.1) : x ≠ y :=
  fun e => h (congrArg (fun z : V => compLabel r z.1) e)
theorem diff_comp_compl_adj (r : Bool) (x y : V)
    (h : compLabel r x.1 ≠ compLabel r y.1) : (graph r)ᶜ.Adj x y := by
  rw [SimpleGraph.compl_adj]
  exact ⟨diff_comp_ne r x y h, by change ¬ adj r x y = true; simp [diff_comp_nonadj r x y h]⟩
theorem other_comp (r : Bool) (b : Fin 4) : ∃ c : Fin 4, compLabel r b ≠ compLabel r c := by
  revert r b
  decide
theorem connected_complement (r : Bool) : (graph r)ᶜ.Connected := by
  refine ⟨?_⟩
  intro x y
  by_cases h : compLabel r x.1 = compLabel r y.1
  · obtain ⟨c,hc⟩ := other_comp r x.1
    let z : V := (c,0)
    exact (diff_comp_compl_adj r x z hc).reachable.trans
      (diff_comp_compl_adj r z y (by simpa [z, ←h] using Ne.symm hc)).reachable
  · exact (diff_comp_compl_adj r x y h).reachable
end RegularCograph
#print axioms RegularCograph.local_sym
#print axioms RegularCograph.local_loop
#print axioms RegularCograph.adj_sym
#print axioms RegularCograph.adj_loop
#print axioms RegularCograph.local_sum
#print axioms RegularCograph.mate_sum
#print axioms RegularCograph.degree_graph
#print axioms RegularCograph.degree_complement
#print axioms RegularCograph.diff_comp_nonadj
#print axioms RegularCograph.diff_comp_ne
#print axioms RegularCograph.diff_comp_compl_adj
#print axioms RegularCograph.other_comp
#print axioms RegularCograph.connected_complement
