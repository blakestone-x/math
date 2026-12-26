import Mathlib
open Filter Set Finset
open scoped BigOperators Topology
namespace INAR
structure Mass where
  p : ℕ→ℝ
  nonneg : ∀ n,0≤p n
  sum_one : HasSum p 1
noncomputable def pgf (p : Mass) (z : ℝ) : ℝ := ∑' n,p.p n*z^n
theorem pgf_summable (p : Mass) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    Summable (fun n=>p.p n*z^n) :=
  Summable.of_nonneg_of_le (fun n=>mul_nonneg (p.nonneg n) (pow_nonneg hz.1 n))
    (fun n=>mul_le_of_le_one_right (p.nonneg n) (pow_le_one₀ hz.1 hz.2)) p.sum_one.summable
theorem pgf_nonneg (p : Mass) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) : 0≤pgf p z :=
    tsum_nonneg (fun n=>mul_nonneg (p.nonneg n) (pow_nonneg hz.1 n))
theorem pgf_le_one (p : Mass) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) : pgf p z≤1 := by
  rw [←p.sum_one.tsum_eq]
  exact Summable.tsum_le_tsum (fun n=>mul_le_of_le_one_right (p.nonneg n) (pow_le_one₀ hz.1 hz.2)) (pgf_summable p hz) p.sum_one.summable
theorem pgf_one (p : Mass) : pgf p 1=1 := by
  simpa [pgf] using p.sum_one.tsum_eq
theorem pgf_zero (p : Mass) : pgf p 0=p.p 0 := by
  unfold pgf
  rw [tsum_eq_single 0]
  · simp
  · intro n hn; simp [zero_pow hn]
theorem pgf_pos (p : Mass) (hp : 0<p.p 0) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    0<pgf p z := by
  have h : p.p 0≤pgf p z := by
    have h' := (pgf_summable p hz).le_tsum 0 (fun n _=>mul_nonneg (p.nonneg n) (pow_nonneg hz.1 n))
    simpa [pgf] using h'
  exact hp.trans_le h
theorem pgf_continuousOn (p : Mass) : ContinuousOn (pgf p) (Icc (0:ℝ) 1) := by
  unfold pgf
  apply continuousOn_tsum (fun n=>(show Continuous (fun z : ℝ=>p.p n*z^n) by fun_prop).continuousOn) p.sum_one.summable
  intro n x hx
  rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (p.nonneg n) (pow_nonneg hx.1 n))]
  exact mul_le_of_le_one_right (p.nonneg n) (pow_le_one₀ hx.1 hx.2)
noncomputable def thinArg (s z : ℝ) : ℝ := 1-s+s*z
theorem thinArg_mem {s z : ℝ} (hs : s∈Icc (0:ℝ) 1) (hz : z∈Icc (0:ℝ) 1) :
    thinArg s z∈Icc (0:ℝ) 1 := by
  unfold thinArg
  have h1 := mul_nonneg hs.1 hz.1
  have h2 := mul_le_mul_of_nonneg_left hz.2 hs.1
  constructor <;> linarith [hs.2]
theorem thinArg_comp (a b z : ℝ) : thinArg a (thinArg b z)=thinArg (a*b) z := by unfold thinArg; ring
theorem thinArg_zero (z : ℝ) : thinArg 0 z=1 := by simp [thinArg]
theorem thinArg_one (z : ℝ) : thinArg 1 z=z := by simp [thinArg]
noncomputable def residual (p : Mass) (s z : ℝ) : ℝ := pgf p z/pgf p (thinArg s z)
def DSD (p : Mass) : Prop :=
    ∀ s∈Ioo (0:ℝ) 1,∃ q : Mass,∀ z∈Icc (0:ℝ) 1,pgf p z=pgf p (thinArg s z)*pgf q z
