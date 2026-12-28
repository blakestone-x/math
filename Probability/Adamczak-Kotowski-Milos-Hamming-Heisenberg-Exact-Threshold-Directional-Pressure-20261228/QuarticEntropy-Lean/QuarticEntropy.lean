import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic
namespace QuarticEntropy
noncomputable section

def entropyLoss (y : ℝ) :=
  ((1+y)*Real.log (1+y)+(1-y)*Real.log (1-y))/2

def remainder (y : ℝ) := entropyLoss y-y^2/2-y^4/12
def remDeriv (y : ℝ) :=
  (Real.log (1+y)-Real.log (1-y))/2-y-y^3/3

theorem remainder_zero : remainder 0=0 := by simp [remainder,entropyLoss]
theorem remDeriv_zero : remDeriv 0=0 := by simp [remDeriv]

theorem entropy_derivative {y : ℝ} (hy0 : -1<y) (hy1 : y<1) :
    HasDerivAt entropyLoss ((Real.log (1+y)-Real.log (1-y))/2) y := by
  have hp : 1+y≠0 := by linarith
  have hm : 1-y≠0 := by linarith
  have hplus := (hasDerivAt_id y).const_add 1
  have hminus := (hasDerivAt_id y).const_sub 1
  have h := ((hplus.mul ((Real.hasDerivAt_log hp).comp y hplus)).add
      (hminus.mul ((Real.hasDerivAt_log hm).comp y hminus))).div_const 2
  convert h using 1
  simp only [id_eq,Function.comp_apply]
  field_simp [hp,hm]
  ring

theorem remainder_derivative {y : ℝ} (hy0 : -1<y) (hy1 : y<1) :
    HasDerivAt remainder (remDeriv y) y := by
  have h := ((entropy_derivative hy0 hy1).sub (((hasDerivAt_id y).pow 2).div_const 2)).sub
    (((hasDerivAt_id y).pow 4).div_const 12)
  convert h using 1
  unfold remDeriv
  simp only [id_eq]
  ring

theorem remDeriv_derivative {y : ℝ} (hy0 : -1<y) (hy1 : y<1) :
    HasDerivAt remDeriv (y^4/(1-y^2)) y := by
  have hp : 1+y≠0 := by linarith
  have hm : 1-y≠0 := by linarith
  have hd : 1-y^2≠0 := by nlinarith
  have hplus := (Real.hasDerivAt_log hp).comp y ((hasDerivAt_id y).const_add 1)
  have hminus := (Real.hasDerivAt_log hm).comp y ((hasDerivAt_id y).const_sub 1)
  have h := (((hplus.sub hminus).div_const 2).sub (hasDerivAt_id y)).sub
    (((hasDerivAt_id y).pow 3).div_const 3)
  convert h using 1
  simp only [id_eq]
  field_simp [hp,hm,hd]
  ring

theorem remDeriv_nonneg {y : ℝ} (hy0 : 0≤y) (hy1 : y<1) :
    0≤remDeriv y := by
  have hC : ContinuousOn remDeriv (Set.Icc 0 y) := by
    intro z hz
    exact (remDeriv_derivative (by linarith [hz.1]) (lt_of_le_of_lt hz.2 hy1)).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ remDeriv (interior (Set.Icc 0 y)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (remDeriv_derivative (by linarith [hz.1]) (hz.2.trans hy1)).differentiableAt.differentiableWithinAt
  have hMono := monotoneOn_of_deriv_nonneg (convex_Icc 0 y) hC hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    have hz0 : 0<z := hz.1
    have hz1 : z<1 := hz.2.trans hy1
    rw [(remDeriv_derivative (by linarith) hz1).deriv]
    exact div_nonneg (by positivity) (by nlinarith))
  have h := hMono (show (0:ℝ)∈Set.Icc 0 y from ⟨le_rfl,hy0⟩)
    (show y∈Set.Icc 0 y from ⟨hy0,le_rfl⟩) hy0
  simpa [remDeriv_zero] using h

theorem quartic_lower {y : ℝ} (hy0 : 0≤y) (hy1 : y<1) :
    y^2/2+y^4/12≤entropyLoss y := by
  have hC : ContinuousOn remainder (Set.Icc 0 y) := by
    intro z hz
    exact (remainder_derivative (by linarith [hz.1]) (lt_of_le_of_lt hz.2 hy1)).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ remainder (interior (Set.Icc 0 y)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (remainder_derivative (by linarith [hz.1]) (hz.2.trans hy1)).differentiableAt.differentiableWithinAt
  have hMono := monotoneOn_of_deriv_nonneg (convex_Icc 0 y) hC hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    rw [(remainder_derivative (by linarith [hz.1]) (hz.2.trans hy1)).deriv]
    exact remDeriv_nonneg hz.1.le (hz.2.trans hy1))
  have h := hMono (show (0:ℝ)∈Set.Icc 0 y from ⟨le_rfl,hy0⟩)
    (show y∈Set.Icc 0 y from ⟨hy0,le_rfl⟩) hy0
  rw [remainder_zero,remainder] at h
  linarith

