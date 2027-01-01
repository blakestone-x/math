import Linear
import Records
namespace Compact.Packed
open Compact.Sizes
/- The charge generator gets the same oriented tree at three scales.
The pieces supplied at a scale may be parts inherited from any earlier
scale. They only need the two stated conservation properties. -/
structure Partition {n : Nat} (t : Tree n) (g : Nat) where
  parts : List (List Nat)
  massOK : parts.flatten.sum ≤ mass (cut g t)
  runsOK : parts.length ≤ (runs (cut g t)).length

variable {n w B b j q K : Nat} {t : Tree n}
def Partition.direct (t : Tree n) (g : Nat) : Partition t g :=
  ⟨runs (cut g t),by simp [runs,mass,sum_append],Nat.le_refl _⟩

def units {g : Nat} (p : Partition t g) :=
  let f := (cut g t).forks
  packets g p.parts + f + (f+1)

theorem price_units {g : Nat} (h : g ≤ n) (p : Partition t g) :
    g * units p ≤ 6*n := by
  have a := records t g p.parts p.massOK p.runsOK
  rw [Nat.max_eq_left h] at a
  rw [Nat.mul_comm]
  exact a

theorem issue {x y : Nat} (sizes : 2^j ≤ n ∧ b ≤ n ∧ B ≤ n)
    (portion : w ≤ 256*b) (base : 1536 ≤ K)
    (p : Partition t (2^j)) (s : Partition t b) (d : Partition t B)
    (forks : Walk j K q n n x) (regions : Region w K (2^j) q n y) :
    Call n w q B K j (x+y+units p) (units s+units d*w^2) := by
  apply Call.make forks regions
  · exact Nat.le_trans (price_units sizes.1 p) (Nat.mul_le_mul_right _ (by omega))
  · have a := Nat.mul_le_mul_right (units s) portion
    rw [Nat.mul_assoc] at a
    have c := price_units sizes.2.1 s
    have z := Nat.mul_le_mul_right n base
    omega
  · rw [Nat.mul_comm]
    exact Nat.le_trans (price_units sizes.2.2 d) (Nat.mul_le_mul_right _ (by omega))
end Compact.Packed
#print axioms Compact.Packed.issue
