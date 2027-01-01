import BPS.HessPoly
open scoped BigOperators
open Polynomial
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def A (s : ι→ℝ) := ∏ i,q (s i)^3
noncomputable def B (t : ℝ) (s : ι→ℝ) := ∏ i,Hq t (q (s i))

noncomputable def n1 (s a b c : ℝ) := 2*s*S a b c/q s
noncomputable def n2 (s a b c : ℝ) := T a b c/q s+4*s^2*U a b c/(q s)^2
noncomputable def h1 (t s a b c : ℝ) := 2*t*s*S a b c/Hq t (q s)
noncomputable def h2 (t s a b c : ℝ) := t*U a b c/Hq t (q s)

omit [DecidableEq ι] in
theorem A_pos (s : ι→ℝ) : 0<A s := Finset.prod_pos (fun i _=>pow_pos (q_pos (s i)) _)
omit [DecidableEq ι] in
theorem B_pos {t : ℝ} (ht : 0≤t) (s : ι→ℝ) : 0<B t s :=
  Finset.prod_pos (fun i _=>Hq_pos ht (q_ge_one (s i)))

theorem NP_norm_coeff_one (s a b c : ℝ) : (NP s a b c).coeff 1/(NP s a b c).coeff 0=n1 s a b c := by
  rw [NP_coeff_one,NP_coeff_zero]
  unfold n1
  field_simp [(q_pos _).ne']

theorem NP_norm_coeff_two (s a b c : ℝ) : (NP s a b c).coeff 2/(NP s a b c).coeff 0=n2 s a b c := by
  rw [NP_coeff_two,NP_coeff_zero]
  unfold n2
  field_simp [(q_pos _).ne']

theorem HP_norm_coeff_one (t s a b c : ℝ) :
    (HP t s a b c).coeff 1/(HP t s a b c).coeff 0=h1 t s a b c := by
  rw [HP_coeff_one,HP_coeff_zero]; rfl

theorem HP_norm_coeff_two (t s a b c : ℝ) :
    (HP t s a b c).coeff 2/(HP t s a b c).coeff 0=h2 t s a b c := by
  rw [HP_coeff_two,HP_coeff_zero]; rfl

omit [DecidableEq ι] in
theorem directional_coeff_formula {t : ℝ} (ht : 0≤t) (s a b c : ι→ℝ) :
    (directionP t s a b c).coeff 2 =
     A s*((∑ i,n2 (s i) (a i) (b i) (c i))+
       (((∑ i,n1 (s i) (a i) (b i) (c i))^2)-
         ∑ i,(n1 (s i) (a i) (b i) (c i))^2)/2)-
     2*B t s*((∑ i,h2 t (s i) (a i) (b i) (c i))+
       (((∑ i,h1 t (s i) (a i) (b i) (c i))^2)-
         ∑ i,(h1 t (s i) (a i) (b i) (c i))^2)/2) := by
  unfold directionP
  rw [Polynomial.coeff_sub,Polynomial.coeff_C_mul,general_prod_coeff_two,general_prod_coeff_two]
  · simp only [NP_norm_coeff_one,NP_norm_coeff_two,HP_norm_coeff_one,HP_norm_coeff_two]
    simp only [NP_coeff_zero,HP_coeff_zero,A,B]
    ring
  · intro i _
    rw [HP_coeff_zero]
    exact (Hq_pos ht (q_ge_one _)).ne'
  · intro i _
    rw [NP_coeff_zero]; exact (pow_pos (q_pos _) _).ne'

theorem group_Hq_eq (t s : ℝ) : H t s s s=Hq t (q s) := by unfold H Hq q; ring
theorem group_N_eq (s : ℝ) : N s s s=q s^3 := by unfold N; ring

omit [DecidableEq ι] in
theorem group_ratio_AB (t : ℝ) (s : ι→ℝ) :
    (∏ i,H t (s i) (s i) (s i)/N (s i) (s i) (s i))=B t s/A s := by
  simp only [group_Hq_eq,group_N_eq,Finset.prod_div_distrib,A,B]

noncomputable def alpha (t : ℝ) (s : ι→ℝ) := A s/(2*B t s)

theorem stationary_active_relation {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i≠0) :
    alpha t s=t*q (s i)/Hq t (q (s i)) := by
  have ht0 : 0<t := by linarith
  have h := group_active_ratio ht0 ht2 s s s hs i hi
  rw [group_Hq_eq,group_ratio_AB] at h
  have hA := A_pos s
  have hB := B_pos ht0.le s
  have hq := q_pos (s i)
  have hH := Hq_pos ht0.le (q_ge_one (s i))
  unfold alpha
  field_simp [hA.ne',hB.ne',hq.ne',hH.ne'] at h ⊢
  nlinarith

theorem h1_eq_alpha_n1 {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s a b c : ι→ℝ) (hs : groupStationary t s s s) (i : ι) :
    h1 t (s i) (a i) (b i) (c i)=alpha t s*n1 (s i) (a i) (b i) (c i) := by
  by_cases h : s i=0
  · simp [h,h1,n1]
  · rw [stationary_active_relation ht ht2 s hs i h]
    unfold h1 n1
    field_simp [(q_pos _).ne', (Hq_pos (by linarith : 0≤t) (q_ge_one _)).ne']

theorem critical_coeff_simplified {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s a b c : ι→ℝ) (hs : groupStationary t s s s) :
    (directionP t s a b c).coeff 2 =
    (∑i,(A s*n2 (s i) (a i) (b i) (c i)-2*B t s*h2 t (s i) (a i) (b i) (c i)
       -(A s/2)*(1-alpha t s)*(n1 (s i) (a i) (b i) (c i))^2))+
    (A s/2)*(1-alpha t s)*(∑i,n1 (s i) (a i) (b i) (c i))^2 := by
  rw [directional_coeff_formula (by linarith : 0≤t)]
  simp_rw [h1_eq_alpha_n1 ht ht2 s a b c hs]
  simp only [mul_pow,←Finset.mul_sum,Finset.sum_sub_distrib]
  have hB := (B_pos (by linarith : 0≤t) s).ne'
  unfold alpha
  field_simp [hB]
  ring

end BPS

#print axioms BPS.A_pos
#print axioms BPS.B_pos
#print axioms BPS.NP_norm_coeff_one
#print axioms BPS.NP_norm_coeff_two
#print axioms BPS.HP_norm_coeff_one
#print axioms BPS.HP_norm_coeff_two
#print axioms BPS.directional_coeff_formula
#print axioms BPS.group_Hq_eq
#print axioms BPS.group_N_eq
#print axioms BPS.group_ratio_AB
#print axioms BPS.stationary_active_relation
#print axioms BPS.h1_eq_alpha_n1
#print axioms BPS.critical_coeff_simplified
