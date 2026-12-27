import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

namespace RectanglePlate

theorem positive_form_cross (a b c d x y : ℝ)
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d)
    (hx : |x|≤Real.sqrt (a*c)) (hy : |y|≤Real.sqrt (b*d)) :
    |y-x| ≤ Real.sqrt ((a+b)*(c+d)) := by
  have h₁ := Real.sq_sqrt (mul_nonneg ha hc)
  have h₂ := Real.sq_sqrt (mul_nonneg hb hd)
  have h₃ := Real.sq_sqrt (mul_nonneg (add_nonneg ha hb) (add_nonneg hc hd))
  have h₄ : Real.sqrt (a*c) * Real.sqrt (b*d) ≤ (a*d+b*c)/2 := by
    have h : (Real.sqrt (a*c)*Real.sqrt (b*d))^2 = (a*d)*(b*c) := by
      rw [mul_pow,h₁,h₂]
      ring
    have hsum : 0≤a*d+b*c := add_nonneg (mul_nonneg ha hd) (mul_nonneg hb hc)
    have hprod : 0 ≤ Real.sqrt (a*c)*Real.sqrt (b*d) := by positivity
    nlinarith [sq_nonneg (a*d-b*c),
      mul_self_le_mul_self (show 0≤Real.sqrt (a*c)*Real.sqrt (b*d) from hprod)
        (le_refl (Real.sqrt (a*c)*Real.sqrt (b*d)))]
  have hs : (Real.sqrt (a*c)+Real.sqrt (b*d))^2 ≤ (Real.sqrt ((a+b)*(c+d)))^2 := by
    nlinarith
  have hsum : Real.sqrt (a*c)+Real.sqrt (b*d) ≤ Real.sqrt ((a+b)*(c+d)) := by
    nlinarith [Real.sqrt_nonneg (a*c),Real.sqrt_nonneg (b*d), Real.sqrt_nonneg ((a+b)*(c+d))]
  exact (abs_sub _ _).trans (by linarith)

theorem odd_defect (M N d E : ℝ) (hN : 0≤N) (hM : 996*N≤M)
    (hd : d≤156) (hE : M-d*N≤E) : (4/5)*M≤E := by
  have hh := mul_le_mul_of_nonneg_right hd hN
  linarith

theorem even_defect (P N d E : ℝ) (h₀ : 0≤E) (h₁ : P-d*N≤E) :
    max 0 (P-d*N) ≤ E := max_le h₀ h₁

theorem square_completion (x s P M : ℝ) (hx : 0≤x) (hP : 0≤P) (hM : 0≤M)
    (hs : s^2=x*(x+2)) :
    -(x*(2-4/5)/(x+4/5))*P ≤ x*P+(x+4/5)*M-2*|s| *Real.sqrt (P*M) := by
  have hden : 0<x+4/5 := by linarith
  have hroot := Real.sq_sqrt (mul_nonneg hP hM)
  have hAbs := sq_abs s
  have hh : 0 ≤ ((x+4/5)*Real.sqrt (P*M)-|s| *P)^2 := sq_nonneg _
  have hmain : 0 ≤ P*((x+4/5)^2*M-2*(x+4/5)*|s| *Real.sqrt (P*M)+s^2*P) := by
    calc
      0 ≤ ((x+4/5)*Real.sqrt (P*M)-|s| *P)^2 := hh
      _ = P*((x+4/5)^2*M-2*(x+4/5)*|s| *Real.sqrt (P*M)+s^2*P) := by
        calc
          _ = (x+4/5)^2*(Real.sqrt (P*M))^2-2*(x+4/5)*Real.sqrt (P*M)*|s| *P+|s| ^2*P^2 := by ring
          _ = _ := by rw [hroot,hAbs]; ring
  have hm : 0 ≤ (x+4/5)^2*M-2*(x+4/5)*|s| *Real.sqrt (P*M)+s^2*P := by
    by_cases h : P=0
    · simp [h]
      positivity
    · have hp : 0<P := lt_of_le_of_ne hP (Ne.symm h)
      exact nonneg_of_mul_nonneg_right hmain hp
  have hh' : -(x*(2-4/5))*P ≤
      (x*P+(x+4/5)*M-2*|s| *Real.sqrt (P*M))*(x+4/5) := by
    rw [hs] at hm
    nlinarith
  apply le_of_mul_le_mul_right _ hden
  calc
    -(x*(2-4/5)/(x+4/5))*P*(x+4/5) = -(x*(2-4/5))*P := by field_simp
    _ ≤ _ := hh'


