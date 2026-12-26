import AldousFourPoint
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.MeanValue
open scoped BigOperators
namespace AldousProb
open AldousFourPoint
noncomputable section
set_option maxHeartbeats 200000
set_option maxRecDepth 4096

theorem bernEval (n k : ℕ) (t : ℝ) :
    (bernsteinPolynomial ℝ n k).eval t =
      (Nat.choose n k:ℝ)*t^k*(1-t)^(n-k) := by
  simp only [bernsteinPolynomial,Polynomial.eval_mul,Polynomial.eval_natCast,
    Polynomial.eval_pow,Polynomial.eval_X,Polynomial.eval_sub,Polynomial.eval_one]

def PF66 : Polynomial ℝ := ∑ i ∈ Finset.range 27, bernsteinPolynomial ℝ 66 (i+40)

theorem PF66_eval (t : ℝ) : PF66.eval t=F66 t := by
  unfold PF66 F66
  rw [Polynomial.eval_finset_sum]
  exact Finset.sum_congr rfl (fun i _ => bernEval _ _ _)

theorem PF66_derivative :
    PF66.derivative = 66*bernsteinPolynomial ℝ 65 39 := by
  unfold PF66
  rw [Polynomial.derivative_sum]
  have he : ∀ i : ℕ, (bernsteinPolynomial ℝ 66 (i+40)).derivative =
      66*(bernsteinPolynomial ℝ 65 (i+39)-bernsteinPolynomial ℝ 65 ((i+39)+1)) := by
    intro i
    exact bernsteinPolynomial.derivative_succ ℝ 66 (i+39)
  simp_rw [he]
  rw [← Finset.mul_sum]
  have ht := Finset.sum_range_sub' (fun i : ℕ => bernsteinPolynomial ℝ 65 (i+39)) 27
  change (∑ i ∈ Finset.range 27, (bernsteinPolynomial ℝ 65 (i+39)-bernsteinPolynomial ℝ 65 (i+1+39))) =
    bernsteinPolynomial ℝ 65 39-bernsteinPolynomial ℝ 65 66 at ht
  have heq : ∀ i : ℕ, i+39+1=i+1+39 := by omega
  simp_rw [heq]
  rw [ht,bernsteinPolynomial.eq_zero_of_lt ℝ (by decide : 65<66),sub_zero]

theorem deriv_F66_closed (t : ℝ) :
    deriv F66 t = 66*(Nat.choose 65 39:ℝ)*t^39*(1-t)^26 := by
  have hd := PF66.hasDerivAt t
  simp_rw [PF66_eval] at hd
  rw [hd.deriv,PF66_derivative,Polynomial.eval_mul,bernEval]
  norm_num only [Polynomial.eval_ofNat]
  ring

theorem F66_strictMonoOn : StrictMonoOn F66 (Set.Icc 0 1) := by
  have hdiff : Differentiable ℝ F66 := fun t => (F66_hasDerivAt t).differentiableAt
  apply strictMonoOn_of_deriv_pos (convex_Icc 0 1) hdiff.continuous.continuousOn
  intro t ht
  rw [interior_Icc,Set.mem_Ioo] at ht
  rw [deriv_F66_closed]
  have hC : (0:ℝ)<Nat.choose 65 39 := by exact_mod_cast Nat.choose_pos (by decide : 39≤65)
  have h1 : 0<1-t := sub_pos.mpr ht.2
  exact mul_pos (mul_pos (mul_pos (by norm_num) hC) (pow_pos ht.1 39)) (pow_pos h1 26)
