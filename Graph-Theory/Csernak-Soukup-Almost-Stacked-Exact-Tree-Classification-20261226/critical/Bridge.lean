import Std

/- Arithmetic in the obstruction and in the extension of the clearing table.
   This file does not assume a solver or any facts about a particular graph.
   Its input inequalities and the interpretation via moves are proved on paper. -/
namespace TwoDiamond

theorem centralBudget
    (A B D E P Q R T U V w x y : Int)
    (center : A = 2 * B + w - 1)
    (hubs : D = 2 * E + 2 * A + R - B + U)
    (twins : P = 2 * Q + 2 * D + T - E + V)
    (ports : x + y = 2 * P - Q) (cap : x + y ≤ 15) :
    3*Q + 6*E + 12*B + 4*R + 2*T + 8*w + 4*U + 2*V = x + y + 8 ∧
    3*Q + 6*E + 12*B + 4*R + 2*T + 8*w + 4*U + 2*V ≤ 23 := by
  omega

theorem traversalImpossible (L cost : Int) (spent : 3*(L-1)+1 ≤ cost)
    (cap : 13*L + cost = 16*L-3) : False := by omega

theorem pathImpossible (L k cost final : Int) (range : 0 < k ∧ k ≤ L)
    (spent : 3*(L-k) ≤ cost)
    (cap : (15*L+cost+final = 16*L-3 ∧ k ≤ final) ∨
           (13*L+cost+final = 16*L-3 ∧ 3*k ≤ final)) : False := by omega

theorem activeTwins (q r t u : Int)
    (nonneg : q ≥ 0 ∧ r ≥ 0 ∧ t ≥ 0 ∧ u ≥ 0)
    (cap : 2*(8+3*q+2*t)+(3*r+2*u) ≤ 23)
    (residue : (8+3*q+2*t-(3*r+2*u)) % 3 = 0)
    (exitPort : u > 0 → r > 0) :
    q = 0 ∧ r = 1 ∧ t = 0 ∧ u = 1 := by omega

def adequate (c w l h rebate : Int) : Prop :=
  0 ≤ (2*c-w)*l+2*(h+rebate) ∧ ((2*c-w)*l+2*(h+rebate)) % 6 = 0

theorem liftCredit {c w l h k : Int} (ok : adequate c w l h k) :
    adequate c w l (h+3) k := by unfold adequate at *; omega

theorem liftLength {c w l h k : Int} (even : l % 2 = 0) (hl : l ≥ 0)
    (cap : w ≤ 2*c) (ok : adequate c w l h k) :
    adequate c w (4*l) h k := by
  have pos := Int.mul_nonneg (show 0 ≤ 2*c-w by omega) hl
  obtain ⟨m, hm⟩ := Int.dvd_of_emod_eq_zero even
  have step : (2*c-w)*(4*l) = 4*((2*c-w)*l) := by
    rw [Int.mul_left_comm]
  have multiple : (2*c-w)*l = 2*((2*c-w)*m) := by
    rw [hm, Int.mul_left_comm]
  unfold adequate at *
  rw [step]
  omega
#print axioms centralBudget
#print axioms traversalImpossible
#print axioms pathImpossible
#print axioms activeTwins
#print axioms liftCredit
#print axioms liftLength
end TwoDiamond
