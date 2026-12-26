import INARMoments
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
theorem nonneg_pointwise_limit_prefix_bound (nu : ℕ→ℕ→ℝ) (mu : ℕ→ℝ)
    (hn : ∀ n k,0≤nu n k) (hm : ∀ k,0 ≤ mu k)
    (hconv : ∀ k,Tendsto (fun n=>nu n k) atTop (𝓝 (mu k)))
    (hsum : ∀ n,Summable (nu n)) (B : ℝ) (hB : ∀ᶠ n in atTop,(∑' k,nu n k)≤B) :
    Summable mu ∧ (∑' k,mu k)≤B := by
  have hprefix (K : ℕ) : (∑ k∈range K,mu k)≤B := by
    apply le_of_tendsto (tendsto_finset_sum _ (fun k _=>hconv k))
    filter_upwards [hB] with n hnB
    exact (Summable.sum_le_tsum _ (fun k _=>hn n k) (hsum n)).trans hnB
  exact ⟨summable_of_sum_range_le hm hprefix,Real.tsum_le_of_sum_range_le hm hprefix⟩
theorem nonneg_uniform_tail_tsum_limit (nu : ℕ→ℕ→ℝ) (mu : ℕ→ℝ)
    (hn : ∀ n k,0≤nu n k) (hm : ∀ k,0 ≤ mu k)
    (hconv : ∀ k,Tendsto (fun n=>nu n k) atTop (𝓝 (mu k)))
    (hsum : ∀ n,Summable (nu n)) (hmu : Summable mu)
    (hTail : ∀ ε>0,∃ K : ℕ,∀ᶠ n in atTop,(∑' k,nu n (k+K))≤ε) :
    Tendsto (fun n=>∑' k,nu n k) atTop (𝓝 (∑' k,mu k)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨K,hK⟩ := hTail (ε/4) (by positivity)
  have htailLim : (∑' k,mu (k+K))≤ε/4 := by
    exact (nonneg_pointwise_limit_prefix_bound (fun n k=>nu n (k+K)) (fun k=>mu (k+K))
      (fun n k=>hn n _) (fun k=>hm _) (fun k=>hconv _) (fun n=>(summable_nat_add_iff K).mpr (hsum n)) _ hK).2
  have hprefix : Tendsto (fun n=>∑ k∈range K,nu n k) atTop (𝓝 (∑ k∈range K,mu k)) :=
    tendsto_finset_sum _ (fun k _=>hconv k)
  have hh := Metric.tendsto_nhds.mp hprefix (ε/4) (by positivity)
  filter_upwards [hK,hh] with n hnK hnP
  have hnSplit := (hsum n).sum_add_tsum_nat_add K
  have hmSplit := hmu.sum_add_tsum_nat_add K
  have hnt0 : 0≤∑' k,nu n (k+K) := tsum_nonneg (fun k=>hn n (k+K))
  have hmt0 : 0≤∑' k,mu (k+K) := tsum_nonneg (fun k=>hm (k+K))
  rw [Real.dist_eq,abs_lt] at hnP ⊢
  constructor <;> linarith [hnP.1,hnP.2]
theorem pointwise_factorial_moment_limit (nu : ℕ→ℕ→ℝ) (mu : ℕ→ℝ)
    (hn : ∀ n k,0≤nu n k) (hm : ∀ k,0 ≤ mu k)
    (hconv : ∀ k,Tendsto (fun n=>nu n k) atTop (𝓝 (mu k)))
    (j : ℕ) (hSn : ∀ n,Summable (fun k=>nu n k*((k+1).descFactorial j:ℕ)))
    (hSnext : ∀ n,Summable (fun k=>nu n k*((k+1).descFactorial (j+1):ℕ)))
    (B : ℝ) (hB : ∀ᶠ n in atTop,(∑' k,nu n k*((k+1).descFactorial (j+1):ℕ))≤B) :
    Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)) ∧
      Tendsto (fun n=>∑' k,nu n k*((k+1).descFactorial j:ℕ))
        atTop (𝓝 (∑' k,mu k*((k+1).descFactorial j:ℕ))) := by
  let v : ℕ→ℕ→ℝ := fun n k=>nu n k*((k+1).descFactorial j:ℕ)
  let w : ℕ→ℝ := fun k=>mu k*((k+1).descFactorial j:ℕ)
  let vNext : ℕ→ℕ→ℝ := fun n k=>nu n k*((k+1).descFactorial (j+1):ℕ)
  let wNext : ℕ→ℝ := fun k=>mu k*((k+1).descFactorial (j+1):ℕ)
  have hv (n k : ℕ) : 0≤v n k := mul_nonneg (hn _ _) (Nat.cast_nonneg _)
  have hw (k : ℕ) : 0≤w k := mul_nonneg (hm _) (Nat.cast_nonneg _)
  have hvNext (n k : ℕ) : 0≤vNext n k := mul_nonneg (hn _ _) (Nat.cast_nonneg _)
  have hwNext (k : ℕ) : 0≤wNext k := mul_nonneg (hm _) (Nat.cast_nonneg _)
  have hVconv (k : ℕ) : Tendsto (fun n=>v n k) atTop (𝓝 (w k)) := (hconv k).mul_const _
  have hNconv (k : ℕ) : Tendsto (fun n=>vNext n k) atTop (𝓝 (wNext k)) := (hconv k).mul_const _
  obtain ⟨hWNext,hWBound⟩ := nonneg_pointwise_limit_prefix_bound vNext wNext hvNext hwNext hNconv hSnext B hB
  have he (x : ℕ) : ((x+1).descFactorial (j+1):ℝ)=((x+1-j:ℕ):ℝ)*((x+1).descFactorial j:ℕ) := by
    rw [Nat.descFactorial_succ]; push_cast; ring
  have hwS : Summable w := by
    apply (summable_nat_add_iff j).mp
    apply Summable.of_nonneg_of_le (fun k=>hw (k+j)) _ ((summable_nat_add_iff j).mpr hWNext)
    intro k
    unfold w wNext
    rw [he]
    have h1 : (1:ℝ)≤((k+j+1-j:ℕ):ℝ) := by exact_mod_cast (by omega : 1≤k+j+1-j)
    apply mul_le_mul_of_nonneg_left _ (hm _)
    simpa using mul_le_mul_of_nonneg_right h1 (Nat.cast_nonneg (α:=ℝ) _)
  refine ⟨hwS,?_⟩
  apply nonneg_uniform_tail_tsum_limit v w hv hw hVconv hSn hwS
  intro ε hε
  obtain ⟨L,hL⟩ := exists_nat_gt (B/ε)
  let K := L+j
  have hK : B≤ε*((L:ℝ)+1) := by
    have h' := (div_lt_iff₀ hε).mp hL
    linarith
  refine ⟨K,?_⟩
  filter_upwards [hB] with n hnB
  have hcomp (k : ℕ) : v n (k+K)≤vNext n (k+K)/((L:ℝ)+1) := by
    have hd : 0<(L:ℝ)+1 := by positivity
    apply (le_div_iff₀ hd).2
    unfold v vNext
    rw [he]
    have h1 : (L:ℝ)+1≤((k+K+1-j:ℕ):ℝ) := by
      have h' : L+1≤k+K+1-j := by unfold K; omega
      exact_mod_cast h'
    calc
      _ = (nu n (k+K)*((k+K+1).descFactorial j:ℕ))*((L:ℝ)+1) := rfl
      _ ≤ (nu n (k+K)*((k+K+1).descFactorial j:ℕ))*((k+K+1-j:ℕ):ℝ) :=
        mul_le_mul_of_nonneg_left h1 (mul_nonneg (hn _ _) (Nat.cast_nonneg _))
      _ = _ := by ring
  have htail := (summable_nat_add_iff K).mpr (hSnext n)
  have hsub := (hSnext n).sum_add_tsum_nat_add K
  have hpre : 0≤∑ k∈range K,vNext n k := Finset.sum_nonneg (fun k _=>hvNext n k)
  have hupper : (∑' k,vNext n (k+K))≤B := by
    change _+_ =∑' k,vNext n k at hsub
    change (∑' k,vNext n k)≤B at hnB
    linarith
  calc
    (∑' k,v n (k+K))≤∑' k,vNext n (k+K)/((L:ℝ)+1) :=
      Summable.tsum_le_tsum hcomp ((summable_nat_add_iff K).mpr (hSn n)) (htail.div_const _)
    _ = (∑' k,vNext n (k+K))/((L:ℝ)+1) := tsum_div_const
    _ ≤ B/((L:ℝ)+1) := div_le_div_of_nonneg_right hupper (by positivity)
    _ ≤ ε := (div_le_iff₀ (by positivity)).2 hK
#print axioms nonneg_pointwise_limit_prefix_bound
#print axioms nonneg_uniform_tail_tsum_limit
#print axioms pointwise_factorial_moment_limit

noncomputable def cohortWeight (rho : ℕ→ℝ) (j : ℕ) : ℕ→ℕ→ℝ
| 0,_ => 0
| n+1,k => if k=n then 1-rho n^j else cohortWeight rho j n k*rho n^j
theorem cohortWeight_nonneg (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (j n k : ℕ) :
    0≤cohortWeight rho j n k := by
  induction n with
  | zero => simp [cohortWeight]
  | succ n ih =>
    rw [cohortWeight]
    split_ifs
    · exact sub_nonneg.mpr (pow_le_one₀ (hρ n).1 (hρ n).2)
    · exact mul_nonneg ih (pow_nonneg (hρ n).1 _)
theorem cohortWeight_support (rho : ℕ→ℝ) (j n k : ℕ) (hk : n≤k) :
    cohortWeight rho j n k=0 := by
  induction n with
  | zero => simp [cohortWeight]
  | succ n ih =>
    rw [cohortWeight,if_neg (by omega : k≠n),ih (by omega),zero_mul]
theorem cohortWeight_summable (rho : ℕ→ℝ) (j n : ℕ) : Summable (cohortWeight rho j n) :=
  summable_of_ne_finset_zero (s:=range n) (fun k hk=>cohortWeight_support _ _ _ _ (by simpa [Finset.mem_range] using hk))
theorem cohortWeight_sum (rho : ℕ→ℝ) (j n : ℕ) :
    (∑ k∈range n,cohortWeight rho j n k)=1-(survival rho n)^j := by
  induction n with
  | zero => simp [survival]
  | succ n ih =>
    rw [Finset.sum_range_succ,survival,mul_pow]
    have he : (∑ k∈range n,cohortWeight rho j (n+1) k)=(∑ k∈range n,cohortWeight rho j n k)*rho n^j := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro k hk
      rw [cohortWeight,if_neg (ne_of_lt (Finset.mem_range.mp hk))]
    rw [he,ih,cohortWeight,if_pos rfl]
    ring
theorem cohortWeight_tsum (rho : ℕ→ℝ) (j n : ℕ) :
    (∑' k,cohortWeight rho j n k)=1-(survival rho n)^j := by
  rw [tsum_eq_sum (s:=range n) (fun k hk=>cohortWeight_support _ _ _ _ (by simpa [Finset.mem_range] using hk))]
  exact cohortWeight_sum _ _ _
theorem cohortWeight_tail_formula (rho : ℕ→ℝ) (j k m : ℕ) :
    cohortWeight rho j (k+1+m) k=(1-rho k^j)*(tailSurvival rho (k+1) m)^j := by
  induction m with
  | zero => simp [cohortWeight,tailSurvival,survival]
  | succ m ih =>
    rw [Nat.add_succ,cohortWeight,if_neg (by omega : k≠k+1+m),ih,tailSurvival_succ,mul_pow]
    ring
theorem cohortWeight_pointwise_limit (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (j k : ℕ) (hj : 0<j) :
    Tendsto (fun n=>cohortWeight rho j n k) atTop (𝓝 0) := by
  apply (tendsto_add_atTop_iff_nat (k+1)).mp
  have hh := (tailSurvival_zero_limit rho hρ hdiv (k+1)).pow j |>.const_mul (1-rho k^j)
  rw [zero_pow (Nat.ne_of_gt hj),mul_zero] at hh
  apply hh.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (1-rho k^j)*(tailSurvival rho (k+1) n)^j=cohortWeight rho j (n+(k+1)) k
    rw [Nat.add_comm n (k+1),cohortWeight_tail_formula])
theorem cohortWeight_total_limit (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (j : ℕ) (hj : 0<j) :
    Tendsto (fun n=>∑' k,cohortWeight rho j n k) atTop (𝓝 1) := by
  have hh := (tendsto_const_nhds (x:=(1:ℝ))).sub ((survival_tendsto_zero rho hρ hdiv).pow j)
  rw [zero_pow (Nat.ne_of_gt hj),sub_zero] at hh
  exact hh.congr' (Filter.Eventually.of_forall (fun n=>(cohortWeight_tsum rho j n).symm))
theorem cohortWeight_toeplitz (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (j : ℕ) (hj : 0<j) (r : ℕ→ℝ) (L : ℝ) (hr : Tendsto r atTop (𝓝 L)) :
    Tendsto (fun n=>∑ k∈range n,cohortWeight rho j n k*r k) atTop (𝓝 L) := by
  let w := cohortWeight rho j
  have hW (n : ℕ) : Summable (w n) := cohortWeight_summable _ _ _
  have hW1 (n : ℕ) : (∑' k,w n k)≤1 := by
    rw [cohortWeight_tsum]
    exact sub_le_self _ (pow_nonneg (survival_mem rho hρ n).1 _)
  have hW0 (n k : ℕ) : 0≤w n k := cohortWeight_nonneg rho hρ j n k
  have hWr (n : ℕ) (f : ℕ→ℝ) : Summable (fun k=>w n k*f k) :=
    summable_of_ne_finset_zero (s:=range n) (fun k hk=>by
      rw [show w n k=0 from cohortWeight_support _ _ _ _ (by simpa [Finset.mem_range] using hk),zero_mul])
  have hdiff : Tendsto (fun n=>∑' k,w n k*(r k-L)) atTop (𝓝 0) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp hr (ε/4) (by positivity)
    have hpref : Tendsto (fun n=>∑ k∈range K,w n k*(r k-L)) atTop (𝓝 0) := by
      have hh := tendsto_finset_sum (range K)
        (fun k _=>(cohortWeight_pointwise_limit rho hρ hdiv j k hj).mul_const (r k-L))
      simpa using hh
    have hp := Metric.tendsto_nhds.mp hpref (ε/4) (by positivity)
    filter_upwards [hp] with n hn
    have hsplit := (hWr n (fun k=>r k-L)).sum_add_tsum_nat_add K
    have hwsplit := (hW n).sum_add_tsum_nat_add K
    have hpreW : 0≤∑ k∈range K,w n k := Finset.sum_nonneg (fun k _=>hW0 n k)
    have htailW : (∑' k,w n (k+K))≤1 := by linarith [hW1 n]
    have htailUpper : (∑' k,w n (k+K)*(r (k+K)-L))≤ε/4 := by
      have hs := (summable_nat_add_iff K).mpr (hW n)
      calc
        _ ≤ ∑' k,w n (k+K)*(ε/4) := by
          apply Summable.tsum_le_tsum _ ((summable_nat_add_iff K).mpr (hWr n (fun k=>r k-L))) (hs.mul_right _)
          intro k
          have hh := hK (k+K) (by omega)
          rw [Real.dist_eq,abs_lt] at hh
          exact mul_le_mul_of_nonneg_left hh.2.le (hW0 _ _)
        _ = (∑' k,w n (k+K))*(ε/4) := tsum_mul_right
        _ ≤ ε/4 := by simpa using mul_le_mul_of_nonneg_right htailW (by positivity : 0≤ε/4)
    have htailLower : -(ε/4)≤(∑' k,w n (k+K)*(r (k+K)-L)) := by
      have hs := (summable_nat_add_iff K).mpr (hW n)
      calc
        _ ≤ (∑' k,w n (k+K))*(-(ε/4)) := by nlinarith [mul_nonneg (sub_nonneg.mpr htailW) (show 0≤ε/4 by positivity)]
        _ = ∑' k,w n (k+K)*(-(ε/4)) := tsum_mul_right.symm
        _ ≤ _ := by
          apply Summable.tsum_le_tsum _ (hs.mul_right _) ((summable_nat_add_iff K).mpr (hWr n (fun k=>r k-L)))
          intro k
          have hh := hK (k+K) (by omega)
          rw [Real.dist_eq,abs_lt] at hh
          exact mul_le_mul_of_nonneg_left hh.1.le (hW0 _ _)
    rw [Real.dist_eq,sub_zero,abs_lt] at hn ⊢
    constructor <;> linarith [hn.1,hn.2]
  have htotal := cohortWeight_total_limit rho hρ hdiv j hj
  have hh := hdiff.add (htotal.mul_const L)
  simp only [one_mul,zero_add] at hh
  apply hh.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (∑' k,w n k*(r k-L))+(∑' k,w n k)*L=∑ k∈range n,w n k*r k
    simp_rw [mul_sub]
    rw [(hWr n r).tsum_sub ((hW n).mul_right L),tsum_mul_right,sub_add_cancel]
    exact tsum_eq_sum (s:=range n) (fun k hk=>by rw [show w n k=0 from cohortWeight_support _ _ _ _ (by simpa [Finset.mem_range] using hk),zero_mul]))
#print axioms cohortWeight_tail_formula
#print axioms cohortWeight_toeplitz

theorem thinning_deficit_ratio_limit (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (j : ℕ) (hj : 0<j) (m : ℕ→ℝ) (L : ℝ)
    (hm : Tendsto (fun k=>m k/((j:ℝ)*(1-rho k))) atTop (𝓝 L)) :
    Tendsto (fun k=>m k/(1-rho k^j)) atTop (𝓝 L) := by
  have hs : Tendsto (fun k=>∑ i∈range j,rho k^i) atTop (𝓝 (j:ℝ)) := by
    have hh := tendsto_finset_sum (range j) (fun i _=>hnear.pow i)
    simpa using hh
  have hj' : (j:ℝ)≠0 := by exact_mod_cast Nat.ne_of_gt hj
  have hh := hm.mul ((tendsto_const_nhds (x:=(j:ℝ))).div hs hj')
  rw [div_self hj',mul_one] at hh
  apply hh.congr'
  exact Filter.Eventually.of_forall (fun k=>by
    change (m k/((j:ℝ)*(1-rho k)))*((j:ℝ)/(∑ i∈range j,rho k^i))=m k/(1-rho k^j)
    have h1 : 0<1-rho k := sub_pos.mpr (hρ k).2
    have h2 : 0<1-rho k^j := sub_pos.mpr (pow_lt_one₀ (hρ k).1 (hρ k).2 (Nat.ne_of_gt hj))
    have hg := geom_sum_mul_neg (rho k) j
    have hS : (∑ i∈range j,rho k^i)≠0 := by
      intro hzero
      rw [hzero,zero_mul] at hg
      linarith
    field_simp [hj',h1.ne',h2.ne',hS]
    rw [←hg]
    ring)
theorem truncated_cohort_factorial_average (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (j : ℕ) (hj : 0<j) (m : ℕ→ℝ) (L : ℝ) (K : ℕ)
    (hm : Tendsto (fun k=>m k/((j:ℝ)*(1-rho k))) atTop (𝓝 L)) :
    Tendsto (fun n=>∑ k∈range n,if K≤k then m k*(tailSurvival rho (k+1) (n-(k+1)))^j else 0) atTop (𝓝 L) := by
  let r : ℕ→ℝ := fun k=>if K≤k then m k/(1-rho k^j) else 0
  have hr : Tendsto r atTop (𝓝 L) := by
    apply (thinning_deficit_ratio_limit rho hρ hnear j hj m L hm).congr'
    filter_upwards [eventually_ge_atTop K] with k hk
    simp [r,hk]
  have hh := cohortWeight_toeplitz rho (fun n=>⟨(hρ n).1,(hρ n).2.le⟩) hdiv j hj r L hr
  apply hh.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    apply Finset.sum_congr rfl
    intro k hk
    have hkn : k+1+(n-(k+1))=n := by have h:=Finset.mem_range.mp hk; omega
    have hw : cohortWeight rho j n k=(1-rho k^j)*(tailSurvival rho (k+1) (n-(k+1)))^j := by
      calc
        cohortWeight rho j n k=cohortWeight rho j (k+1+(n-(k+1))) k := congrArg (fun t=>cohortWeight rho j t k) hkn.symm
        _ = _ := cohortWeight_tail_formula rho j k (n-(k+1))
    rw [hw]
    unfold r
    split_ifs with hK
    · have h2 : 0<1-rho k^j := sub_pos.mpr (pow_lt_one₀ (hρ k).1 (hρ k).2 (Nat.ne_of_gt hj))
      field_simp [h2.ne']
    · simp)
#print axioms thinning_deficit_ratio_limit
#print axioms truncated_cohort_factorial_average

noncomputable def massFactorialMoment (p : Mass) (j : ℕ) : ℝ :=
  ∑' k,p.p k*(k.descFactorial j:ℕ)
theorem thinMass_factorialMoment (p : Mass) (j : ℕ) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1)
    (hMom : Summable (fun k=>p.p k*(k.descFactorial j:ℕ))) :
    Summable (fun k=>(thinMass p s hs).p k*(k.descFactorial j:ℕ)) ∧
      massFactorialMoment (thinMass p s hs) j=s^j*massFactorialMoment p j := by
  let f : ℕ→ℕ→ℝ := fun n k=>p.p n*binomialCoeff n s k*(k.descFactorial j:ℕ)
  have hf0 (n k : ℕ) : 0≤f n k := mul_nonneg (mul_nonneg (p.nonneg _) (binomialCoeff_nonneg _ hs _)) (Nat.cast_nonneg _)
  have hrow (n : ℕ) : Summable (f n) := by
    simpa [f,mul_assoc] using (binomial_factorial_summable n s j).mul_left (p.p n)
  have hrowEq (n : ℕ) : (∑' k,f n k)=p.p n*(n.descFactorial j:ℕ)*s^j := by
    unfold f; simp_rw [mul_assoc]; rw [tsum_mul_left,binomial_factorial_tsum]
  have hcolEq (k : ℕ) : (∑' n,f n k)=(thinMass p s hs).p k*(k.descFactorial j:ℕ) := by
    unfold f thinMass
    rw [mixMass_coeff,tsum_mul_right]
    rfl
  have hp := summable_nonneg_prod f hf0 hrow (by simp_rw [hrowEq]; exact hMom.mul_right _)
  have hcol : Summable (fun k=>∑' n,f n k) := hp.prod_symm.prod
  simp_rw [hcolEq] at hcol
  refine ⟨hcol,?_⟩
  have hh := hp.tsum_comm
  simp_rw [hrowEq,hcolEq,tsum_mul_right,massFactorialMoment] at hh ⊢
  linarith
noncomputable def truncatedAggregate (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (K n l : ℕ) : ℝ :=
  ∑ k∈range n,if K≤k then (thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1)))
    (tailSurvival_mem rho hρ _ _)).p (l+1) else 0
theorem truncatedAggregate_nonneg (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (K n l : ℕ) : 0≤truncatedAggregate rho hρ imm K n l := by
  unfold truncatedAggregate
  apply Finset.sum_nonneg
  intro k _
  split_ifs
  · exact Mass.nonneg _ _
  · rfl
theorem truncatedAggregate_factorialMoment (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (K n j : ℕ) (hj : 0<j)
    (hMom : ∀ k,K≤k→Summable (fun l=>(imm k).p l*(l.descFactorial j:ℕ))) :
    Summable (fun l=>truncatedAggregate rho hρ imm K n l*((l+1).descFactorial j:ℕ)) ∧
      (∑' l,truncatedAggregate rho hρ imm K n l*((l+1).descFactorial j:ℕ))=
      ∑ k∈range n,if K≤k then massFactorialMoment (imm k) j*(tailSurvival rho (k+1) (n-(k+1)))^j else 0 := by
  let f : ℕ→ℕ→ℝ := fun k l=>(if K≤k then (thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1)))
    (tailSurvival_mem rho hρ _ _)).p (l+1) else 0)*((l+1).descFactorial j:ℕ)
  have hfs (k : ℕ) : Summable (f k) := by
    unfold f
    split_ifs with hk
    · exact (summable_nat_add_iff 1).mpr (thinMass_factorialMoment (imm k) j _ _ (hMom k hk)).1
    · simp
  have hfe (k : ℕ) : (∑' l,f k l)=if K≤k then massFactorialMoment (imm k) j*(tailSurvival rho (k+1) (n-(k+1)))^j else 0 := by
    unfold f
    split_ifs with hk
    · have hthin := thinMass_factorialMoment (imm k) j (tailSurvival rho (k+1) (n-(k+1))) (tailSurvival_mem rho hρ _ _) (hMom k hk)
      have hh := hthin.1.sum_add_tsum_nat_add 1
      rw [Finset.sum_range_one,Nat.descFactorial_eq_zero_iff_lt.mpr hj,Nat.cast_zero,mul_zero,zero_add] at hh
      change _ = massFactorialMoment _ _ at hh
      rw [hh,hthin.2,mul_comm]
    · simp
  have hfun (l : ℕ) : truncatedAggregate rho hρ imm K n l*((l+1).descFactorial j:ℕ)=∑ k∈range n,f k l := by
    unfold truncatedAggregate f
    rw [Finset.sum_mul]
  simp_rw [hfun]
  have hss : ∀ N : ℕ,Summable (fun l=>∑ k∈range N,f k l) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih => simpa only [Finset.sum_range_succ] using ih.add (hfs N)
  refine ⟨hss n,?_⟩
  rw [Summable.tsum_finsetSum (fun k _=>hfs k)]
  exact Finset.sum_congr rfl (fun k _=>hfe k)
theorem truncatedAggregate_factorial_limit (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (K j : ℕ) (hj : 0<j) (L : ℝ)
    (hMom : ∀ k,K≤k→Summable (fun l=>(imm k).p l*(l.descFactorial j:ℕ)))
    (hm : Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 L)) :
    Tendsto (fun n=>∑' l,truncatedAggregate rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm K n l*((l+1).descFactorial j:ℕ)) atTop (𝓝 L) :=
  (truncated_cohort_factorial_average rho hρ hnear hdiv j hj (fun k=>massFactorialMoment (imm k) j) L K hm).congr'
    (Filter.Eventually.of_forall (fun n=>(truncatedAggregate_factorialMoment rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm K n j hj hMom).2.symm))
theorem truncatedAggregate_limit_identifies_moment (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (K j : ℕ) (hj : 0<j) (L Lj1 : ℝ) (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (hMom : ∀ k,K≤k→Summable (fun l=>(imm k).p l*(l.descFactorial j:ℕ)))
    (hMom1 : ∀ k,K≤k→Summable (fun l=>(imm k).p l*(l.descFactorial (j+1):ℕ)))
    (hm : Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 L))
    (hm1 : Tendsto (fun k=>massFactorialMoment (imm k) (j+1)/(((j+1:ℕ):ℝ)*(1-rho k))) atTop (𝓝 Lj1))
    (hconv : ∀ l,Tendsto (fun n=>truncatedAggregate rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm K n l) atTop (𝓝 (mu l))) :
    Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)) ∧ levyFactorialMoment mu j=L := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  let nu := truncatedAggregate rho hρ' imm K
  have hsum : ∀ n,Summable (fun l=>nu n l*((l+1).descFactorial j:ℕ)) :=
    fun n=>(truncatedAggregate_factorialMoment rho hρ' imm K n j hj hMom).1
  have hsum1 : ∀ n,Summable (fun l=>nu n l*((l+1).descFactorial (j+1):ℕ)) :=
    fun n=>(truncatedAggregate_factorialMoment rho hρ' imm K n (j+1) (by omega) hMom1).1
  have hlimit := truncatedAggregate_factorial_limit rho hρ hnear hdiv imm K j hj L hMom hm
  have hlimit1 := truncatedAggregate_factorial_limit rho hρ hnear hdiv imm K (j+1) (by omega) Lj1 hMom1 hm1
  have hB : ∀ᶠ n in atTop,(∑' l,nu n l*((l+1).descFactorial (j+1):ℕ))≤Lj1+1 := by
    exact (hlimit1.eventually (eventually_le_nhds (by linarith : Lj1<Lj1+1)))
  obtain ⟨hs,hlim⟩ := pointwise_factorial_moment_limit nu mu
    (truncatedAggregate_nonneg rho hρ' imm K) hmu hconv j hsum hsum1 _ hB
  exact ⟨hs,tendsto_nhds_unique hlimit hlim |>.symm⟩
#print axioms thinMass_factorialMoment
#print axioms truncatedAggregate_factorialMoment
#print axioms truncatedAggregate_factorial_limit
#print axioms truncatedAggregate_limit_identifies_moment

end INAR