theorem remDeriv_upper {b y : ℝ} (hy0 : 0≤y) (hyb : y≤b) (hb : b<1) :
    remDeriv y≤ y^5/(5*(1-b^2)) := by
  have hb0 : 0≤b := hy0.trans hyb
  have hD : 0<1-b^2 := by nlinarith
  let f := fun z:ℝ=>z^5/(5*(1-b^2))-remDeriv z
  have hf (z : ℝ) (hz0 : 0≤z) (hzb : z≤y) :
      HasDerivAt f (z^4/(1-b^2)-z^4/(1-z^2)) z := by
    have h := (((hasDerivAt_id z).pow 5).div_const (5*(1-b^2))).sub
      (remDeriv_derivative (by linarith) ((hzb.trans hyb).trans_lt hb))
    convert h using 1
    simp only [id_eq]
    field_simp
    ring
  have hC : ContinuousOn f (Set.Icc 0 y) := fun z hz=>(hf z hz.1 hz.2).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Set.Icc 0 y)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hf z hz.1.le hz.2.le).differentiableAt.differentiableWithinAt
  have hMono := monotoneOn_of_deriv_nonneg (convex_Icc 0 y) hC hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    have hz0 : 0<z := hz.1
    have hzb : z≤b := hz.2.le.trans hyb
    have hzD : 0<1-z^2 := by nlinarith [hzb.trans_lt hb]
    rw [(hf z hz0.le hz.2.le).deriv]
    apply sub_nonneg.mpr
    apply div_le_div_of_nonneg_left (by positivity) hD
    nlinarith)
  have h := hMono (show (0:ℝ)∈Set.Icc 0 y from ⟨le_rfl,hy0⟩)
    (show y∈Set.Icc 0 y from ⟨hy0,le_rfl⟩) hy0
  have h0 : f 0=0 := by simp [f,remDeriv_zero]
  rw [h0] at h
  change 0≤y^5/(5*(1-b^2))-remDeriv y at h
  linarith

theorem quartic_upper {b y : ℝ} (hy0 : 0≤y) (hyb : y≤b) (hb : b<1) :
    entropyLoss y≤y^2/2+y^4/12+y^6/(30*(1-b^2)) := by
  have hb0 : 0≤b := hy0.trans hyb
  have hD : 0<1-b^2 := by nlinarith
  let f := fun z:ℝ=>z^6/(30*(1-b^2))-remainder z
  have hf (z : ℝ) (hz0 : 0≤z) (hzb : z≤y) :
      HasDerivAt f (z^5/(5*(1-b^2))-remDeriv z) z := by
    have h := (((hasDerivAt_id z).pow 6).div_const (30*(1-b^2))).sub
      (remainder_derivative (by linarith) ((hzb.trans hyb).trans_lt hb))
    convert h using 1
    simp only [id_eq]
    field_simp
    ring
  have hC : ContinuousOn f (Set.Icc 0 y) := fun z hz=>(hf z hz.1 hz.2).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Set.Icc 0 y)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hf z hz.1.le hz.2.le).differentiableAt.differentiableWithinAt
  have hMono := monotoneOn_of_deriv_nonneg (convex_Icc 0 y) hC hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    rw [(hf z hz.1.le hz.2.le).deriv]
    exact sub_nonneg.mpr (remDeriv_upper hz.1.le (hz.2.le.trans hyb) hb))
  have h := hMono (show (0:ℝ)∈Set.Icc 0 y from ⟨le_rfl,hy0⟩)
    (show y∈Set.Icc 0 y from ⟨hy0,le_rfl⟩) hy0
  have h0 : f 0=0 := by simp [f,remainder_zero]
  rw [h0] at h
  change 0≤y^6/(30*(1-b^2))-remainder y at h
  rw [remainder] at h
  linarith

theorem entropyLoss_continuous : Continuous entropyLoss := by
  exact ((Real.continuous_mul_log.comp (continuous_const.add continuous_id)).add
    (Real.continuous_mul_log.comp (continuous_const.sub continuous_id))).div_const 2

