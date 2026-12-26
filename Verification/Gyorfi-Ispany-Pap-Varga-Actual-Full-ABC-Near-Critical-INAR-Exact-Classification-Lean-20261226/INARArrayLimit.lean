import INARBonferroni
import INARCanonical
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
theorem finite_product_rare_limit (d : ℕ→ℕ→ℝ) (D : ℝ)
    (h0 : ∀ n k,0≤d n k)
    (hSum : Tendsto (fun n=>∑ k∈range n,d n k) atTop (𝓝 D))
    (hSmall : ∀ ε>0,∀ᶠ n in atTop,∀ k∈range n,d n k≤ε) :
    Tendsto (fun n=>∏ k∈range n,(1-d n k)) atTop (𝓝 (Real.exp (-D))) := by
  have hD0 : 0≤D := ge_of_tendsto hSum (Filter.Eventually.of_forall (fun n=>Finset.sum_nonneg (fun k _=>h0 n k)))
  have hBound : ∀ᶠ n in atTop,(∑ k∈range n,d n k)≤D+1 :=
    hSum.eventually (eventually_le_nhds (by linarith : D<D+1))
  have hlog : Tendsto (fun n=>∑ k∈range n,(d n k+Real.log (1-d n k))) atTop (𝓝 0) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    let δ : ℝ := min (1/2) (ε/(4*(D+1)))
    have hδ : 0<δ := lt_min (by norm_num) (by positivity)
    have hδ1 : δ≤1/2 := min_le_left _ _
    have hδ2 : δ≤ε/(4*(D+1)) := min_le_right _ _
    filter_upwards [hBound,hSmall δ hδ] with n hn hsmall
    rw [Real.dist_eq,sub_zero]
    have hrow (k : ℕ) (hk : k∈range n) : |d n k+Real.log (1-d n k)|≤2*δ*d n k := by
      have hd := hsmall k hk
      have ha : |d n k|<1 := by rw [abs_of_nonneg (h0 n k)]; linarith
      have h := Real.abs_log_sub_add_sum_range_le ha 1
      simp only [Finset.sum_range_one,zero_add,pow_one,Nat.cast_zero,zero_add,div_one] at h
      rw [abs_of_nonneg (h0 n k)] at h
      apply h.trans
      have hd1 : 0<1-d n k := by linarith
      apply (div_le_iff₀ hd1).2
      have hx : d n k≤1/2 := hd.trans hδ1
      have hmul1 : d n k^2≤δ*d n k := by nlinarith [mul_nonneg (sub_nonneg.mpr hd) (h0 n k)]
      have hmul2 : δ*d n k≤2*δ*d n k*(1-d n k) := by
        nlinarith [mul_nonneg (mul_nonneg hδ.le (h0 n k)) (show 0≤1-2*d n k by linarith)]
      exact hmul1.trans hmul2
    calc
      _ ≤ ∑ k∈range n,|d n k+Real.log (1-d n k)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ k∈range n,2*δ*d n k := Finset.sum_le_sum hrow
      _ = 2*δ*(∑ k∈range n,d n k) := (Finset.mul_sum _ _ _).symm
      _ ≤ 2*δ*(D+1) := mul_le_mul_of_nonneg_left hn (by positivity)
      _ < ε := by
        have h := (le_div_iff₀ (by positivity : 0<4*(D+1))).mp hδ2
        linarith
  have hlogSum : Tendsto (fun n=>∑ k∈range n,Real.log (1-d n k)) atTop (𝓝 (-D)) := by
    have h := hlog.sub hSum
    rw [zero_sub] at h
    apply h.congr'
    exact Filter.Eventually.of_forall (fun n=>by
      change (∑ k∈range n,(d n k+Real.log (1-d n k)))-(∑ k∈range n,d n k)=_
      rw [Finset.sum_add_distrib]; ring)
  have hExp := Real.continuous_exp.continuousAt.tendsto.comp hlogSum
  apply hExp.congr'
  filter_upwards [hSmall (1/2) (by norm_num)] with n hn
  change Real.exp (∑ k∈range n,Real.log (1-d n k))=_
  rw [Real.exp_sum]
  apply Finset.prod_congr rfl
  intro k hk
  exact Real.exp_log (by linarith [hn k hk])