noncomputable def defect (x : ℝ) : ℝ := x*(2-4/5)/(x+4/5)

theorem defect_bounds (x : ℝ) (hx : 0≤x) (hx1 : x≤1) :
    0≤defect x ∧ defect x≤2/3 ∧ defect x≤(3/2)*x := by
  have hp : 0<x+4/5 := by linarith
  unfold defect
  refine ⟨by positivity, ?_, ?_⟩
  · apply (div_le_iff₀ hp).2
    linarith
  · apply (div_le_iff₀ hp).2
    nlinarith

theorem absorb_defect (P d N D : ℝ)
    (hD : 0≤D) (hD1 : D≤1) :
    -D*d*N ≤ max 0 (P-d*N)-D*P := by
  by_cases h : P≤d*N
  · rw [max_eq_left (by linarith)]
    have hh := mul_le_mul_of_nonneg_left h hD
    nlinarith
  · rw [max_eq_right (by linarith)]
    have hh := mul_nonneg (show 0≤1-D by linarith) (show 0≤P-d*N by linarith)
    nlinarith

theorem small_defect_bound (α d x s P M Np Nm : ℝ)
    (hα : 480≤α) (hd : 0≤d) (hd1 : d≤156)
    (hx : 0≤x) (hx1 : x≤1) (hs : s^2=x*(x+2))
    (hP : 0≤P) (hM : 0≤M) (hNp : 0≤Np) (hNm : 0≤Nm) :
    700*x*(Np+Nm) ≤
      2*α*x*(Np+Nm)+max 0 (P-d*Np)+x*P+(x+4/5)*M-2*|s| * Real.sqrt (P*M) := by
  have hcomplete := square_completion x s P M hx hP hM hs
  change -defect x*P ≤ _ at hcomplete
  have hD := defect_bounds x hx hx1
  have habs := absorb_defect P d Np (defect x) hD.1 (by linarith [hD.2.1])
  have hdNp : 0≤d*Np := mul_nonneg hd hNp
  have h1 := mul_le_mul_of_nonneg_right hD.2.2 hdNp
  have h2 := mul_le_mul_of_nonneg_right hd1 (mul_nonneg hx hNp)
  have h3 := mul_le_mul_of_nonneg_right hα (mul_nonneg hx (add_nonneg hNp hNm))
  have h4 : 0 ≤ x*Nm := mul_nonneg hx hNm
  nlinarith

theorem large_defect_bound (α d x N : ℝ)
    (hα : 480≤α) (hd : d≤156) (hx : 1≤x) (hN : 0≤N) :
    700*x*N ≤ (2*α*x-d)*N := by
  have h1 := mul_le_mul_of_nonneg_right hα (mul_nonneg (by linarith : 0≤x) hN)
  have h2 := mul_le_mul_of_nonneg_right hd hN
  have h3 := mul_le_mul_of_nonneg_right hx hN
  nlinarith

theorem coefficient_nonneg (x s : ℝ) (hx : 0≤x) (hs : s^2=x*(x+2)) :
    0≤1+x-s ∧ 0≤1+x+s := by
  constructor <;> nlinarith

