import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

open Real
open scoped BigOperators

namespace LPACoboundary

noncomputable section
open Finset

/-- Actual three stage vector and noise vector: larva, pupa, adult. -/
@[ext] structure Stage where
  l : ℝ
  p : ℝ
  a : ℝ

def step (b l c : ℝ) (ξ x : Stage) : Stage :=
  ⟨b*x.a*exp ξ.l, l*x.l*exp ξ.p, (x.p+c*x.a)*exp ξ.a⟩

def detStep (b l c : ℝ) (x : Stage) : Stage :=
  ⟨b*x.a, l*x.l, x.p+c*x.a⟩

def gauge (ξ : Stage) (x : Stage) : Stage :=
  ⟨exp (ξ.a-ξ.p)*x.l,x.p,x.a⟩

def scale (u : ℝ) (x : Stage) : Stage := ⟨u*x.l,u*x.p,u*x.a⟩

def mismatch (ξ η : Stage) : ℝ := ξ.l-ξ.a+η.p-η.a

theorem step_scale (b l c : ℝ) (ξ x : Stage) (u : ℝ) :
    step b l c ξ (scale u x) = scale u (step b l c ξ x) := by
  ext <;> simp [step,scale] <;> ring

theorem scale_scale (u v : ℝ) (x : Stage) :
    scale u (scale v x) = scale (u*v) x := by ext <;> simp [scale] <;> ring

theorem scale_one (x : Stage) : scale 1 x=x := by ext <;> simp [scale]

/-- Actual one-step diagonal conjugacy of the noisy LPA linearization. -/
theorem step_gauge (b l c : ℝ) (ξ η x : Stage) (h : mismatch ξ η=0) :
    step b l c ξ (gauge ξ x) = scale (exp ξ.a) (gauge η (detStep b l c x)) := by
  have h1 : ξ.l = ξ.a+(η.a-η.p) := by unfold mismatch at h; linarith
  have h2 : ξ.a-ξ.p+ξ.p=ξ.a := by ring
  have he : exp (ξ.a-ξ.p)*exp ξ.p=exp ξ.a := by rw [←exp_add,h2]
  ext
  · simp [step,gauge,scale,detStep,h1,exp_add]
    ring
  · simp only [step,gauge,scale,detStep]
    calc
      l*(exp (ξ.a-ξ.p)*x.l)*exp ξ.p = l*x.l*(exp (ξ.a-ξ.p)*exp ξ.p) := by ring
      _ = _ := by rw [he]; ring
  · simp [step,gauge,scale,detStep]
    ring

def evolve (b l c : ℝ) (ξ : ℕ → Stage) (x : Stage) : ℕ → Stage
  | 0 => x
  | n+1 => step b l c (ξ n) (evolve b l c ξ x n)

def detEvolve (b l c : ℝ) (x : Stage) : ℕ → Stage
  | 0 => x
  | n+1 => detStep b l c (detEvolve b l c x n)

/-- All finite products telescope, for the actual three-stage population. -/
theorem trajectory_gauge (b l c : ℝ) (ξ : ℕ → Stage) (x : Stage)
    (h : ∀ t, mismatch (ξ t) (ξ (t+1))=0) (n : ℕ) :
    evolve b l c ξ (gauge (ξ 0) x) n =
      scale (exp (∑ t ∈ Finset.range n,(ξ t).a)) (gauge (ξ n) (detEvolve b l c x n)) := by
  induction n with
  | zero => simp [evolve,detEvolve,scale_one]
  | succ n ih =>
    rw [evolve,ih,step_scale,step_gauge b l c _ _ _ (h n),scale_scale,
        detEvolve,Finset.sum_range_succ,exp_add]

/-- The exact correlated counterexample for any real underlying path. -/
def witness (Z : ℕ → ℝ) (t : ℕ) : Stage :=
  ⟨-Z (t+1)-Z t,Z (t+1)+Z t,Z (t+1)-Z t⟩

theorem witness_mismatch (Z : ℕ → ℝ) (t : ℕ) :
    mismatch (witness Z t) (witness Z (t+1))=0 := by
  simp [mismatch,witness]
  ring

theorem witness_gauge (Z : ℕ → ℝ) (t : ℕ) (x : Stage) :
    gauge (witness Z t) x = ⟨exp (-2*Z t)*x.l,x.p,x.a⟩ := by
  have h : Z (t+1)-Z t-(Z (t+1)+Z t) = -2*Z t := by ring
  simp [gauge,witness,h]

