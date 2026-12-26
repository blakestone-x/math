import INARCompound
open Filter Set Finset
open scoped BigOperators Topology
namespace INAR

theorem pgf_tail_mass_le (p : Mass) (k : ℕ) :
    (∑' j,p.p (j+k))≤1 := by
  have h := p.sum_one.summable.sum_add_tsum_nat_add k
  rw [p.sum_one.tsum_eq] at h
  have hn : 0≤∑ j∈range k,p.p j := Finset.sum_nonneg (fun j _=>p.nonneg j)
  linarith
theorem pgf_coefficient_approx (p : Mass) (k : ℕ) {z : ℝ}
    (hz : z∈Set.Ioc (0:ℝ) 1) :
    0≤(pgf p z-∑ j∈range k,p.p j*z^j)/z^k-p.p k ∧
     (pgf p z-∑ j∈range k,p.p j*z^j)/z^k-p.p k≤z := by
  have hs := pgf_summable p ⟨hz.1.le,hz.2⟩
  have h0 := hs.sum_add_tsum_nat_add (k+1)
  rw [Finset.sum_range_succ] at h0
  change _ + _ = pgf p z at h0
  let tail := ∑' j,p.p (j+(k+1))*z^(j+(k+1))
  change _ + tail = pgf p z at h0
  have htail0 : 0≤tail := tsum_nonneg (fun _=>mul_nonneg (p.nonneg _) (pow_nonneg hz.1.le _))
  have htail1 : tail≤z^(k+1) := by
    have hsm := (summable_nat_add_iff (k+1)).mpr p.sum_one.summable
    have hst := (summable_nat_add_iff (k+1)).mpr hs
    have he : ∀ j,p.p (j+(k+1))*z^(j+(k+1))≤p.p (j+(k+1))*z^(k+1) := by
      intro j
      rw [pow_add]
      have hpow := pow_le_one₀ hz.1.le hz.2 (n:=j)
      apply mul_le_mul_of_nonneg_left _ (p.nonneg _)
      nlinarith [pow_nonneg hz.1.le (k+1)]
    calc
      tail≤∑' j,p.p (j+(k+1))*z^(k+1) := Summable.tsum_le_tsum he hst (hsm.mul_right _)
      _ = (∑' j,p.p (j+(k+1)))*z^(k+1) := tsum_mul_right
      _ ≤ z^(k+1) := by simpa using mul_le_mul_of_nonneg_right (pgf_tail_mass_le p (k+1)) (pow_nonneg hz.1.le (k+1))
  have hpowpos : 0<z^k := pow_pos hz.1 _
  have he : (pgf p z-∑ j∈range k,p.p j*z^j)/z^k-p.p k=tail/z^k := by
    field_simp [hpowpos.ne']
    linarith
  rw [he]
  constructor
  · exact div_nonneg htail0 hpowpos.le
  · apply (div_le_iff₀ hpowpos).2
    simpa [pow_succ,mul_comm] using htail1

theorem pgf_pointwise_coefficient_limit (ps : ℕ→Mass) (p : Mass)
    (hpgf : ∀ z∈Set.Icc (0:ℝ) 1,Tendsto (fun n=>pgf (ps n) z) atTop (𝓝 (pgf p z))) (k : ℕ) :
    Tendsto (fun n=>(ps n).p k) atTop (𝓝 (p.p k)) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    apply Metric.tendsto_atTop.mpr
    intro ε hε
    let z : ℝ := min (ε/8) (1/2)
    have hz0 : 0<z := lt_min (by positivity) (by norm_num)
    have hz1 : z≤1 := (min_le_right _ _).trans (by norm_num)
    have hzsmall : z≤ε/8 := min_le_left _ _
    let R : Mass→ℝ := fun q=>(pgf q z-∑ j∈range k,q.p j*z^j)/z^k
    have hR : Tendsto (fun n=>R (ps n)) atTop (𝓝 (R p)) := by
      unfold R
      apply Tendsto.div_const
      apply (hpgf z ⟨hz0.le,hz1⟩).sub
      exact tendsto_finset_sum _ (fun j hj=>(ih j (Finset.mem_range.mp hj)).mul tendsto_const_nhds)
    obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp hR (ε/2) (by positivity)
    refine ⟨N,?_⟩
    intro n hn
    have ha := pgf_coefficient_approx (ps n) k ⟨hz0,hz1⟩
    have hb := pgf_coefficient_approx p k ⟨hz0,hz1⟩
    change 0≤R (ps n)-(ps n).p k ∧ R (ps n)-(ps n).p k≤z at ha
    change 0≤R p-p.p k ∧ R p-p.p k≤z at hb
    have hh := hN n hn
    rw [Real.dist_eq,abs_lt] at hh ⊢
    constructor <;> linarith [ha.1,ha.2,hb.1,hb.2,hh.1,hh.2]

theorem canonicalINAR_coefficient_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) (k : ℕ) :
    Tendsto (fun n=>(canonicalINAR mu hm hc rho hρ n).p k) atTop (𝓝 ((compoundMass mu hm).p k)) :=
  pgf_pointwise_coefficient_limit _ _ (fun z hz=>canonicalINAR_exact_limit mu hm hc rho hρ hdiv z hz) k
#print axioms pgf_coefficient_approx
#print axioms pgf_pointwise_coefficient_limit
#print axioms canonicalINAR_coefficient_limit

noncomputable def massL1 (p q : Mass) : ℝ := ∑' j,|(p.p j)-(q.p j)|
theorem massL1_summable (p q : Mass) : Summable (fun j=>|p.p j-q.p j|) :=
  (p.sum_one.summable.sub q.sum_one.summable).abs
theorem massL1_nonneg (p q : Mass) : 0 ≤ massL1 p q := tsum_nonneg (fun _=>abs_nonneg _)
theorem massL1_prefix_bound (p q : Mass) (k : ℕ) :
    massL1 p q≤(∑ j∈range k,|p.p j-q.p j|)+(1-∑ j∈range k,p.p j)+(1-∑ j∈range k,q.p j) := by
  have ha := (massL1_summable p q).sum_add_tsum_nat_add k
  change _ + _ = massL1 p q at ha
  have hp := p.sum_one.summable.sum_add_tsum_nat_add k
  have hq := q.sum_one.summable.sum_add_tsum_nat_add k
  rw [p.sum_one.tsum_eq] at hp
  rw [q.sum_one.tsum_eq] at hq
  have hsp := (summable_nat_add_iff k).mpr p.sum_one.summable
  have hsq := (summable_nat_add_iff k).mpr q.sum_one.summable
  have hs := (summable_nat_add_iff k).mpr (massL1_summable p q)
  have hh : (∑' j,|p.p (j+k)-q.p (j+k)|)≤(∑' j, (p.p (j+k)+q.p (j+k))) := by
    apply Summable.tsum_le_tsum _ hs (hsp.add hsq)
    intro j
    apply abs_le.mpr
    constructor <;> linarith [p.nonneg (j+k),q.nonneg (j+k)]
  rw [hsp.tsum_add hsq] at hh
  linarith
theorem coefficient_limit_massL1 (ps : ℕ→Mass) (p : Mass)
    (hc : ∀ j,Tendsto (fun n=>(ps n).p j) atTop (𝓝 (p.p j))) :
    Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  have hpsum := p.sum_one.tendsto_sum_nat
  obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp hpsum (ε/8) (by positivity)
  specialize hK K le_rfl
  rw [Real.dist_eq,abs_lt] at hK
  have hprefix : Tendsto (fun n=>∑ j∈range K,(ps n).p j) atTop (𝓝 (∑ j∈range K,p.p j)) :=
    tendsto_finset_sum _ (fun j _=>hc j)
  have hl1 : Tendsto (fun n=>∑ j∈range K,|(ps n).p j-p.p j|) atTop (𝓝 0) := by
    have hh := tendsto_finset_sum (range K) (fun j _=>((hc j).sub (tendsto_const_nhds (x:=p.p j))).abs)
    simpa using hh
  obtain ⟨N1,hN1⟩ := Metric.tendsto_atTop.mp hprefix (ε/8) (by positivity)
  obtain ⟨N2,hN2⟩ := Metric.tendsto_atTop.mp hl1 (ε/8) (by positivity)
  refine ⟨max N1 N2,?_⟩
  intro n hn
  have h1 := hN1 n ((le_max_left _ _).trans hn)
  have h2 := hN2 n ((le_max_right _ _).trans hn)
  rw [Real.dist_eq,abs_lt] at h1 h2
  have hb := massL1_prefix_bound (ps n) p K
  rw [Real.dist_eq,sub_zero,abs_of_nonneg (massL1_nonneg _ _)]
  linarith [hK.1,hK.2,h1.1,h1.2,h2.2]
theorem pgf_pointwise_massL1_limit (ps : ℕ→Mass) (p : Mass)
    (hpgf : ∀ z∈Set.Icc (0:ℝ) 1,Tendsto (fun n=>pgf (ps n) z) atTop (𝓝 (pgf p z))) :
    Tendsto (fun n=>massL1 (ps n) p) atTop (𝓝 0) :=
  coefficient_limit_massL1 _ _ (pgf_pointwise_coefficient_limit _ _ hpgf)
theorem canonicalINAR_totalVariation_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) :
    Tendsto (fun n=>massL1 (canonicalINAR mu hm hc rho hρ n) (compoundMass mu hm)/2) atTop (𝓝 0) := by
  simpa using (pgf_pointwise_massL1_limit _ _ (fun z hz=>canonicalINAR_exact_limit mu hm hc rho hρ hdiv z hz)).div_const 2
#print axioms massL1_prefix_bound
#print axioms coefficient_limit_massL1
#print axioms pgf_pointwise_massL1_limit
#print axioms canonicalINAR_totalVariation_limit
end INAR