theorem qt_large_baseline (α β N A B C x s : ℝ)
    (hx : 0≤x) (hs : s^2=x*(x+2)) (hA : α*N≤A)
    (hB : α*N≤B) (hC : β*N≤C) :
    2*α*(1+x)*N+2*β*N ≤ (1+x-s)*A+(1+x+s)*B+2*C := by
  have hh := coefficient_nonneg x s hx hs
  have h₁ := mul_le_mul_of_nonneg_left hA hh.1
  have h₂ := mul_le_mul_of_nonneg_left hB hh.2
  nlinarith

theorem spectral_defect_bound (α β lam d x s P M Np Nm Ep Em K A B C : ℝ)
    (hα : 480≤α) (hd : 0≤d) (hd1 : d≤156) (hlam : lam=2*α+2*β+d)
    (hx : 0≤x) (hs : s^2=x*(x+2))
    (hP : 0≤P) (hNp : 0≤Np) (hNm : 0≤Nm) (hM : 996*Nm≤M)
    (hEp0 : 0≤Ep) (hEp1 : P-d*Np≤Ep) (hEm : M-d*Nm≤Em)
    (hK : |K| ≤ Real.sqrt (P*M))
    (hA : α*(Np+Nm)≤A) (hB : α*(Np+Nm)≤B) (hC : β*(Np+Nm)≤C)
    (hAB : A+B=2*α*(Np+Nm)+P+M) (hBA : B-A=2*K)
    (hE : A+B+2*C-lam*(Np+Nm)=Ep+Em) :
    lam*(Np+Nm)+700*x*(Np+Nm) ≤ (1+x-s)*A+(1+x+s)*B+2*C := by
  by_cases hx1 : x≤1
  · have hM' : 0≤M := by linarith
    have hsmall := small_defect_bound α d x s P M Np Nm hα hd hd1 hx hx1 hs hP hM' hNp hNm
    have he := even_defect P Np d Ep hEp0 hEp1
    have ho := odd_defect M Nm d Em hNm hM hd1 hEm
    have hcross : -2*|s| * Real.sqrt (P*M) ≤ 2*s*K := by
      have hh : |s*K|≤|s| * Real.sqrt (P*M) := by
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left hK (abs_nonneg _)
      have hh2 := neg_abs_le (s*K)
      linarith
    have hq : (1+x-s)*A+(1+x+s)*B+2*C-lam*(Np+Nm) =
        Ep+Em+2*α*x*(Np+Nm)+x*(P+M)+2*s*K := by
      calc
        _ = A+B+2*C-lam*(Np+Nm)+x*(A+B)+s*(B-A) := by ring
        _ = _ := by rw [hE,hAB,hBA]; ring
    linarith
  · have hh := qt_large_baseline α β (Np+Nm) A B C x s hx hs hA hB hC
    have hl := large_defect_bound α d x (Np+Nm) hα hd1 (by linarith) (by linarith)
    rw [hlam]
    nlinarith

theorem d_bound (α β lam : ℝ) (hα : 480≤α) (hβ : 90≤β)
    (hlam : lam≤1296) (hlow : 2*α+2*β≤lam) :
    0≤lam-(2*α+2*β) ∧ lam-(2*α+2*β)≤156 := by constructor <;> linarith

theorem square_gap (α α₂ β lam : ℝ) (hα : α≤504) (hα₂ : 1500≤α₂)
    (hd : lam-(2*α+2*β)≤156) :
    lam+840≤2*α+2*β+(α₂-α) := by linarith

noncomputable def beamF (x : ℝ) : ℝ := x^2*(1-x)^2
noncomputable def beamF1 (x : ℝ) : ℝ := 2*x-6*x^2+4*x^3
noncomputable def beamF2 (x : ℝ) : ℝ := 2-12*x+12*x^2

theorem beam_deriv (x : ℝ) : HasDerivAt beamF (beamF1 x) x := by
  unfold beamF beamF1
  convert ((hasDerivAt_pow 2 x).mul
    (((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)).pow 2)) using 1
  simp only [Pi.sub_apply,Pi.pow_apply,id_eq]
  ring

