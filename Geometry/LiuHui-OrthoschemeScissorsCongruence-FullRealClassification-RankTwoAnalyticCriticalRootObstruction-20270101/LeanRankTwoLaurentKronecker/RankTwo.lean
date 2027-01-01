import Kronecker
import Mathlib.NumberTheory.Niven
noncomputable section
namespace Orthoscheme
open Complex
def rationalPi (a : ℝ) : Prop := ∃ r : ℚ, a=(r:ℝ)*Real.pi
theorem rationalPi_phase (a : ℝ) (ha : rationalPi a) :
    ∃ n : ℕ, 0 < n ∧ Complex.exp ((a:ℂ)*I)^n=1 := by
  obtain ⟨r,hr⟩ := ha
  refine ⟨2*r.den,Nat.mul_pos (by norm_num) r.den_pos,?_⟩
  rw [hr]
  push_cast
  exact Complex.exp_rat_mul_pi_mul_I_pow_two_mul_den r
theorem phase_rationalPi (a : ℝ)
    (ha : ∃ n : ℕ, 0 < n ∧ Complex.exp ((a:ℂ)*I)^n=1) : rationalPi a := by
  obtain ⟨n,hn,h⟩ := ha
  rw [← Complex.exp_nat_mul] at h
  obtain ⟨k,hk⟩ := Complex.exp_eq_one_iff.mp h
  have h' := congrArg Complex.im hk
  norm_num [Complex.mul_im] at h'
  have hn' : (n:ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  refine ⟨(2:ℚ)*k/n,?_⟩
  push_cast
  field_simp
  nlinarith
theorem root_phase_mul {x y : ℂ} (hx : ∃ n : ℕ, 0 < n ∧ x^n=1)
    (hy : ∃ n : ℕ, 0 < n ∧ y^n=1) : ∃ n : ℕ, 0 < n ∧ (x*y)^n=1 := by
  obtain ⟨n,hn,hx'⟩ := hx
  obtain ⟨m,hm,hy'⟩ := hy
  refine ⟨n*m,Nat.mul_pos hn hm,?_⟩
  rw [mul_pow,pow_mul,hx',one_pow,Nat.mul_comm n m,pow_mul,hy',one_pow,mul_one]
theorem root_phase_zpow {x : ℂ} (h : ∃ n : ℕ, 0 < n ∧ x^n=1) (k : ℤ) :
    ∃ n : ℕ, 0 < n ∧ (x^k)^n=1 := by
  obtain ⟨n,hn,hx⟩ := h
  refine ⟨n,hn,?_⟩
  rw [← zpow_natCast,← zpow_mul, mul_comm, zpow_mul,zpow_natCast,hx,one_zpow]
theorem rank_two_trigonometric_rationality_cleared
    {A C D : ℝ} {L : ℕ} {P Q : ℤ}
    (hL : 0 < L) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : L < P.natAbs+Q.natAbs)
    (hA : rationalPi (A+(P:ℝ)/L*D)) (hC : rationalPi (C+(Q:ℝ)/L*D))
    (hcos : Real.cos D=Real.sin A*Real.sin C)
    (hsin : Real.sin D=(P:ℝ)/L*Real.cos A*Real.sin C +
        (Q:ℝ)/L*Real.sin A*Real.cos C) : rationalPi A ∧ rationalPi C ∧ rationalPi D := by
  let tau : ℂ := (D:ℂ)/L
  let x := Complex.exp (tau*I)
  let e := Complex.exp (((A:ℂ)+(P:ℂ)*tau)*I)
  let f := Complex.exp (((C:ℂ)+(Q:ℂ)*tau)*I)
  have hL0 : (L:ℂ) ≠ 0 := by exact_mod_cast hL.ne'
  have hx : x ≠ 0 := Complex.exp_ne_zero _
  have he : ∃ n : ℕ, 0 < n ∧ e^n=1 := by
    dsimp [e,tau]
    have heq : (A:ℂ)+(P:ℂ)*(D:ℂ)/L = ((A+(P:ℝ)/L*D:ℝ):ℂ) := by push_cast; ring
    have heq' : (A:ℂ)+(P:ℂ)*((D:ℂ)/L) = ((A+(P:ℝ)/L*D:ℝ):ℂ) := by rw [← mul_div_assoc,heq]
    rw [heq']
    exact rationalPi_phase _ hA
  have hf : ∃ n : ℕ, 0 < n ∧ f^n=1 := by
    dsimp [f,tau]
    have heq : (C:ℂ)+(Q:ℂ)*(D:ℂ)/L = ((C+(Q:ℝ)/L*D:ℝ):ℂ) := by push_cast; ring
    have heq' : (C:ℂ)+(Q:ℂ)*((D:ℂ)/L) = ((C+(Q:ℝ)/L*D:ℝ):ℂ) := by rw [← mul_div_assoc,heq]
    rw [heq']
    exact rationalPi_phase _ hC
  have hDexp : Complex.exp ((D:ℂ)*I)=x^L := by
    rw [← exp_nmul]
    congr 2
    dsimp [tau]; field_simp
  have hAexp : Complex.exp ((A:ℂ)*I)=e*x^(-P) := by
    dsimp [e,x]
    rw [← exp_sub_angle]
    congr 2
    ring
  have hCexp : Complex.exp ((C:ℂ)*I)=f*x^(-Q) := by
    dsimp [f,x]
    rw [← exp_sub_angle]
    congr 2
    ring
  have hc : Complex.cos (D:ℂ) = Complex.sin (A:ℂ)*Complex.sin (C:ℂ) := by exact_mod_cast hcos
  have hsi : Complex.sin (D:ℂ) = ((P:ℝ)/L:ℝ)*Complex.cos (A:ℂ)*Complex.sin (C:ℂ) +
      ((Q:ℝ)/L:ℝ)*Complex.sin (A:ℂ)*Complex.cos (C:ℂ) := by exact_mod_cast hsin
  obtain ⟨hc',hs'⟩ := (exp_laurent_equivalence (A:=(A:ℂ)) (C:=(C:ℂ)) (D:=(D:ℂ))).mp ⟨hc,hsi⟩
  rw [hDexp,hAexp,hCexp] at hc' hs'
  push_cast at hs'
  have hr := complex_laurent_root_of_unity hL hx hP hQ hM he hf hc' hs'
  refine ⟨phase_rationalPi A ?_,phase_rationalPi C ?_,phase_rationalPi D ?_⟩
  · rw [hAexp]; exact root_phase_mul he (root_phase_zpow hr (-P))
  · rw [hCexp]; exact root_phase_mul hf (root_phase_zpow hr (-Q))
  · rw [hDexp,← zpow_natCast]; exact root_phase_zpow hr L
end Orthoscheme

#print axioms Orthoscheme.rationalPi
#print axioms Orthoscheme.rationalPi_phase
#print axioms Orthoscheme.phase_rationalPi
#print axioms Orthoscheme.root_phase_mul
#print axioms Orthoscheme.root_phase_zpow
#print axioms Orthoscheme.rank_two_trigonometric_rationality_cleared
