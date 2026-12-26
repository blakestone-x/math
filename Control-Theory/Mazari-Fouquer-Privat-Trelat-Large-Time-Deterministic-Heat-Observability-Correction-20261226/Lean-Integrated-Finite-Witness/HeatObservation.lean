import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds
open MeasureTheory Set Finset
open scoped BigOperators
noncomputable section
namespace HeatObservation
def decay (n : ℝ) (t : ℝ) := Real.exp (-n*t)
def signal {ι : Type*} [Fintype ι] (a ν : ι → ℝ) (t : ℝ) :=
  ∑ i, a i * decay (ν i) t

theorem temporalGram {ι : Type*} [Fintype ι] (a ν : ι → ℝ)
    (hν : ∀ i, 0 < ν i) :
    (∫ t in Ioi (0 : ℝ), signal a ν t ^ 2) =
      ∑ i, ∑ j, a i * a j / (ν i + ν j) := by
  classical
  have hi : ∀ i j : ι, IntegrableOn
      (fun t : ℝ => (a i * a j) * Real.exp (-(ν i + ν j)*t)) (Ioi 0) :=
    fun i j => (integrableOn_exp_mul_Ioi (by linarith [hν i,hν j]) 0).const_mul _
  have hp : ∀ t : ℝ, signal a ν t ^ 2 =
      ∑ i, ∑ j, (a i*a j)*Real.exp (-(ν i+ν j)*t) := by
    intro t
    rw [signal, sq, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    unfold decay
    rw [show -(ν i + ν j)*t = -ν i*t + -ν j*t by ring, Real.exp_add]
    ring
  simp_rw [hp]
  rw [integral_finset_sum]
  · apply Finset.sum_congr rfl
    intro i _
    rw [integral_finset_sum]
    · apply Finset.sum_congr rfl
      intro j _
      rw [integral_const_mul, integral_exp_mul_Ioi (by linarith [hν i,hν j]), mul_zero,
        Real.exp_zero]
      field_simp [show ν i + ν j ≠ 0 by linarith [hν i, hν j]]
    · exact fun j _ => hi i j
  · exact fun i _ => integrable_finset_sum _ (fun j _ => hi i j)

def modes : Fin 5 → ℝ := ![1,3,5,7,9]
def coeff : Fin 5 → ℝ := ![1,79866/13325,66674/3731,52577/2050,38637/2870]
def values : Fin 5 → ℝ := ![1,-79866/13325,66674/3731,-52577/2050,38637/2870]

theorem coeff_first : coeff 0 = 1 := rfl

theorem witness_temporal : (∫ t in Ioi (0 : ℝ), signal values (fun i => modes i ^ 2) t ^ 2) =
    42467328 / 177555625 := by
  rw [temporalGram]
  · norm_num [Fin.sum_univ_succ, values, modes]
  · intro i
    fin_cases i <;> norm_num [modes]

def phi (k x : ℝ) := Real.sqrt (2 / Real.pi) * Real.sin (k*x)

def initialHeat (t x : ℝ) :=
  signal (fun i => coeff i * phi (modes i) x) (fun i => modes i ^ 2) t

theorem center_modes (i : Fin 5) :
    coeff i * phi (modes i) (Real.pi/2) =
      Real.sqrt (2/Real.pi) * values i := by
  have h3 : Real.sin (3*(Real.pi/2)) = -1 := by
    rw [show (3:ℝ)*(Real.pi/2)=Real.pi/2+Real.pi by ring,Real.sin_add_pi,Real.sin_pi_div_two]
  have h5 : Real.sin (5*(Real.pi/2)) = 1 := by
    rw [show (5:ℝ)*(Real.pi/2)=Real.pi/2+Real.pi+Real.pi by ring]
    simp [Real.sin_add_pi,Real.sin_pi_div_two]
  have h7 : Real.sin (7*(Real.pi/2)) = -1 := by
    rw [show (7:ℝ)*(Real.pi/2)=Real.pi/2+Real.pi+Real.pi+Real.pi by ring]
    simp [Real.sin_add_pi,Real.sin_pi_div_two]
  have h9 : Real.sin (9*(Real.pi/2)) = 1 := by
    rw [show (9:ℝ)*(Real.pi/2)=Real.pi/2+Real.pi+Real.pi+Real.pi+Real.pi by ring]
    simp [Real.sin_add_pi,Real.sin_pi_div_two]
  fin_cases i <;> norm_num [phi, coeff, values, modes, h3,h5,h7,h9,Real.sin_pi_div_two] <;> ring

theorem center_temporal : (∫ t in Ioi (0 : ℝ), initialHeat t (Real.pi/2) ^ 2) =
      (2/Real.pi) * (42467328/177555625) := by
  have h t : initialHeat t (Real.pi/2) =
      Real.sqrt (2/Real.pi) * signal values (fun i => modes i ^ 2) t := by
    simp only [initialHeat, signal, center_modes, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  simp_rw [h, mul_pow, Real.sq_sqrt (by positivity : 0 ≤ 2/Real.pi)]
  rw [integral_const_mul, witness_temporal]

theorem center_gap :
    2 * Real.pi * (∫ t in Ioi (0 : ℝ), initialHeat t (Real.pi/2) ^ 2) < 1 := by
  rw [center_temporal]
  have hp := Real.pi_pos
  field_simp
  nlinarith

def temporalDensity (x : ℝ) :=
  ∫ t in Ioi (0 : ℝ), initialHeat t x ^ 2

theorem temporalDensity_formula (x : ℝ) : temporalDensity x =
    ∑ i, ∑ j, (coeff i * phi (modes i) x) * (coeff j * phi (modes j) x) /
      (modes i ^ 2 + modes j ^ 2) := by
  unfold temporalDensity initialHeat
  apply temporalGram
  intro i
  fin_cases i <;> norm_num [modes]

theorem continuous_temporalDensity : Continuous temporalDensity := by
  rw [show temporalDensity = fun x => ∑ i, ∑ j, (coeff i * phi (modes i) x) * (coeff j * phi (modes j) x) / (modes i ^ 2 + modes j ^ 2) from funext temporalDensity_formula]
  unfold phi
  fun_prop

theorem local_center_gap : ∃ δ > (0 : ℝ), ∀ x : ℝ,
    |x - Real.pi/2| < δ → 2*Real.pi*temporalDensity x < 1 := by
  have hc : Continuous (fun x => 2*Real.pi*temporalDensity x) := continuous_const.mul continuous_temporalDensity
  have h : (fun x => 2*Real.pi*temporalDensity x) (Real.pi/2) < 1 := center_gap
  have ho : IsOpen {x : ℝ | 2*Real.pi*temporalDensity x < 1} := isOpen_lt hc continuous_const
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp ho _ h
  exact ⟨ε,hε,fun x hx => hsub (by simpa [Metric.mem_ball,Real.dist_eq] using hx)⟩

theorem integral_cos_scaled (k a b : ℝ) (hk : k ≠ 0) :
    (∫ x in a..b, Real.cos (k*x)) =
      (Real.sin (k*b) - Real.sin (k*a)) / k := by
  rw [intervalIntegral.integral_comp_mul_left Real.cos hk, integral_cos, smul_eq_mul]
  ring

theorem central_cos2 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), Real.cos (2*x)) = -1 := by
  rw [integral_cos_scaled _ _ _ (by norm_num)]
  rw [show (2:ℝ)*(3*Real.pi/4)=Real.pi/2+Real.pi by ring,
    show (2:ℝ)*(Real.pi/4)=Real.pi/2 by ring, Real.sin_add_pi, Real.sin_pi_div_two]
  norm_num

