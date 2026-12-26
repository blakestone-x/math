import Quantization
import Bayes

/-!
# Comparing the information in rounded layouts

The sample state can contain an entire history. Only the layout of
that history, rounded to the selected grid, is observed.
-/

namespace Observation
open Quantization Bayes

variable {Ω A : Type} [DecidableEq A] [Nonempty A]
variable {D s E t j : Int}

theorem nested_mono (hD : 0 < D) (hj : 0 < j) (s : Int)
    (S : Sample Ω A) (layout : Ω → List Int) :
    value S (photograph (D*j) s ∘ layout) ≤ value S (photograph D s ∘ layout) := by
  have eq : photograph (D*j) s ∘ layout =
      coarsen j ∘ (photograph D s ∘ layout) := by
    funext u
    exact nested_photograph hD hj s (layout u)
  rw [eq]
  exact value_mono S _ _

theorem nested_no_loss (hD : 0 < D) (hj : 0 < j) (s : Int)
    (S : Sample Ω A) (layout : Ω → List Int) :
    value S (photograph (D*j) s ∘ layout) = value S (photograph D s ∘ layout) ↔
      ∀ coarse, ∃ a, ∀ fine, coarsen j fine = coarse → ∀ b,
        votes S (photograph D s ∘ layout) fine b ≤
        votes S (photograph D s ∘ layout) fine a := by
  have eq : photograph (D*j) s ∘ layout =
      coarsen j ∘ (photograph D s ∘ layout) := by
    funext u
    exact nested_photograph hD hj s (layout u)
  rw [eq]
  exact no_loss_iff S _ _

theorem aligned_mono (hD : 0 < D) (ha : Aligned D s E t)
    (S : Sample Ω A) (layout : Ω → List Int) :
    value S (photograph E t ∘ layout) ≤ value S (photograph D s ∘ layout) := by
  obtain ⟨π, eq⟩ := aligned_map hD ha
  rw [eq]
  exact value_mono S (photograph D s ∘ layout) π

/-- Universal comparison, for arbitrary finitely supported experiments.
    The converse uses binary tasks on singleton lists. -/
theorem universal_iff (hD : 0 < D) (hE : 0 < E) :
    (∀ S : Sample (List Int) Bool, value S (photograph E t) ≤ value S (photograph D s))
      ↔ Aligned D s E t := by
  rw [binary_comparison]
  constructor
  · intro fibers
    apply alignment_necessary hD hE
    intro u v same
    have h := fibers [u] [v] (by simp [photograph, same])
    simpa [photograph] using h
  · intro ha
    obtain ⟨π, eq⟩ := aligned_map hD ha
    intro u v same
    rw [eq]
    exact congrArg π same

/-- For every strict integer coarsening there is a binary classification
    task with strict loss, even at a common origin. -/
theorem strict_witness (hD : 0 < D) (hj : 1 < j) (s : Int) :
    ∃ S : Sample (List Int) Bool,
      value S (photograph (D*j) s) < value S (photograph D s) := by
  have pos : 0 < j := by omega
  have less : D < D*j := by
    have := Int.mul_lt_mul_of_pos_left hj hD
    simpa using this
  have hf : photograph D s [s] ≠ photograph D s [s+D] := by
    have e : bin D s (s+D) = 1 := by
      unfold bin
      rw [show s+D-s = D by omega]
      exact Int.ediv_eq_of_eq_mul_right (by omega) (by simp)
    have z : bin D s s = 0 := by simp [bin]
    simp [photograph, z, e]
  have hc : photograph (D*j) s [s] = photograph (D*j) s [s+D] := by
    have e : bin (D*j) s (s+D) = 0 := by
      unfold bin
      rw [Int.ediv_eq_iff_of_pos (Int.mul_pos hD pos), Int.zero_mul]
      omega
    have z : bin (D*j) s s = 0 := by simp [bin]
    simp [photograph, z, e]
  have ne : [s] ≠ [s+D] := fun eq => hf (congrArg (photograph D s) eq)
  refine ⟨binary [s] [s+D], ?_⟩
  rw [binary_value ne, binary_value ne, if_pos hc, if_neg hf]
  decide

/-- Two synthetic examples with the same origin. The larger of two
    nonnested bin widths can either increase or decrease the value. -/
theorem nonnested_examples :
    (∃ S : Sample (List Int) Bool,
      value S (photograph 2 0) = 1 ∧ value S (photograph 3 0) = 2) ∧
    (∃ S : Sample (List Int) Bool,
      value S (photograph 2 0) = 2 ∧ value S (photograph 3 0) = 1) := by
  constructor
  · have h : ([2,8] : List Int) ≠ [3,9] := by decide
    refine ⟨binary [2,8] [3,9], ?_⟩
    rw [binary_value h, binary_value h]
    decide
  · have h : ([1,7] : List Int) ≠ [2,8] := by decide
    refine ⟨binary [1,7] [2,8], ?_⟩
    rw [binary_value h, binary_value h]
    decide

end Observation