theorem quartic_lower_closed {y : ℝ} (hy0 : 0≤y) (hy1 : y≤1) :
    y^2/2+y^4/12≤entropyLoss y := by
  have hc : IsClosed {z:ℝ | z^2/2+z^4/12≤entropyLoss z} :=
    isClosed_le (by fun_prop) entropyLoss_continuous
  have hs : Set.Ico (0:ℝ) 1 ⊆ {z:ℝ | z^2/2+z^4/12≤entropyLoss z} :=
    fun _ hz=>quartic_lower hz.1 hz.2
  have hcl := closure_minimal hs hc
  rw [closure_Ico (by norm_num : (0:ℝ)≠1)] at hcl
  exact hcl ⟨hy0,hy1⟩

def pressureExcess (b x : ℝ) := b*x^2-entropyLoss (2*x)

theorem pressure_quartic_upper (b x : ℝ) (hx : 0≤x) (hx1 : x≤1/2) :
    pressureExcess b x ≤ (b-2)*x^2-(4/3:ℝ)*x^4 := by
  have h := quartic_lower_closed (y:=2*x) (by linarith) (by linarith)
  unfold pressureExcess
  nlinarith

theorem pressure_quartic_remainder (b x : ℝ) (hx : 0≤x) (hx1 : x≤1/4) :
    (b-2)*x^2-(4/3:ℝ)*x^4-(128/45:ℝ)*x^6 ≤ pressureExcess b x := by
  have h := quartic_upper (b:=1/2) (y:=2*x) (by linarith) (by linarith) (by norm_num)
  unfold pressureExcess
  norm_num at h
  nlinarith

-- No-dust lemma: deterministic fourth-power tail envelope used in log-cos expansion.
open Finset in
theorem sorted_coordinate_bound (a : ℕ→ℝ) (n j : ℕ) (hj:j<n)
    (hpos : ∀ i,0≤a i) (hanti : Antitone a) :
    (j+1:ℝ)*a j^2 ≤ ∑ i∈range n,a i^2 := by
  calc
    (j+1:ℝ)*a j^2 = ∑ i∈range (j+1),a j^2 := by simp
    _ ≤ ∑ i∈range (j+1),a i^2 := by
      apply Finset.sum_le_sum
      intro i hi
      have hle : i≤j := by have := mem_range.mp hi; omega
      have h := hanti hle
      nlinarith [sq_nonneg (a i-a j),mul_nonneg (hpos j) (sub_nonneg.mpr h)]
    _ ≤ ∑ i∈range n,a i^2 := by
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · exact range_mono (by omega)
      · intro i _ _
        positivity

open Finset in
theorem sorted_fourth_tail (a : ℕ→ℝ) (m n : ℕ)
    (hpos : ∀ i,0≤a i) (hanti : Antitone a) :
    (∑ i∈Ico m n,a i^4) ≤ (∑ i∈range n,a i^2)^2/(m+1:ℝ) := by
  let Q := ∑ i∈range n,a i^2
  have hQ : 0≤Q := Finset.sum_nonneg (fun i _=>sq_nonneg _)
  have hd : 0<(m+1:ℝ) := by positivity
  have hsub : Ico m n ⊆ range n := by
    intro i hi
    exact mem_range.mpr (mem_Ico.mp hi).2
  calc
    _ ≤ ∑ i∈Ico m n,(Q/(m+1:ℝ))*a i^2 := by
      apply Finset.sum_le_sum
      intro i hi
      have ⟨him,hin⟩:=mem_Ico.mp hi
      have hh := sorted_coordinate_bound a n i hin hpos hanti
      have hcast : (m:ℝ) ≤ (i:ℝ) := by exact_mod_cast him
      have hab : a i^2 ≤ Q/(m+1:ℝ) := by
        apply (le_div_iff₀ hd).2
        nlinarith [mul_le_mul_of_nonneg_right (show (m+1:ℝ) ≤ (i:ℝ)+1 by linarith) (sq_nonneg (a i))]
      nlinarith [mul_le_mul_of_nonneg_right hab (sq_nonneg (a i))]
    _ = (Q/(m+1:ℝ))*(∑ i∈Ico m n,a i^2) := by rw [mul_sum]
    _ ≤ (Q/(m+1:ℝ))*Q := mul_le_mul_of_nonneg_left
      (Finset.sum_le_sum_of_subset_of_nonneg hsub (by intros; positivity)) (div_nonneg hQ hd.le)
    _ = _ := by unfold Q; ring

#print axioms remainder_zero
#print axioms remDeriv_zero
#print axioms entropy_derivative
#print axioms remainder_derivative
#print axioms remDeriv_derivative
#print axioms remDeriv_nonneg
#print axioms quartic_lower
#print axioms remDeriv_upper
#print axioms quartic_upper
#print axioms entropyLoss_continuous
#print axioms quartic_lower_closed
#print axioms pressure_quartic_upper
#print axioms pressure_quartic_remainder
#print axioms sorted_coordinate_bound
#print axioms sorted_fourth_tail

end
end QuarticEntropy