theorem central_cos4 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), Real.cos (4*x)) = 0 := by
  rw [integral_cos_scaled _ _ _ (by norm_num)]
  rw [show (4:ℝ)*(3*Real.pi/4)=Real.pi+Real.pi+Real.pi by ring,
    show (4:ℝ)*(Real.pi/4)=Real.pi by ring, Real.sin_add_pi, Real.sin_add_pi, Real.sin_pi]
  norm_num

theorem central_cos6 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), Real.cos (6*x)) = 1/3 := by
  rw [integral_cos_scaled _ _ _ (by norm_num)]
  rw [show (6:ℝ)*(3*Real.pi/4)=Real.pi/2+Real.pi+Real.pi+Real.pi+Real.pi by ring,
    show (6:ℝ)*(Real.pi/4)=Real.pi/2+Real.pi by ring]
  simp [Real.sin_add_pi,Real.sin_pi_div_two]
  norm_num

theorem phi_mul (k l x : ℝ) : phi k x * phi l x =
    (1/Real.pi)*(Real.cos ((k-l)*x)-Real.cos ((k+l)*x)) := by
  unfold phi
  rw [show Real.sqrt (2/Real.pi) * Real.sin (k*x) *
        (Real.sqrt (2/Real.pi)*Real.sin (l*x)) =
      (Real.sqrt (2/Real.pi))^2 * (Real.sin (k*x)*Real.sin (l*x)) by ring,
    Real.sq_sqrt (by positivity),
    sub_mul, add_mul, Real.cos_sub, Real.cos_add]
  ring

