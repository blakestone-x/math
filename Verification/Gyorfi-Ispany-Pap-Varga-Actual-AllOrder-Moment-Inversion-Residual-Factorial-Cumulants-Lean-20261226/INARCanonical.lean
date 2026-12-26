import INARConverse
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
noncomputable def pgfDerivative (p : Mass) (z : ℝ) : ℝ :=
    ∑' n,p.p (n+1)*(n+1:ℕ)*z^n
theorem pgf_hasDeriv (p : Mass) {z : ℝ} (hz : |z|<1) :
    HasDerivAt (pgf p) (pgfDerivative p z) z := by
  let r : ℝ := (|z|+1)/2
  have hr0 : 0<r := by unfold r; linarith [abs_nonneg z]
  have hr1 : r<1 := by unfold r; linarith
  have hz' : z∈Set.Ioo (-r) r := by
    have h : |z|<r := by unfold r; linarith
    exact abs_lt.mp h
  have hu : Summable (fun n:ℕ=>((n:ℝ)+1)*r^n) := by
    have h := (summable_pow_mul_geometric_of_norm_lt_one (R:=ℝ) 1 (r:=r) (by simpa [Real.norm_eq_abs,abs_of_nonneg hr0.le] using hr1)).add (summable_geometric_of_lt_one hr0.le hr1)
    simpa [pow_one,add_mul] using h
  have hg (n : ℕ) (y : ℝ) :
      HasDerivAt (fun x=>p.p (n+1)*x^(n+1)) (p.p (n+1)*(n+1:ℕ)*y^n) y := by
    convert (hasDerivAt_pow (n+1) y).const_mul (p.p (n+1)) using 1
    simp [mul_assoc]
  have hb (n : ℕ) (y : ℝ) (hy : y∈Set.Ioo (-r) r) :
      ‖p.p (n+1)*(n+1:ℕ)*y^n‖≤((n:ℝ)+1)*r^n := by
    rw [Real.norm_eq_abs,abs_mul,abs_mul,abs_of_nonneg (p.nonneg _),abs_of_nonneg (Nat.cast_nonneg _),abs_pow,Nat.cast_succ]
    have hpow : |y|^n≤r^n := pow_le_pow_left₀ (abs_nonneg _) (abs_lt.mpr hy).le _
    calc
      p.p (n+1)*((n:ℝ)+1)*|y|^n ≤ 1*((n:ℝ)+1)*r^n := by
        apply mul_le_mul _ hpow (pow_nonneg (abs_nonneg _) _) (by positivity)
        exact mul_le_mul_of_nonneg_right (mass_coeff_le_one _ _) (by positivity)
      _ = _ := by ring
  have hsum0 : Summable (fun n:ℕ=>p.p (n+1)*(0:ℝ)^(n+1)) := by simp
  have hseries := hasDerivAt_tsum_of_isPreconnected hu isOpen_Ioo (convex_Ioo (-r) r).isPreconnected
    (fun n y _=>hg n y) hb ⟨by linarith,hr0⟩ hsum0 hz'
  have h := hseries.const_add (p.p 0)
  have he : ∀ᶠ y : ℝ in 𝓝 z,pgf p y=p.p 0+∑' n,p.p (n+1)*y^(n+1) := by
    filter_upwards [IsOpen.mem_nhds isOpen_Ioo hz'] with y hy
    have hab : |y|≤1 := (abs_lt.mpr hy).le.trans hr1.le
    have hsy : Summable (fun n=>p.p n*y^n) :=
      Summable.of_norm_bounded p.sum_one.summable (fun n=>by
        rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (p.nonneg _),abs_pow]
        exact mul_le_of_le_one_right (p.nonneg _) (pow_le_one₀ (abs_nonneg _) hab))
    simpa [pgf] using hsy.tsum_eq_zero_add
  exact h.congr_of_eventuallyEq he
#print axioms pgf_hasDeriv

theorem pgfDerivative_zero (p : Mass) : pgfDerivative p 0=p.p 1 := by
  unfold pgfDerivative
  rw [tsum_eq_single 0]
  · simp
  · intro n hn; simp [zero_pow hn]
