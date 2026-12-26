import INARLevy
open Filter Finset Set
open scoped BigOperators Topology
namespace INAR
set_option linter.unnecessarySeqFocus false
noncomputable def zeroMass : Mass :=
  ⟨fun n=>if n=0 then 1 else 0,fun n=>by by_cases h:n=0 <;> simp [h],by exact hasSum_ite_eq 0 1⟩
theorem zeroMass_pgf (z : ℝ) : pgf zeroMass z=1 := by
  unfold pgf zeroMass
  rw [tsum_eq_single 0]
  · simp
  · intro n hn; simp [hn]
theorem summable_mass_abs (p : Mass) : Summable (fun n=>‖p.p n‖) := by
  simpa [Real.norm_eq_abs,abs_of_nonneg,p.nonneg] using p.sum_one.summable
noncomputable def convMass (p q : Mass) : Mass := by
  let f : ℕ→ℝ := fun n=>∑ ij∈Finset.antidiagonal n,p.p ij.1*q.p ij.2
  have hf : Summable f := summable_sum_mul_antidiagonal_of_summable_norm'
    (summable_mass_abs p) p.sum_one.summable (summable_mass_abs q) q.sum_one.summable
  have h := tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm (summable_mass_abs p) (summable_mass_abs q)
  rw [p.sum_one.tsum_eq,q.sum_one.tsum_eq,one_mul] at h
  exact ⟨f,fun n=>Finset.sum_nonneg (fun ij _=>mul_nonneg (p.nonneg _) (q.nonneg _)),h ▸ hf.hasSum⟩
theorem convMass_coeff (p q : Mass) (n : ℕ) :
    (convMass p q).p n=∑ ij∈Finset.antidiagonal n,p.p ij.1*q.p ij.2 := rfl
