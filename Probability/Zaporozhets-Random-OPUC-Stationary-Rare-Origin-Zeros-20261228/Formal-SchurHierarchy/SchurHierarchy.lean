import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

open Complex
open scoped BigOperators
set_option linter.unusedVariables false
namespace SchurHierarchy

noncomputable def step (a z w : ℂ) : ℂ := (z*w-star a)/(1-a*z*w)

theorem step_zero (a w : ℂ) : step a 0 w = -star a := by simp [step]

theorem step_cross (a z w : ℂ) (h : 1-a*z*w ≠ 0) :
    step a z w*(1-a*z*w)=z*w-star a := by
  exact div_mul_cancel₀ _ h

theorem step_inverse_cross (a z w : ℂ) (h : 1-a*z*w ≠ 0) :
    z*w*(1+a*step a z w)=step a z w+star a := by
  have he := step_cross a z w h
  linear_combination -he

theorem inverse_identity (a z w : ℂ) (h : 1-a*z*w ≠ 0)
    (h' : 1+a*step a z w ≠ 0) :
    z*w=(step a z w+star a)/(1+a*step a z w) :=
  (eq_div_iff h').mpr (step_inverse_cross a z w h)

theorem norm_one_sub_lower (u : ℂ) : 1-‖u‖ ≤ ‖1-u‖ := by
  simpa using norm_sub_norm_le (1:ℂ) u

theorem norm_one_add_lower (u : ℂ) : 1-‖u‖ ≤ ‖1+u‖ := by
  simpa using norm_sub_norm_le (1:ℂ) (-u)

theorem closed_ball_bound_of_circle (f : ℂ → ℂ) (r C : ℝ) (hr : 0 < r)
    (hf : DiffContOnCl ℂ f (Metric.ball 0 r))
    (hC : ∀ z : ℂ, ‖z‖=r → ‖f z‖≤C) :
    ∀ z : ℂ, ‖z‖≤r → ‖f z‖≤C := by
  intro z hz
  apply Complex.norm_le_of_forall_mem_frontier_norm_le Metric.isBounded_ball hf
  · intro w hw
    exact hC w (by
      have h := Metric.frontier_ball_subset_sphere hw
      simpa [Metric.mem_sphere,dist_zero_right] using h)
  · rwa [closure_ball (0:ℂ) (ne_of_gt hr),Metric.mem_closedBall,dist_zero_right]

theorem backward_step (a : ℂ) (prev next : ℂ → ℂ) (r B : ℝ)
    (hr : 0 < r) (hB : 0 ≤ B) (hB' : B ≤ 1/2)
    (hprev : DiffContOnCl ℂ prev (Metric.ball 0 r))
    (hstep : ∀ z, ‖z‖ ≤ r → next z=step a z (prev z))
    (hden : ∀ z, ‖z‖=r → 1-a*z*prev z ≠ 0)
    (hnext : ∀ z, ‖z‖ ≤r → ‖next z‖ ≤ B) :
    ‖a‖≤B ∧ ∀ z, ‖z‖≤r → ‖prev z‖ ≤ 4*B/r := by
  have h0 := hnext 0 (by simpa using hr.le)
  rw [hstep 0 (by simpa using hr.le),step_zero,norm_neg] at h0
  have ha : ‖a‖≤B := by simpa using h0
  refine ⟨ha,closed_ball_bound_of_circle prev r (4*B/r) hr hprev ?_⟩
  intro z hz
  have hn := hnext z hz.le
  have hab : ‖a*next z‖≤B^2 := by
    rw [norm_mul,pow_two]
    exact mul_le_mul ha hn (norm_nonneg _) hB
  have hlow : (1:ℝ)/2≤‖1+a*next z‖ := by
    have h := norm_one_add_lower (a*next z)
    nlinarith [mul_nonneg hB (sub_nonneg.mpr hB')]
  have hnz : 1+a*next z≠0 := by
    intro h
    rw [h,norm_zero] at hlow
    norm_num at hlow
  have he := inverse_identity a z (prev z) (hden z hz) (by rwa [←hstep z hz.le])
  rw [←hstep z hz.le] at he
  have he' := congrArg norm he
  rw [norm_mul,norm_div,hz] at he'
  have hnum : ‖next z+star a‖≤2*B := by
    calc
      _ ≤ ‖next z‖+‖star a‖ := norm_add_le _ _
      _ ≤ 2*B := by rw [norm_star]; linarith
  have hden' : 0 < ‖1+a*next z‖ := lt_of_lt_of_le (by norm_num) hlow
  have hdiv : ‖next z+star a‖/‖1+a*next z‖ ≤ 4*B := by
    apply (div_le_iff₀ hden').mpr
    nlinarith [mul_nonneg hB (show 0≤‖1+a*next z‖-1/2 by linarith)]
  apply (le_div_iff₀ hr).mpr
  nlinarith

theorem backward_power (a : ℂ) (prev next : ℂ → ℂ) (r H : ℝ) (l : ℕ)
    (hr : 0 < r) (hH : 0 ≤ H) (hl : 1 ≤ l)
    (hB : H*r^l ≤ 1/2)
    (hprev : DiffContOnCl ℂ prev (Metric.ball 0 r))
    (hstep : ∀ z, ‖z‖≤r → next z=step a z (prev z))
    (hden : ∀ z, ‖z‖=r → 1-a*z*prev z≠0)
    (hnext : ∀ z, ‖z‖≤r → ‖next z‖≤H*r^l) :
    ‖a‖≤H*r^l ∧ ∀ z, ‖z‖≤r → ‖prev z‖≤(4*H)*r^(l-1) := by
  obtain ⟨ha,hp⟩ := backward_step a prev next r (H*r^l) hr (by positivity) hB hprev hstep hden hnext
  refine ⟨ha,fun z hz => (hp z hz).trans_eq ?_⟩
  conv_lhs => rw [show l=(l-1)+1 by omega,pow_succ]
  have hr0 : r≠0 := hr.ne'
  field_simp

theorem blaschke_factor_bound (z w : ℂ) (r : ℝ) (hr : 0 ≤ r) (hr2 : r≤1/2)
    (hz : ‖z‖≤r) (hw : ‖w‖≤r) :
    ‖(z-w)/(1-star w*z)‖≤4*r := by
  have hmul : ‖star w*z‖≤r^2 := by
    rw [norm_mul,pow_two]
    simpa using mul_le_mul hw hz (norm_nonneg z) hr
  have hlow : (1:ℝ)/2≤‖1-star w*z‖ := by
    have h := norm_one_sub_lower (star w*z)
    nlinarith [mul_nonneg hr (sub_nonneg.mpr hr2)]
  have hnum : ‖z-w‖≤2*r := (norm_sub_le _ _).trans (by linarith)
  rw [norm_div]
  apply (div_le_iff₀ (lt_of_lt_of_le (by norm_num) hlow)).mpr
  nlinarith [mul_nonneg hr (show 0≤‖1-star w*z‖-1/2 by linarith)]

theorem finite_blaschke_bound (k : ℕ) (w : Fin k → ℂ) (z H : ℂ) (r : ℝ)
    (hr : 0≤r) (hr2 : r≤1/2) (hz : ‖z‖≤r) (hw : ∀ i,‖w i‖≤r) (hH : ‖H‖≤1) :
    ‖H * ∏ i : Fin k, (z-w i)/(1-star (w i)*z)‖≤(4*r)^k := by
  rw [norm_mul,norm_prod]
  have hp : ∏ i : Fin k, ‖(z-w i)/(1-star (w i)*z)‖ ≤ (4*r)^k := by
    calc
      _ ≤ ∏ i : Fin k, (4*r) := Finset.prod_le_prod (fun _ _ => norm_nonneg _)
        (fun i _ => blaschke_factor_bound z (w i) r hr hr2 hz (hw i))
      _ = _ := by simp
  exact (mul_le_mul hH hp (Finset.prod_nonneg (fun _ _ => norm_nonneg _)) (by norm_num)).trans_eq (one_mul _)

theorem hierarchy (k : ℕ) (a : ℕ → ℂ) (b : ℕ → ℂ → ℂ) (r : ℝ)
    (hr : 0<r) (hr2 : r≤1/2) (hsmall : (4:ℝ)^(2*k)*r≤1/2)
    (hD : ∀ j<k, DiffContOnCl ℂ (b (j+1)) (Metric.ball 0 r))
    (hstep : ∀ j<k, ∀ z, ‖z‖≤r → b j z=step (a j) z (b (j+1) z))
    (hden : ∀ j<k, ∀ z, ‖z‖=r → 1-a j*z*b (j+1) z≠0)
    (hinit : ∀ z, ‖z‖≤r → ‖b 0 z‖≤(4*r)^k) :
    ∀ j<k, ‖a j‖≤(4:ℝ)^(k+j)*r^(k-j) := by
  have hr1 : r≤1 := by linarith
  have hs (j : ℕ) (hj : j<k) : (4:ℝ)^(k+j)*r^(k-j)≤1/2 := by
    have h1 : (4:ℝ)^(k+j) ≤ (4:ℝ)^(2*k) := pow_le_pow_right₀ (by norm_num) (by omega)
    have h2 : r^(k-j)≤r := by
      simpa using pow_le_pow_of_le_one hr.le hr1 (show 1≤k-j by omega)
    exact (mul_le_mul h1 h2 (by positivity) (by positivity)).trans hsmall
  have hB : ∀ j≤k, ∀ z, ‖z‖≤r → ‖b j z‖≤(4:ℝ)^(k+j)*r^(k-j) := by
    intro j
    induction j with
    | zero =>
      intro _ z hz
      simpa [mul_pow] using hinit z hz
    | succ j ih =>
      intro hj z hz
      have hj' : j<k := by omega
      have hh := backward_power (a j) (b (j+1)) (b j) r ((4:ℝ)^(k+j)) (k-j)
        hr (by positivity) (by omega) (hs j hj') (hD j hj') (hstep j hj') (hden j hj') (ih (by omega))
      have heq : (4*(4:ℝ)^(k+j))*r^(k-j-1)=(4:ℝ)^(k+(j+1))*r^(k-(j+1)) := by
        rw [show k+(j+1)=k+j+1 by omega,pow_succ,show k-(j+1)=k-j-1 by omega]
        ring
      exact (hh.2 z hz).trans_eq heq
  intro j hj
  exact (backward_power (a j) (b (j+1)) (b j) r ((4:ℝ)^(k+j)) (k-j) hr
    (by positivity) (by omega) (hs j hj) (hD j hj) (hstep j hj) (hden j hj) (hB j hj.le)).1

theorem hierarchy_from_factors (k : ℕ) (a : ℕ → ℂ) (b : ℕ → ℂ → ℂ)
    (w : Fin k → ℂ) (H : ℂ → ℂ) (r : ℝ)
    (hr : 0<r) (hr2 : r≤1/2) (hsmall : (4:ℝ)^(2*k)*r≤1/2)
    (hw : ∀ i,‖w i‖≤r) (hH : ∀ z, ‖z‖≤r → ‖H z‖≤1)
    (hfactor : ∀ z, ‖z‖≤r → b 0 z=H z*∏ i : Fin k,(z-w i)/(1-star (w i)*z))
    (hD : ∀ j<k, DiffContOnCl ℂ (b (j+1)) (Metric.ball 0 r))
    (hstep : ∀ j<k, ∀ z, ‖z‖≤r → b j z=step (a j) z (b (j+1) z))
    (ha : ∀ j<k, ‖a j‖≤1)
    (hb : ∀ j≤k, ∀ z, ‖z‖≤r → ‖b j z‖≤1) :
    ∀ j<k, ‖a j‖≤(4:ℝ)^(k+j)*r^(k-j) := by
  apply hierarchy k a b r hr hr2 hsmall hD hstep
  · intro j hj z hz
    have hnorm : ‖a j*z*b (j+1) z‖≤r := by
      rw [norm_mul,norm_mul]
      have hh := mul_le_mul (ha j hj) hz.le (norm_nonneg _) (by norm_num : (0:ℝ)≤1)
      have hhh := mul_le_mul hh (hb (j+1) (by omega) z hz.le) (norm_nonneg _) (by linarith : 0≤1*r)
      simpa using hhh
    have hl := norm_one_sub_lower (a j*z*b (j+1) z)
    intro he
    rw [he,norm_zero] at hl
    linarith
  · intro z hz
    rw [hfactor z hz]
    exact finite_blaschke_bound k w z (H z) r hr.le hr2 hz hw (hH z hz)


noncomputable def scaledStep (r : ℝ) (l : ℕ) (A w B : ℂ) :=
    (w*B-star A)/(1-(r:ℂ)^(2*(l+1))*A*w*B)

theorem scaled_identity (r : ℝ) (hr : r≠0) (l : ℕ) (A w B : ℂ) :
    step ((r:ℂ)^(l+1)*A) ((r:ℂ)*w) ((r:ℂ)^l*B)/(r:ℂ)^(l+1) =
    scaledStep r l A w B := by
  unfold step scaledStep
  have hrc : (r:ℂ)≠0 := by exact_mod_cast hr
  have h1 : (r:ℂ)^(l+1)*A*((r:ℂ)*w)*((r:ℂ)^l*B)=(r:ℂ)^(2*(l+1))*A*w*B := by
    rw [show 2*(l+1)=(l+1)+1+l by omega,pow_add,pow_add,pow_one]
    ring
  rw [h1]
  have h2 : (r:ℂ)*w*((r:ℂ)^l*B)-star ((r:ℂ)^(l+1)*A)=(r:ℂ)^(l+1)*(w*B-star A) := by
    simp only [star_mul,star_pow,Complex.star_def,Complex.conj_ofReal]
    rw [pow_succ]
    ring
  rw [h2]
  field_simp

noncomputable def polyApprox (A : ℕ → ℂ) (H w : ℂ) (l : ℕ) : ℂ :=
  H*w^l-∑ j ∈ Finset.range l,star (A j)*w^(l-1-j)

theorem poly_zero (A : ℕ → ℂ) (H w : ℂ) : polyApprox A H w 0=H := by simp [polyApprox]

theorem poly_succ (A : ℕ → ℂ) (H w : ℂ) (l : ℕ) :
    polyApprox A H w (l+1)=w*polyApprox A H w l-star (A l) := by
  unfold polyApprox
  rw [Finset.sum_range_succ,pow_succ,mul_sub,Finset.mul_sum]
  have h : ∑ j ∈ Finset.range l,star (A j)*w^(l+1-1-j) =
      ∑ j ∈ Finset.range l,w*(star (A j)*w^(l-1-j)) := by
    apply Finset.sum_congr rfl
    intro j hj
    have hlt := Finset.mem_range.mp hj
    rw [show l+1-1-j=(l-1-j)+1 by omega,pow_succ]
    ring
  rw [h]
  simp
  ring

theorem scaled_error (u A w B P : ℂ) (hu : ‖u‖≤1/2) :
    ‖(w*B-star A)/(1-u)-(w*P-star A)‖ ≤
      ‖w‖*‖B-P‖ +2*(‖w‖*‖B‖+‖A‖)*‖u‖ := by
  have hd : 1-u≠0 := by
    have hl := norm_one_sub_lower u
    intro h
    rw [h,norm_zero] at hl
    linarith
  have hdl : (1:ℝ)/2 ≤ ‖1-u‖ := by linarith [norm_one_sub_lower u]
  have he : (w*B-star A)/(1-u)-(w*P-star A) =
      w*(B-P)+(w*B-star A)*u/(1-u) := by field_simp; ring
  rw [he]
  calc
    _ ≤ ‖w*(B-P)‖+‖(w*B-star A)*u/(1-u)‖ := norm_add_le _ _
    _ = ‖w‖*‖B-P‖+‖w*B-star A‖*‖u‖/‖1-u‖ := by rw [norm_mul,norm_div,norm_mul]
    _ ≤ _ := by
      gcongr
      apply (div_le_iff₀ (lt_of_lt_of_le (by norm_num) hdl)).mpr
      have hnum : ‖w*B-star A‖≤‖w‖*‖B‖+‖A‖ := by
        simpa [norm_mul] using norm_sub_le (w*B) (star A)
      have hn := mul_le_mul_of_nonneg_right hnum (norm_nonneg u)
      have hprod : 0≤(‖w‖*‖B‖+‖A‖)*‖u‖ := by positivity
      have hmul := mul_nonneg hprod (show 0≤‖1-u‖-1/2 by linarith)
      nlinarith


noncomputable def envelope (R L : ℝ) : ℕ → ℝ
    | 0 => 1
    | l+1 => 2*(R*envelope R L l+L)

noncomputable def errorEnvelope (R L C : ℝ) : ℕ → ℝ
    | 0 => C
    | l+1 => R*errorEnvelope R L C l+2*(R*envelope R L l+L)*L*R*envelope R L l

theorem envelope_nonneg (R L : ℝ) (hR : 0≤R) (hL : 0≤L) (l : ℕ) :
    0≤envelope R L l := by
  induction l with
  | zero => norm_num [envelope]
  | succ l ih => rw [envelope]; positivity

theorem errorEnvelope_nonneg (R L C : ℝ) (hR : 0≤R) (hL : 0≤L) (hC : 0≤C) (l : ℕ) :
    0≤errorEnvelope R L C l := by
  induction l with
  | zero => exact hC
  | succ l ih =>
    rw [errorEnvelope]
    have := envelope_nonneg R L hR hL l
    positivity

theorem scaled_chain_approx (k : ℕ) (r R L C : ℝ) (hr : 0<r) (hr1 : r≤1)
    (hR : 0≤R) (hL : 0≤L) (hC : 0≤C)
    (A B : ℕ → ℂ) (H w : ℂ)
    (hw : ‖w‖≤R) (hA : ∀ j<k,‖A j‖≤L)
    (hB0 : ‖B 0‖≤1) (he0 : ‖B 0-H‖≤C*r)
    (hs : ∀ l<k, B (l+1)=scaledStep r l (A l) w (B l))
    (hsmall : ∀ l<k, r^2*L*R*envelope R L l≤1/2) :
    ∀ l≤k, ‖B l‖≤envelope R L l ∧
      ‖B l-polyApprox A H w l‖≤errorEnvelope R L C l*r := by
  intro l
  induction l with
  | zero =>
    intro _
    simpa [envelope,errorEnvelope,poly_zero] using And.intro hB0 he0
  | succ l ih =>
    intro hl
    have hl' : l<k := by omega
    obtain ⟨hB,he⟩ := ih (by omega)
    let K := envelope R L l
    let Q := errorEnvelope R L C l
    have hK : 0≤K := envelope_nonneg R L hR hL l
    have hQ : 0≤Q := errorEnvelope_nonneg R L C hR hL hC l
    let u := (r:ℂ)^(2*(l+1))*(A l)*w*(B l)
    have hu : ‖u‖≤r^2*L*R*K := by
      have hp : r^(2*(l+1))≤r^2 := pow_le_pow_of_le_one hr.le hr1 (by omega)
      unfold u
      simp only [norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hr.le]
      gcongr
      exact hA l hl'
    have hu2 : ‖u‖≤1/2 := hu.trans (hsmall l hl')
    have hd : (1:ℝ)/2≤‖1-u‖ := by linarith [norm_one_sub_lower u]
    have hnum : ‖w*B l-star (A l)‖≤R*K+L := by
      calc
        _ ≤ ‖w*B l‖+‖star (A l)‖ := norm_sub_le _ _
        _ ≤ _ := by
          rw [norm_mul,norm_star]
          exact add_le_add (mul_le_mul hw hB (norm_nonneg _) hR) (hA l hl')
    have hBn : ‖B (l+1)‖≤2*(R*K+L) := by
      rw [hs l hl']
      change ‖(w*B l-star (A l))/(1-u)‖≤_
      rw [norm_div]
      apply (div_le_iff₀ (lt_of_lt_of_le (by norm_num) hd)).mpr
      nlinarith [mul_nonneg (show 0≤R*K+L by positivity) (show 0≤‖1-u‖-1/2 by linarith)]
    have hE := scaled_error u (A l) w (B l) (polyApprox A H w l) hu2
    refine ⟨hBn,?_⟩
    rw [hs l hl',poly_succ]
    change ‖(w*B l-star (A l))/(1-u)-(w*polyApprox A H w l-star (A l))‖≤_
    calc
      _ ≤ ‖w‖*‖B l-polyApprox A H w l‖+2*(‖w‖*‖B l‖+‖A l‖)*‖u‖ := hE
      _ ≤ R*(Q*r)+2*(R*K+L)*(r^2*L*R*K) := by
        apply add_le_add
        · exact mul_le_mul hw he (norm_nonneg _) hR
        · gcongr
          exact hA l hl'
      _ ≤ R*(Q*r)+2*(R*K+L)*(r*L*R*K) := by
        have hr2 : r^2≤r := by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hr1)]
        gcongr
      _ = errorEnvelope R L C (l+1)*r := by rw [errorEnvelope]; dsimp [Q,K]; ring


theorem actual_schur_approx (k : ℕ) (r R L C : ℝ)
    (hr : 0<r) (hr1 : r≤1) (hR : 0≤R) (hL : 0≤L) (hC : 0≤C)
    (A : ℕ→ℂ) (raw : ℕ→ℂ→ℂ) (H : ℂ)
    (hA : ∀ j<k,‖A j‖≤L)
    (hB0 : ∀ w, ‖w‖≤R → ‖raw 0 ((r:ℂ)*w)‖≤1)
    (he0 : ∀ w, ‖w‖≤R → ‖raw 0 ((r:ℂ)*w)-H‖≤C*r)
    (hs : ∀ l<k, ∀ z, raw (l+1) z=step ((r:ℂ)^(l+1)*A l) z (raw l z))
    (hsmall : ∀ l<k, r^2*L*R*envelope R L l≤1/2) :
    ∀ w, ‖w‖≤R → ∀ l≤k,
      ‖raw l ((r:ℂ)*w)/(r:ℂ)^l - polyApprox A H w l‖ ≤ errorEnvelope R L C l*r := by
  intro w hw l hl
  let B : ℕ → ℂ := fun l => raw l ((r:ℂ)*w)/(r:ℂ)^l
  have hrc : (r:ℂ)≠0 := by exact_mod_cast hr.ne'
  have h0 : B 0=raw 0 ((r:ℂ)*w) := by simp [B]
  have hscale (j : ℕ) : raw j ((r:ℂ)*w)=(r:ℂ)^j*B j := by
    unfold B
    field_simp
  have hnext (j : ℕ) (hj : j<k) : B (j+1)=scaledStep r j (A j) w (B j) := by
    change raw (j+1) ((r:ℂ)*w)/(r:ℂ)^(j+1)=scaledStep r j (A j) w (B j)
    rw [hs j hj]
    calc
      _ = step ((r:ℂ)^(j+1)*A j) ((r:ℂ)*w) ((r:ℂ)^j*B j)/(r:ℂ)^(j+1) := congrArg (fun x => step ((r:ℂ)^(j+1)*A j) ((r:ℂ)*w) x/(r:ℂ)^(j+1)) (hscale j)
      _ = _ := scaled_identity r hr.ne' j (A j) w (B j)
  have h := scaled_chain_approx k r R L C hr hr1 hR hL hC A B H w hw hA
    (by rw [h0]; exact hB0 w hw) (by rw [h0]; exact he0 w hw) hnext hsmall l hl
  exact h.2


end SchurHierarchy

#print axioms SchurHierarchy.step
#print axioms SchurHierarchy.step_zero
#print axioms SchurHierarchy.step_cross
#print axioms SchurHierarchy.step_inverse_cross
#print axioms SchurHierarchy.inverse_identity
#print axioms SchurHierarchy.norm_one_sub_lower
#print axioms SchurHierarchy.norm_one_add_lower
#print axioms SchurHierarchy.closed_ball_bound_of_circle
#print axioms SchurHierarchy.backward_step
#print axioms SchurHierarchy.backward_power
#print axioms SchurHierarchy.blaschke_factor_bound
#print axioms SchurHierarchy.finite_blaschke_bound
#print axioms SchurHierarchy.hierarchy
#print axioms SchurHierarchy.hierarchy_from_factors
#print axioms SchurHierarchy.scaledStep
#print axioms SchurHierarchy.scaled_identity
#print axioms SchurHierarchy.polyApprox
#print axioms SchurHierarchy.poly_zero
#print axioms SchurHierarchy.poly_succ
#print axioms SchurHierarchy.scaled_error
#print axioms SchurHierarchy.envelope
#print axioms SchurHierarchy.errorEnvelope
#print axioms SchurHierarchy.envelope_nonneg
#print axioms SchurHierarchy.errorEnvelope_nonneg
#print axioms SchurHierarchy.scaled_chain_approx
#print axioms SchurHierarchy.actual_schur_approx
