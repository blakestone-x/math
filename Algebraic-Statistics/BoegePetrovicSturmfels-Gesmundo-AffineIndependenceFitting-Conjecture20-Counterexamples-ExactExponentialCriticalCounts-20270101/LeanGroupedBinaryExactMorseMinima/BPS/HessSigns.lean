import BPS.HessFormula
open scoped BigOperators
open Polynomial
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem S_T_U (a b c : ℝ) : S a b c^2=T a b c+2*U a b c := by unfold S T U; ring
noncomputable def transverse (a b c : ℝ) := T a b c-(S a b c)^2/3

theorem transverse_identity (a b c : ℝ) :
    transverse a b c=(a-b)^2/2+(a+b-2*c)^2/6 := by unfold transverse S T; ring
theorem transverse_nonneg (a b c : ℝ) : 0≤transverse a b c := by rw [transverse_identity]; positivity

theorem alpha_lt_t {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) : alpha t s<t := by
  have ht0 : 0<t := by linarith
  by_cases H : ∀i,s i=0
  · have hA : A s=1 := by unfold A; simp [H,q]
    have hB : B t s=1 := by unfold B; simp [H,Hq,q]
    unfold alpha
    rw [hA,hB]
    linarith
  · push Not at H
    obtain ⟨i,hi⟩ := H
    rw [stationary_active_relation ht ht2 s hs i hi]
    have hq : 1<q (s i) := by unfold q; nlinarith [sq_pos_of_ne_zero hi]
    have hH : q (s i)<Hq t (q (s i)) := by
      unfold Hq; nlinarith [mul_pos (show 0<3*t-1 by linarith) (sub_pos.mpr hq)]
    exact (div_lt_iff₀ (Hq_pos ht0.le (q_ge_one _))).2 (mul_lt_mul_of_pos_left hH ht0)

theorem alpha_active_gt_third {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i≠0) :
    1/3<alpha t s := by
  rw [stationary_active_relation ht ht2 s hs i hi]
  apply (lt_div_iff₀ (Hq_pos (by linarith : 0≤t) (q_ge_one _))).2
  unfold Hq
  linarith

theorem active_A_H_relation {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i≠0) :
    2*B t s*t/Hq t (q (s i))=A s/q (s i) := by
  have he := stationary_active_relation ht ht2 s hs i hi
  unfold alpha at he
  have hB := (B_pos (by linarith : 0≤t) s).ne'
  have hH := (Hq_pos (by linarith : 0≤t) (q_ge_one (s i))).ne'
  have hq := (q_pos (s i)).ne'
  field_simp [hB,hH,hq] at he ⊢
  linarith

noncomputable def transCoefficient (t : ℝ) (s : ι→ℝ) (i : ι) :=
  if s i=0 then A s+t*B t s else A s*(4-q (s i))/(2*(q (s i))^2)
noncomputable def longCoefficient (t : ℝ) (s : ι→ℝ) (i : ι) :=
  if s i=0 then (A s-2*t*B t s)/3 else 2*A s*(s i)^2/(q (s i))^2*(alpha t s-1/3)
noncomputable def globalCoefficient (t : ℝ) (s : ι→ℝ) := (A s/2)*(1-alpha t s)