theorem cohortProduct_exact (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (n : ℕ) (z : ℝ) (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf (runMassFrom zeroMass rho imm hρ 0 n) z=
      ∏ k∈range n,pgf (imm k) (thinArg (tailSurvival rho (k+1) (n-(k+1))) z) := by
  induction n generalizing z with
  | zero => simp [runMassFrom,zeroMass_pgf]
  | succ n ih =>
    rw [runMassFrom,pgf_convMass _ _ hz,thinMass_pgf _ _ _ hz,ih _ (thinArg_mem (hρ _) hz)]
    rw [Finset.prod_range_succ]
    simp only [Nat.zero_add,Nat.sub_self,tailSurvival,survival,thinArg_one]
    congr 1
    apply Finset.prod_congr rfl
    intro k hk
    have hkn := Finset.mem_range.mp hk
    rw [thinArg_comp,show n+1-(k+1)=(n-(k+1))+1 by omega]
    change pgf (imm k) (thinArg (tailSurvival rho (k+1) (n-(k+1))*rho n) z)=pgf (imm k) (thinArg (tailSurvival rho (k+1) ((n-(k+1))+1)) z)
    rw [tailSurvival_succ,show k+1+(n-(k+1))=n by omega]
#print axioms finite_product_rare_limit
#print axioms cohortProduct_exact

theorem mass_deficit_tsum (p : Mass) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    (∑' l,p.p (l+1)*(1-z^(l+1)))=1-pgf p z := by
  have h0 : Summable (fun l=>p.p l*(1-z^l)) :=
    Summable.of_nonneg_of_le (fun l=>mul_nonneg (p.nonneg _) (sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2)))
      (fun l=>mul_le_of_le_one_right (p.nonneg _) (by linarith [pow_nonneg hz.1 l])) p.sum_one.summable
  have hh := h0.tsum_eq_zero_add
  simp only [pow_zero,sub_self,mul_zero,zero_add] at hh
  rw [←hh]
  simp_rw [mul_sub,mul_one]
  rw [p.sum_one.summable.tsum_sub (pgf_summable p hz),p.sum_one.tsum_eq]
  rfl
theorem mass_deficit_le_firstMoment (p : Mass) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1)
    (hMom : Summable (fun k=>p.p k*(k.descFactorial 1:ℕ))) :
    1-pgf p z ≤ massFactorialMoment p 1 := by
  have h0 : Summable (fun l=>p.p l*(1-z^l)) :=
    Summable.of_nonneg_of_le (fun l=>mul_nonneg (p.nonneg _) (sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2)))
      (fun l=>mul_le_of_le_one_right (p.nonneg _) (by linarith [pow_nonneg hz.1 l])) p.sum_one.summable
  have ht := hMom.tsum_eq_zero_add
  simp only [Nat.descFactorial_one,Nat.cast_zero,mul_zero,zero_add] at ht
  unfold massFactorialMoment
  rw [←mass_deficit_tsum p hz]
  simp only [Nat.descFactorial_one]
  rw [ht]
  have hMom' : Summable (fun k=>p.p k*(k:ℝ)) := by simpa only [Nat.descFactorial_one] using hMom
  apply Summable.tsum_le_tsum _ ((summable_nat_add_iff 1).mpr h0) ((summable_nat_add_iff 1).mpr hMom')
  intro l
  apply mul_le_mul_of_nonneg_left _ (p.nonneg _)
  exact (sub_le_self _ (pow_nonneg hz.1 (l+1))).trans (by exact_mod_cast (by omega : 1≤l+1))
noncomputable def cohortDeficit (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (n k : ℕ) (z : ℝ) : ℝ :=
  1-pgf (thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1))) (tailSurvival_mem rho hρ _ _)) z