theorem transition_positive (x : Vec) (hx : sum4 x=1) (hp : ∀ t, 0<x t) (s t : Fin 4) :
    0<transition F66 x s t := by
  unfold sum4 at hx
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  have h3 := hp 3
  apply sub_pos.mpr
  apply F66_strictMonoOn
  · fin_cases s <;> fin_cases t
    · change 0≤(0:ℝ) ∧ (0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0:ℝ) ∧ (x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0+x 1:ℝ) ∧ (x 0+x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0+x 1+x 2:ℝ) ∧ (x 0+x 1+x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1:ℝ) ∧ (x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(0:ℝ) ∧ (0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1+x 0+x 3:ℝ) ∧ (x 1+x 0+x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1+x 0:ℝ) ∧ (x 1+x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2+x 3:ℝ) ∧ (x 2+x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2+x 3+x 0:ℝ) ∧ (x 2+x 3+x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(0:ℝ) ∧ (0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2:ℝ) ∧ (x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3+x 2+x 1:ℝ) ∧ (x 3+x 2+x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3+x 2:ℝ) ∧ (x 3+x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3:ℝ) ∧ (x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(0:ℝ) ∧ (0:ℝ)≤1
      constructor <;> linarith
  · fin_cases s <;> fin_cases t
    · change 0≤(x 0:ℝ) ∧ (x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0+x 1:ℝ) ∧ (x 0+x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0+x 1+x 2:ℝ) ∧ (x 0+x 1+x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 0+x 1+x 2+x 3:ℝ) ∧ (x 0+x 1+x 2+x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1+x 0:ℝ) ∧ (x 1+x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1:ℝ) ∧ (x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1+x 0+x 3+x 2:ℝ) ∧ (x 1+x 0+x 3+x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 1+x 0+x 3:ℝ) ∧ (x 1+x 0+x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2+x 3+x 0:ℝ) ∧ (x 2+x 3+x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2+x 3+x 0+x 1:ℝ) ∧ (x 2+x 3+x 0+x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2:ℝ) ∧ (x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 2+x 3:ℝ) ∧ (x 2+x 3:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3+x 2+x 1+x 0:ℝ) ∧ (x 3+x 2+x 1+x 0:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3+x 2+x 1:ℝ) ∧ (x 3+x 2+x 1:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3+x 2:ℝ) ∧ (x 3+x 2:ℝ)≤1
      constructor <;> linarith
    · change 0≤(x 3:ℝ) ∧ (x 3:ℝ)≤1
      constructor <;> linarith
  · fin_cases s <;> fin_cases t
    · change (0:ℝ)<(x 0:ℝ)
      linarith
    · change (x 0:ℝ)<(x 0+x 1:ℝ)
      linarith
    · change (x 0+x 1:ℝ)<(x 0+x 1+x 2:ℝ)
      linarith
    · change (x 0+x 1+x 2:ℝ)<(x 0+x 1+x 2+x 3:ℝ)
      linarith
    · change (x 1:ℝ)<(x 1+x 0:ℝ)
      linarith
    · change (0:ℝ)<(x 1:ℝ)
      linarith
    · change (x 1+x 0+x 3:ℝ)<(x 1+x 0+x 3+x 2:ℝ)
      linarith
    · change (x 1+x 0:ℝ)<(x 1+x 0+x 3:ℝ)
      linarith
    · change (x 2+x 3:ℝ)<(x 2+x 3+x 0:ℝ)
      linarith
    · change (x 2+x 3+x 0:ℝ)<(x 2+x 3+x 0+x 1:ℝ)
      linarith
    · change (0:ℝ)<(x 2:ℝ)
      linarith
    · change (x 2:ℝ)<(x 2+x 3:ℝ)
      linarith
    · change (x 3+x 2+x 1:ℝ)<(x 3+x 2+x 1+x 0:ℝ)
      linarith
    · change (x 3+x 2:ℝ)<(x 3+x 2+x 1:ℝ)
      linarith
    · change (x 3:ℝ)<(x 3+x 2:ℝ)
      linarith
    · change (0:ℝ)<(x 3:ℝ)
      linarith

theorem transition_positive_stochastic (x : Vec) (hx : sum4 x=1) (hp : ∀ t,0<x t) :
    (∀ s t, 0<transition F66 x s t) ∧ (∀ s, ∑ t, transition F66 x s t=1) :=
  ⟨transition_positive x hx hp,fun s => transition_row_sum F66 x s hx F66_zero F66_one⟩
end
end AldousProb

#print axioms AldousProb.bernEval
#print axioms AldousProb.PF66_eval
#print axioms AldousProb.PF66_derivative
#print axioms AldousProb.deriv_F66_closed
#print axioms AldousProb.F66_strictMonoOn
#print axioms AldousProb.transition_positive
#print axioms AldousProb.transition_positive_stochastic