theorem witness_scalar_sum (Z : ℕ → ℝ) (n : ℕ) :
    (∑ t ∈ Finset.range n,(witness Z t).a) = Z n - Z 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ,ih]; simp [witness]

theorem witness_trajectory (b l c : ℝ) (Z : ℕ → ℝ) (x : Stage) (n : ℕ) :
    evolve b l c (witness Z) (gauge (witness Z 0) x) n =
      scale (exp (Z n-Z 0)) (gauge (witness Z n) (detEvolve b l c x n)) := by
  rw [trajectory_gauge b l c (witness Z) x (witness_mismatch Z),witness_scalar_sum]

/-- Actual Perron-normalized row-stochastic transition: deterministic first
two rows, third row mixing pupa and adult. -/
def normalizedStep (p : ℝ) (ξ x : Stage) : Stage :=
  ⟨x.a*exp ξ.l,x.l*exp ξ.p,(p*x.p+(1-p)*x.a)*exp ξ.a⟩

def PosStage (x : Stage) : Prop := 0<x.l ∧ 0<x.p ∧ 0<x.a

theorem normalized_positive (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ x : Stage)
    (hx : PosStage x) : PosStage (normalizedStep p ξ x) := by
  exact ⟨mul_pos hx.2.2 (exp_pos _),mul_pos hx.1 (exp_pos _),
    mul_pos (add_pos (mul_pos hp hx.2.1) (mul_pos (by linarith) hx.2.2)) (exp_pos _)⟩

def logMix (p e : ℝ) : ℝ := log (1-p+p*exp e)
def jensenGap (p e : ℝ) : ℝ := logMix p e-p*e

theorem mix_pos (p e : ℝ) (hp : 0<p) (hp1 : p<1) :
    0<1-p+p*exp e := add_pos (by linarith) (mul_pos hp (exp_pos _))

theorem mix_log_zero (p : ℝ) : logMix p 0=0 := by simp [logMix]

/-- Exact log-domain Jensen gap, nonnegative via convexity of exponential. -/
theorem jensen_nonneg (p e : ℝ) (hp : 0<p) (hp1 : p<1) :
    0≤jensenGap p e := by
  have h := convexOn_exp.2 (Set.mem_univ (0:ℝ)) (Set.mem_univ e)
    (show 0≤1-p by linarith) hp.le (show 1-p+p=1 by ring)
  simp only [smul_eq_mul,mul_zero,zero_add,exp_zero,mul_one] at h
  have hl := log_le_log (exp_pos (p*e)) h
  rw [log_exp] at hl
  unfold jensenGap logMix
  linarith

theorem jensen_strict (p e : ℝ) (hp : 0<p) (hp1 : p<1) (he : e≠0) :
    0<jensenGap p e := by
  have h := strictConvexOn_exp.2 (Set.mem_univ (0:ℝ)) (Set.mem_univ e)
    (Ne.symm he) (show 0<1-p by linarith) hp (show 1-p+p=1 by ring)
  simp only [smul_eq_mul,mul_zero,zero_add,exp_zero,mul_one] at h
  have hl := log_lt_log (exp_pos (p*e)) h
  rw [log_exp] at hl
  unfold jensenGap logMix
  linarith

theorem jensen_zero_iff (p e : ℝ) (hp : 0<p) (hp1 : p<1) :
    jensenGap p e=0 ↔ e=0 := by
  constructor
  · intro h
    by_contra he
    have hh := jensen_strict p e hp hp1 he
    linarith
  · intro h
    subst e
    simp [jensenGap,mix_log_zero]

