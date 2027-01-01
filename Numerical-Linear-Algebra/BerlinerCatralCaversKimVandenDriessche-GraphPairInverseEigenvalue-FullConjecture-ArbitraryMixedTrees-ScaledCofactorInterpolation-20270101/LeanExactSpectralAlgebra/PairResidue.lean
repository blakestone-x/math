import PairRoots
open Matrix
open scoped BigOperators

namespace GraphPair
open Polynomial
theorem base_poly_exists (N d : ℕ) (hN : 2 ≤ N) :
    ∃ P : ℝ[X], P.Monic ∧ P.natDegree=N+d-2 ∧ qpoly N*P = X^d*(X^N+1) := by
  obtain ⟨P,hP⟩ := qpoly_dvd N d hN
  have hM : (X^d*(X^N+1) : ℝ[X]).Monic := by
    apply (monic_X_pow d).mul
    simpa using (monic_X_pow_add_C (1:ℝ) (show N≠0 by omega))
  have hmP : P.Monic := (qpoly_monic N).of_mul_monic_left (hP ▸ hM)
  have hdeg := congrArg natDegree hP
  rw [natDegree_mul (pow_ne_zero _ X_ne_zero) (by exact (show (X^N+1 : ℝ[X]).Monic by simpa using (monic_X_pow_add_C (1:ℝ) (show N≠0 by omega))).ne_zero), natDegree_X_pow,
    natDegree_mul (qpoly_monic N).ne_zero hmP.ne_zero,qpoly_degree] at hdeg
  have hn : (X^N+1 : ℝ[X]).natDegree=N := by simpa using (natDegree_X_pow_add_C (R:=ℝ) (n:=N) (r:=1))
  rw [hn] at hdeg
  exact ⟨P,hmP,by omega,hP.symm⟩
noncomputable def evalC (z : ℂ) (p : ℝ[X]) : ℂ := (p.map Complex.ofRealHom).eval z
theorem eval_q_zero (N : ℕ) : evalC (alpha N) (qpoly N)=0 := by
  unfold evalC
  rw [qpoly_factor]
  simp
theorem residue_identity (N d : ℕ) (hN : 2 ≤ N) (P : ℝ[X])
    (hP : qpoly N*P = X^d*(X^N+1)) :
    (2:ℂ)*(Real.sin (theta N):ℂ)*alpha N*evalC (alpha N) P =
      Complex.I*(N:ℂ)*(alpha N)^d := by
  have h := congrArg (fun f : ℝ[X] => (derivative (f.map Complex.ofRealHom)).eval (alpha N)) hP
  simp only [Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_X,Polynomial.map_add,Polynomial.map_one,
    derivative_mul,derivative_X_pow,derivative_add,derivative_one,add_zero,eval_add,eval_mul,eval_C,
    eval_pow,eval_X,eval_one,alpha_power N hN,neg_add_cancel,mul_zero,zero_add] at h
  have hq : eval (alpha N) ((qpoly N).map Complex.ofRealHom) = 0 := eval_q_zero N
  rw [hq,zero_mul,add_zero] at h
  change eval (alpha N) (derivative ((qpoly N).map Complex.ofRealHom)) * evalC (alpha N) P =
    (alpha N)^d * ((N:ℂ)*(alpha N)^(N-1)) at h
  have hq1 : eval (alpha N) (derivative ((qpoly N).map Complex.ofRealHom)) =
    (2:ℂ)*Complex.I*(Real.sin (theta N):ℂ) := by
    simp [qpoly,derivative_mul,alpha_repr]
    ring
  rw [hq1] at h
  have hpow : alpha N^(N-1)*alpha N = -1 := by
    rw [← pow_succ,show N-1+1=N by omega,alpha_power N hN]
  have hx := congrArg (fun z : ℂ => z*alpha N) h
  change (2*Complex.I*(Real.sin (theta N):ℂ)*evalC (alpha N) P)*alpha N =
    (alpha N)^d*((N:ℂ)*alpha N^(N-1))*alpha N at hx
  rw [show (alpha N)^d*((N:ℂ)*alpha N^(N-1))*alpha N =
    (alpha N)^d*(N:ℂ)*(alpha N^(N-1)*alpha N) by ring,hpow] at hx
  linear_combination -Complex.I*hx + (2*(Real.sin (theta N):ℂ)*alpha N*evalC (alpha N) P)*Complex.I_sq
theorem residue_jacobian_injective (N d : ℕ) (hN : 2 ≤ N) (c : ℝ) (hc : c≠0)
    (P dP : ℝ[X]) (hP : qpoly N*P=X^d*(X^N+1)) (dθ dτ : ℝ)
    (h : qpoly N*dP + C (2*Real.sin (theta N)*dθ)*X*P - C (c*dτ)*X^d = 0) :
    dP=0 ∧ dθ=0 ∧ dτ=0 := by
  have he := congrArg (evalC (alpha N)) h
  unfold evalC at he
  simp only [Polynomial.map_add,Polynomial.map_sub,Polynomial.map_mul,Polynomial.map_C,Polynomial.map_X,
    Polynomial.map_pow,Polynomial.map_zero,eval_add,eval_sub,eval_mul,eval_C,eval_X,eval_pow,eval_zero,
    map_mul,map_ofNat] at he
  have hq : eval (alpha N) ((qpoly N).map Complex.ofRealHom)=0 := eval_q_zero N
  rw [hq,zero_mul,zero_add] at he
  have h2 : eval (alpha N) ((2 : ℝ[X]).map Complex.ofRealHom) = 2 := by simp
  rw [h2] at he
  have hr := residue_identity N d hN P hP
  change 2*(Real.sin (theta N):ℂ)*(dθ:ℂ)*alpha N*evalC (alpha N) P -
    (c:ℂ)*(dτ:ℂ)*alpha N^d=0 at he
  have he' : (Complex.I*(N:ℂ)*(dθ:ℂ)-(c:ℂ)*(dτ:ℂ))*alpha N^d=0 := by
    linear_combination he - (dθ:ℂ)*hr
  have hz : Complex.I*(N:ℂ)*(dθ:ℂ)-(c:ℂ)*(dτ:ℂ)=0 :=
    (mul_eq_zero.mp he').resolve_right (pow_ne_zero d (alpha_ne_zero N))
  have hi := congrArg Complex.im hz
  have hre := congrArg Complex.re hz
  simp at hi hre
  have hθ : dθ=0 := hi.resolve_left (by omega)
  have hτ : dτ=0 := hre.resolve_left hc
  rw [hθ,hτ] at h
  simp at h
  exact ⟨h.resolve_left (qpoly_monic N).ne_zero,hθ,hτ⟩
end GraphPair

#print axioms GraphPair.base_poly_exists
#print axioms GraphPair.evalC
#print axioms GraphPair.eval_q_zero
#print axioms GraphPair.residue_identity
#print axioms GraphPair.residue_jacobian_injective