theorem local_exact_decomposition {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (a b c : ℝ) :
    A s*n2 (s i) a b c-2*B t s*h2 t (s i) a b c
       -globalCoefficient t s*(n1 (s i) a b c)^2 =
       transCoefficient t s i*transverse a b c+longCoefficient t s i*(S a b c)^2 := by
  by_cases hi : s i=0
  · simp [hi,n1,n2,h2,q,Hq,globalCoefficient,transCoefficient,longCoefficient,transverse]
    unfold T U S
    ring
  · rw [transCoefficient,longCoefficient,if_neg hi,if_neg hi]
    have he := active_A_H_relation ht ht2 s hs i hi
    have hq := (q_pos (s i)).ne'
    have hH := (Hq_pos (by linarith : 0≤t) (q_ge_one (s i))).ne'
    have hh : 2*B t s*h2 t (s i) a b c=A s/q (s i)*U a b c := by
      unfold h2
      calc
        _= (2*B t s*t/Hq t (q (s i)))*U a b c := by ring
        _=_ := by rw [he]
    rw [hh]
    unfold n2 n1 transverse globalCoefficient
    have hS : (S a b c)^2=T a b c+2*U a b c := S_T_U _ _ _
    have hsq : (s i)^2=q (s i)-1 := by unfold q; ring
    field_simp [hq]
    -- Clear the algebra without unfolding q or the global products.
    rw [hsq]
    unfold T U S
    ring

theorem actual_directional_decomposition {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s a b c : ι→ℝ) (hs : groupStationary t s s s) :
    directionalHessian t s a b c =
      2*((∑ i,(transCoefficient t s i*transverse (a i) (b i) (c i)+
                    longCoefficient t s i*(S (a i) (b i) (c i))^2))+
        globalCoefficient t s*(∑ i,n1 (s i) (a i) (b i) (c i))^2) := by
  rw [directional_Hessian_coeff,critical_coeff_simplified ht ht2 s a b c hs]
  have he : (∑ i,(A s*n2 (s i) (a i) (b i) (c i)-2*B t s*h2 t (s i) (a i) (b i) (c i)-
      (A s/2)*(1-alpha t s)*(n1 (s i) (a i) (b i) (c i))^2)) =
      ∑ i,(transCoefficient t s i*transverse (a i) (b i) (c i)+longCoefficient t s i*(S (a i) (b i) (c i))^2) :=
    Finset.sum_congr rfl (fun i _=>local_exact_decomposition ht ht2 s hs i (a i) (b i) (c i))
  rw [he]
  rfl

theorem trans_coefficient_positive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) : 0<transCoefficient t s i := by
  have ht0 : 0<t := by linarith
  unfold transCoefficient
  split_ifs with hi
  · exact add_pos (A_pos s) (mul_pos ht0 (B_pos ht0.le s))
  · have h := (group_bound_and_positive ht0 ht2 s s s hs i).1
    have h1 := abs_le.mp h
    have h2 : q (s i)<4 := by unfold q; nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0≤t+|s i| by positivity),sq_abs (s i)]
    exact div_pos (mul_pos (A_pos s) (sub_pos.mpr h2)) (mul_pos (by norm_num) (pow_pos (q_pos _) _))

theorem long_positive_active {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i≠0) :
    0<longCoefficient t s i := by
  rw [longCoefficient,if_neg hi]
  exact mul_pos (div_pos (mul_pos (mul_pos (by norm_num) (A_pos s)) (sq_pos_of_ne_zero hi)) (pow_pos (q_pos _) _))
    (sub_pos.mpr (alpha_active_gt_third ht ht2 s hs i hi))

theorem long_negative_inactive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i=0) :
    longCoefficient t s i<0 := by
  rw [longCoefficient,if_pos hi]
  have ha := alpha_lt_t ht ht2 s hs
  unfold alpha at ha
  have hB := B_pos (by linarith : 0≤t) s
  have H := (div_lt_iff₀ (mul_pos (by norm_num) hB)).1 ha
  linarith

theorem global_coefficient_positive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) : 0<globalCoefficient t s :=
  mul_pos (div_pos (A_pos s) (by norm_num)) (sub_pos.mpr (by linarith [alpha_lt_t ht ht2 s hs]))

end BPS

#print axioms BPS.S_T_U
#print axioms BPS.transverse_identity
#print axioms BPS.transverse_nonneg
#print axioms BPS.alpha_lt_t
#print axioms BPS.alpha_active_gt_third
#print axioms BPS.active_A_H_relation
#print axioms BPS.local_exact_decomposition
#print axioms BPS.actual_directional_decomposition
#print axioms BPS.trans_coefficient_positive
#print axioms BPS.long_positive_active
#print axioms BPS.long_negative_inactive
#print axioms BPS.global_coefficient_positive