/-- The log mixing operation lies between zero and the entering log ratio. -/
theorem logMix_abs_le (p e : ℝ) (hp : 0<p) (hp1 : p<1) :
    |logMix p e| ≤ |e| := by
  by_cases he : 0≤e
  · have hx : 1≤exp e := by simpa using exp_le_exp.mpr he
    have h0 : 1≤1-p+p*exp e := by nlinarith [mul_nonneg hp.le (sub_nonneg.mpr hx)]
    have h1 : 1-p+p*exp e≤exp e := by nlinarith [mul_nonneg (show 0≤1-p by linarith) (sub_nonneg.mpr hx)]
    have hl0 := log_le_log zero_lt_one h0
    have hl1 := log_le_log (mix_pos p e hp hp1) h1
    rw [log_one] at hl0
    rw [log_exp] at hl1
    unfold logMix
    rw [abs_of_nonneg hl0,abs_of_nonneg he]
    exact hl1
  · have hen : e≤0 := le_of_not_ge he
    have hx : exp e≤1 := by simpa using exp_le_exp.mpr hen
    have h0 : 1-p+p*exp e≤1 := by nlinarith [mul_nonneg hp.le (sub_nonneg.mpr hx)]
    have h1 : exp e≤1-p+p*exp e := by nlinarith [mul_nonneg (show 0≤1-p by linarith) (sub_nonneg.mpr hx)]
    have hl0 := log_le_log (mix_pos p e hp hp1) h0
    have hl1 := log_le_log (exp_pos e) h1
    rw [log_one] at hl0
    rw [log_exp] at hl1
    unfold logMix
    rw [abs_of_nonpos hl0,abs_of_nonpos hen]
    linarith

def dRatio (x : Stage) := log (x.l/x.a)
def eRatio (x : Stage) := log (x.p/x.a)

theorem log_adult_update (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ x : Stage)
    (hx : PosStage x) :
    log ((normalizedStep p ξ x).a)=log x.a+logMix p (eRatio x)+ξ.a := by
  have hmul : p*x.p+(1-p)*x.a = x.a*(1-p+p*exp (eRatio x)) := by
    unfold eRatio
    rw [exp_log (div_pos hx.2.1 hx.2.2)]
    field_simp [hx.2.2.ne']
    ring
  simp only [normalizedStep,hmul,logMix]
  rw [log_mul (mul_ne_zero hx.2.2.ne' (mix_pos p (eRatio x) hp hp1).ne') (exp_pos _).ne',
    log_mul hx.2.2.ne' (mix_pos p (eRatio x) hp hp1).ne',log_exp]

theorem log_larva_update (p : ℝ) (ξ x : Stage) (hx : PosStage x) :
    log ((normalizedStep p ξ x).l)=log x.a+ξ.l := by
  simp [normalizedStep,log_mul hx.2.2.ne' (exp_pos _).ne']

theorem log_pupa_update (p : ℝ) (ξ x : Stage) (hx : PosStage x) :
    log ((normalizedStep p ξ x).p)=log x.l+ξ.p := by
  simp [normalizedStep,log_mul hx.1.ne' (exp_pos _).ne']

theorem ratio_d_update (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ x : Stage)
    (hx : PosStage x) :
    dRatio (normalizedStep p ξ x)=ξ.l-ξ.a-logMix p (eRatio x) := by
  have hy := normalized_positive p hp hp1 ξ x hx
  unfold dRatio
  rw [log_div hy.1.ne' hy.2.2.ne',log_larva_update p ξ x hx,
    log_adult_update p hp hp1 ξ x hx]
  ring

theorem ratio_e_update (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ x : Stage)
    (hx : PosStage x) :
    eRatio (normalizedStep p ξ x)=ξ.p-ξ.a+dRatio x-logMix p (eRatio x) := by
  have hy := normalized_positive p hp hp1 ξ x hx
  unfold dRatio
  rw [show eRatio (normalizedStep p ξ x) = log ((normalizedStep p ξ x).p/(normalizedStep p ξ x).a) from rfl,
    log_div hy.2.1.ne' hy.2.2.ne',log_pupa_update p ξ x hx,
    log_adult_update p hp hp1 ξ x hx,log_div hx.1.ne' hx.2.2.ne']
  ring

theorem mismatch_ratio_identity (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ η x : Stage)
    (hx : PosStage x) :
    mismatch ξ η=eRatio (normalizedStep p η (normalizedStep p ξ x))+
      logMix p (eRatio x)+logMix p (eRatio (normalizedStep p ξ x)) := by
  rw [ratio_e_update p hp hp1 η _ (normalized_positive p hp hp1 ξ x hx),
    ratio_d_update p hp hp1 ξ x hx]
  unfold mismatch
  ring

/-- Stationary weights are (p,p,1)/(1+2p). This uses an unnormalized
log potential, avoiding irrelevant common normalization. -/
def logPotential (p : ℝ) (x : Stage) : ℝ :=
  p*log x.l+p*log x.p+log x.a

def noisePotential (p : ℝ) (ξ : Stage) : ℝ := p*ξ.l+p*ξ.p+ξ.a

theorem exact_logPotential_increment (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ x : Stage)
    (hx : PosStage x) :
    logPotential p (normalizedStep p ξ x)-logPotential p x =
      noisePotential p ξ+jensenGap p (eRatio x) := by
  unfold logPotential noisePotential jensenGap eRatio
  rw [log_larva_update p ξ x hx,log_pupa_update p ξ x hx,
    log_adult_update p hp hp1 ξ x hx,log_div hx.2.1.ne' hx.2.2.ne']
  unfold eRatio
  rw [log_div hx.2.1.ne' hx.2.2.ne']
  ring

theorem square_sum_three (a b c : ℝ) : (a+b+c)^2≤3*(a^2+b^2+c^2) := by
  nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (b-c)]

