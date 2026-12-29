import SmallRoots
namespace Tutte
open Complex Matrix
open scoped BigOperators

theorem U_add (a b:ℂ) : U a*U b=U (a+b) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [U,mul_apply,Fin.sum_univ_two]; ring

theorem U_power (a:ℂ) (j:ℕ):U a^j=U ((j:ℂ)*a) := by
  induction j with
  | zero =>
    ext i j
    fin_cases i <;> fin_cases j <;> simp [U]
  | succ j ih =>
    rw [pow_succ,ih,U_add,Nat.cast_succ]
    congr 1
    ring

theorem P_translation (s:ℂ) (hs:s≠0):P s 1=s • U s⁻¹ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [P,U,hs]

theorem P_power_translation (s:ℂ) (hs:s≠0) (j:ℕ) :
    P s 1^j = s^j • U ((j:ℂ)*s⁻¹) := by
  rw [P_translation s hs]
  rw [smul_pow,U_power]

theorem scale_lox (c:ℂ) (hc:c≠0) (M:M2) (h:Lox M):Lox (c • M) := by
  obtain ⟨a,b,ht,hd,ha,hb,hn⟩:=h
  refine ⟨c*a,c*b,?_,?_,mul_ne_zero hc ha,mul_ne_zero hc hb,?_⟩
  · rw [trace_smul,smul_eq_mul,←ht]; ring
  · rw [det_smul,Fintype.card_fin,←hd]; ring
  · rw [normSq_mul,normSq_mul]
    intro he
    exact hn (mul_left_cancel₀ (mt normSq_eq_zero.mp hc) he)

theorem lox_norm_trace (M:M2) (hd:normSq M.det=1) (ht:4<normSq M.trace):Lox M := by
  obtain ⟨a,b,hab,hprod,ha,hb⟩:=spectral_exists M (by intro h; simp [h] at hd)
  refine ⟨a,b,hab,hprod,ha,hb,?_⟩
  intro h
  have hgood:=equal_modulus_trace a b ha hb h
  rw [hab,hprod] at hgood
  let z:=M.trace^2/M.det
  have hz:normSq z≤16:=by
    change z.im=0 ∧ 0≤z.re ∧ z.re≤4 at hgood
    rw [normSq_apply,hgood.1]
    nlinarith [mul_nonneg hgood.2.1 (sub_nonneg.mpr hgood.2.2)]
  have hz':normSq z=(normSq M.trace)^2:=by dsimp [z]; rw [normSq_div,map_pow,hd,div_one]
  rw [hz'] at hz
  nlinarith

theorem translation_case (x s:ℂ) (hn:normSq x=1) (hs:s≠0) :
    ∃ j:ℕ,Lox (P s 1^j*S x) := by
  obtain ⟨j,hj⟩:=exists_nat_gt (‖s‖*(2+‖x+1‖))
  have hspos:0<‖s‖:=norm_pos_iff.mpr hs
  have hlarge : 2+‖x+1‖<‖(j:ℂ)*s⁻¹‖ := by
    rw [norm_mul,norm_inv,Complex.norm_natCast]
    exact (lt_div_iff₀ hspos).2 (by nlinarith)
  have htriangle:‖(j:ℂ)*s⁻¹‖≤‖x+(j:ℂ)*s⁻¹+1‖+‖x+1‖ := by
    have h:=norm_sub_le (x+(j:ℂ)*s⁻¹+1) (x+1)
    convert h using 2; ring
  have hnorm : 4<normSq (x+(j:ℂ)*s⁻¹+1) := by
    rw [normSq_eq_norm_sq]
    nlinarith
  have hlox:Lox (U ((j:ℂ)*s⁻¹)*S x):=lox_norm_trace _ (by rw [US_det,hn]) (by rw [US_trace]; exact hnorm)
  refine ⟨j,?_⟩
  rw [P_power_translation s hs,smul_mul_assoc]
  exact scale_lox _ (pow_ne_zero _ hs) _ hlox

theorem geom_nonzero (x:ℂ):∃ k:ℕ,3≤k ∧ geom x k≠0 := by
  by_cases h:geom x 3=0
  · use 4
    refine ⟨by decide,?_⟩
    intro h4
    rw [geom] at h4
    rw [h] at h4
    simp at h4
  · exact ⟨3,by decide,h⟩

end Tutte

#print axioms Tutte.U_add
#print axioms Tutte.U_power
#print axioms Tutte.P_translation
#print axioms Tutte.P_power_translation
#print axioms Tutte.scale_lox
#print axioms Tutte.lox_norm_trace
#print axioms Tutte.translation_case
#print axioms Tutte.geom_nonzero