theorem cohortDeficit_nonneg (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (n k : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    0≤cohortDeficit rho hρ imm n k z := sub_nonneg.mpr (pgf_le_one _ hz)
theorem cohortDeficit_fixed_limit (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (imm : ℕ→Mass) (k : ℕ)
    {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    Tendsto (fun n=>cohortDeficit rho hρ imm n k z) atTop (𝓝 0) := by
  let a : ℕ→ℝ := fun n=>tailSurvival rho (k+1) (n-(k+1))
  have ha : Tendsto a atTop (𝓝 0) := (tailSurvival_zero_limit rho hρ hdiv (k+1)).comp (tendsto_sub_atTop_nat (k+1))
  have harg : Tendsto (fun n=>thinArg (a n) z) atTop (𝓝 1) := by
    simpa [thinArg] using ((tendsto_const_nhds (x:=(1:ℝ))).sub ha).add (ha.mul_const z)
  have hcont := (pgf_continuousOn (imm k) 1 ⟨by norm_num,le_rfl⟩).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨harg,Filter.Eventually.of_forall (fun n=>thinArg_mem (tailSurvival_mem rho hρ _ _) hz)⟩)
  rw [pgf_one] at hcont
  have h := (tendsto_const_nhds (x:=(1:ℝ))).sub hcont
  rw [sub_self] at h
  apply h.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change 1-pgf (imm k) (thinArg (a n) z)=cohortDeficit rho hρ imm n k z
    unfold cohortDeficit a
    rw [thinMass_pgf _ _ _ hz])
theorem cohortDeficit_uniform_small (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℝ)
    (hFinite : ∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial 1:ℕ)))
    (hNorm : Tendsto (fun k=>massFactorialMoment (imm k) 1/(1-rho k)) atTop (𝓝 L))
    {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n in atTop,∀ k∈range n,cohortDeficit rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm n k z≤ε := by
  obtain ⟨K,hK⟩ := hFinite
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  let C : ℝ := |L|+1
  have hC : 0<C := by unfold C; linarith [abs_nonneg L]
  obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp hNorm 1 (by norm_num)
  obtain ⟨M,hM⟩ := Metric.tendsto_atTop.mp hnear (ε/C) (by positivity)
  let B := max K (max N M)
  have hlate (n k : ℕ) (hk : B≤k) : cohortDeficit rho hρ' imm n k z≤ε := by
    have hkK : K≤k := (le_max_left _ _).trans hk
    have hkN : N≤k := (le_max_left N M).trans ((le_max_right K _).trans hk)
    have hkM : M≤k := (le_max_right N M).trans ((le_max_right K _).trans hk)
    have hrat := hN k hkN
    rw [Real.dist_eq,abs_lt] at hrat
    have hrat' : massFactorialMoment (imm k) 1/(1-rho k)≤C := by unfold C; linarith [hrat.2,le_abs_self L]
    have hpos : 0<1-rho k := sub_pos.mpr (hρ k).2
    have hbound := (div_le_iff₀ hpos).mp hrat'
    have hsmall := hM k hkM
    rw [Real.dist_eq,abs_of_nonpos (sub_nonpos.mpr (hρ k).2.le)] at hsmall
    have hsmall' : C*(1-rho k)≤ε := by
      have hh := (lt_div_iff₀ hC).mp hsmall
      nlinarith
    let a := tailSurvival rho (k+1) (n-(k+1))
    have ha := tailSurvival_mem rho hρ' (k+1) (n-(k+1))
    have ht := thinMass_factorialMoment (imm k) 1 a ha (hK k hkK)
    have hM0 : 0 ≤ massFactorialMoment (imm k) 1 := tsum_nonneg (fun t=>mul_nonneg ((imm k).nonneg _) (Nat.cast_nonneg _))
    calc
      _ ≤ massFactorialMoment (thinMass (imm k) a ha) 1 := mass_deficit_le_firstMoment _ hz ht.1
      _ = a*massFactorialMoment (imm k) 1 := by rw [ht.2,pow_one]
      _ ≤ massFactorialMoment (imm k) 1 := mul_le_of_le_one_left hM0 ha.2
      _ ≤ C*(1-rho k) := hbound
      _ ≤ ε := hsmall'
  have hearly : ∀ᶠ n in atTop,∀ k∈range B,cohortDeficit rho hρ' imm n k z≤ε := by
    have h : ∀ k∈range B,∀ᶠ n in atTop,cohortDeficit rho hρ' imm n k z≤ε :=
      fun k _=>(cohortDeficit_fixed_limit rho hρ' hdiv imm k hz).eventually (eventually_le_nhds hε)
    exact (Filter.eventually_all_finset (range B)).2 h
  filter_upwards [hearly] with n hn
  intro k _
  by_cases hk:B≤k
  · exact hlate n k hk
  · exact hn k (Finset.mem_range.mpr (Nat.lt_of_not_ge hk))
#print axioms mass_deficit_tsum
#print axioms cohortDeficit_uniform_small

theorem truncatedAggregate_deficit_eq (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (K n : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    (∑' l,truncatedAggregate rho hρ imm K n l*(1-z^(l+1)))=
      ∑ k∈range n,if K≤k then cohortDeficit rho hρ imm n k z else 0 := by
  let f : ℕ→ℕ→ℝ := fun k l=>(if K≤k then (thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1))) (tailSurvival_mem rho hρ _ _)).p (l+1) else 0)*(1-z^(l+1))
  have hfs (k : ℕ) : Summable (f k) := by
    unfold f
    split_ifs
    · let p := thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1))) (tailSurvival_mem rho hρ _ _)
      change Summable (fun l=>p.p (l+1)*(1-z^(l+1)))
      apply Summable.of_nonneg_of_le _ _ ((summable_nat_add_iff 1).mpr p.sum_one.summable)
      · intro l; exact mul_nonneg (p.nonneg _) (sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2))
      · intro l; exact mul_le_of_le_one_right (p.nonneg _) (by linarith [pow_nonneg hz.1 (l+1)])
    · simp
  have hfe (k : ℕ) : (∑' l,f k l)=if K≤k then cohortDeficit rho hρ imm n k z else 0 := by
    unfold f cohortDeficit
    split_ifs
    · exact mass_deficit_tsum _ hz
    · simp
  have he (l : ℕ) : truncatedAggregate rho hρ imm K n l*(1-z^(l+1))=∑ k∈range n,f k l := by
    unfold truncatedAggregate f
    rw [Finset.sum_mul]
  simp_rw [he]
  rw [Summable.tsum_finsetSum (fun k _=>hfs k)]
  exact Finset.sum_congr rfl (fun k _=>hfe k)
theorem cohortDeficit_prefix_vanish (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (K : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    Tendsto (fun n=>(∑ k∈range n,cohortDeficit rho hρ imm n k z)-
      (∑ k∈range n,if K≤k then cohortDeficit rho hρ imm n k z else 0)) atTop (𝓝 0) := by
  have h := tendsto_finset_sum (range K) (fun k _=>cohortDeficit_fixed_limit rho hρ hdiv imm k hz)
  simp only [Finset.sum_const_zero] at h
  apply h.congr'
  filter_upwards [eventually_ge_atTop K] with n hn
  change (∑ k∈range K,cohortDeficit rho hρ imm n k z)=_
  rw [←Finset.sum_sub_distrib]
  have hsub : range K⊆range n := Finset.range_mono hn
  rw [←Finset.sum_subset hsub (fun k hkn hk=>by simp [show K≤k by simpa [Finset.mem_range] using hk])]
  apply Finset.sum_congr rfl
  intro k hk
  have hnot : ¬K≤k := by have hh:=Finset.mem_range.mp hk; omega
  simp [hnot]
theorem nonneg_uniform_firstMoment_weighted_limit (nu : ℕ→ℕ→ℝ) (mu : ℕ→ℝ)
    (hn : ∀ n k,0≤nu n k) (hm : Levy mu)
    (hconv : ∀ k,Tendsto (fun n=>nu n k) atTop (𝓝 (mu k)))
    (hSum : ∀ n,Summable (fun k=>nu n k*((k+1:ℕ):ℝ)))
    (B : ℝ) (hB : ∀ᶠ n in atTop,(∑' k,nu n k*((k+1:ℕ):ℝ))≤B)
    (g : ℕ→ℝ) (hg : ∀ k,g k∈Set.Icc (0:ℝ) 1) :
    Tendsto (fun n=>∑' k,nu n k*g k) atTop (𝓝 (∑' k,mu k*g k)) := by
  let f : ℕ→ℕ→ℝ := fun n k=>nu n k*g k
  let h : ℕ→ℝ := fun k=>mu k*g k
  have hfn (n k : ℕ) : 0≤f n k := mul_nonneg (hn _ _) (hg _).1
  have hhn (k : ℕ) : 0≤h k := mul_nonneg (hm.1 _) (hg _).1
  have hfS (n : ℕ) : Summable (f n) := by
    apply Summable.of_nonneg_of_le (hfn n) _ (hSum n)
    intro k
    unfold f
    apply mul_le_mul_of_nonneg_left _ (hn _ _)
    exact (hg _).2.trans (by exact_mod_cast (by omega : 1≤k+1))
  have hhS : Summable h :=
    Summable.of_nonneg_of_le hhn (fun k=>mul_le_of_le_one_right (hm.1 _) (hg _).2) hm.2
  apply nonneg_uniform_tail_tsum_limit f h hfn hhn (fun k=>(hconv k).mul_const _) hfS hhS
  intro ε hε
  obtain ⟨K,hK⟩ := exists_nat_gt (B/ε)
  have hK' : B≤ε*((K:ℝ)+1) := by
    have h' := (div_lt_iff₀ hε).mp hK
    linarith
  refine ⟨K,?_⟩
  filter_upwards [hB] with n hnB
  have hComp (l : ℕ) : f n (l+K)≤nu n (l+K)*((l+K+1:ℕ):ℝ)/((K:ℝ)+1) := by
    apply (le_div_iff₀ (by positivity : 0<(K:ℝ)+1)).2
    unfold f
    have h1 : (K:ℝ)+1≤((l+K+1:ℕ):ℝ) := by exact_mod_cast (by omega : K+1≤l+K+1)
    have h2 : g (l+K)*((K:ℝ)+1)≤((l+K+1:ℕ):ℝ) := (mul_le_of_le_one_left (by positivity) (hg _).2).trans h1
    nlinarith [mul_le_mul_of_nonneg_left h2 (hn n (l+K))]
  have hs := (summable_nat_add_iff K).mpr (hSum n)
  have hsplit := (hSum n).sum_add_tsum_nat_add K
  have hpre : 0≤∑ k∈range K,nu n k*((k+1:ℕ):ℝ) := Finset.sum_nonneg (fun k _=>mul_nonneg (hn _ _) (by positivity))
  have htail : (∑' l,nu n (l+K)*((l+K+1:ℕ):ℝ))≤B := by linarith
  calc
    _ ≤ ∑' l,nu n (l+K)*((l+K+1:ℕ):ℝ)/((K:ℝ)+1) :=
      Summable.tsum_le_tsum hComp ((summable_nat_add_iff K).mpr (hfS n)) (hs.div_const _)
    _ = (∑' l,nu n (l+K)*((l+K+1:ℕ):ℝ))/((K:ℝ)+1) := tsum_div_const
    _ ≤ B/((K:ℝ)+1) := div_le_div_of_nonneg_right htail (by positivity)
    _ ≤ ε := (div_le_iff₀ (by positivity)).2 hK'
theorem source_cohortDeficit_sum_limit (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (hAlt : ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ)))
    {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    Tendsto (fun n=>∑ k∈range n,cohortDeficit rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm n k z)
      atTop (𝓝 (deficit (sourceInvertedRate L) z)) := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  obtain ⟨K,hK⟩ := hFinite 1 (by norm_num)
  let nu := truncatedAggregate rho hρ' imm K
  let mu := sourceInvertedRate L
  have hm : Levy mu := (source_inverted_rates_allMoments rho hρ hnear hdiv imm L hFinite hNorm hAlt).1
  have hsum (n : ℕ) : Summable (fun l=>nu n l*((l+1:ℕ):ℝ)) := by
    simpa only [Nat.descFactorial_one] using (truncatedAggregate_factorialMoment rho hρ' imm K n 1 (by norm_num) hK).1
  have hlim : Tendsto (fun n=>∑' l,nu n l*((l+1:ℕ):ℝ)) atTop (𝓝 (L 1)) := by
    simpa only [Nat.descFactorial_one] using truncatedAggregate_factorial_limit rho hρ hnear hdiv imm K 1 (by norm_num) (L 1) hK (hNorm 1 (by norm_num))
  have hB := hlim.eventually (eventually_le_nhds (by linarith : L 1<L 1+1))
  have hweighted := nonneg_uniform_firstMoment_weighted_limit nu mu (truncatedAggregate_nonneg rho hρ' imm K) hm
    (fun k=>source_aggregate_pointwise_limit rho hρ hnear hdiv imm L hFinite hNorm hAlt k K) hsum _ hB
    (fun l=>1-z^(l+1)) (fun l=>⟨sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2),by linarith [pow_nonneg hz.1 (l+1)]⟩)
  have htrunc : Tendsto (fun n=>∑ k∈range n,if K≤k then cohortDeficit rho hρ' imm n k z else 0) atTop (𝓝 (deficit mu z)) :=
    hweighted.congr' (Filter.Eventually.of_forall (fun n=>truncatedAggregate_deficit_eq rho hρ' imm K n hz))
  have hpre := cohortDeficit_prefix_vanish rho hρ' hdiv imm K hz
  have h := hpre.add htrunc
  rw [zero_add] at h
  apply h.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (∑ k∈range n,cohortDeficit rho hρ' imm n k z)-(∑ k∈range n,if K≤k then cohortDeficit rho hρ' imm n k z else 0)
      +(∑ k∈range n,if K≤k then cohortDeficit rho hρ' imm n k z else 0)=_
    ring)
theorem source_full_marginal_limit (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (hAlt : ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) :
    ∃ hm : Levy (sourceInvertedRate L),
      Tendsto (fun n=>massL1 (runMassFrom zeroMass rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n)
        (compoundMass (sourceInvertedRate L) hm)) atTop (𝓝 0) := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  have hm : Levy (sourceInvertedRate L) := (source_inverted_rates_allMoments rho hρ hnear hdiv imm L hFinite hNorm hAlt).1
  refine ⟨hm,?_⟩
  apply pgf_pointwise_massL1_limit
  intro z hz
  rw [compoundMass_pgf _ _ hz]
  have hsum := source_cohortDeficit_sum_limit rho hρ hnear hdiv imm L hFinite hNorm hAlt hz
  have hnorm : Tendsto (fun k=>massFactorialMoment (imm k) 1/(1-rho k)) atTop (𝓝 (L 1)) := by
    simpa using hNorm 1 (by norm_num)
  have hh := finite_product_rare_limit (fun n k=>cohortDeficit rho hρ' imm n k z) (deficit (sourceInvertedRate L) z)
    (fun n k=>cohortDeficit_nonneg rho hρ' imm n k hz) hsum
    (fun ε hε=>cohortDeficit_uniform_small rho hρ hnear hdiv imm (L 1) (hFinite 1 (by norm_num)) hnorm hz ε hε)
  unfold compoundPGF
  apply hh.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (∏ k∈range n,(1-cohortDeficit rho hρ' imm n k z))=pgf (runMassFrom zeroMass rho imm hρ' 0 n) z
    rw [cohortProduct_exact rho hρ' imm n z hz]
    apply Finset.prod_congr rfl
    intro k _
    unfold cohortDeficit
    rw [sub_sub_cancel,thinMass_pgf _ _ _ hz])
#print axioms truncatedAggregate_deficit_eq
#print axioms source_cohortDeficit_sum_limit
#print axioms source_full_marginal_limit

theorem compoundRate_unique (mu nu : ℕ→ℝ) (hm : Levy mu) (hn : Levy nu)
    (h : ∀ z∈Set.Icc (0:ℝ) 1,compoundPGF mu z=compoundPGF nu z) : mu=nu := by
  have hd (z : ℝ) (hz : z∈Set.Icc (0:ℝ) 1) : deficit mu z=deficit nu z := by
    have hh := h z hz
    unfold compoundPGF at hh
    exact neg_injective (Real.exp_injective hh)
  have hr : totalRate mu=totalRate nu := by
    have hh := hd 0 (by norm_num)
    simpa [totalRate,deficit,zero_pow (Nat.succ_ne_zero _)] using hh
  have hr0 : 0≤totalRate mu := tsum_nonneg hm.1
  by_cases hpos : 0<totalRate mu
  · have hpos' : 0<totalRate nu := hr ▸ hpos
    have he (z : ℝ) (hz : z∈Set.Icc (0:ℝ) 1) :
        (∑' j,mu j*z^(j+1))=(∑' j,nu j*z^(j+1)) := by
      have hms : Summable (fun j=>mu j*z^(j+1)) :=
        Summable.of_nonneg_of_le (fun j=>mul_nonneg (hm.1 _) (pow_nonneg hz.1 _))
          (fun j=>mul_le_of_le_one_right (hm.1 _) (pow_le_one₀ hz.1 hz.2)) hm.2
      have hns : Summable (fun j=>nu j*z^(j+1)) :=
        Summable.of_nonneg_of_le (fun j=>mul_nonneg (hn.1 _) (pow_nonneg hz.1 _))
          (fun j=>mul_le_of_le_one_right (hn.1 _) (pow_le_one₀ hz.1 hz.2)) hn.2
      have hh := hd z hz
      unfold deficit at hh
      simp_rw [mul_sub,mul_one] at hh
      rw [hm.2.tsum_sub hms,hn.2.tsum_sub hns] at hh
      change totalRate mu-_=totalRate nu-_ at hh
      linarith
    have hq (z : ℝ) (hz : z∈Set.Icc (0:ℝ) 1) :
        pgf (jumpMass mu hm hpos) z=pgf (jumpMass nu hn hpos') z := by
      rw [jumpMass_pgf _ _ _ hz,jumpMass_pgf _ _ _ hz,he z hz,hr]
    funext j
    have hh := pgf_eq_coeff _ _ hq (j+1)
    rw [jumpMass_coeff,jumpMass_coeff,←hr] at hh
    exact (div_left_inj' hpos.ne').mp hh
  · have hzero : totalRate mu=0 := le_antisymm (le_of_not_gt hpos) hr0
    have hzero' : totalRate nu=0 := hr.symm.trans hzero
    funext j
    have h1 := hm.2.le_tsum j (fun k _=>hm.1 k)
    have h2 := hn.2.le_tsum j (fun k _=>hn.1 k)
    change mu j≤totalRate mu at h1
    change nu j≤totalRate nu at h2
    rw [hzero] at h1
    rw [hzero'] at h2
    linarith [hm.1 j,hn.1 j]
theorem massL1_limit_coefficients (ps : ℕ→Mass) (p : Mass)
    (h : Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0)) (j : ℕ) :
    Tendsto (fun n=>(ps n).p j) atTop (𝓝 (p.p j)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hh := Metric.tendsto_nhds.mp h ε hε
  filter_upwards [hh] with n hn
  rw [Real.dist_eq,sub_zero,abs_of_nonneg (massL1_nonneg _ _)] at hn
  rw [Real.dist_eq]
  exact ((massL1_summable (ps n) p).le_tsum j (fun k _=>abs_nonneg _)).trans_lt hn

theorem source_moment_limit_necessity_complete (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (hAlt : ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) :
    ∃ hm : Levy (sourceInvertedRate L),
      DescendingCanonical (sourceInvertedRate L) ∧
      AllWeightedExponentialMoments (sourceInvertedRate L) ∧
      (∀ j : ℕ,0<j→levyFactorialMoment (sourceInvertedRate L) j=L j) ∧
      Tendsto (fun n=>massL1 (runMassFrom zeroMass rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n)
        (compoundMass (sourceInvertedRate L) hm)) atTop (𝓝 0) := by
  obtain ⟨hm,hlimit⟩ := source_full_marginal_limit rho hρ hnear hdiv imm L hFinite hNorm hAlt
  have hDSD := proper_INAR_limit_DSD rho imm zeroMass (compoundMass (sourceInvertedRate L) hm)
    (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) hnear hdiv (massL1_limit_coefficients _ _ hlimit)
  obtain ⟨nu,hn,hc,he⟩ := DSD_canonical_Levy _ hDSD
  have hEq : sourceInvertedRate L=nu := compoundRate_unique _ _ hm hn
    (fun z hz=>(compoundMass_pgf _ _ hz).symm.trans (he z hz))
  have hclass := source_inverted_rates_allMoments rho hρ hnear hdiv imm L hFinite hNorm hAlt
  refine ⟨hm,?_ ,hclass.2.1,hclass.2.2,hlimit⟩
  rw [hEq]
  exact hc
#print axioms compoundRate_unique
#print axioms source_moment_limit_necessity_complete
end INAR