theorem pgf_convMass (p q : Mass) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (convMass p q) z=pgf p z*pgf q z := by
  have hp : Summable (fun n=>‖p.p n*z^n‖) := by
    simpa [Real.norm_eq_abs,abs_of_nonneg,mul_nonneg,p.nonneg,pow_nonneg hz.1,abs_of_nonneg hz.1] using pgf_summable p hz
  have hq : Summable (fun n=>‖q.p n*z^n‖) := by
    simpa [Real.norm_eq_abs,abs_of_nonneg,mul_nonneg,q.nonneg,pow_nonneg hz.1,abs_of_nonneg hz.1] using pgf_summable q hz
  unfold pgf
  rw [tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hp hq]
  apply tsum_congr
  intro n
  rw [convMass_coeff,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro ij hij
  have he := Finset.mem_antidiagonal.mp hij
  rw [←he,pow_add]
  ring
noncomputable def powerMass (p : Mass) : ℕ→Mass
| 0 => zeroMass
| n+1 => convMass p (powerMass p n)
theorem pgf_powerMass (p : Mass) (n : ℕ) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (powerMass p n) z=(pgf p z)^n := by
  induction n with
  | zero => simp [powerMass,zeroMass_pgf]
  | succ n ih => rw [powerMass,pgf_convMass p _ hz,ih,pow_succ,mul_comm]
theorem summable_nonneg_prod (f : ℕ→ℕ→ℝ) (hn : ∀ i j,0≤f i j)
    (hrow : ∀ i,Summable (f i)) (hR : Summable (fun i=>∑' j,f i j)) :
    Summable (Function.uncurry f) :=
  (summable_prod_of_nonneg (fun x=>hn x.1 x.2)).mpr ⟨hrow,hR⟩
noncomputable def mixMass (p : Mass) (q : ℕ→Mass) : Mass := by
  let f : ℕ→ℕ→ℝ := fun n k=>p.p n*(q n).p k
  have hrow (n : ℕ) : Summable (f n) := (q n).sum_one.summable.mul_left _
  have he (n : ℕ) : (∑' k,f n k)=p.p n := by
    unfold f; rw [tsum_mul_left,(q n).sum_one.tsum_eq,mul_one]
  have hR : Summable (fun n=>∑' k,f n k) := by simpa [he] using p.sum_one.summable
  have hprod := summable_nonneg_prod f (fun i j=>mul_nonneg (p.nonneg i) ((q i).nonneg j)) hrow hR
  have hC : Summable (fun k=>∑' n,f n k) := hprod.prod_symm.prod
  have hh := hprod.tsum_comm
  simp_rw [he,p.sum_one.tsum_eq] at hh
  refine ⟨fun k=>∑' n,f n k,fun k=>tsum_nonneg (fun n=>mul_nonneg (p.nonneg n) ((q n).nonneg k)),?_⟩
  simpa [hh] using hC.hasSum
theorem mixMass_coeff (p : Mass) (q : ℕ→Mass) (k : ℕ) :
    (mixMass p q).p k=∑' n,p.p n*(q n).p k := rfl
theorem pgf_mixMass (p : Mass) (q : ℕ→Mass) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (mixMass p q) z=∑' n,p.p n*pgf (q n) z := by
  let f : ℕ→ℕ→ℝ := fun n k=>p.p n*((q n).p k*z^k)
  have hrow (n : ℕ) : Summable (f n) := (pgf_summable (q n) hz).mul_left _
  have hrowEq (n : ℕ) : (∑' k,f n k)=p.p n*pgf (q n) z := by unfold f pgf; rw [tsum_mul_left]
  have hR : Summable (fun n=>∑' k,f n k) := by
    simp_rw [hrowEq]
    exact Summable.of_nonneg_of_le (fun n=>mul_nonneg (p.nonneg n) (pgf_nonneg _ hz))
      (fun n=>mul_le_of_le_one_right (p.nonneg n) (pgf_le_one _ hz)) p.sum_one.summable
  have hprod := summable_nonneg_prod f
    (fun n k=>mul_nonneg (p.nonneg n) (mul_nonneg ((q n).nonneg k) (pow_nonneg hz.1 k))) hrow hR
  calc
    pgf (mixMass p q) z = ∑' k,∑' n,f n k := by
      unfold pgf
      apply tsum_congr
      intro k
      rw [mixMass_coeff,←tsum_mul_right]
      apply tsum_congr; intro n
      unfold f; ring
    _ = ∑' n,∑' k,f n k := hprod.tsum_comm
    _ = _ := tsum_congr hrowEq
noncomputable def poissonMass (r : ℝ) (hr : 0≤r) : Mass := by
  let f : ℕ→ℝ := fun n=>Real.exp (-r)*(r^n/(n.factorial:ℝ))
  have h := (NormedSpace.expSeries_div_hasSum_exp r).mul_left (Real.exp (-r))
  rw [←Real.exp_eq_exp_ℝ,←Real.exp_add,neg_add_cancel,Real.exp_zero] at h
  exact ⟨f,fun n=>by unfold f; positivity,h⟩
theorem poissonMass_pgf (r : ℝ) (hr : 0≤r) (z : ℝ) :
    pgf (poissonMass r hr) z=Real.exp (r*(z-1)) := by
  unfold pgf
  have he : ∀ n,(poissonMass r hr).p n*z^n=Real.exp (-r)*((r*z)^n/(n.factorial:ℝ)) := by
    intro n
    change Real.exp (-r)*(r^n/(n.factorial:ℝ))*z^n=_
    rw [mul_pow]
    ring
  simp_rw [he,tsum_mul_left]
  rw [(NormedSpace.expSeries_div_hasSum_exp (r*z)).tsum_eq,←Real.exp_eq_exp_ℝ,←Real.exp_add]
  congr 1
  ring

noncomputable def totalRate (mu : ℕ→ℝ) : ℝ := ∑' n,mu n
noncomputable def jumpMass (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) : Mass := by
  let f : ℕ→ℝ := fun n=>match n with | 0=>0 | k+1=>mu k/totalRate mu
  have hf : Summable f := (summable_nat_add_iff 1).mp (hm.2.div_const (totalRate mu))
  have hh := hf.sum_add_tsum_nat_add 1
  have he : ∑' n,f (n+1)=1 := by
    change (∑' n,mu n/totalRate mu)=1
    rw [tsum_div_const]
    exact div_self hp.ne'
  rw [he] at hh
  simp [f] at hh
  exact ⟨f,fun n=>by cases n <;> simp [f,div_nonneg,hm.1,hp.le],hh ▸ hf.hasSum⟩
theorem jumpMass_coeff (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) (n : ℕ) :
    (jumpMass mu hm hp).p (n+1)=mu n/totalRate mu := rfl
theorem jumpMass_zero (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) :
    (jumpMass mu hm hp).p 0=0 := rfl
theorem jumpMass_pgf (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (jumpMass mu hm hp) z=(∑' n,mu n*z^(n+1))/totalRate mu := by
  have h := (pgf_summable (jumpMass mu hm hp) hz).sum_add_tsum_nat_add 1
  simp only [Finset.sum_range_one,jumpMass_zero,zero_mul,zero_add] at h
  change (∑' n,(jumpMass mu hm hp).p (n+1)*z^(n+1))=pgf (jumpMass mu hm hp) z at h
  rw [←h]
  simp_rw [jumpMass_coeff,div_mul_eq_mul_div]
  exact tsum_div_const

noncomputable def compoundMass (mu : ℕ→ℝ) (hm : Levy mu) : Mass :=
    if hp : 0<totalRate mu then mixMass (poissonMass (totalRate mu) hp.le) (powerMass (jumpMass mu hm hp))
    else zeroMass
theorem compoundMass_pgf (mu : ℕ→ℝ) (hm : Levy mu) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (compoundMass mu hm) z=compoundPGF mu z := by
  classical
  by_cases hp : 0<totalRate mu
  · rw [compoundMass,dif_pos hp,pgf_mixMass _ _ hz]
    simp_rw [pgf_powerMass _ _ hz]
    change pgf (poissonMass (totalRate mu) hp.le) (pgf (jumpMass mu hm hp) z)=_
    rw [poissonMass_pgf,jumpMass_pgf mu hm hp hz]
    unfold compoundPGF
    congr 1
    have hs : Summable (fun n=>mu n*z^(n+1)) :=
      Summable.of_nonneg_of_le (fun n=>mul_nonneg (hm.1 n) (pow_nonneg hz.1 _))
        (fun n=>mul_le_of_le_one_right (hm.1 n) (pow_le_one₀ hz.1 hz.2)) hm.2
    unfold deficit
    simp_rw [mul_sub,mul_one]
    rw [hm.2.tsum_sub hs]
    change totalRate mu*((∑' n,mu n*z^(n+1))/totalRate mu)-totalRate mu= - (totalRate mu-(∑' n,mu n*z^(n+1)))
    field_simp [hp.ne']
    ring
  · have hzero : totalRate mu=0 := le_antisymm (le_of_not_gt hp) (tsum_nonneg hm.1)
    have hmu : ∀ n,mu n=0 := by
      intro n
      have hh := hm.2.le_tsum n (fun k _=>hm.1 k)
      change mu n≤totalRate mu at hh
      rw [hzero] at hh
      exact le_antisymm hh (hm.1 n)
    simp [compoundMass,hp,zeroMass_pgf,compoundPGF,deficit,hmu]
theorem canonical_compound_DSD (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu) :
    DSD (compoundMass mu hm) := by
  intro s hs
  have hres := residualRate_levy mu hm hc hs.1 hs.2.le
  refine ⟨compoundMass (residualRate mu s) hres,?_⟩
  intro z hz
  rw [compoundMass_pgf mu hm hz,compoundMass_pgf mu hm (thinArg_mem ⟨hs.1.le,hs.2.le⟩ hz),
    compoundMass_pgf _ hres hz]
  exact compound_residual_exact mu hm hc hs.1 hs.2.le hz
theorem compoundMass_zero_pos (mu : ℕ→ℝ) (hm : Levy mu) :
    0<(compoundMass mu hm).p 0 := by
  rw [←pgf_zero,compoundMass_pgf mu hm (by norm_num : (0:ℝ)∈Set.Icc 0 1)]
  exact Real.exp_pos _
theorem canonical_compound_run_limit (mu : ℕ→ℝ) (hm : Levy mu) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    Tendsto (fun n=>runPGF (compoundMass mu hm) rho n z) atTop (𝓝 (compoundPGF mu z)) := by
  rw [←compoundMass_pgf mu hm hz]
  exact runPGF_limit_divergent _ (compoundMass_zero_pos mu hm) rho hρ hdiv z hz
noncomputable def binomialCoeff (n : ℕ) (s : ℝ) (k : ℕ) : ℝ :=
    (n.choose k:ℝ)*s^k*(1-s)^(n-k)
theorem binomialCoeff_nonneg (n : ℕ) {s : ℝ} (hs : s∈Icc (0:ℝ) 1) (k : ℕ) :
    0≤binomialCoeff n s k :=
  mul_nonneg (mul_nonneg (by positivity) (pow_nonneg hs.1 _)) (pow_nonneg (by linarith [hs.2]) _)
theorem binomialCoeff_zero {n k : ℕ} {s : ℝ} (h : n<k) : binomialCoeff n s k=0 := by
  simp [binomialCoeff,Nat.choose_eq_zero_of_lt h]
theorem binomialCoeff_summable (n : ℕ) (s : ℝ) : Summable (binomialCoeff n s) :=
  summable_of_ne_finset_zero (s:=range (n+1)) (fun k hk=>binomialCoeff_zero (by simpa [Finset.mem_range] using hk))
theorem binomialCoeff_sum (n : ℕ) (s : ℝ) : (∑' k,binomialCoeff n s k)=1 := by
  rw [tsum_eq_sum (s:=range (n+1)) (fun k hk=>binomialCoeff_zero (by simpa [Finset.mem_range] using hk))]
  have he : (∑ k∈range (n+1),binomialCoeff n s k)=(s+(1-s))^n := by
    rw [add_pow]
    apply Finset.sum_congr rfl
    intro k _
    unfold binomialCoeff
    ring
  rw [he,show s+(1-s)=1 by ring,one_pow]
noncomputable def binomialMass (n : ℕ) (s : ℝ) (hs : s∈Icc (0:ℝ) 1) : Mass :=
  ⟨binomialCoeff n s,binomialCoeff_nonneg n hs,(binomialCoeff_sum n s) ▸ (binomialCoeff_summable n s).hasSum⟩
theorem binomialMass_pgf (n : ℕ) (s : ℝ) (hs : s∈Icc (0:ℝ) 1) (z : ℝ) :
    pgf (binomialMass n s hs) z=(thinArg s z)^n := by
  change (∑' k,binomialCoeff n s k*z^k)=(thinArg s z)^n
  rw [tsum_eq_sum (s:=range (n+1)) (fun k hk=>by rw [binomialCoeff_zero (by simpa [Finset.mem_range] using hk),zero_mul])]
  rw [show thinArg s z=s*z+(1-s) by unfold thinArg; ring,add_pow]
  apply Finset.sum_congr rfl
  intro k _
  unfold binomialCoeff
  rw [mul_pow]
  ring
noncomputable def thinMass (p : Mass) (s : ℝ) (hs : s∈Icc (0:ℝ) 1) : Mass :=
    mixMass p (fun n=>binomialMass n s hs)
theorem thinMass_pgf (p : Mass) (s : ℝ) (hs : s∈Icc (0:ℝ) 1) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (thinMass p s hs) z=pgf p (thinArg s z) := by
  unfold thinMass
  rw [pgf_mixMass _ _ hz]
  simp_rw [binomialMass_pgf]
  rfl
noncomputable def canonicalResidualMass (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (s : ℝ) (hs : s∈Icc (0:ℝ) 1) : Mass :=
  if hp : 0<s then compoundMass (residualRate mu s) (residualRate_levy mu hm hc hp hs.2) else compoundMass mu hm
theorem canonicalResidualMass_pgf (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (s : ℝ) (hs : s∈Icc (0:ℝ) 1) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    pgf (canonicalResidualMass mu hm hc s hs) z=residual (compoundMass mu hm) s z := by
  unfold canonicalResidualMass
  split_ifs with hpos
  · rw [compoundMass_pgf _ _ hz]
    unfold residual
    rw [compoundMass_pgf mu hm hz,compoundMass_pgf mu hm (thinArg_mem hs hz)]
    rw [compound_residual_exact mu hm hc hpos hs.2 hz]
    field_simp [show compoundPGF mu (thinArg s z)≠0 from (Real.exp_pos _).ne']
  · have hzero : s=0 := le_antisymm (le_of_not_gt hpos) hs.1
    rw [hzero,residual,thinArg_zero,pgf_one,div_one]
noncomputable def canonicalINAR (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1) : ℕ→Mass
| 0 => zeroMass
| n+1 => convMass (thinMass (canonicalINAR mu hm hc rho hρ n) (rho n) (hρ n))
    (canonicalResidualMass mu hm hc (rho n) (hρ n))
theorem canonicalINAR_pgf (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1) (n : ℕ) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    pgf (canonicalINAR mu hm hc rho hρ n) z=runPGF (compoundMass mu hm) rho n z := by
  induction n generalizing z with
  | zero => simp [canonicalINAR,zeroMass_pgf,runPGF]
  | succ n ih =>
    rw [canonicalINAR,pgf_convMass _ _ hz,thinMass_pgf _ _ _ hz,ih _ (thinArg_mem (hρ n) hz),
      canonicalResidualMass_pgf mu hm hc _ _ hz]
    rfl

theorem canonicalINAR_exact_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (z : ℝ) (hz : z∈Icc (0:ℝ) 1) :
    Tendsto (fun n=>pgf (canonicalINAR mu hm hc rho hρ n) z) atTop (𝓝 (pgf (compoundMass mu hm) z)) := by
  rw [compoundMass_pgf mu hm hz]
  apply (canonical_compound_run_limit mu hm rho hρ hdiv z hz).congr'
  exact Filter.Eventually.of_forall (fun n=>(canonicalINAR_pgf mu hm hc rho hρ n z hz).symm)
#print axioms canonicalINAR_exact_limit
#print axioms canonicalINAR_pgf
#print axioms canonicalResidualMass_pgf
#print axioms thinMass_pgf
#print axioms canonical_compound_DSD
#print axioms compoundMass_pgf
#print axioms pgf_mixMass
#print axioms pgf_convMass
end INAR
