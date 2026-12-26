import INARLimit
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
theorem mass_coeff_le_one (p : Mass) (j : ℕ) : p.p j≤1 := by
  simpa only [p.sum_one.tsum_eq] using p.sum_one.summable.le_tsum j (fun i _=>p.nonneg i)
theorem mass_prefix_le_one (p : Mass) (k : ℕ) : (∑ j∈range k,p.p j)≤1 := by
  rw [←p.sum_one.tsum_eq]
  exact Summable.sum_le_tsum _ (fun j _=>p.nonneg j) p.sum_one.summable
theorem pgf_prefix_mass_bound (p : Mass) (k : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf p z≤(∑ j∈range k,p.p j)+z^k := by
  have hs := pgf_summable p hz
  have h := hs.sum_add_tsum_nat_add k
  change _ + _ = pgf p z at h
  have hprefix : (∑ j∈range k,p.p j*z^j)≤∑ j∈range k,p.p j :=
    Finset.sum_le_sum (fun j _=>mul_le_of_le_one_right (p.nonneg j) (pow_le_one₀ hz.1 hz.2))
  have htail : (∑' j,p.p (j+k)*z^(j+k))≤z^k := by
    have hsp := (summable_nat_add_iff k).mpr p.sum_one.summable
    have hst := (summable_nat_add_iff k).mpr hs
    calc
      (∑' j,p.p (j+k)*z^(j+k)) ≤ ∑' j,p.p (j+k)*z^k := by
        apply Summable.tsum_le_tsum _ hst (hsp.mul_right _)
        intro j
        rw [pow_add]
        apply mul_le_mul_of_nonneg_left _ (p.nonneg _)
        exact mul_le_of_le_one_left (pow_nonneg hz.1 k) (pow_le_one₀ hz.1 hz.2)
      _ = (∑' j,p.p (j+k))*z^k := tsum_mul_right
      _ ≤ z^k := by simpa using mul_le_mul_of_nonneg_right (pgf_tail_mass_le p k) (pow_nonneg hz.1 k)
  linarith
theorem massL1_pgf_bound (p q : Mass) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    |pgf p z-pgf q z| ≤ massL1 p q := by
  have hp := pgf_summable p hz
  have hq := pgf_summable q hz
  unfold pgf massL1
  rw [←hp.tsum_sub hq]
  calc
    |(∑' j,(p.p j*z^j-q.p j*z^j))| ≤ ∑' j,|p.p j*z^j-q.p j*z^j| := by
      apply abs_le.mpr
      constructor
      · rw [←tsum_neg]
        exact Summable.tsum_le_tsum (fun j=>neg_abs_le _) (hp.sub hq).abs.neg (hp.sub hq)
      · exact Summable.tsum_le_tsum (fun j=>le_abs_self _) (hp.sub hq) (hp.sub hq).abs
    _ ≤ ∑' j,|p.p j-q.p j| := by
      apply Summable.tsum_le_tsum _ (hp.sub hq).abs (massL1_summable p q)
      intro j
      rw [←sub_mul,abs_mul,abs_of_nonneg (pow_nonneg hz.1 _)]
      exact mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ hz.1 hz.2)
theorem massL1_pgf_limit (ps : ℕ→Mass) (p : Mass)
    (h : Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0))
    (a : ℕ→ℝ) (b : ℝ) (ha : ∀ n,a n∈Set.Icc (0:ℝ) 1)
    (hb : b∈Set.Icc (0:ℝ) 1) (hab : Tendsto a atTop (𝓝 b)) :
    Tendsto (fun n=>pgf (ps n) (a n)) atTop (𝓝 (pgf p b)) := by
  have hdiff : Tendsto (fun n=>pgf (ps n) (a n)-pgf p (a n)) atTop (𝓝 0) := by
    apply Metric.tendsto_atTop.mpr
    intro ε hε
    obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp h ε hε
    refine ⟨N,?_⟩
    intro n hn
    have hh := hN n hn
    rw [Real.dist_eq,sub_zero,abs_of_nonneg (massL1_nonneg _ _)] at hh
    rw [Real.dist_eq,sub_zero]
    exact (massL1_pgf_bound _ _ (ha n)).trans_lt hh
  have hcont := (pgf_continuousOn p b hb).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨hab,Filter.Eventually.of_forall ha⟩)
  have hh := hdiff.add hcont
  simpa using hh
theorem proper_pgf_pos (p : Mass) {z : ℝ} (hz : z∈Set.Ioc (0:ℝ) 1) : 0<pgf p z := by
  have he : ∃ j,0<p.p j := by
    by_contra! h
    have hzero : ∀ j,p.p j=0 := fun j=>le_antisymm (h j) (p.nonneg j)
    have h' := p.sum_one.tsum_eq
    simp only [hzero,tsum_zero] at h'
    norm_num at h'
  obtain ⟨j,hj⟩ := he
  have hle := (pgf_summable p ⟨hz.1.le,hz.2⟩).le_tsum j (fun i _=>mul_nonneg (p.nonneg i) (pow_nonneg hz.1.le _))
  exact (mul_pos hj (pow_pos hz.1 _)).trans_le hle
#print axioms massL1_pgf_limit
#print axioms proper_pgf_pos

theorem residual_mass_compactness (qs ps : ℕ→Mass) (p : Mass)
    (hlim : Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0))
    (hdom : ∀ n z,z∈Set.Icc (0:ℝ) 1→pgf (ps n) z≤pgf (qs n) z) :
    ∃ q : Mass,∃ φ : ℕ→ℕ,StrictMono φ ∧ Tendsto (fun n=>massL1 (qs (φ n)) q) atTop (𝓝 0) := by
  let C : Set (ℕ→ℝ) := Set.univ.pi (fun _=>Set.Icc (0:ℝ) 1)
  have hC : IsSeqCompact C := (isCompact_univ_pi (fun _=>isCompact_Icc)).isSeqCompact
  have hmem : ∀ n,(qs n).p∈C := by
    intro n
    exact Set.mem_pi.mpr (fun j _=>⟨(qs n).nonneg j,mass_coeff_le_one _ j⟩)
  obtain ⟨f,hf,φ,hφ,hconv⟩ := hC hmem
  have hn : ∀ j,0≤f j := fun j=>(Set.mem_pi.mp hf j (Set.mem_univ j)).1
  have hk : ∀ j,Tendsto (fun n=>(qs (φ n)).p j) atTop (𝓝 (f j)) :=
    tendsto_pi_nhds.mp hconv
  have hfs : ∀ K,Tendsto (fun n=>∑ j∈range K,(qs (φ n)).p j) atTop (𝓝 (∑ j∈range K,f j)) :=
    fun K=>tendsto_finset_sum _ (fun j _=>hk j)
  have hprefix : ∀ K,(∑ j∈range K,f j)≤1 :=
    fun K=>le_of_tendsto' (hfs K) (fun n=>mass_prefix_le_one _ K)
  have hsum := summable_of_sum_range_le hn hprefix
  have hle := Real.tsum_le_of_sum_range_le hn hprefix
  have hbelow : ∀ z∈Set.Ioo (0:ℝ) 1,pgf p z≤∑' j,f j := by
    intro z hz
    have hz' : z∈Set.Icc (0:ℝ) 1 := ⟨hz.1.le,hz.2.le⟩
    have hpconv := massL1_pgf_limit ps p hlim (fun _=>z) z (fun _=>hz') hz' tendsto_const_nhds
    have hpconv' := hpconv.comp hφ.tendsto_atTop
    have hbound (K : ℕ) : pgf p z≤(∑ j∈range K,f j)+z^K := by
      apply le_of_tendsto_of_tendsto hpconv' ((hfs K).add tendsto_const_nhds)
      exact Filter.Eventually.of_forall (fun n=>(hdom (φ n) z hz').trans (pgf_prefix_mass_bound _ K hz'))
    have hbound' : ∀ K,pgf p z≤(∑' j,f j)+z^K := by
      intro K
      exact (hbound K).trans (add_le_add_left (Summable.sum_le_tsum _ (fun j _=>hn j) hsum) _)
    have hzlim := (tendsto_const_nhds (x:=(∑' j,f j))).add (tendsto_pow_atTop_nhds_zero_of_lt_one hz.1.le hz.2)
    rw [add_zero] at hzlim
    exact ge_of_tendsto hzlim (Filter.Eventually.of_forall hbound')
  have hge : 1≤∑' j,f j := by
    let a : ℕ→ℝ := fun n=>1-1/((n:ℝ)+2)
    have ha (n : ℕ) : a n∈Set.Ioo (0:ℝ) 1 := by
      unfold a
      have hd : 0<(n:ℝ)+2 := by positivity
      have h1 : 1/((n:ℝ)+2)<1 := (div_lt_iff₀ hd).2 (by linarith [Nat.cast_nonneg (α:=ℝ) n])
      have h2 : 0<1/((n:ℝ)+2) := by positivity
      exact ⟨by linarith,by linarith⟩
    have hden : Tendsto (fun n:ℕ=>(n:ℝ)+2) atTop atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    have hlim' : Tendsto a atTop (𝓝 1) := by
      have h := (tendsto_const_nhds (x:=(1:ℝ))).sub (tendsto_inv_atTop_zero.comp hden)
      simpa [a,one_div] using h
    have hcont := (pgf_continuousOn p 1 ⟨by norm_num,le_rfl⟩).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨hlim',Filter.Eventually.of_forall (fun n=>⟨(ha n).1.le,(ha n).2.le⟩)⟩)
    rw [pgf_one] at hcont
    exact le_of_tendsto' hcont (fun n=>hbelow (a n) (ha n))
  let q : Mass := ⟨f,hn,(le_antisymm hle hge) ▸ hsum.hasSum⟩
  exact ⟨q,φ,hφ,coefficient_limit_massL1 _ q hk⟩
#print axioms residual_mass_compactness

noncomputable def runMassFrom (p : Mass) (rho : ℕ→ℝ) (imm : ℕ→Mass)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (k : ℕ) : ℕ→Mass
| 0 => p
| n+1 => convMass (thinMass (runMassFrom p rho imm hρ k n) (rho (k+n)) (hρ (k+n))) (imm (k+n))
theorem runMassFrom_cut (p : Mass) (rho : ℕ→ℝ) (imm : ℕ→Mass)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (k n : ℕ) :
    runMassFrom p rho imm hρ 0 (k+n)=runMassFrom (runMassFrom p rho imm hρ 0 k) rho imm hρ k n := by
  induction n with
  | zero => simp [runMassFrom]
  | succ n ih =>
    rw [Nat.add_succ,runMassFrom,runMassFrom,ih]
    simp only [Nat.zero_add]
noncomputable def tailSurvival (rho : ℕ→ℝ) (k n : ℕ) : ℝ := survival (fun i=>rho (k+i)) n
theorem tailSurvival_mem (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (k n : ℕ) :
    tailSurvival rho k n∈Set.Icc (0:ℝ) 1 := survival_mem _ (fun i=>hρ (k+i)) _
theorem tailSurvival_succ (rho : ℕ→ℝ) (k n : ℕ) :
    tailSurvival rho k (n+1)=tailSurvival rho k n*rho (k+n) := rfl
theorem runMassFrom_pgf_factor (p : Mass) (rho : ℕ→ℝ) (imm : ℕ→Mass)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (k n : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf (runMassFrom p rho imm hρ k n) z=
      pgf p (thinArg (tailSurvival rho k n) z)*pgf (runMassFrom zeroMass rho imm hρ k n) z := by
  induction n generalizing z with
  | zero => simp [runMassFrom,tailSurvival,survival,thinArg_one,zeroMass_pgf]
  | succ n ih =>
    rw [runMassFrom,runMassFrom,pgf_convMass _ _ hz,pgf_convMass _ _ hz,
      thinMass_pgf _ _ _ hz,thinMass_pgf _ _ _ hz,ih (thinArg_mem (hρ (k+n)) hz),
      thinArg_comp,tailSurvival_succ]
    ring
theorem tailSurvival_zero_limit (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) (k : ℕ) :
    Tendsto (tailSurvival rho k) atTop (𝓝 0) := by
  apply survival_tendsto_zero _ (fun i=>hρ (k+i))
  have hh := hdiv.comp (tendsto_add_atTop_nat k)
  have hsum := tendsto_atTop_add_const_right atTop (-(∑ j∈range k,(1-rho j))) hh
  apply hsum.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (∑ j∈range (n+k),(1-rho j)) + (-(∑ j∈range k,(1-rho j)))=_
    rw [Nat.add_comm n k,Finset.sum_range_add]
    ring)
theorem tailSurvival_extract (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) {s : ℝ}
    (hs : s∈Set.Ioo (0:ℝ) 1) :
    ∃ m : ℕ→ℕ,Tendsto (fun k=>tailSurvival rho k (m k+1)) atTop (𝓝 s) := by
  classical
  have hx (k : ℕ) : ∃ n,tailSurvival rho k n ≤ s := by
    obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp (tailSurvival_zero_limit rho hρ hdiv k) s hs.1
    specialize hN N le_rfl
    rw [Real.dist_eq,sub_zero,abs_of_nonneg (tailSurvival_mem rho hρ k N).1] at hN
    exact ⟨N,hN.le⟩
  let m : ℕ→ℕ := fun k=>Nat.find (hx k)-1
  have hpos (k : ℕ) : 0 < Nat.find (hx k) := (Nat.find_pos _).2 (by simpa [tailSurvival,survival] using hs.2.not_ge)
  have hm (k : ℕ) : m k+1=Nat.find (hx k) := by have hh:=hpos k; unfold m; omega
  have htop (k : ℕ) : tailSurvival rho k (m k+1) ≤ s := by rw [hm]; exact Nat.find_spec (hx k)
  have hbot (k : ℕ) : s ≤ tailSurvival rho k (m k) := by
    have h := Nat.find_min (hx k) (m:=m k) (by have h:=hm k; omega)
    exact le_of_lt (lt_of_not_ge h)
  refine ⟨m,?_⟩
  have hind : Tendsto (fun k=>k+m k) atTop atTop :=
    tendsto_atTop_mono (fun k=>Nat.le_add_right _ _) tendsto_id
  have hlow := (hnear.comp hind).const_mul s
  simp only [mul_one] at hlow
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hlow tendsto_const_nhds
    (fun k=>by rw [tailSurvival_succ]; exact mul_le_mul_of_nonneg_right (hbot k) (hρ _).1) htop
#print axioms runMassFrom_pgf_factor
#print axioms tailSurvival_extract

theorem proper_INAR_limit_DSD (rho : ℕ→ℝ) (imm : ℕ→Mass) (initial p : Mass)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop)
    (hlimit : ∀ j,Tendsto (fun n=>(runMassFrom initial rho imm hρ 0 n).p j) atTop (𝓝 (p.p j))) :
    DSD p := by
  let ps : ℕ→Mass := runMassFrom initial rho imm hρ 0
  have hps : Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0) :=
    coefficient_limit_massL1 _ _ hlimit
  intro s hs
  obtain ⟨m,hm⟩ := tailSurvival_extract rho hρ hnear hdiv hs
  let finish : ℕ→ℕ := fun k=>k+(m k+1)
  let a : ℕ→ℝ := fun k=>tailSurvival rho k (m k+1)
  let qs : ℕ→Mass := fun k=>runMassFrom zeroMass rho imm hρ k (m k+1)
  have hfin : Tendsto finish atTop atTop :=
    tendsto_atTop_mono (fun k=>Nat.le_add_right _ _) tendsto_id
  have hlimFin : Tendsto (fun n=>massL1 (ps (finish n)) p) atTop (𝓝 0) := hps.comp hfin
  have hfactor (k : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
      pgf (ps (finish k)) z=pgf (ps k) (thinArg (a k) z)*pgf (qs k) z := by
    unfold ps finish a qs
    rw [runMassFrom_cut]
    exact runMassFrom_pgf_factor _ _ _ _ _ _ hz
  have hdom : ∀ n z,z∈Set.Icc (0:ℝ) 1→pgf (ps (finish n)) z≤pgf (qs n) z := by
    intro n z hz
    rw [hfactor n hz]
    apply mul_le_of_le_one_left (pgf_nonneg _ hz)
    exact pgf_le_one _ (thinArg_mem (tailSurvival_mem rho hρ _ _) hz)
  obtain ⟨q,φ,hφ,hq⟩ := residual_mass_compactness qs (fun k=>ps (finish k)) p hlimFin hdom
  refine ⟨q,?_⟩
  intro z hz
  have ha : ∀ k,thinArg (a k) z∈Set.Icc (0:ℝ) 1 :=
    fun k=>thinArg_mem (tailSurvival_mem rho hρ _ _) hz
  have hb := thinArg_mem ⟨hs.1.le,hs.2.le⟩ hz
  have halim : Tendsto (fun k=>thinArg (a k) z) atTop (𝓝 (thinArg s z)) := by
    have h := ((tendsto_const_nhds (x:=(1:ℝ))).sub hm).add (hm.mul_const z)
    simpa [thinArg,a] using h
  have hleft := (massL1_pgf_limit (fun k=>ps (finish k)) p hlimFin (fun _=>z) z (fun _=>hz) hz tendsto_const_nhds).comp hφ.tendsto_atTop
  have hfirst := (massL1_pgf_limit ps p hps _ _ ha hb halim).comp hφ.tendsto_atTop
  have hsecond := massL1_pgf_limit (fun n=>qs (φ n)) q hq (fun _=>z) z (fun _=>hz) hz tendsto_const_nhds
  have hright := (hfirst.mul hsecond).congr' (Filter.Eventually.of_forall (fun k=>(hfactor (φ k) hz).symm))
  exact tendsto_nhds_unique hleft hright
#print axioms proper_INAR_limit_DSD

theorem pgf_eq_coeff (p q : Mass)
    (h : ∀ z∈Set.Icc (0:ℝ) 1,pgf p z=pgf q z) (j : ℕ) : p.p j=q.p j := by
  have hh := pgf_pointwise_coefficient_limit (fun _=>p) q
    (fun z hz=>by rw [←h z hz]; exact tendsto_const_nhds) j
  exact tendsto_nhds_unique tendsto_const_nhds hh
theorem DSD_mass_zero_pos (p : Mass) (hDSD : DSD p) : 0<p.p 0 := by
  classical
  have hx : ∃ j,0<p.p j := by
    by_contra! h
    have hzero : ∀ j,p.p j=0 := fun j=>le_antisymm (h j) (p.nonneg j)
    have hh := p.sum_one.tsum_eq
    simp only [hzero,tsum_zero] at hh
    norm_num at hh
  let m := Nat.find hx
  have hm : 0<p.p m := Nat.find_spec hx
  have hzero (j : ℕ) (hj : j < m) : p.p j=0 :=
    le_antisymm (le_of_not_gt (Nat.find_min hx hj)) (p.nonneg j)
  have hbound : ∀ s∈Set.Ioo (0:ℝ) 1,p.p m≤pgf p (1-s) := by
    intro s hs
    obtain ⟨q,hq⟩ := hDSD s hs
    let v : Mass := thinMass p s ⟨hs.1.le,hs.2.le⟩
    have heq : ∀ j,(convMass v q).p j=p.p j := by
      intro j
      apply pgf_eq_coeff
      intro z hz
      rw [pgf_convMass _ _ hz]
      unfold v
      rw [thinMass_pgf _ _ _ hz,←hq z hz]
    have hv0 : v.p 0=pgf p (1-s) := by
      rw [←pgf_zero]
      unfold v
      rw [thinMass_pgf _ _ _ (by norm_num : (0:ℝ)∈Set.Icc 0 1)]
      simp [thinArg]
    have hv : 0<v.p 0 := by
      rw [hv0]
      exact proper_pgf_pos _ ⟨by linarith [hs.2],by linarith [hs.1]⟩
    have hq0 (j : ℕ) (hj : j < m) : q.p j=0 := by
      have hh : v.p 0*q.p j≤(convMass v q).p j := by
        rw [convMass_coeff]
        exact Finset.single_le_sum (f:=fun ij : ℕ×ℕ=>v.p ij.1*q.p ij.2)
          (fun ij _=>mul_nonneg (v.nonneg _) (q.nonneg _)) (a:=(0,j)) (by simp [Finset.mem_antidiagonal])
      rw [heq j,hzero j hj] at hh
      have hn := q.nonneg j
      nlinarith
    have hmval : p.p m=v.p 0*q.p m := by
      rw [←heq m,convMass_coeff]
      apply Finset.sum_eq_single (0,m)
      · intro ij hij hne
        have hij' := Finset.mem_antidiagonal.mp hij
        have hj : ij.2 < m := by
          rcases ij with ⟨i,j⟩
          simp only at hij' hne ⊢
          by_contra! hnot
          have hi : i=0 := by omega
          have hj : j=m := by omega
          exact hne (by simp [hi,hj])
        rw [hq0 _ hj,mul_zero]
      · intro hn
        exact (hn (by simp [Finset.mem_antidiagonal])).elim
    rw [hmval,←hv0]
    exact mul_le_of_le_one_right hv.le (mass_coeff_le_one _ _)
  let s : ℕ→ℝ := fun n=>1-1/((n:ℝ)+2)
  have hs (n : ℕ) : s n∈Set.Ioo (0:ℝ) 1 := by
    unfold s
    have hd : 0<(n:ℝ)+2 := by positivity
    have h1 : 1/((n:ℝ)+2)<1 := (div_lt_iff₀ hd).2 (by linarith [Nat.cast_nonneg (α:=ℝ) n])
    have h2 : 0<1/((n:ℝ)+2) := by positivity
    exact ⟨by linarith,by linarith⟩
  have hden : Tendsto (fun n:ℕ=>(n:ℝ)+2) atTop atTop :=
    tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  have hlim : Tendsto (fun n=>1-s n) atTop (𝓝 0) := by
    have h:=tendsto_inv_atTop_zero.comp hden
    apply h.congr'
    exact Filter.Eventually.of_forall (fun n=>by simp [s,one_div])
  have hcont := (pgf_continuousOn p 0 ⟨le_rfl,by norm_num⟩).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨hlim,Filter.Eventually.of_forall (fun n=>show 1-s n∈Set.Icc (0:ℝ) 1 from ⟨by linarith [(hs n).2],by linarith [(hs n).1]⟩)⟩)
  rw [pgf_zero] at hcont
  exact hm.trans_le (ge_of_tendsto hcont (Filter.Eventually.of_forall (fun n=>hbound (s n) (hs n))))
noncomputable def DSD_immigration (p : Mass) (hDSD : DSD p)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (n : ℕ) : Mass :=
  Classical.choose (DSD_residual_actual p (DSD_mass_zero_pos p hDSD) hDSD (hρ n))
theorem DSD_immigration_pgf (p : Mass) (hDSD : DSD p)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (n : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf (DSD_immigration p hDSD rho hρ n) z=residual p (rho n) z :=
  (Classical.choose_spec (DSD_residual_actual p (DSD_mass_zero_pos p hDSD) hDSD (hρ n)) z hz).symm
theorem DSD_attainment_pgf (p : Mass) (hDSD : DSD p)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (n : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf (runMassFrom zeroMass rho (DSD_immigration p hDSD rho hρ) hρ 0 n) z=runPGF p rho n z := by
  induction n generalizing z with
  | zero => simp [runMassFrom,runPGF,zeroMass_pgf]
  | succ n ih =>
    rw [runMassFrom,pgf_convMass _ _ hz,thinMass_pgf _ _ _ hz,ih (thinArg_mem (hρ _) hz),
      DSD_immigration_pgf _ _ _ _ _ hz]
    simp [runPGF]
theorem DSD_attainment_totalVariation (p : Mass) (hDSD : DSD p)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) :
    Tendsto (fun n=>massL1 (runMassFrom zeroMass rho (DSD_immigration p hDSD rho hρ) hρ 0 n) p) atTop (𝓝 0) := by
  apply pgf_pointwise_massL1_limit
  intro z hz
  exact (runPGF_limit_divergent p (DSD_mass_zero_pos p hDSD) rho hρ hdiv z hz).congr'
    (Filter.Eventually.of_forall (fun n=>(DSD_attainment_pgf p hDSD rho hρ n hz).symm))
theorem exact_attainable_DSD_iff (p : Mass) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) :
    (∃ imm : ℕ→Mass,∀ j,Tendsto (fun n=>(runMassFrom zeroMass rho imm hρ 0 n).p j) atTop (𝓝 (p.p j))) ↔ DSD p := by
  constructor
  · rintro ⟨imm,himm⟩
    exact proper_INAR_limit_DSD rho imm zeroMass p hρ hnear hdiv himm
  · intro h
    refine ⟨DSD_immigration p h rho hρ,?_⟩
    apply pgf_pointwise_coefficient_limit
    intro z hz
    exact (runPGF_limit_divergent p (DSD_mass_zero_pos p h) rho hρ hdiv z hz).congr'
      (Filter.Eventually.of_forall (fun n=>(DSD_attainment_pgf p h rho hρ n hz).symm))
#print axioms pgf_eq_coeff
#print axioms DSD_mass_zero_pos
#print axioms DSD_attainment_totalVariation
#print axioms exact_attainable_DSD_iff
end INAR
