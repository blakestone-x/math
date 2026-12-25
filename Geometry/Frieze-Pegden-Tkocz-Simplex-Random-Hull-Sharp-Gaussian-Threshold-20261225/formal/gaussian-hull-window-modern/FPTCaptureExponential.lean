module

public import FPTCaptureProbability

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Actual finite-sample error bound in normalized exponential simplex law,
with an explicit polynomial-logarithmic depth overhead and no grid parameter. -/
theorem normalized_exp_hull_miss_exponential_bound {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (x : Fin m→ℝ) (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1)
    (q : ℝ) (hq : 0<q) (hq1 : q≤1) (hqD : ENNReal.ofReal q≤exponentialSimplexDepth x) :
    unitExpSample m N {Y | x∉convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n)))} ≤
      ENNReal.ofReal (Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N:ℝ)*q/2)) := by
  have hmR : 1≤(m:ℝ) := by exact_mod_cast hm
  let L : ℝ := (m:ℝ)/q^2
  have hL : 1≤L := by
    unfold L
    apply (le_div_iff₀ (sq_pos_of_pos hq)).mpr
    nlinarith
  let K := ⌈64*L⌉₊
  have hK0 : 64*L≤(K:ℝ) := Nat.le_ceil _
  have hK' : (K:ℝ)<64*L+1 := Nat.ceil_lt_add_one (by positivity : 0≤64*L)
  have hK : 4≤K := by exact_mod_cast (show (4:ℝ)≤K by linarith)
  have hKR : 0<(K:ℝ) := by linarith
  have hKq : 2/(K:ℝ)*(4*(m:ℝ)/q)≤q/8 := by
    rw [show 2/(K:ℝ)*(4*(m:ℝ)/q)=(8*(m:ℝ)/q)/(K:ℝ) by ring]
    apply (div_le_iff₀ hKR).mpr
    have hh := mul_le_mul_of_nonneg_left hK0 (by positivity : 0≤q/8)
    have he : (q/8)*(64*L)=8*(m:ℝ)/q := by
      unfold L
      field_simp [hq.ne']
      ring
    rw [he] at hh
    linarith
  have h := normalized_exp_hull_miss_bound hm hN hK x hx hxsum q hq hqD hKq
  have hGrid : (2*K+1:ℝ≥0∞)≤ENNReal.ofReal (131*L) := by
    have he : (2*K+1:ℝ≥0∞)=ENNReal.ofReal (2*(K:ℝ)+1) := by exact_mod_cast (ENNReal.ofReal_natCast (2*K+1)).symm
    rw [he]
    exact ENNReal.ofReal_le_ofReal (by linarith)
  have hExp : 1-ENNReal.ofReal (q/2)≤ENNReal.ofReal (Real.exp (-q/2)) := by
    rw [←ENNReal.ofReal_one,←ENNReal.ofReal_sub 1 (by positivity : 0≤q/2)]
    exact ENNReal.ofReal_le_ofReal (by linarith [Real.add_one_le_exp (-q/2)])
  refine h.trans ?_
  calc
    _≤(ENNReal.ofReal (131*L))^m*(ENNReal.ofReal (Real.exp (-q/2)))^N :=
      mul_le_mul' (pow_le_pow_left' hGrid _) (pow_le_pow_left' hExp _)
    _ = ENNReal.ofReal ((131*L)^m*(Real.exp (-q/2))^N) := by
      rw [←ENNReal.ofReal_pow (by positivity),←ENNReal.ofReal_pow (Real.exp_nonneg _),
        ←ENNReal.ofReal_mul (by positivity)]
    _ = _ := by
      congr 1
      have hLpos : 0<131*L := by positivity
      calc
        _ = (Real.exp (Real.log (131*L)))^m*(Real.exp (-q/2))^N := by rw [Real.exp_log hLpos]
        _ = Real.exp ((m:ℝ)*Real.log (131*L)+(N:ℝ)*(-q/2)) := by rw [Real.exp_add,Real.exp_nat_mul,Real.exp_nat_mul]
        _ = _ := by unfold L; congr 1; ring

#print axioms FPT.normalized_exp_hull_miss_exponential_bound
end FPT