theorem logMix_sq_le (p e : ℝ) (hp : 0<p) (hp1 : p<1) :
    (logMix p e)^2≤e^2 := by
  have h := logMix_abs_le p e hp hp1
  have hh := mul_le_mul h h (abs_nonneg _) (abs_nonneg _)
  simpa [←pow_two,sq_abs] using hh

theorem mismatch_sq_bound (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ η x : Stage)
    (hx : PosStage x) :
    (mismatch ξ η)^2 ≤ 3*((eRatio x)^2+
      (eRatio (normalizedStep p ξ x))^2+
      (eRatio (normalizedStep p η (normalizedStep p ξ x)))^2) := by
  rw [mismatch_ratio_identity p hp hp1 ξ η x hx]
  have h := square_sum_three (eRatio (normalizedStep p η (normalizedStep p ξ x)))
    (logMix p (eRatio x)) (logMix p (eRatio (normalizedStep p ξ x)))
  have h1 := logMix_sq_le p (eRatio x) hp hp1
  have h2 := logMix_sq_le p (eRatio (normalizedStep p ξ x)) hp hp1
  linarith

def normalizedEvolve (p : ℝ) (ξ : ℕ → Stage) (x : Stage) : ℕ → Stage
  | 0 => x
  | n+1 => normalizedStep p (ξ n) (normalizedEvolve p ξ x n)

theorem normalizedEvolve_pos (p : ℝ) (hp : 0<p) (hp1 : p<1) (ξ : ℕ → Stage)
    (x : Stage) (hx : PosStage x) (n : ℕ) :
    PosStage (normalizedEvolve p ξ x n) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact normalized_positive p hp hp1 _ _ ih

theorem logPotential_telescope (p : ℝ) (hp : 0<p) (hp1 : p<1)
    (ξ : ℕ → Stage) (x : Stage) (hx : PosStage x) (n : ℕ) :
    logPotential p (normalizedEvolve p ξ x n)-logPotential p x =
      ∑ t ∈ Finset.range n, (noisePotential p (ξ t)+
        jensenGap p (eRatio (normalizedEvolve p ξ x t))) := by
  induction n with
  | zero => simp [normalizedEvolve]
  | succ n ih =>
    rw [Finset.sum_range_succ,←ih,normalizedEvolve]
    have h := exact_logPotential_increment p hp hp1 (ξ n)
      (normalizedEvolve p ξ x n) (normalizedEvolve_pos p hp hp1 ξ x hx n)
    linarith

theorem sum_shift_le (f : ℕ → ℝ) (hf : ∀ t, 0≤f t) (n s : ℕ) :
    (∑ t ∈ Finset.range n,f (t+s)) ≤ ∑ t ∈ Finset.range (n+s),f t := by
  induction n with
  | zero => exact (Finset.sum_nonneg (fun i hi => hf i))
  | succ n ih =>
    rw [Finset.sum_range_succ,show n+1+s=n+s+1 by omega,Finset.sum_range_succ]
    exact add_le_add_left ih _