theorem central_phi11 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), phi 1 x * phi 1 x) = 1/2+1/Real.pi := by
  simp_rw [phi_mul]
  norm_num only [sub_self, zero_mul, Real.cos_zero, show (1:ℝ)+1=2 by norm_num]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub,
    intervalIntegral.integral_const, central_cos2, smul_eq_mul]
  · field_simp
    ring
  · exact continuous_const.intervalIntegrable _ _
  · exact (Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _

theorem central_phi13 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), phi 1 x * phi 3 x) = -1/Real.pi := by
  simp_rw [phi_mul]
  norm_num only [show (1:ℝ)-3 = -2 by norm_num, show (1:ℝ)+3=4 by norm_num,
    neg_mul, Real.cos_neg]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub, central_cos2,central_cos4]
  · ring
  all_goals exact (Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _

theorem central_phi33 :
    (∫ x in (Real.pi/4)..(3*Real.pi/4), phi 3 x * phi 3 x) = 1/2-1/(3*Real.pi) := by
  simp_rw [phi_mul]
  norm_num only [sub_self,zero_mul,Real.cos_zero, show (3:ℝ)+3=6 by norm_num]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub,
    intervalIntegral.integral_const, central_cos6,smul_eq_mul]
  · field_simp
    ring
  · exact continuous_const.intervalIntegrable _ _
  · exact (Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _

theorem small_window_counterexample : ∃ L : ℝ, 0 < L ∧ L < 1 ∧
    2*(∫ x in (Real.pi/2-L*Real.pi/2)..(Real.pi/2+L*Real.pi/2),
      temporalDensity x) < L := by
  have hz : 2*Real.pi*temporalDensity (Real.pi/2) < 1 := center_gap
  let γ := (2*Real.pi*temporalDensity (Real.pi/2) + 1)/2
  have hg : γ < 1 := by
    dsimp [γ]
    linarith [hz]
  have hcg : 2*Real.pi*temporalDensity (Real.pi/2) < γ := by
    dsimp [γ]
    linarith [hz]
  have hc : Continuous (fun x => 2*Real.pi*temporalDensity x) :=
    continuous_const.mul continuous_temporalDensity
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp (isOpen_lt hc continuous_const) _ hcg
  let L := min (1/2 : ℝ) (ε/Real.pi)
  have hπ := Real.pi_pos
  have hL : 0 < L := lt_min (by norm_num) (div_pos hε hπ)
  have hL₁ : L ≤ 1/2 := min_le_left _ _
  have hL₂ : L*Real.pi ≤ ε := (le_div_iff₀ hπ).mp (min_le_right _ _)
  refine ⟨L,hL,by linarith,?_⟩
  let a := Real.pi/2-L*Real.pi/2
  let b := Real.pi/2+L*Real.pi/2
  have hab : a ≤ b := by dsimp [a,b]; nlinarith [mul_pos hL hπ]
  have hm : (∫ x in a..b, temporalDensity x) ≤ (∫ x in a..b, γ/(2*Real.pi)) := by
    refine intervalIntegral.integral_mono_on hab (continuous_temporalDensity.intervalIntegrable _ _)
      (continuous_const.intervalIntegrable _ _) ?_
    intro x hx
    have hdist : |x-Real.pi/2| < ε := by
      rw [abs_lt]
      rcases hx with ⟨ha,hb⟩
      dsimp [a,b] at ha hb
      constructor <;> linarith
    have hxx : 2*Real.pi*temporalDensity x < γ :=
      hsub (by simpa [Metric.mem_ball,Real.dist_eq] using hdist)
    exact (le_div_iff₀ (by positivity)).mpr (by linarith [hxx])
  rw [intervalIntegral.integral_const,smul_eq_mul] at hm
  have hh : (b-a)*(γ/(2*Real.pi)) = L*γ/2 := by
    dsimp [a,b]
    field_simp
    ring
  rw [hh] at hm
  change 2*(∫ x in a..b, temporalDensity x) < L
  nlinarith [mul_lt_mul_of_pos_left hg hL]

def twoHeat (t x : ℝ) :=
    signal (fun i : Fin 2 => (![phi 1 x,phi 3 x] : Fin 2 → ℝ) i)
      (![1,9] : Fin 2 → ℝ) t

theorem two_temporal_density (x : ℝ) :
    (∫ t in Ioi (0 : ℝ), twoHeat t x ^ 2) =
       (phi 1 x * phi 1 x)/2 + (phi 1 x * phi 3 x)/5 + (phi 3 x * phi 3 x)/18 := by
  unfold twoHeat
  rw [temporalGram]
  · norm_num [Fin.sum_univ_succ]
    ring
  · intro i
    fin_cases i <;> norm_num

theorem central_two_trial :
    2*(∫ x in (Real.pi/4)..(3*Real.pi/4), ∫ t in Ioi (0 : ℝ), twoHeat t x ^ 2) =
      (1/2+1/Real.pi) - 2/(5*Real.pi) + (1/2-1/(3*Real.pi))/9 := by
  simp_rw [two_temporal_density]
  have h1 : Continuous (fun x => phi 1 x * phi 1 x / (2:ℝ)) := by unfold phi; fun_prop
  have h2 : Continuous (fun x => phi 1 x * phi 3 x / (5:ℝ)) := by unfold phi; fun_prop
  have h3 : Continuous (fun x => phi 3 x * phi 3 x / (18:ℝ)) := by unfold phi; fun_prop
  have h12 : Continuous (fun x => phi 1 x * phi 1 x / 2 + phi 1 x * phi 3 x / 5) := h1.add h2
  rw [intervalIntegral.integral_add (h12.intervalIntegrable _ _) (h3.intervalIntegrable _ _),
      intervalIntegral.integral_add (h1.intervalIntegrable _ _) (h2.intervalIntegrable _ _)]
  simp_rw [intervalIntegral.integral_div, central_phi11,central_phi13,central_phi33]
  ring

theorem central_two_strict_gap :
    2*(∫ x in (Real.pi/4)..(3*Real.pi/4), ∫ t in Ioi (0 : ℝ), twoHeat t x ^ 2) <
      (1/2+1/Real.pi) - 1/20 := by
  rw [central_two_trial]
  have hp := Real.pi_pos
  have hq := Real.pi_lt_four
  field_simp [hp.ne']
  nlinarith

theorem full_cos_int (j : ℤ) (hj : j ≠ 0) :
    (∫ x in (0:ℝ)..Real.pi, Real.cos ((j:ℝ)*x)) = 0 := by
  rw [integral_cos_scaled _ _ _ (by exact_mod_cast hj), Real.sin_int_mul_pi,
      mul_zero, Real.sin_zero, sub_zero, zero_div]

theorem phi_orthogonal (k l : ℤ) (hk : 0 < k) (hl : 0 < l) :
    (∫ x in (0:ℝ)..Real.pi, phi (k:ℝ) x * phi (l:ℝ) x) = if k=l then 1 else 0 := by
  simp_rw [phi_mul]
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_sub]
  · have hkl : k+l ≠ 0 := by omega
    have hsum : (∫ x in (0:ℝ)..Real.pi, Real.cos (((k:ℝ)+(l:ℝ))*x)) = 0 := by
      rw [← Int.cast_add]
      exact full_cos_int _ hkl
    rw [hsum,sub_zero]
    split_ifs with he
    · subst l
      simp only [sub_self,zero_mul,Real.cos_zero,intervalIntegral.integral_const,sub_zero,smul_eq_mul,mul_one]
      field_simp [Real.pi_ne_zero]
    · have hd : (∫ x in (0:ℝ)..Real.pi, Real.cos (((k:ℝ)-(l:ℝ))*x)) = 0 := by
        rw [← Int.cast_sub]
        exact full_cos_int _ (sub_ne_zero.mpr he)
      rw [hd,mul_zero]
  all_goals exact (Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _

theorem finite_final_norm {ι : Type*} [Fintype ι] (a : ι → ℝ)
    (m : ι → ℤ) (hm : Function.Injective m) (hpos : ∀ i, 0 < m i) (T : ℝ) :
    (∫ x in (0:ℝ)..Real.pi, signal (fun i => a i * phi (m i) x) (fun i => (m i:ℝ)^2) T ^ 2)
       = ∑ i, a i ^ 2 * Real.exp (-2*(m i:ℝ)^2*T) := by
  classical
  let b i := a i * decay ((m i:ℝ)^2) T
  have hc : ∀ i j, Continuous (fun x => (b i * b j) * (phi (m i) x * phi (m j) x)) := by
    intro i j
    unfold phi
    fun_prop
  have hp : ∀ x : ℝ, signal (fun i => a i * phi (m i) x)
      (fun i => (m i:ℝ)^2) T ^ 2 =
        ∑ i, ∑ j, (b i*b j)*(phi (m i) x*phi (m j) x) := by
    intro x
    rw [signal,sq,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    dsimp [b]
    ring
  simp_rw [hp]
  rw [intervalIntegral.integral_finset_sum]
  · apply Finset.sum_congr rfl
    intro i _
    rw [intervalIntegral.integral_finset_sum]
    · simp_rw [intervalIntegral.integral_const_mul,phi_orthogonal _ _ (hpos _) (hpos _)]
      rw [Finset.sum_eq_single i]
      · simp only [if_pos rfl,mul_one]
        dsimp [b,decay]
        rw [show -2*(m i:ℝ)^2*T = -((m i:ℝ)^2)*T + -((m i:ℝ)^2)*T by ring,
          Real.exp_add]
        ring
      · intro j _ hj
        have hne : m i ≠ m j := fun he => hj (hm he.symm)
        simp [hne]
      · simp
    · exact fun j _ => (hc i j).intervalIntegrable _ _
  · exact fun i _ => (continuous_finset_sum _ (fun j _ => hc i j)).intervalIntegrable _ _

theorem normalized_final_norm {ι : Type*} [Fintype ι] (a : ι → ℝ)
    (m : ι → ℤ) (hm : Function.Injective m) (hpos : ∀ i, 0 < m i) (T : ℝ) :
    Real.exp (2*T) *
      (∫ x in (0:ℝ)..Real.pi,
        signal (fun i => a i * phi (m i) x) (fun i => (m i:ℝ)^2) T ^ 2)
       = ∑ i, a i ^ 2 * Real.exp (-2*((m i:ℝ)^2-1)*T) := by
  rw [finite_final_norm _ _ hm hpos, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [show -2*((m i:ℝ)^2-1)*T = 2*T + -2*(m i:ℝ)^2*T by ring,Real.exp_add]
  ring

theorem normalized_final_norm_ge_one {ι : Type*} [Fintype ι] (a : ι → ℝ)
    (m : ι → ℤ) (hm : Function.Injective m) (hpos : ∀ i, 0 < m i)
    (i0 : ι) (ha : a i0 = 1) (hm0 : m i0 = 1) (T : ℝ) :
    1 ≤ Real.exp (2*T) *
      (∫ x in (0:ℝ)..Real.pi,
        signal (fun i => a i * phi (m i) x) (fun i => (m i:ℝ)^2) T ^ 2) := by
  classical
  rw [normalized_final_norm _ _ hm hpos]
  calc
    1 = a i0 ^ 2 * Real.exp (-2*((m i0:ℝ)^2-1)*T) := by simp [ha,hm0]
    _ ≤ _ := Finset.single_le_sum (f := fun i => a i ^ 2 * Real.exp (-2*((m i:ℝ)^2-1)*T))
      (fun i _ => by positivity) (mem_univ i0)

theorem finite_temporalGram {ι : Type*} [Fintype ι] (a ν : ι → ℝ)
    (hν : ∀ i, 0 < ν i) (T : ℝ) :
    (∫ t in (0:ℝ)..T, signal a ν t ^ 2) =
      ∑ i, ∑ j, a i * a j * (1-Real.exp (-(ν i+ν j)*T)) / (ν i + ν j) := by
  classical
  have hi : ∀ i j : ι, Continuous
      (fun t : ℝ => (a i * a j) * Real.exp (-(ν i + ν j)*t)) := by intro i j; fun_prop
  have hp : ∀ t : ℝ, signal a ν t ^ 2 =
      ∑ i, ∑ j, (a i*a j)*Real.exp (-(ν i+ν j)*t) := by
    intro t
    rw [signal, sq, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    unfold decay
    rw [show -(ν i + ν j)*t = -ν i*t + -ν j*t by ring, Real.exp_add]
    ring
  simp_rw [hp]
  rw [intervalIntegral.integral_finset_sum]
  · apply Finset.sum_congr rfl
    intro i _
    rw [intervalIntegral.integral_finset_sum]
    · apply Finset.sum_congr rfl
      intro j _
      rw [intervalIntegral.integral_const_mul,
        intervalIntegral.integral_comp_mul_left Real.exp
          (show -(ν i+ν j) ≠ 0 by linarith [hν i,hν j]),
        integral_exp,mul_zero,Real.exp_zero,smul_eq_mul]
      field_simp [show ν i+ν j ≠ 0 by linarith [hν i,hν j]]
      ring
    · exact fun j _ => (hi i j).intervalIntegrable _ _
  · exact fun i _ => (continuous_finset_sum _ (fun j _ => hi i j)).intervalIntegrable _ _

theorem finite_temporal_le {ι : Type*} [Fintype ι] (a ν : ι → ℝ)
    (hν : ∀ i, 0 < ν i) (T : ℝ) (hT : 0 ≤ T) :
    (∫ t in (0:ℝ)..T, signal a ν t ^ 2) ≤
      (∫ t in Ioi (0:ℝ), signal a ν t ^ 2) := by
  classical
  have hi : ∀ i j : ι, IntegrableOn
      (fun t : ℝ => (a i * a j) * Real.exp (-(ν i + ν j)*t)) (Ioi 0) :=
    fun i j => (integrableOn_exp_mul_Ioi (by linarith [hν i,hν j]) 0).const_mul _
  have hp : ∀ t : ℝ, signal a ν t ^ 2 =
      ∑ i, ∑ j, (a i*a j)*Real.exp (-(ν i+ν j)*t) := by
    intro t
    rw [signal, sq, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    unfold decay
    rw [show -(ν i + ν j)*t = -ν i*t + -ν j*t by ring, Real.exp_add]
    ring
  have hint : IntegrableOn (fun t => signal a ν t ^ 2) (Ioi 0) := by
    simp_rw [hp]
    exact integrable_finset_sum _ (fun i _ => integrable_finset_sum _ (fun j _ => hi i j))
  rw [intervalIntegral.integral_of_le hT]
  exact integral_mono_measure (Measure.restrict_mono (fun _ hx => hx.1) le_rfl)
    (Filter.Eventually.of_forall fun _ => sq_nonneg _) hint

def heatFinite {ι : Type*} [Fintype ι] (a : ι → ℝ) (m : ι → ℤ) (t x : ℝ) :=
    signal (fun i => a i * phi (m i) x) (fun i => (m i:ℝ)^2) t

theorem finite_observation_ratio_le {ι : Type*} [Fintype ι] (a : ι → ℝ)
    (m : ι → ℤ) (hm : Function.Injective m) (hpos : ∀ i, 0 < m i)
    (i0 : ι) (ha : a i0 = 1) (hm0 : m i0 = 1)
    (T l r : ℝ) (hT : 0 ≤ T) (hlr : l ≤ r) :
    2*Real.exp (-2*T) *
      ((∫ x in l..r, ∫ t in (0:ℝ)..T, heatFinite a m t x ^ 2) /
        (∫ x in (0:ℝ)..Real.pi, heatFinite a m T x ^ 2))
      ≤ 2*(∫ x in l..r, ∫ t in Ioi (0:ℝ), heatFinite a m t x ^ 2) := by
  have hν : ∀ i, 0 < (m i:ℝ)^2 := fun i => by
    have hh : (0:ℝ) < m i := by exact_mod_cast hpos i
    positivity
  have hc1 : Continuous (fun x => ∫ t in (0:ℝ)..T, heatFinite a m t x ^ 2) := by
    simp_rw [heatFinite, finite_temporalGram _ _ hν]
    unfold phi
    fun_prop
  have hc2 : Continuous (fun x => ∫ t in Ioi (0:ℝ), heatFinite a m t x ^ 2) := by
    simp_rw [heatFinite, temporalGram _ _ hν]
    unfold phi
    fun_prop
  let N := ∫ x in l..r, ∫ t in (0:ℝ)..T, heatFinite a m t x ^ 2
  let D := ∫ x in (0:ℝ)..Real.pi, heatFinite a m T x ^ 2
  let E := ∫ x in l..r, ∫ t in Ioi (0:ℝ), heatFinite a m t x ^ 2
  have hNE : N ≤ E := intervalIntegral.integral_mono_on hlr (hc1.intervalIntegrable _ _)
     (hc2.intervalIntegrable _ _) (fun x _ => finite_temporal_le _ _ hν _ hT)
  have hN : 0 ≤ N := intervalIntegral.integral_nonneg hlr
    (fun x _ => intervalIntegral.integral_nonneg hT (fun _ _ => sq_nonneg _))
  have hD : 1 ≤ Real.exp (2*T)*D := normalized_final_norm_ge_one _ _ hm hpos i0 ha hm0 _
  have hp : 0 < Real.exp (2*T) := Real.exp_pos _
  have hD' : 0 < D := by
    by_contra! hn
    have hh := mul_nonpos_of_nonneg_of_nonpos hp.le hn
    linarith
  have hExp : Real.exp (-2*T) = (Real.exp (2*T))⁻¹ := by
    rw [show -2*T=-(2*T) by ring,Real.exp_neg]
  change 2*Real.exp (-2*T)*(N/D) ≤ 2*E
  rw [hExp,show 2*(Real.exp (2*T))⁻¹*(N/D) = 2*(N/(Real.exp (2*T)*D)) by ring]
  have hdiv : N / (Real.exp (2*T)*D) ≤ N :=
    (div_le_iff₀ (mul_pos hp hD')).mpr (by nlinarith [mul_nonneg hN (sub_nonneg.mpr hD)])
  linarith

def integerModes : Fin 5 → ℤ := ![1,3,5,7,9]
theorem integerModes_cast (i : Fin 5) : (integerModes i : ℝ) = modes i := by
  fin_cases i <;> norm_num [integerModes,modes]

theorem initialHeat_eq (t x : ℝ) : heatFinite coeff integerModes t x = initialHeat t x := by
  simp only [heatFinite,initialHeat,integerModes_cast]

theorem five_mode_source_ratio : ∃ L : ℝ, 0 < L ∧ L < 1 ∧
    ∃ b : ℝ, b < L ∧ ∀ T : ℝ, 0 ≤ T →
    2*Real.exp (-2*T) *
      ((∫ x in (Real.pi/2-L*Real.pi/2)..(Real.pi/2+L*Real.pi/2),
        ∫ t in (0:ℝ)..T, initialHeat t x ^ 2) /
        (∫ x in (0:ℝ)..Real.pi, initialHeat T x ^ 2)) ≤ b := by
  obtain ⟨L,hL,hL1,hE⟩ := small_window_counterexample
  refine ⟨L,hL,hL1,2*(∫ x in (Real.pi/2-L*Real.pi/2)..(Real.pi/2+L*Real.pi/2),
    temporalDensity x),hE,?_⟩
  intro T hT
  have hi : Function.Injective integerModes := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [integerModes]
  have hp : ∀ i, 0 < integerModes i := by intro i; fin_cases i <;> norm_num [integerModes]
  have h0 : integerModes 0 = 1 := rfl
  have hlr : Real.pi/2-L*Real.pi/2 ≤ Real.pi/2+L*Real.pi/2 := by
    nlinarith [mul_pos hL Real.pi_pos]
  have hb := finite_observation_ratio_le coeff integerModes hi hp 0 coeff_first h0 T _ _ hT hlr
  simpa only [initialHeat_eq,temporalDensity] using hb

end HeatObservation
#print axioms HeatObservation.temporalGram
#print axioms HeatObservation.coeff_first
#print axioms HeatObservation.witness_temporal
#print axioms HeatObservation.center_modes
#print axioms HeatObservation.center_temporal
#print axioms HeatObservation.center_gap
#print axioms HeatObservation.temporalDensity_formula
#print axioms HeatObservation.continuous_temporalDensity
#print axioms HeatObservation.local_center_gap
#print axioms HeatObservation.integral_cos_scaled
#print axioms HeatObservation.central_cos2
#print axioms HeatObservation.central_cos4
#print axioms HeatObservation.central_cos6
#print axioms HeatObservation.phi_mul
#print axioms HeatObservation.central_phi11
#print axioms HeatObservation.central_phi13
#print axioms HeatObservation.central_phi33
#print axioms HeatObservation.small_window_counterexample
#print axioms HeatObservation.two_temporal_density
#print axioms HeatObservation.central_two_trial
#print axioms HeatObservation.central_two_strict_gap
#print axioms HeatObservation.full_cos_int
#print axioms HeatObservation.phi_orthogonal
#print axioms HeatObservation.finite_final_norm
#print axioms HeatObservation.normalized_final_norm
#print axioms HeatObservation.normalized_final_norm_ge_one
#print axioms HeatObservation.finite_temporalGram
#print axioms HeatObservation.finite_temporal_le
#print axioms HeatObservation.finite_observation_ratio_le
#print axioms HeatObservation.integerModes_cast
#print axioms HeatObservation.initialHeat_eq
#print axioms HeatObservation.five_mode_source_ratio