theorem residual_factor (p : Mass) (hp : 0<p.p 0) {s z : ℝ} (hs : s∈Icc (0:ℝ) 1) (hz : z∈Icc (0:ℝ) 1) :
    pgf p (thinArg s z)*residual p s z=pgf p z := by
  unfold residual
  field_simp [(pgf_pos p hp (thinArg_mem hs hz)).ne']
theorem DSD_residual_actual (p : Mass) (hp : 0<p.p 0) (hDSD : DSD p)
    {s : ℝ} (hs : s∈Icc (0:ℝ) 1) :
    ∃ q : Mass,∀ z∈Icc (0:ℝ) 1,residual p s z=pgf q z := by
  by_cases hs0 : s=0
  · refine ⟨p,?_⟩
    intro z _
    rw [hs0,residual,thinArg_zero,pgf_one,div_one]
  by_cases hs1 : s=1
  · let oneMass : Mass := ⟨fun n=>if n=0 then 1 else 0,fun n=>by by_cases h:n=0 <;> simp [h],
      by exact hasSum_ite_eq 0 1⟩
    refine ⟨oneMass,?_⟩
    intro z hz
    rw [hs1,residual,thinArg_one,div_self (pgf_pos p hp hz).ne']
    unfold pgf oneMass
    rw [tsum_eq_single 0]
    · simp
    · intro n hn; simp [hn]
  obtain ⟨q,hq⟩ := hDSD s ⟨lt_of_le_of_ne hs.1 (Ne.symm hs0),lt_of_le_of_ne hs.2 hs1⟩
  refine ⟨q,?_⟩
  intro z hz
  unfold residual
  rw [hq z hz]
  field_simp [(pgf_pos p hp (thinArg_mem hs hz)).ne']

noncomputable def survival (rho : ℕ→ℝ) : ℕ→ℝ
| 0 => 1
| n+1 => survival rho n*rho n
noncomputable def runPGF (p : Mass) (rho : ℕ→ℝ) : ℕ→ℝ→ℝ
| 0 => fun _=>1
| n+1 => fun z=>runPGF p rho n (thinArg (rho n) z)*residual p (rho n) z
theorem survival_mem (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1) (n : ℕ) :
    survival rho n∈Icc (0:ℝ) 1 := by
  induction n with
  | zero => simp [survival]
  | succ n ih => exact ⟨mul_nonneg ih.1 (hρ n).1,mul_le_one₀ ih.2 (hρ n).1 (hρ n).2⟩
theorem runPGF_exact (p : Mass) (hp : 0<p.p 0) (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (n : ℕ) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    runPGF p rho n z=pgf p z/pgf p (thinArg (survival rho n) z) := by
  induction n generalizing z with
  | zero => simp [runPGF,survival,thinArg_one,(pgf_pos p hp hz).ne']
  | succ n ih =>
    change runPGF p rho n (thinArg (rho n) z)*residual p (rho n) z=pgf p z/pgf p (thinArg (survival rho (n+1)) z)
    rw [ih (thinArg (rho n) z) (thinArg_mem (hρ n) hz),thinArg_comp,survival,residual]
    field_simp [(pgf_pos p hp (thinArg_mem (hρ n) hz)).ne',
      (pgf_pos p hp (thinArg_mem (survival_mem rho hρ (n+1)) hz)).ne']
theorem survival_prod (rho : ℕ→ℝ) (n : ℕ) : survival rho n=∏ k∈range n,rho k := by
  induction n with
  | zero => simp [survival]
  | succ n ih => rw [survival,ih,Finset.prod_range_succ]
theorem survival_le_exp_deficits (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1) (n : ℕ) :
    survival rho n≤Real.exp (-(∑ k∈range n,(1-rho k))) := by
  rw [survival_prod,←Finset.sum_neg_distrib,Real.exp_sum]
  apply Finset.prod_le_prod (fun k _=>(hρ k).1)
  intro k _
  linarith [Real.add_one_le_exp (-(1-rho k))]
theorem survival_tendsto_zero (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) :
    Tendsto (survival rho) atTop (𝓝 0) :=
  squeeze_zero (fun n=>(survival_mem rho hρ n).1) (survival_le_exp_deficits rho hρ)
    (Real.tendsto_exp_neg_atTop_nhds_zero.comp hdiv)
theorem runPGF_limit (p : Mass) (hp : 0<p.p 0) (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (hlim : Tendsto (survival rho) atTop (𝓝 0)) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    Tendsto (fun n=>runPGF p rho n z) atTop (𝓝 (pgf p z)) := by
  have harg : Tendsto (fun n=>thinArg (survival rho n) z) atTop (𝓝 1) := by
    have hh := (tendsto_const_nhds (x:=(1:ℝ))).sub hlim |>.add (hlim.mul_const z)
    simpa [thinArg] using hh
  have hin : ∀ᶠ n in atTop,thinArg (survival rho n) z∈Icc (0:ℝ) 1 :=
    Filter.Eventually.of_forall (fun n=>thinArg_mem (survival_mem rho hρ n) hz)
  have hh := (pgf_continuousOn p 1 ⟨by norm_num,le_rfl⟩).tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨harg,hin⟩)
  rw [pgf_one] at hh
  have h := (tendsto_const_nhds (x:=pgf p z)).div hh (by norm_num : (1:ℝ)≠0)
  rw [div_one] at h
  exact h.congr' (Filter.Eventually.of_forall (fun n=>(runPGF_exact p hp rho hρ n z hz).symm))

theorem runPGF_limit_divergent (p : Mass) (hp : 0<p.p 0) (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    Tendsto (fun n=>runPGF p rho n z) atTop (𝓝 (pgf p z)) :=
  runPGF_limit p hp rho hρ (survival_tendsto_zero rho hρ hdiv) z hz
#print axioms pgf_continuousOn
#print axioms DSD_residual_actual
#print axioms runPGF_exact
#print axioms survival_tendsto_zero
#print axioms runPGF_limit_divergent
end INAR