/-- The exact finite overlapping-three mismatch bound underlying the factor 9. -/
theorem mismatch_sum_bound (p : ℝ) (hp : 0<p) (hp1 : p<1)
    (ξ : ℕ → Stage) (x : Stage) (hx : PosStage x) (n : ℕ) :
    (∑ t ∈ Finset.range n,(mismatch (ξ t) (ξ (t+1)))^2) ≤
      9*(∑ t ∈ Finset.range (n+2),(eRatio (normalizedEvolve p ξ x t))^2) := by
  let f : ℕ → ℝ := fun t => (eRatio (normalizedEvolve p ξ x t))^2
  have hf (t : ℕ) : 0≤f t := sq_nonneg _
  have hlocal (t : ℕ) : (mismatch (ξ t) (ξ (t+1)))^2 ≤
      3*(f t+f (t+1)+f (t+2)) :=
    mismatch_sq_bound p hp hp1 _ _ _ (normalizedEvolve_pos p hp hp1 ξ x hx t)
  have h0 : (∑ t ∈ Finset.range n,f t) ≤ ∑ t ∈ Finset.range (n+2),f t := by
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
    intro i hi hn
    exact hf i
  have h1 : (∑ t ∈ Finset.range n,f (t+1)) ≤ ∑ t ∈ Finset.range (n+2),f t := by
    apply le_trans (sum_shift_le f hf n 1)
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
    intro i hi hn
    exact hf i
  have h2 := sum_shift_le f hf n 2
  calc
    _ ≤ ∑ t ∈ Finset.range n,3*(f t+f (t+1)+f (t+2)) := Finset.sum_le_sum (fun t _ => hlocal t)
    _ = 3*((∑ t ∈ Finset.range n,f t)+(∑ t ∈ Finset.range n,f (t+1))+
      (∑ t ∈ Finset.range n,f (t+2))) := by
        rw [←Finset.mul_sum]
        simp only [Finset.sum_add_distrib]
    _ ≤ _ := by change _ ≤ 9*(∑ t ∈ Finset.range (n+2),f t); linarith

/-- Quantitative finite growth lower bound under an explicit scalar quadratic
Jensen lower bound on the realized ratios. The compactness argument supplying
k>0 in the bounded stochastic model is separate. -/
theorem finite_growth_gap (p k : ℝ) (hp : 0<p) (hp1 : p<1) (hk : 0≤k)
    (ξ : ℕ → Stage) (x : Stage) (hx : PosStage x) (n : ℕ)
    (hquad : ∀ t, t<n+2 →
      k*(eRatio (normalizedEvolve p ξ x t))^2 ≤ jensenGap p (eRatio (normalizedEvolve p ξ x t))) :
    logPotential p (normalizedEvolve p ξ x (n+2))-logPotential p x -
      (∑ t ∈ Finset.range (n+2),noisePotential p (ξ t)) ≥
      k/9*(∑ t ∈ Finset.range n,(mismatch (ξ t) (ξ (t+1)))^2) := by
  rw [logPotential_telescope p hp hp1 ξ x hx (n+2),Finset.sum_add_distrib,add_sub_cancel_left]
  have h1 : k*(∑ t ∈ Finset.range (n+2),(eRatio (normalizedEvolve p ξ x t))^2) ≤
      ∑ t ∈ Finset.range (n+2),jensenGap p (eRatio (normalizedEvolve p ξ x t)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun t ht => hquad t (Finset.mem_range.mp ht))
  have h2 := mismatch_sum_bound p hp hp1 ξ x hx n
  have h3 := mul_le_mul_of_nonneg_left h2 (div_nonneg hk (by norm_num : (0:ℝ)≤9))
  nlinarith

#print axioms step_scale
#print axioms scale_scale
#print axioms scale_one
#print axioms step_gauge
#print axioms trajectory_gauge
#print axioms witness_mismatch
#print axioms witness_gauge
#print axioms witness_scalar_sum
#print axioms witness_trajectory
#print axioms normalized_positive
#print axioms mix_pos
#print axioms mix_log_zero
#print axioms jensen_nonneg
#print axioms jensen_strict
#print axioms jensen_zero_iff
#print axioms logMix_abs_le
#print axioms log_adult_update
#print axioms log_larva_update
#print axioms log_pupa_update
#print axioms ratio_d_update
#print axioms ratio_e_update
#print axioms mismatch_ratio_identity
#print axioms exact_logPotential_increment
#print axioms square_sum_three
#print axioms logMix_sq_le
#print axioms mismatch_sq_bound
#print axioms normalizedEvolve_pos
#print axioms logPotential_telescope
#print axioms sum_shift_le
#print axioms mismatch_sum_bound
#print axioms finite_growth_gap

end
end LPACoboundary
