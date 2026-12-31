import ABMT.Cone
import Mathlib.Analysis.Calculus.Deriv.Pow

namespace ABMT
open scoped BigOperators

/-- Actual full diamond with an inert marked loop at the left terminal:
deleting the fifth edge is exactly the four-edge crossing experiment. -/
def diamondFull : Seed 4 5 := ![(0,2),(2,1),(0,3),(3,1),(0,0)]

noncomputable def crossing (p : ℝ) := transfer diamondFull 0 1 p 4 2 0

def crossingCounts (k : Fin 5) : ℕ :=
  match k.val with
  | 2 => 2
  | 3 => 4
  | 4 => 1
  | _ => 0

set_option maxHeartbeats 0 in
theorem crossing_count (k : Fin 5) : count diamondFull 0 1 4 2 0 k = crossingCounts k := by
  fin_cases k <;> decide

theorem crossing_formula (p : ℝ) : crossing p = 1-(1-p^2)^2 := by
  rw [crossing,transfer_count]
  simp only [crossing_count,Fin.sum_univ_succ]
  norm_num [crossingCounts,Fin.succ]
  ring

theorem crossing_critical {p : ℝ} (h : p^2+p=1) : crossing p = p := by
  rw [crossing_formula]
  have hh : 1-p^2=p := by linarith
  rw [hh]
  linarith

theorem crossing_derivative {p : ℝ} (h : p^2+p=1) :
    HasDerivAt crossing (4*p^2) p := by
  have hD : HasDerivAt (fun t : ℝ => 1-(1-t^2)^2) (4*p*(1-p^2)) p := by
    convert (hasDerivAt_const p (1:ℝ)).sub
      (((hasDerivAt_const p (1:ℝ)).sub ((hasDerivAt_id p).pow 2)).pow 2) using 1
    simp [id]
    ring
  have hp2 : 1-p^2 = p := by linarith
  rw [hp2] at hD
  convert hD using 1
  · funext x
    exact crossing_formula x
  · ring

theorem exact_diamond_all_addresses {p : ℝ} (hp : 0 < p) (h : p^2+p=1) :
    crossing p = p ∧
    HasDerivAt crossing (4*p^2) p ∧
    (∀ xs : List (Fin 4 × Bool),
       (∀ i, 0 ≤ run p xs i) ∧ p^2*mass (run p xs) ≤ run p xs 2 ∧
       (2*p^2)^xs.length ≤ mass (run p xs)) ∧
    1 < (4*p^2)*(2*p^2) :=
  ⟨crossing_critical h,crossing_derivative h,run_cone_growth hp h,zeta_D_gt_one hp h⟩

#print axioms ABMT.crossing_count
#print axioms ABMT.crossing_formula
#print axioms ABMT.crossing_critical
#print axioms ABMT.crossing_derivative
#print axioms ABMT.exact_diamond_all_addresses

end ABMT