theorem pgf_derivative_vanish (p : Mass) (a : ℕ→ℝ)
    (ha : ∀ n,a n∈Set.Icc (0:ℝ) 1) (hlim : Tendsto a atTop (𝓝 1)) :
    Tendsto (fun n=>(1-a n)*pgfDerivative p (a n)) atTop (𝓝 0) := by
  have hsingle (j : ℕ) : Tendsto (fun n=>(1-a n)*(p.p (j+1)*(j+1:ℕ)*(a n)^j)) atTop (𝓝 0) := by
    have h0 := (tendsto_const_nhds (x:=(1:ℝ))).sub hlim
    have hh := h0.mul ((tendsto_const_nhds (x:=(p.p (j+1)*(j+1:ℕ)))).mul (hlim.pow j))
    simpa using hh
  have hb (n j : ℕ) : ‖(1-a n)*(p.p (j+1)*(j+1:ℕ)*(a n)^j)‖≤p.p (j+1) := by
    have h := ha n
    have hnonneg : 0≤1-a n := sub_nonneg.mpr h.2
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg hnonneg (mul_nonneg (mul_nonneg (p.nonneg _) (Nat.cast_nonneg _)) (pow_nonneg h.1 _)))]
    have hpow : ((j+1:ℕ):ℝ)*(a n)^j≤∑ i∈range (j+1),(a n)^i := by
      calc
        _ = ∑ i∈range (j+1),(a n)^j := by simp
        _ ≤ _ := Finset.sum_le_sum (fun i hi=>pow_le_pow_of_le_one h.1 h.2 (by simpa [Finset.mem_range] using hi))
    have hh := mul_le_mul_of_nonneg_right hpow hnonneg
    rw [geom_sum_mul_neg] at hh
    have hh' : ((j+1:ℕ):ℝ)*(a n)^j*(1-a n)≤1 := hh.trans (sub_le_self _ (pow_nonneg h.1 _))
    calc
      _ = p.p (j+1)*(((j+1:ℕ):ℝ)*(a n)^j*(1-a n)) := by ring
      _ ≤ p.p (j+1) := mul_le_of_le_one_right (p.nonneg _) hh'
  have hs := (summable_nat_add_iff 1).mpr p.sum_one.summable
  have h := tendsto_tsum_of_dominated_convergence hs hsingle (Filter.Eventually.of_forall hb)
  simpa [←tsum_mul_left,pgfDerivative] using h
