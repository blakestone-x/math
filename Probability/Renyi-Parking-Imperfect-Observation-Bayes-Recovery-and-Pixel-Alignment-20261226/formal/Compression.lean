import MinimumSpan
import Bayes

/-!
# Lossless grouping of split marks in a finite auxiliary experiment

The model in this file specifies the weights of reported marks by mixtures
of products of split counts. This is an explicit hypothesis, separate from
the deterministic photograph of a street with a single origin.
-/

namespace Compression
open Quantization Bayes

abbrev Mark := Int × Int

/-- Put the smaller excess first. Collapse all interior pairs with a
    given total to one representative. -/
def reduce (p : Mark) : Mark :=
  if 2 ≤ p.1 ∧ 2 ≤ p.2 then (2, p.1+p.2-2)
  else if p.2 < p.1 then (p.2,p.1) else p

variable {D k : Int}

theorem reduce_count (hD : 0 < D) (k : Int) (w : Nat) (p : Mark) :
    splitTotal D k w (reduce p).1 (reduce p).2 = splitTotal D k w p.1 p.2 := by
  unfold reduce
  split
  · rename_i h
    dsimp only
    rw [interior_count hD k w (by omega) (by omega), interior_count hD k w h.1 h.2,
      show 2+(p.1+p.2-2) = p.1+p.2 by omega]
  · split
    · exact split_symmetry _ _ _ _ _
    · rfl

def count (D k : Int) : List Nat → List Mark → Nat
  | [], [] => 1
  | w::ws, p::ps => splitTotal D k w p.1 p.2 * count D k ws ps
  | _, _ => 0

theorem reduce_product (hD : 0 < D) (k : Int) (ws : List Nat) (ps : List Mark) :
    count D k ws (ps.map reduce) = count D k ws ps := by
  induction ws generalizing ps with
  | nil => cases ps <;> rfl
  | cons w ws ih =>
    cases ps with
    | nil => rfl
    | cons p ps =>
      rw [List.map_cons, count, count, reduce_count hD, ih]

variable {Ω A : Type} [DecidableEq A]

/-- Conditional on a class, mark weights are a finite nonnegative
    integer mixture of product counts indexed by total slack vectors. -/
def ProductMixture (D k : Int) (S : Sample Ω A) (o : Ω → List Mark) : Prop :=
  ∀ a, ∃ rows : List (Nat × List Nat), ∀ ps, votes S o ps a =
    (rows.map fun row => row.1 * count D k row.2 ps).sum

theorem reduce_votes {S : Sample Ω A} {o : Ω → List Mark} (hD : 0 < D)
    (h : ProductMixture D k S o) (ps : List Mark) (a : A) :
    votes S o (ps.map reduce) a = votes S o ps a := by
  obtain ⟨rows, eq⟩ := h a
  rw [eq, eq]
  apply congrArg List.sum
  apply List.map_congr_left
  intro row _
  rw [reduce_product hD]

theorem reduce_value [Nonempty A] {S : Sample Ω A} {o : Ω → List Mark} (hD : 0 < D)
    (h : ProductMixture D k S o) :
    value S (List.map reduce ∘ o) = value S o := by
  apply (no_loss_iff S o (List.map reduce)).mpr
  intro ps
  refine ⟨optimal S o ps, ?_⟩
  intro qs eq b
  have win := (optimal_iff S o (optimal S o)).mp rfl ps b
  subst ps
  rw [reduce_votes hD h, reduce_votes hD h] at win
  exact win

/-! ## Why the total alone can be insufficient -/

/-- A two-class experiment, retaining only reports of excess sum two.
    True total slack is 3 or 6. Every split and origin has unit mass
    before restriction to those reports. -/
def exampleSample : Sample (Bool × Mark) Bool :=
  { states := [(false,0,2), (false,1,1), (false,2,0),
               (true,0,2), (true,1,1), (true,2,0)]
    weight := fun t => splitTotal 4 10 (if t.1 then 6 else 3) t.2.1 t.2.2
    label := Prod.fst }

def total (p : Mark) : Int := p.1+p.2

theorem split_advantage :
    value exampleSample (total ∘ Prod.snd) < value exampleSample Prod.snd := by
  apply (strict_loss_iff exampleSample Prod.snd total).mpr
  refine ⟨2, ?_⟩
  intro a
  cases a with
  | false => exact ⟨(0,2), true, by decide, by decide⟩
  | true => exact ⟨(1,1), false, by decide, by decide⟩

end Compression
