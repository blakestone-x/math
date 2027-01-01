import PairCompanion
open Matrix
open scoped BigOperators

namespace GraphPair
open Polynomial
noncomputable def theta (N : ℕ) : ℝ := Real.pi/N
noncomputable def alpha (N : ℕ) : ℂ := Complex.exp (theta N*Complex.I)
theorem theta_pos (N : ℕ) (hN : 2 ≤ N) : 0 < theta N := by unfold theta; positivity
theorem theta_lt_pi (N : ℕ) (hN : 2 ≤ N) : theta N < Real.pi := by
  unfold theta
  exact div_lt_self Real.pi_pos (by exact_mod_cast (show 1<N by omega))
theorem theta_sin_pos (N : ℕ) (hN : 2 ≤ N) : 0 < Real.sin (theta N) :=
  Real.sin_pos_of_pos_of_lt_pi (theta_pos N hN) (theta_lt_pi N hN)
theorem alpha_repr (N : ℕ) : alpha N = Real.cos (theta N)+(Real.sin (theta N):ℂ)*Complex.I := by
  unfold alpha
  rw [Complex.exp_mul_I,← Complex.ofReal_cos,← Complex.ofReal_sin]
theorem alpha_ne_zero (N : ℕ) : alpha N ≠ 0 := Complex.exp_ne_zero _
theorem alpha_power (N : ℕ) (hN : 2 ≤ N) : alpha N ^ N = -1 := by
  unfold alpha theta
  rw [← Complex.exp_nat_mul]
  have h : (N:ℂ) ≠ 0 := by exact_mod_cast (show N≠0 by omega)
  push_cast
  rw [show (N:ℂ)*(↑Real.pi / ↑N * Complex.I) = ↑Real.pi*Complex.I by field_simp]
  exact Complex.exp_pi_mul_I
theorem alpha_conj_repr (N : ℕ) :
    star (alpha N) = Real.cos (theta N)-(Real.sin (theta N):ℂ)*Complex.I := by
  rw [alpha_repr]
  change (starRingEnd ℂ) (_+_*Complex.I) = _
  simp only [map_add,map_mul,Complex.conj_ofReal,Complex.conj_I]
  ring
theorem alpha_conj_ne (N : ℕ) (hN : 2 ≤ N) : alpha N ≠ star (alpha N) := by
  intro h
  have hh := congrArg Complex.im h
  rw [alpha_conj_repr,alpha_repr] at hh
  simp only [Complex.add_im,Complex.sub_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,Complex.I_im,Complex.I_re,mul_one,mul_zero,add_zero,zero_add,zero_sub] at hh
  linarith [theta_sin_pos N hN]
theorem alpha_mul_conj (N : ℕ) : alpha N * star (alpha N) = 1 := by
  rw [alpha_conj_repr,alpha_repr]
  have h := congrArg Complex.ofReal (Real.sin_sq_add_cos_sq (theta N))
  simp only [Complex.ofReal_add,Complex.ofReal_pow,Complex.ofReal_one] at h
  linear_combination h - (Real.sin (theta N):ℂ)^2*Complex.I_sq
noncomputable def qpoly (N : ℕ) : ℝ[X] := X^2 - C (2*Real.cos (theta N))*X+1
theorem qpoly_monic (N : ℕ) : (qpoly N).Monic := by
  unfold qpoly
  monicity <;> norm_num
theorem qpoly_degree (N : ℕ) : (qpoly N).natDegree=2 := by
  unfold qpoly
  compute_degree <;> norm_num
theorem qpoly_factor (N : ℕ) : (qpoly N).map Complex.ofRealHom =
    (X-C (alpha N))*(X-C (star (alpha N))) := by
  have ha : alpha N+star (alpha N) = 2*(Real.cos (theta N):ℂ) := by
    rw [alpha_conj_repr,alpha_repr]; ring
  have hm := alpha_mul_conj N
  rw [show (X-C (alpha N))*(X-C (star (alpha N))) =
    X^2 - C (alpha N+star (alpha N))*X+C (alpha N*star (alpha N)) by
      rw [map_add,map_mul]; ring,ha,hm,C_1]
  simp [qpoly]
theorem qpoly_dvd (N d : ℕ) (hN : 2 ≤ N) : qpoly N ∣ (X:ℝ[X])^d*(X^N+1) := by
  apply (Polynomial.map_dvd_map Complex.ofRealHom Complex.ofReal_injective (qpoly_monic N)).mp
  rw [qpoly_factor]
  simp only [Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_X,Polynomial.map_add,Polynomial.map_one]
  let T : ℂ[X] := X^d*(X^N+1)
  have h1 : IsRoot T (alpha N) := by
    simp [T,Polynomial.IsRoot,alpha_power N hN]
  have hpow : (star (alpha N))^N = -1 := by
    rw [← star_pow,alpha_power N hN]; simp
  have h2 : IsRoot T (star (alpha N)) := by
    change eval _ _ = 0
    simp only [T,eval_mul,eval_pow,eval_X,eval_add,eval_one]
    rw [hpow]
    ring
  obtain ⟨F,hF⟩ := dvd_iff_isRoot.mpr h1
  have hz : eval (star (alpha N)) F = 0 := by
    unfold IsRoot at h2
    rw [hF,eval_mul,eval_sub,eval_X,eval_C] at h2
    exact (mul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr (Ne.symm (alpha_conj_ne N hN)))
  obtain ⟨G,hG⟩ := dvd_iff_isRoot.mpr (show IsRoot F (star (alpha N)) from hz)
  exact ⟨G,by change T = _; rw [hF,hG,mul_assoc]⟩
end GraphPair

#print axioms GraphPair.theta
#print axioms GraphPair.alpha
#print axioms GraphPair.theta_pos
#print axioms GraphPair.theta_lt_pi
#print axioms GraphPair.theta_sin_pos
#print axioms GraphPair.alpha_repr
#print axioms GraphPair.alpha_ne_zero
#print axioms GraphPair.alpha_power
#print axioms GraphPair.alpha_conj_repr
#print axioms GraphPair.alpha_conj_ne
#print axioms GraphPair.alpha_mul_conj
#print axioms GraphPair.qpoly
#print axioms GraphPair.qpoly_monic
#print axioms GraphPair.qpoly_degree
#print axioms GraphPair.qpoly_factor
#print axioms GraphPair.qpoly_dvd