theorem residual_slope_limit (p : Mass) (hp : 0<p.p 0) (h : ℕ→ℝ)
    (hh : ∀ n,h n∈Set.Ioo (0:ℝ) 1) (hlim : Tendsto h atTop (𝓝 0))
    (z : ℝ) (hz : z∈Set.Ico (0:ℝ) 1) :
    Tendsto (fun n=>(residual p (1-h n) z-1)/h n) atTop
      (𝓝 (-(1-z)*pgfDerivative p z/pgf p z)) := by
  have hz' : |z|<1 := by simpa [abs_of_nonneg hz.1] using hz.2
  have hd := pgf_hasDeriv p hz'
  have hf : HasDerivAt (fun t:ℝ=>pgf p (z+t*(1-z))) (pgfDerivative p z*(1-z)) 0 := by
    have hg : HasDerivAt (fun t:ℝ=>z+t*(1-z)) (1-z) 0 := by
      simpa using ((hasDerivAt_id (0:ℝ)).mul_const (1-z)).const_add z
    have hd' : HasDerivAt (pgf p) (pgfDerivative p z) (z+0*(1-z)) := by simpa using hd
    exact hd'.comp 0 hg
  have hwithin : Tendsto h atTop (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨hlim,Filter.Eventually.of_forall (fun n=>(hh n).1.ne')⟩
  have hs := hf.tendsto_slope_zero.comp hwithin
  have hs' : Tendsto (fun n=>(pgf p (z+h n*(1-z))-pgf p z)/h n) atTop
      (𝓝 (pgfDerivative p z*(1-z))) := by
    simpa [Function.comp_def,smul_eq_mul,div_eq_mul_inv,mul_comm] using hs
  have harg : Tendsto (fun n=>z+h n*(1-z)) atTop (𝓝 z) := by
    simpa using (tendsto_const_nhds (x:=z)).add (hlim.mul_const (1-z))
  have harm (n : ℕ) : z+h n*(1-z)∈Set.Icc (0:ℝ) 1 := by
    have h1 := mul_nonneg (hh n).1.le (sub_nonneg.mpr hz.2.le)
    have h2 := mul_le_of_le_one_left (sub_nonneg.mpr hz.2.le) (hh n).2.le
    exact ⟨by linarith [hz.1],by linarith⟩
  have hden := (pgf_continuousOn p z ⟨hz.1,hz.2.le⟩).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨harg,Filter.Eventually.of_forall harm⟩)
  have hpz := pgf_pos p hp ⟨hz.1,hz.2.le⟩
  have hfinal := hs'.neg.div hden hpz.ne'
  convert hfinal using 1
  · funext n
    change (residual p (1-h n) z-1)/h n= -((pgf p (z+h n*(1-z))-pgf p z)/h n)/pgf p (z+h n*(1-z))
    unfold residual
    have he : thinArg (1-h n) z=z+h n*(1-z) := by unfold thinArg; ring
    rw [he]
    field_simp [(hh n).1.ne',(pgf_pos p hp (harm n)).ne']
    ring
  · ring
#print axioms pgf_derivative_vanish
#print axioms residual_slope_limit

theorem scaled_residual_rates (p : Mass) (hDSD : DSD p) :
    ∃ c : ℕ→ℝ,Levy c ∧
      (∑' j,c j)=p.p 1/p.p 0 ∧
      ∀ z∈Set.Ico (0:ℝ) 1, (1-z)*pgfDerivative p z/pgf p z =
        ∑' j,c j*(1-z^(j+1)) := by
  classical
  let h : ℕ→ℝ := fun n=>1/((n:ℝ)+2)
  have hh (n : ℕ) : h n∈Set.Ioo (0:ℝ) 1 := by
    unfold h
    have hd : 0<(n:ℝ)+2 := by positivity
    exact ⟨by positivity,(div_lt_iff₀ hd).2 (by linarith [Nat.cast_nonneg (α:=ℝ) n])⟩
  have hden : Tendsto (fun n:ℕ=>(n:ℝ)+2) atTop atTop :=
    tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  have hlim : Tendsto h atTop (𝓝 0) := by simpa [h,one_div] using tendsto_inv_atTop_zero.comp hden
  let rho : ℕ→ℝ := fun n=>1-h n
  have hrho (n : ℕ) : rho n∈Set.Icc (0:ℝ) 1 := ⟨by unfold rho; linarith [(hh n).2],by unfold rho; linarith [(hh n).1]⟩
  let q : ℕ→Mass := DSD_immigration p hDSD rho hrho
  let b : ℕ→ℕ→ℝ := fun n j=>(q n).p (j+1)/h n
  let R : ℕ→ℝ := fun n=>(1-(q n).p 0)/h n
  let C : ℝ := p.p 1/p.p 0
  have hp := DSD_mass_zero_pos p hDSD
  have hR : Tendsto R atTop (𝓝 C) := by
    have hs := residual_slope_limit p hp h hh hlim 0 ⟨le_rfl,by norm_num⟩
    simp only [sub_zero,neg_mul,one_mul,pgfDerivative_zero,pgf_zero] at hs
    convert hs.neg using 1
    · funext n
      unfold R q rho
      rw [←pgf_zero (DSD_immigration p hDSD _ _ n),DSD_immigration_pgf _ _ _ _ _ (by norm_num : (0:ℝ)∈Set.Icc 0 1)]
      ring
    · unfold C; ring
  have hb0 (n j : ℕ) : 0≤b n j := div_nonneg ((q n).nonneg _) (hh n).1.le
  have hbS (n : ℕ) : Summable (b n) := ((summable_nat_add_iff 1).mpr (q n).sum_one.summable).div_const _
  have hbR (n : ℕ) : (∑' j,b n j)=R n := by
    have hx := (q n).sum_one.summable.tsum_eq_zero_add
    rw [(q n).sum_one.tsum_eq] at hx
    unfold b R
    rw [tsum_div_const]
    congr 1
    linarith
  have hR0 (n : ℕ) : 0≤R n := by rw [←hbR]; exact tsum_nonneg (hb0 n)
  have hbound : BddAbove (Set.range R) := hR.bddAbove_range
  obtain ⟨M,hM⟩ := hbound
  have hM0 : 0≤M := (hR0 0).trans (hM (Set.mem_range_self _))
  have hbM (n j : ℕ) : b n j≤M := by
    have hv := (hbS n).le_tsum j (fun i _=>hb0 n i)
    rw [hbR] at hv
    exact hv.trans (hM (Set.mem_range_self _))
  let K : Set (ℕ→ℝ) := Set.univ.pi (fun _=>Set.Icc (0:ℝ) M)
  have hK : IsSeqCompact K := (isCompact_univ_pi (fun _=>isCompact_Icc)).isSeqCompact
  obtain ⟨c,hc,φ,hφ,hconv⟩ := hK (fun n=>Set.mem_pi.mpr (fun j _=>⟨hb0 n j,hbM n j⟩))
  have hc0 (j : ℕ) : 0≤c j := (Set.mem_pi.mp hc j (Set.mem_univ _)).1
  have hcM (j : ℕ) : c j≤M := (Set.mem_pi.mp hc j (Set.mem_univ _)).2
  have hcoeff (j : ℕ) : Tendsto (fun n=>b (φ n) j) atTop (𝓝 (c j)) := tendsto_pi_nhds.mp hconv j
  have hprefix (m : ℕ) : (∑ j∈range m,c j)≤C := by
    apply le_of_tendsto_of_tendsto (tendsto_finset_sum _ (fun j _=>hcoeff j)) (hR.comp hφ.tendsto_atTop)
    exact Filter.Eventually.of_forall (fun n=>by
      change (∑ j∈range m,b (φ n) j)≤R (φ n)
      rw [←hbR (φ n)]
      exact Summable.sum_le_tsum _ (fun i _=>hb0 _ i) (hbS _))
  have hcs := summable_of_sum_range_le hc0 hprefix
  have hc_le := Real.tsum_le_of_sum_range_le hc0 hprefix
  have hweighted (z : ℝ) (hz : z∈Set.Ico (0:ℝ) 1) :
      Tendsto (fun n=>∑' j,b (φ n) j*z^(j+1)) atTop (𝓝 (∑' j,c j*z^(j+1))) := by
    have hu := ((summable_geometric_of_lt_one hz.1 hz.2).mul_left (M*z))
    have hsum : Summable (fun j:ℕ=>M*z^(j+1)) := by simpa [pow_succ,mul_assoc,mul_left_comm,mul_comm] using hu
    apply tendsto_tsum_of_dominated_convergence hsum (fun j=>(hcoeff j).mul_const _)
    exact Filter.Eventually.of_forall (fun n j=>by
      rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (hb0 _ _) (pow_nonneg hz.1 _))]
      exact mul_le_mul_of_nonneg_right (hbM _ _) (pow_nonneg hz.1 _))
  have hdiff (z : ℝ) (hz : z∈Set.Ico (0:ℝ) 1) :
      (1-z)*pgfDerivative p z/pgf p z=C-(∑' j,c j*z^(j+1)) := by
    have hz' : z∈Set.Icc (0:ℝ) 1 := ⟨hz.1,hz.2.le⟩
    have hu := (residual_slope_limit p hp h hh hlim z hz).comp hφ.tendsto_atTop
    have hv := (hweighted z hz).sub (hR.comp hφ.tendsto_atTop)
    have he (n : ℕ) : (∑' j,b n j*z^(j+1))-R n=(residual p (1-h n) z-1)/h n := by
      have hsum := (pgf_summable (q n) hz').tsum_eq_zero_add
      change pgf (q n) z=_ at hsum
      simp only [pow_zero,mul_one] at hsum
      have hq := DSD_immigration_pgf p hDSD rho hrho n hz'
      change pgf (q n) z=residual p (1-h n) z at hq
      unfold b R
      simp_rw [div_mul_eq_mul_div]
      rw [tsum_div_const,←sub_div,←hq,hsum]
      ring
    have hv' := hv.congr' (Filter.Eventually.of_forall (fun n=>he (φ n)))
    have hh' := tendsto_nhds_unique hu hv'
    rw [neg_mul,neg_div] at hh'
    linarith
  let a : ℕ→ℝ := fun n=>1-h n
  have ha (n : ℕ) : a n∈Set.Ico (0:ℝ) 1 := ⟨by unfold a; linarith [(hh n).2],by unfold a; linarith [(hh n).1]⟩
  have ha' : Tendsto a atTop (𝓝 1) := by simpa [a] using (tendsto_const_nhds (x:=(1:ℝ))).sub hlim
  have h0 := pgf_derivative_vanish p a (fun n=>⟨(ha n).1,(ha n).2.le⟩) ha'
  have hp1 := (pgf_continuousOn p 1 ⟨by norm_num,le_rfl⟩).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨ha',Filter.Eventually.of_forall (fun n=>⟨(ha n).1,(ha n).2.le⟩)⟩)
  rw [pgf_one] at hp1
  have h0' := h0.div hp1 (by norm_num : (1:ℝ)≠0)
  have h0'' := h0'.congr' (Filter.Eventually.of_forall (fun n=>hdiff (a n) (ha n)))
  have h1 : Tendsto (fun n=>∑' j,c j*(a n)^(j+1)) atTop (𝓝 (∑' j,c j)) := by
    apply tendsto_tsum_of_dominated_convergence hcs
    · intro j
      simpa using (ha'.pow (j+1)).const_mul (c j)
    · exact Filter.Eventually.of_forall (fun n j=>by
        rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (hc0 _) (pow_nonneg (ha n).1 _))]
        exact mul_le_of_le_one_right (hc0 _) (pow_le_one₀ (ha n).1 (ha n).2.le))
  have h1' := (tendsto_const_nhds (x:=C)).sub h1
  have he := tendsto_nhds_unique h0'' h1'
  have hC : (∑' j,c j)=C := by linarith
  refine ⟨c,⟨hc0,hcs⟩,hC,?_⟩
  intro z hz
  rw [hdiff z hz,←hC]
  have hsz : Summable (fun j=>c j*z^(j+1)) :=
    Summable.of_nonneg_of_le (fun j=>mul_nonneg (hc0 _) (pow_nonneg hz.1 _))
      (fun j=>mul_le_of_le_one_right (hc0 _) (pow_le_one₀ hz.1 hz.2.le)) hcs
  simp_rw [mul_sub,mul_one]
  exact (hcs.tsum_sub hsz).symm
#print axioms scaled_residual_rates

noncomputable def jumpTail (c : ℕ→ℝ) (j : ℕ) : ℝ := ∑' k,c (k+j)
theorem jumpTail_nonneg (c : ℕ→ℝ) (hc : Levy c) (j : ℕ) : 0≤jumpTail c j :=
  tsum_nonneg (fun _=>hc.1 _)
theorem jumpTail_succ (c : ℕ→ℝ) (hc : Levy c) (j : ℕ) :
    jumpTail c j=c j+jumpTail c (j+1) := by
  have h := ((summable_nat_add_iff j).mpr hc.2).tsum_eq_zero_add
  simpa [jumpTail,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h
theorem jumpTail_antitone (c : ℕ→ℝ) (hc : Levy c) : Antitone (jumpTail c) := by
  apply antitone_nat_of_succ_le
  intro j
  linarith [jumpTail_succ c hc j,hc.1 j]
noncomputable def canonicalFromGenerator (c : ℕ→ℝ) (j : ℕ) : ℝ :=
    jumpTail c j/(j+1:ℕ)
theorem canonicalFromGenerator_nonneg (c : ℕ→ℝ) (hc : Levy c) (j : ℕ) :
    0≤canonicalFromGenerator c j :=
  div_nonneg (jumpTail_nonneg c hc j) (Nat.cast_nonneg _)
theorem canonicalFromGenerator_descending (c : ℕ→ℝ) (hc : Levy c) :
    DescendingCanonical (canonicalFromGenerator c) := by
  unfold DescendingCanonical
  have he (j : ℕ) : ((j+1:ℕ):ℝ)*canonicalFromGenerator c j=jumpTail c j := by
    unfold canonicalFromGenerator
    rw [mul_div_cancel₀ _ (by positivity : ((j+1:ℕ):ℝ)≠0)]
  push_cast at he
  simpa only [he] using jumpTail_antitone c hc
theorem jumpTail_series_summable (c : ℕ→ℝ) (hc : Levy c) {z : ℝ} (hz : z∈Set.Ico (0:ℝ) 1) :
    Summable (fun j=>jumpTail c j*z^j) :=
  Summable.of_nonneg_of_le (fun _=>mul_nonneg (jumpTail_nonneg c hc _) (pow_nonneg hz.1 _))
    (fun j=>mul_le_mul_of_nonneg_right (jumpTail_antitone c hc (Nat.zero_le j)) (pow_nonneg hz.1 _))
    ((summable_geometric_of_lt_one hz.1 hz.2).mul_left _)
theorem jumpTail_series_identity (c : ℕ→ℝ) (hc : Levy c) {z : ℝ} (hz : z∈Set.Ico (0:ℝ) 1) :
    (1-z)*(∑' j,jumpTail c j*z^j)=∑' j,c j*(1-z^(j+1)) := by
  let f : ℕ→ℝ := fun j=>jumpTail c j*z^j
  have hf := jumpTail_series_summable c hc hz
  have hh := hf.tsum_eq_zero_add
  change (∑' j,f j)=f 0+(∑' j,f (j+1)) at hh
  have hshift : Summable (fun j=>jumpTail c (j+1)*z^j) := by
    apply Summable.of_nonneg_of_le _ _ hf
    · intro j; exact mul_nonneg (jumpTail_nonneg c hc _) (pow_nonneg hz.1 _)
    · intro j; exact mul_le_mul_of_nonneg_right (jumpTail_antitone c hc (Nat.le_succ _)) (pow_nonneg hz.1 _)
  have hcz : Summable (fun j=>c j*z^j) :=
    Summable.of_nonneg_of_le (fun j=>mul_nonneg (hc.1 _) (pow_nonneg hz.1 _))
      (fun j=>mul_le_of_le_one_right (hc.1 _) (pow_le_one₀ hz.1 hz.2.le)) hc.2
  have he : (∑' j,jumpTail c j*z^j)= (∑' j,c j*z^j)+(∑' j,jumpTail c (j+1)*z^j) := by
    rw [←hcz.tsum_add hshift]
    apply tsum_congr
    intro j
    rw [jumpTail_succ c hc j,add_mul]
  have hh' : (∑' j,jumpTail c j*z^j)=jumpTail c 0+z*(∑' j,jumpTail c (j+1)*z^j) := by
    simpa only [f,pow_zero,mul_one,pow_succ,←mul_assoc,tsum_mul_right,mul_comm z] using hh
  have hfinal : (∑' j,c j*(1-z^(j+1)))=jumpTail c 0-z*(∑' j,c j*z^j) := by
    simp_rw [mul_sub,mul_one,pow_succ,←mul_assoc]
    rw [hc.2.tsum_sub (hcz.mul_right z),tsum_mul_right]
    simp [jumpTail,mul_comm]
  rw [hfinal]
  linarith [congrArg (fun x:ℝ=>z*x) he,hh']
noncomputable def integratedGenerator (c : ℕ→ℝ) (z : ℝ) : ℝ :=
    ∑' j,canonicalFromGenerator c j*z^(j+1)
theorem integratedGenerator_hasDeriv (c : ℕ→ℝ) (hc : Levy c) {z : ℝ} (hz : |z|<1) :
    HasDerivAt (integratedGenerator c) (∑' j,jumpTail c j*z^j) z := by
  let r : ℝ := (|z|+1)/2
  have hr0 : 0<r := by unfold r; linarith [abs_nonneg z]
  have hr1 : r<1 := by unfold r; linarith
  have hz' : z∈Set.Ioo (-r) r := by
    have h : |z|<r := by unfold r; linarith
    exact abs_lt.mp h
  have hu : Summable (fun j:ℕ=>jumpTail c 0*r^j) :=
    (summable_geometric_of_lt_one hr0.le hr1).mul_left _
  have hg (j : ℕ) (y : ℝ) :
      HasDerivAt (fun x=>canonicalFromGenerator c j*x^(j+1)) (jumpTail c j*y^j) y := by
    convert (hasDerivAt_pow (j+1) y).const_mul (canonicalFromGenerator c j) using 1
    unfold canonicalFromGenerator
    rw [←mul_assoc,div_mul_cancel₀ _ (by positivity : ((j+1:ℕ):ℝ)≠0)]
    simp
  have hb (j : ℕ) (y : ℝ) (hy : y∈Set.Ioo (-r) r) :
      ‖jumpTail c j*y^j‖≤jumpTail c 0*r^j := by
    rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (jumpTail_nonneg c hc _),abs_pow]
    exact mul_le_mul (jumpTail_antitone c hc (Nat.zero_le j)) (pow_le_pow_left₀ (abs_nonneg _) (abs_lt.mpr hy).le _)
      (pow_nonneg (abs_nonneg _) _) (jumpTail_nonneg c hc _)
  have hsum0 : Summable (fun j:ℕ=>canonicalFromGenerator c j*(0:ℝ)^(j+1)) := by simp
  exact hasDerivAt_tsum_of_isPreconnected hu isOpen_Ioo (convex_Ioo (-r) r).isPreconnected
    (fun j y _=>hg j y) hb ⟨by linarith,hr0⟩ hsum0 hz'
theorem canonical_log_identity (p : Mass) (hDSD : DSD p) (c : ℕ→ℝ) (hc : Levy c)
    (hgen : ∀ z∈Set.Ico (0:ℝ) 1,(1-z)*pgfDerivative p z/pgf p z=∑' j,c j*(1-z^(j+1)))
    (z : ℝ) (hz : z∈Set.Ico (0:ℝ) 1) :
    Real.log (pgf p z)-Real.log (p.p 0)=integratedGenerator c z := by
  let f : ℝ→ℝ := fun x=>Real.log (pgf p x)-integratedGenerator c x
  have hp := DSD_mass_zero_pos p hDSD
  have hder (x : ℝ) (hx : x∈Set.Icc (0:ℝ) z) : HasDerivAt f 0 x := by
    have hx' : x∈Set.Ico (0:ℝ) 1 := ⟨hx.1,hx.2.trans_lt hz.2⟩
    have hxa : |x|<1 := by simpa [abs_of_nonneg hx.1] using hx'.2
    have hpx := pgf_pos p hp ⟨hx.1,hx'.2.le⟩
    have he := hgen x hx'
    rw [←jumpTail_series_identity c hc hx'] at he
    have hn : 1-x≠0 := by linarith [hx'.2]
    have hval : pgfDerivative p x/pgf p x=(∑' j,jumpTail c j*x^j) := by
      apply mul_left_cancel₀ hn
      rw [←mul_div_assoc]
      exact he
    have h1 := (pgf_hasDeriv p hxa).log hpx.ne'
    have h2 := integratedGenerator_hasDeriv c hc hxa
    have hh := h1.sub h2
    rw [hval,sub_self] at hh
    exact hh
  have hcont : ContinuousOn f (Set.Icc (0:ℝ) z) :=
    fun x hx=>(hder x hx).continuousAt.continuousWithinAt
  have he := constant_of_has_deriv_right_zero hcont
    (fun x hx=>(hder x ⟨hx.1,hx.2.le⟩).hasDerivWithinAt) z ⟨hz.1,le_rfl⟩
  unfold f at he
  unfold integratedGenerator at he
  rw [pgf_zero] at he
  simp only [zero_pow (Nat.succ_ne_zero _),mul_zero,tsum_zero,sub_zero] at he
  unfold integratedGenerator
  linarith
#print axioms canonicalFromGenerator_descending
#print axioms jumpTail_series_identity
#print axioms integratedGenerator_hasDeriv
#print axioms canonical_log_identity

theorem canonicalFromGenerator_le (c : ℕ→ℝ) (hc : Levy c) (j : ℕ) :
    canonicalFromGenerator c j≤jumpTail c 0 := by
  unfold canonicalFromGenerator
  apply (div_le_iff₀ (by positivity : 0<((j+1:ℕ):ℝ))).2
  have hh := jumpTail_antitone c hc (Nat.zero_le j)
  have h1 : (1:ℝ)≤((j+1:ℕ):ℝ) := by exact_mod_cast (by omega : 1≤j+1)
  exact hh.trans (by simpa using mul_le_mul_of_nonneg_left h1 (jumpTail_nonneg c hc 0))
theorem integratedGenerator_summable (c : ℕ→ℝ) (hc : Levy c) {z : ℝ} (hz : z∈Set.Ico (0:ℝ) 1) :
    Summable (fun j=>canonicalFromGenerator c j*z^(j+1)) := by
  apply Summable.of_nonneg_of_le _ _ (((summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one hz.1 hz.2)).mul_left (jumpTail c 0))
  · intro j; exact mul_nonneg (canonicalFromGenerator_nonneg c hc _) (pow_nonneg hz.1 _)
  · intro j; exact mul_le_mul_of_nonneg_right (canonicalFromGenerator_le c hc _) (pow_nonneg hz.1 _)
theorem DSD_canonical_Levy (p : Mass) (hDSD : DSD p) :
    ∃ mu : ℕ→ℝ,Levy mu ∧ DescendingCanonical mu ∧
      ∀ z∈Set.Icc (0:ℝ) 1,pgf p z=compoundPGF mu z := by
  obtain ⟨c,hc,_,hgen⟩ := scaled_residual_rates p hDSD
  let mu := canonicalFromGenerator c
  have hm0 : ∀ j,0 ≤ mu j := canonicalFromGenerator_nonneg c hc
  have hp := DSD_mass_zero_pos p hDSD
  let a : ℕ→ℝ := fun n=>1-1/((n:ℝ)+2)
  have ha (n : ℕ) : a n∈Set.Ico (0:ℝ) 1 := by
    unfold a
    have hd : 0<(n:ℝ)+2 := by positivity
    have h1 : 1/((n:ℝ)+2)<1 := (div_lt_iff₀ hd).2 (by linarith [Nat.cast_nonneg (α:=ℝ) n])
    have h2 : 0<1/((n:ℝ)+2) := by positivity
    exact ⟨by linarith,by linarith⟩
  have hden : Tendsto (fun n:ℕ=>(n:ℝ)+2) atTop atTop :=
    tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  have halim : Tendsto a atTop (𝓝 1) := by
    simpa [a,one_div] using (tendsto_const_nhds (x:=(1:ℝ))).sub (tendsto_inv_atTop_zero.comp hden)
  have hprefix (K : ℕ) : (∑ j∈range K,mu j)≤ -Real.log (p.p 0) := by
    have ht : Tendsto (fun n=>∑ j∈range K,mu j*(a n)^(j+1)) atTop (𝓝 (∑ j∈range K,mu j)) := by
      apply tendsto_finset_sum
      intro j _
      simpa using (halim.pow (j+1)).const_mul (mu j)
    apply le_of_tendsto' ht
    intro n
    have hsum := integratedGenerator_summable c hc (ha n)
    have hpart : (∑ j∈range K,mu j*(a n)^(j+1)) ≤ integratedGenerator c (a n) :=
      Summable.sum_le_tsum _ (fun i _=>mul_nonneg (hm0 _) (pow_nonneg (ha n).1 _)) hsum
    rw [←canonical_log_identity p hDSD c hc hgen (a n) (ha n)] at hpart
    have hl := Real.log_nonpos (pgf_nonneg p ⟨(ha n).1,(ha n).2.le⟩) (pgf_le_one p ⟨(ha n).1,(ha n).2.le⟩)
    linarith
  have hms := summable_of_sum_range_le hm0 hprefix
  have hm : Levy mu := ⟨hm0,hms⟩
  have hpgf := (pgf_continuousOn p 1 ⟨by norm_num,le_rfl⟩).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨halim,Filter.Eventually.of_forall (fun n=>⟨(ha n).1,(ha n).2.le⟩)⟩)
  rw [pgf_one] at hpgf
  have hlog := (Real.continuousAt_log (by norm_num : (1:ℝ)≠0)).tendsto.comp hpgf
  rw [Real.log_one] at hlog
  have hlog' := hlog.sub (tendsto_const_nhds (x:=Real.log (p.p 0)))
  rw [zero_sub] at hlog'
  have hG : Tendsto (fun n=>integratedGenerator c (a n)) atTop (𝓝 (∑' j,mu j)) := by
    apply tendsto_tsum_of_dominated_convergence hms
    · intro j
      simpa [mu] using (halim.pow (j+1)).const_mul (canonicalFromGenerator c j)
    · exact Filter.Eventually.of_forall (fun n j=>by
        rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (hm0 _) (pow_nonneg (ha n).1 _))]
        exact mul_le_of_le_one_right (hm0 _) (pow_le_one₀ (ha n).1 (ha n).2.le))
  have htotal : (∑' j,mu j)= -Real.log (p.p 0) :=
    tendsto_nhds_unique hG (hlog'.congr' (Filter.Eventually.of_forall (fun n=>canonical_log_identity p hDSD c hc hgen (a n) (ha n))))
  refine ⟨mu,hm,canonicalFromGenerator_descending c hc,?_⟩
  intro z hz
  by_cases hz1 : z=1
  · rw [hz1,pgf_one]
    simp [compoundPGF,deficit]
  · have hzi : z∈Set.Ico (0:ℝ) 1 := ⟨hz.1,lt_of_le_of_ne hz.2 hz1⟩
    have hlogz := canonical_log_identity p hDSD c hc hgen z hzi
    have hx : Real.log (pgf p z)= -(deficit mu z) := by
      unfold deficit
      simp_rw [mul_sub,mul_one]
      rw [hms.tsum_sub (integratedGenerator_summable c hc hzi)]
      change Real.log (pgf p z)=-((∑' j,mu j)-integratedGenerator c z)
      rw [htotal]
      linarith
    rw [compoundPGF,←hx,Real.exp_log (pgf_pos p hp hz)]
theorem DSD_iff_canonical_Levy (p : Mass) :
    DSD p ↔ ∃ mu : ℕ→ℝ,Levy mu ∧ DescendingCanonical mu ∧
      ∀ z∈Set.Icc (0:ℝ) 1,pgf p z=compoundPGF mu z := by
  constructor
  · exact DSD_canonical_Levy p
  · rintro ⟨mu,hm,hc,he⟩
    intro s hs
    have h := canonical_compound_DSD mu hm hc s hs
    obtain ⟨q,hq⟩ := h
    refine ⟨q,?_⟩
    intro z hz
    have harg := thinArg_mem ⟨hs.1.le,hs.2.le⟩ hz
    rw [he z hz,he _ harg,←compoundMass_pgf mu hm hz,←compoundMass_pgf mu hm harg]
    exact hq z hz
#print axioms DSD_canonical_Levy
#print axioms DSD_iff_canonical_Levy

theorem DSD_iff_canonical_compound_mass (p : Mass) :
    DSD p ↔ ∃ (mu : ℕ→ℝ) (hm : Levy mu),DescendingCanonical mu ∧
      ∀ j,p.p j=(compoundMass mu hm).p j := by
  rw [DSD_iff_canonical_Levy]
  constructor
  · rintro ⟨mu,hm,hc,he⟩
    refine ⟨mu,hm,hc,?_⟩
    intro j
    exact pgf_eq_coeff _ _ (fun z hz=>(he z hz).trans (compoundMass_pgf _ _ hz).symm) j
  · rintro ⟨mu,hm,hc,he⟩
    refine ⟨mu,hm,hc,?_⟩
    intro z hz
    rw [←compoundMass_pgf mu hm hz]
    unfold pgf
    simp_rw [he]
theorem exact_attainable_canonical_iff (p : Mass) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) :
    (∃ imm : ℕ→Mass,∀ j,Tendsto (fun n=>(runMassFrom zeroMass rho imm hρ 0 n).p j) atTop (𝓝 (p.p j))) ↔
      ∃ (mu : ℕ→ℝ) (hm : Levy mu),DescendingCanonical mu ∧
        ∀ j,p.p j=(compoundMass mu hm).p j := by
  rw [exact_attainable_DSD_iff _ _ hρ hnear hdiv,DSD_iff_canonical_compound_mass]
theorem DSD_immigration_rare (p : Mass) (hDSD : DSD p) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1)) :
    Tendsto (fun n=>1-(DSD_immigration p hDSD rho hρ n).p 0) atTop (𝓝 0) := by
  have hp := DSD_mass_zero_pos p hDSD
  have harg : Tendsto (fun n=>thinArg (rho n) 0) atTop (𝓝 0) := by
    simpa [thinArg] using (tendsto_const_nhds (x:=(1:ℝ))).sub hnear
  have hin (n : ℕ) : thinArg (rho n) 0∈Set.Icc (0:ℝ) 1 :=
    thinArg_mem (hρ n) (by norm_num)
  have hden := (pgf_continuousOn p 0 (by norm_num : (0:ℝ)∈Set.Icc 0 1)).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨harg,Filter.Eventually.of_forall hin⟩)
  rw [pgf_zero] at hden
  have h := (tendsto_const_nhds (x:=(1:ℝ))).sub ((tendsto_const_nhds (x:=p.p 0)).div hden hp.ne')
  rw [div_self hp.ne',sub_self] at h
  apply h.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change 1-p.p 0/pgf p (thinArg (rho n) 0)=1-(DSD_immigration p hDSD rho hρ n).p 0
    rw [←pgf_zero (DSD_immigration p hDSD rho hρ n),DSD_immigration_pgf _ _ _ _ _ (by norm_num : (0:ℝ)∈Set.Icc 0 1)]
    unfold residual
    rw [pgf_zero])
#print axioms DSD_iff_canonical_compound_mass
#print axioms exact_attainable_canonical_iff
#print axioms DSD_immigration_rare
end INAR