theorem beam_deriv2 (x : ℝ) : HasDerivAt beamF1 (beamF2 x) x := by
  unfold beamF1 beamF2
  convert (((hasDerivAt_id x).const_mul 2).sub ((hasDerivAt_pow 2 x).const_mul 6)).add
    ((hasDerivAt_pow 3 x).const_mul 4) using 1
  ring

theorem clamped_endpoints : beamF 0=0 ∧ beamF 1=0 ∧ beamF1 0=0 ∧ beamF1 1=0 := by
  norm_num [beamF,beamF1]

open MeasureTheory intervalIntegral

theorem beam_norm_integral : (∫ x in (0:ℝ)..1, beamF x^2) = 1/630 := by
  let F := fun x : ℝ => (1/5)*x^5-(2/3)*x^6+(6/7)*x^7-(1/2)*x^8+(1/9)*x^9
  have hD : ∀ x : ℝ, HasDerivAt F (beamF x^2) x := by
    intro x
    unfold F beamF
    convert (((((hasDerivAt_pow 5 x).const_mul (1/5)).sub
      ((hasDerivAt_pow 6 x).const_mul (2/3))).add
      ((hasDerivAt_pow 7 x).const_mul (6/7))).sub
      ((hasDerivAt_pow 8 x).const_mul (1/2))).add
      ((hasDerivAt_pow 9 x).const_mul (1/9)) using 1
    ring
  have hC : Continuous (fun x : ℝ => beamF x^2) := by unfold beamF; fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hD x) (hC.intervalIntegrable 0 1)]
  norm_num [F]

theorem beam_grad_integral : (∫ x in (0:ℝ)..1, beamF1 x^2) = 2/105 := by
  let F := fun x : ℝ => (4/3)*x^3-6*x^4+(52/5)*x^5-8*x^6+(16/7)*x^7
  have hD : ∀ x : ℝ, HasDerivAt F (beamF1 x^2) x := by
    intro x
    unfold F beamF1
    convert (((((hasDerivAt_pow 3 x).const_mul (4/3)).sub
      ((hasDerivAt_pow 4 x).const_mul 6)).add
      ((hasDerivAt_pow 5 x).const_mul (52/5))).sub
      ((hasDerivAt_pow 6 x).const_mul 8)).add
      ((hasDerivAt_pow 7 x).const_mul (16/7)) using 1
    ring
  have hC : Continuous (fun x : ℝ => beamF1 x^2) := by unfold beamF1; fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hD x) (hC.intervalIntegrable 0 1)]
  norm_num [F]

theorem beam_curvature_integral : (∫ x in (0:ℝ)..1, beamF2 x^2) = 4/5 := by
  let F := fun x : ℝ => 4*x-24*x^2+64*x^3-72*x^4+(144/5)*x^5
  have hD : ∀ x : ℝ, HasDerivAt F (beamF2 x^2) x := by
    intro x
    unfold F beamF2
    convert (((((hasDerivAt_id x).const_mul 4).sub
      ((hasDerivAt_pow 2 x).const_mul 24)).add
      ((hasDerivAt_pow 3 x).const_mul 64)).sub
      ((hasDerivAt_pow 4 x).const_mul 72)).add
      ((hasDerivAt_pow 5 x).const_mul (144/5)) using 1
    ring
  have hC : Continuous (fun x : ℝ => beamF2 x^2) := by unfold beamF2; fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hD x) (hC.intervalIntegrable 0 1)]
  norm_num [F]

theorem beam_trial_quotients :
    (∫ x in (0:ℝ)..1, beamF2 x^2)/(∫ x in (0:ℝ)..1, beamF x^2) = 504 ∧
    (∫ x in (0:ℝ)..1, beamF1 x^2)/(∫ x in (0:ℝ)..1, beamF x^2) = 12 := by
  rw [beam_curvature_integral,beam_grad_integral,beam_norm_integral]
  norm_num

