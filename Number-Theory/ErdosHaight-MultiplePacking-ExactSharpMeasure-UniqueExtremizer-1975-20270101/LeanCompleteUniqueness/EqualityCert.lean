import DualMeasure
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
def equalityInterval : Set ℝ := Ioo (5/3) (20/9) ∪ Ioo (5/2) 3 ∪ Ioo (9/2) 5 ∪ Ioo (20/3) (27/4)
def equalityCell (k:Fin 208) : Prop :=
  (120≤cellLo k ∧ cellHi k≤160) ∨
  (180≤cellLo k ∧ cellHi k≤216) ∨
  (324≤cellLo k ∧ cellHi k≤360) ∨
  (480≤cellLo k ∧ cellHi k≤486)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem exact_equality_certificate :
    ∀ k:Fin 208, profileNumerator (cellLo k) (cellHi k)=60*Nat.factorial 60 ↔ equalityCell k := by
  unfold profileNumerator termNumerator weights bps cellLo cellHi breakpoints equalityCell
  decide +kernel
end Haight

#print axioms Haight.equalityInterval
#print axioms Haight.equalityCell
#print axioms Haight.exact_equality_certificate
