import WeightedPowerDifference

/-! Completed dilation, reflection and division of the odd projection. -/
namespace WiesnerCompletion
open WiesnerAveraging WiesnerReciprocalSums WiesnerExponential
set_option maxHeartbeats 1000000

namespace WSeries

def dilateComplete {h : Nat} (a : WSeries h) (c : Int) : WSeries h where
  coeff d := Z2.mul (Z2.ofInt (c^d)) (a.coeff d)
  weighted d := by
    rw [Z2.mul_res,a.weighted,Int.mul_zero,Int.zero_emod]

theorem evaluate_dilate {h : Nat} (a : WSeries h) (c t : Int) :
    evaluate (dilateComplete a c) t=evaluate a (c*t) := by
  apply Z2.ext
  intro k
  have he : SameMod (modulus k) (truncAt (dilateComplete a c) k) (dilate c (truncAt a k)) := by
    intro d
    rw [coeff_dilate,truncAt,truncAt,coeff_truncPoly,coeff_truncPoly]
    by_cases hd : d<2*k
    · rw [if_pos hd,if_pos hd]
      change modulus k∣((c^d%modulus k)*(a.coeff d).res k)%modulus k-c^d*(a.coeff d).res k
      have hh : ((c^d%modulus k)*(a.coeff d).res k)%modulus k=(c^d*(a.coeff d).res k)%modulus k := by
        rw [Int.mul_emod (c^d) ((a.coeff d).res k), (a.coeff d).canonical k]
      rw [hh]
      exact Int.dvd_neg.mp (by simpa only [Int.neg_sub] using
        (Int.dvd_self_sub_of_emod_eq (show (c^d*(a.coeff d).res k)%modulus k =
          (c^d*(a.coeff d).res k)%modulus k from rfl)))
    · simp [hd]
  have hx := congr_residue (eval_sameMod _ t _ _ he)
  rw [eval_dilate] at hx
  exact hx

def reflectComplete {h : Nat} (a : WSeries h) : WSeries h :=
  dilateComplete (translateComplete a (-1)) (-1)

theorem evaluate_reflect {h : Nat} (a : WSeries h) (t : Int) :
    evaluate (reflectComplete a) t=evaluate a (-1-t) := by
  rw [reflectComplete,evaluate_dilate,evaluate_translation]
  congr 1
  omega

def oddNumerator {h : Nat} (a : WSeries h) : WSeries h := sub h a (reflectComplete a)

theorem evaluate_oddNumerator {h : Nat} (a : WSeries h) (t : Int) :
    evaluate (oddNumerator a) t=evaluate a t-evaluate a (-1-t) := by
  rw [oddNumerator,evaluate_subRing,evaluate_reflect]

/-- Odd projection with an explicit one-bit loss, and no field division. -/
def projectAt {h : Nat} (a : WSeries h) (hh : 1≤h) : WSeries (h-1) :=
  lowerBy (oddNumerator a) 1 hh

theorem evaluate_projectAt {h : Nat} (a : WSeries h) (hh : 1≤h) (t : Int) :
    (2:Z2)*evaluate (projectAt a hh) t=evaluate a t-evaluate a (-1-t) := by
  change Z2.mul (Z2.ofInt (modulus 1)) (evaluate (lowerBy (oddNumerator a) 1 hh) t)=_
  rw [evaluate_lowerBy,evaluate_oddNumerator]

theorem projectAt_odd {h : Nat} (a : WSeries h) (hh : 1≤h) :
    OddComplete (projectAt a hh) := by
  intro t
  apply Z2.mul_power_cancel 1
  change (2:Z2)*evaluate (projectAt a hh) (-1-t)=(2:Z2)*(-evaluate (projectAt a hh) t)
  rw [show ∀ x:Z2, (2:Z2)*(-x)= -((2:Z2)*x) by intro; grind only,
    evaluate_projectAt,evaluate_projectAt,show (-1:Int)-(-1-t)=t by omega]
  grind only

end WSeries

#print axioms WSeries.evaluate_dilate
#print axioms WSeries.evaluate_projectAt
#print axioms WSeries.projectAt_odd

end WiesnerCompletion