theorem square_product_trial :
    2*((∫ x in (0:ℝ)..1, beamF2 x^2)/(∫ x in (0:ℝ)..1, beamF x^2)) +
    2*((∫ x in (0:ℝ)..1, beamF1 x^2)/(∫ x in (0:ℝ)..1, beamF x^2))^2 = 1296 := by
  rw [beam_trial_quotients.1,beam_trial_quotients.2]
  norm_num

theorem pi_constants : (3*Real.pi/2)^4>480 ∧ (2*Real.pi)^4>1500 ∧ Real.pi^4>90 := by
  have hp := Real.pi_gt_d2
  have h1 : (3*(3.14:ℝ)/2)^4 < (3*Real.pi/2)^4 := by gcongr
  have h2 : (2*(3.14:ℝ))^4 < (2*Real.pi)^4 := by gcongr
  have h3 : (3.14:ℝ)^4 < Real.pi^4 := by gcongr
  norm_num at h1 h2 h3
  exact ⟨by linarith,by linarith,by linarith⟩

theorem quadratic_discriminant (a b c : ℝ) (ha : 0≤a)
    (h : ∀ t : ℝ, 0≤a*t^2+2*b*t+c) : b^2≤a*c := by
  by_cases hz : a=0
  · by_cases hb : b=0
    · simp [hb,hz]
    · have hh := h (-(c+1)/(2*b))
      have he : a*(-(c+1)/(2*b))^2+2*b*(-(c+1)/(2*b))+c = -1 := by
        rw [hz]
        field_simp
        ring
      linarith
  · have hh := h (-b/a)
    have ha' : 0<a := lt_of_le_of_ne ha (Ne.symm hz)
    have he : (a*(-b/a)^2+2*b*(-b/a)+c)*a = a*c-b^2 := by
      field_simp
      ring
    have hm := mul_nonneg hh ha
    rw [he] at hm
    linarith

section Forms
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem form_cauchy (F : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (hs : ∀ u v, F u v = F v u)
    (hp : ∀ u, 0≤F u u) (u v : V) :
    |F u v| ≤ Real.sqrt (F u u * F v v) := by
  have hh : (F u v)^2 ≤ F u u * F v v := by
    apply quadratic_discriminant _ _ _ (hp u)
    intro t
    have h := hp (t • u+v)
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at h
    rw [hs v u] at h
    nlinarith
  have hroot := Real.sq_sqrt (mul_nonneg (hp u) (hp v))
  have hAbs := sq_abs (F u v)
  nlinarith [Real.sqrt_nonneg (F u u*F v v),abs_nonneg (F u v)]

theorem two_form_cross (F G : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (hFs : ∀ u v, F u v = F v u) (hGs : ∀ u v, G u v = G v u)
    (hFp : ∀ u, 0≤F u u) (hGp : ∀ u, 0≤G u u) (u v : V) :
    |G u v-F u v| ≤ Real.sqrt ((F u u+G u u)*(F v v+G v v)) :=
  positive_form_cross (F u u) (G u u) (F v v) (G v v) (F u v) (G u v)
    (hFp u) (hGp u) (hFp v) (hGp v) (form_cauchy F hFs hFp u v) (form_cauchy G hGs hGp u v)

end Forms

noncomputable def aspectDefect (a b : ℝ) : ℝ := ((a/b)^2+(b/a)^2)/2-1

theorem aspect_defect_identity (a b : ℝ) (ha : 0<a) (hb : 0<b) :
    aspectDefect a b = ((a/b)-(b/a))^2/2 := by
  unfold aspectDefect
  field_simp
  ring

theorem aspect_defect_nonnegative (a b : ℝ) (ha : 0<a) (hb : 0<b) :
    0≤aspectDefect a b := by
  rw [aspect_defect_identity a b ha hb]
  positivity

theorem aspect_defect_zero (a b : ℝ) (ha : 0<a) (hb : 0<b) :
    aspectDefect a b=0 ↔ a=b := by
  rw [aspect_defect_identity a b ha hb]
  constructor
  · intro h
    have hh : a/b-b/a=0 := by nlinarith
    have hEq : a/b = b/a := by linarith
    have hsq : a^2=b^2 := by
      have h' := congrArg (fun x : ℝ => x*(a*b)) hEq
      field_simp at h'
      nlinarith
    nlinarith
  · rintro rfl
    ring

theorem rectangular_area_strict (a b lam value : ℝ) (ha : 0<a) (hb : 0<b)
    (h : (lam+700*aspectDefect a b)/(a*b)^2 ≤ value) (hne : a≠b) :
    lam/(a*b)^2 < value := by
  have hz : aspectDefect a b ≠ 0 := fun he => hne ((aspect_defect_zero a b ha hb).1 he)
  have hp : 0<aspectDefect a b := lt_of_le_of_ne (aspect_defect_nonnegative a b ha hb) hz.symm
  apply lt_of_lt_of_le _ h
  apply div_lt_div_of_pos_right _ (by positivity)
  linarith

theorem rectangular_perimeter_strict (a b lam value : ℝ) (ha : 0<a) (hb : 0<b)
    (hl : 0<lam) (h : (lam+700*aspectDefect a b)/(a*b)^2 ≤ value) (hne : a≠b) :
    lam/((a+b)/2)^4 < value := by
  have h1 := rectangular_area_strict a b lam value ha hb h hne
  have h2 : a*b ≤ ((a+b)/2)^2 := by nlinarith [sq_nonneg (a-b)]
  have h3 : (a*b)^2 ≤ ((a+b)/2)^4 := by
    calc
      _ ≤ (((a+b)/2)^2)^2 := by gcongr
      _ = _ := by ring
  exact lt_of_le_of_lt (div_le_div_of_nonneg_left hl.le (by positivity) h3) h1

theorem sinh_lt_x_cosh (x : ℝ) (hx : 0<x) : Real.sinh x < x*Real.cosh x := by
  let f := fun t : ℝ => t*Real.cosh t-Real.sinh t
  have hD : ∀ t : ℝ, HasDerivAt f (t*Real.sinh t) t := by
    intro t
    unfold f
    convert ((hasDerivAt_id t).mul (Real.hasDerivAt_cosh t)).sub (Real.hasDerivAt_sinh t) using 1
    simp only [id_eq]
    ring
  have hm : StrictMonoOn f (Set.Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici _)
    · unfold f; fun_prop
    · intro t ht
      rw [interior_Ici, Set.mem_Ioi] at ht
      rw [(hD t).deriv]
      exact mul_pos ht (Real.sinh_pos_iff.2 ht)
  have h := hm (show (0:ℝ)∈Set.Ici 0 from by simp) (show x∈Set.Ici 0 from hx.le) hx
  simpa [f, sub_pos] using h

theorem beam_characteristic_lt_one (x : ℝ) (hx : 0<x) (hx2 : x<Real.pi/2) :
    Real.cos x*Real.cosh x<1 := by
  let f := fun t : ℝ => Real.cos t*Real.cosh t
  have hD : ∀ t : ℝ, HasDerivAt f
      (Real.cos t*Real.sinh t-Real.sin t*Real.cosh t) t := by
    intro t
    unfold f
    convert (Real.hasDerivAt_cos t).mul (Real.hasDerivAt_cosh t) using 1
    ring
  have hm : StrictAntiOn f (Set.Ico 0 (Real.pi/2)) := by
    apply strictAntiOn_of_deriv_neg (convex_Ico _ _)
    · unfold f; fun_prop
    · intro t ht
      rw [interior_Ico, Set.mem_Ioo] at ht
      have hc := Real.cos_pos_of_mem_Ioo (show t∈Set.Ioo (-(Real.pi/2)) (Real.pi/2) from
        ⟨by linarith [Real.pi_pos,ht.1],ht.2⟩)
      have htan := Real.lt_tan ht.1 ht.2
      rw [Real.tan_eq_sin_div_cos] at htan
      have ht' := (lt_div_iff₀ hc).1 htan
      have h1 := mul_lt_mul_of_pos_left (sinh_lt_x_cosh t ht.1) hc
      have h2 := mul_lt_mul_of_pos_right ht' (Real.cosh_pos t)
      rw [(hD t).deriv]
      nlinarith
  have h := hm (show (0:ℝ)∈Set.Ico 0 (Real.pi/2) from ⟨le_rfl,by linarith [Real.pi_pos]⟩)
    (show x∈Set.Ico 0 (Real.pi/2) from ⟨hx.le,hx2⟩) hx
  simpa [f] using h

theorem positive_beam_root_bound (k : ℝ) (hk : 0<k) (hroot : Real.cos k*Real.cosh k=1) :
    3*Real.pi/2<k := by
  by_contra! h
  by_cases hp : k<Real.pi/2
  · have hh := beam_characteristic_lt_one k hk hp
    linarith
  · have hc := Real.cos_nonpos_of_pi_div_two_le_of_le (by linarith : Real.pi/2≤k)
      (by linarith : k≤Real.pi+Real.pi/2)
    have hh := mul_nonpos_of_nonpos_of_nonneg hc (Real.cosh_pos k).le
    linarith

theorem beam_root_fourth_lower (k : ℝ) (hk : 0<k) (hroot : Real.cos k*Real.cosh k=1) :
    480<k^4 := by
  have hh := positive_beam_root_bound k hk hroot
  have h' : (3*Real.pi/2)^4<k^4 := by gcongr
  exact pi_constants.1.trans h'

theorem beam_boundary_determinant (k : ℝ) :
    (Real.cosh k-Real.cos k)^2-(Real.sinh k-Real.sin k)*(Real.sinh k+Real.sin k) =
      2-2*Real.cos k*Real.cosh k := by
  nlinarith [Real.cosh_sq_sub_sinh_sq k, Real.sin_sq_add_cos_sq k]

theorem beam_boundary_root (k a b : ℝ) (hn : a≠0 ∨ b≠0)
    (h₁ : (Real.cosh k-Real.cos k)*a+(Real.sinh k-Real.sin k)*b=0)
    (h₂ : (Real.sinh k+Real.sin k)*a+(Real.cosh k-Real.cos k)*b=0) :
    Real.cos k*Real.cosh k=1 := by
  let D := (Real.cosh k-Real.cos k)^2-(Real.sinh k-Real.sin k)*(Real.sinh k+Real.sin k)
  have hA : D*a=0 := by
    dsimp [D]
    linear_combination (Real.cosh k-Real.cos k)*h₁-(Real.sinh k-Real.sin k)*h₂
  have hB : D*b=0 := by
    dsimp [D]
    linear_combination (Real.cosh k-Real.cos k)*h₂-(Real.sinh k+Real.sin k)*h₁
  have hz : D=0 := by
    rcases hn with ha|hb
    · exact (mul_eq_zero.mp hA).resolve_right ha
    · exact (mul_eq_zero.mp hB).resolve_right hb
  dsimp [D] at hz
  rw [beam_boundary_determinant] at hz
  linarith

theorem beam_boundary_simple (k a b a' b' : ℝ) (hk : 0<k)
    (h₁ : (Real.cosh k-Real.cos k)*a+(Real.sinh k-Real.sin k)*b=0)
    (h₂ : (Real.cosh k-Real.cos k)*a'+(Real.sinh k-Real.sin k)*b'=0) :
    a*b'=a'*b := by
  have hpos : 0<Real.cosh k-Real.cos k := by
    have hcos := Real.cos_le_one k
    have hcosh : 1<Real.cosh k := Real.one_lt_cosh.mpr hk.ne'
    linarith
  have hh : (Real.cosh k-Real.cos k)*(a*b'-a'*b)=0 := by
    linear_combination b'*h₁-b*h₂
  have h := (mul_eq_zero.mp hh).resolve_left hpos.ne'
  linarith

theorem separable_square_integral (f g : ℝ→ℝ) :
    (∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (f x*g y)^2) =
      (∫ x in (0:ℝ)..1, f x^2)*(∫ y in (0:ℝ)..1, g y^2) := by
  have he : (fun x => ∫ y in (0:ℝ)..1, (f x*g y)^2) =
      (fun x => f x^2*(∫ y in (0:ℝ)..1, g y^2)) := by
    funext x
    simp only [mul_pow,intervalIntegral.integral_const_mul]
  rw [show (∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (f x*g y)^2) =
      ∫ x in (0:ℝ)..1, f x^2*(∫ y in (0:ℝ)..1, g y^2) by rw [he]]
  exact intervalIntegral.integral_mul_const (∫ y in (0:ℝ)..1, g y^2) (fun x => f x^2)

theorem actual_product_trial_ratio :
    ((∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (beamF2 x*beamF y)^2)+
      (∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (beamF x*beamF2 y)^2)+
      2*(∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (beamF1 x*beamF1 y)^2))/
      (∫ x in (0:ℝ)..1, ∫ y in (0:ℝ)..1, (beamF x*beamF y)^2) = 1296 := by
  simp only [separable_square_integral,beam_curvature_integral,beam_grad_integral,beam_norm_integral]
  norm_num

end RectanglePlate

#print axioms RectanglePlate.positive_form_cross
#print axioms RectanglePlate.odd_defect
#print axioms RectanglePlate.even_defect
#print axioms RectanglePlate.square_completion
#print axioms RectanglePlate.defect_bounds
#print axioms RectanglePlate.absorb_defect
#print axioms RectanglePlate.small_defect_bound
#print axioms RectanglePlate.large_defect_bound
#print axioms RectanglePlate.coefficient_nonneg
#print axioms RectanglePlate.qt_large_baseline
#print axioms RectanglePlate.spectral_defect_bound
#print axioms RectanglePlate.d_bound
#print axioms RectanglePlate.square_gap
#print axioms RectanglePlate.beam_deriv
#print axioms RectanglePlate.beam_deriv2
#print axioms RectanglePlate.clamped_endpoints
#print axioms RectanglePlate.beam_norm_integral
#print axioms RectanglePlate.beam_grad_integral
#print axioms RectanglePlate.beam_curvature_integral
#print axioms RectanglePlate.beam_trial_quotients
#print axioms RectanglePlate.square_product_trial
#print axioms RectanglePlate.pi_constants
#print axioms RectanglePlate.quadratic_discriminant
#print axioms RectanglePlate.form_cauchy
#print axioms RectanglePlate.two_form_cross
#print axioms RectanglePlate.aspect_defect_identity
#print axioms RectanglePlate.aspect_defect_nonnegative
#print axioms RectanglePlate.aspect_defect_zero
#print axioms RectanglePlate.rectangular_area_strict
#print axioms RectanglePlate.rectangular_perimeter_strict
#print axioms RectanglePlate.sinh_lt_x_cosh
#print axioms RectanglePlate.beam_characteristic_lt_one
#print axioms RectanglePlate.positive_beam_root_bound
#print axioms RectanglePlate.beam_root_fourth_lower
#print axioms RectanglePlate.beam_boundary_determinant
#print axioms RectanglePlate.beam_boundary_root
#print axioms RectanglePlate.beam_boundary_simple
#print axioms RectanglePlate.separable_square_integral
#print axioms RectanglePlate.actual_product_trial_ratio
