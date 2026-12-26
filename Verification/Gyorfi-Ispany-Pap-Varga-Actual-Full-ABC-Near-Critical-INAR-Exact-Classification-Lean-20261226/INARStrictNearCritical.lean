import INARCounterexample
import INARArrayLimit
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR

theorem tailSurvival_antitone (rho : ℕ→ℝ) (hρ : ∀ k,rho k∈Set.Icc (0:ℝ) 1) (k : ℕ) :
    Antitone (tailSurvival rho k) := by
  apply antitone_nat_of_succ_le
  intro n
  rw [tailSurvival_succ]
  exact mul_le_of_le_one_right (tailSurvival_mem rho hρ k n).1 (hρ _).2

theorem tailSurvival_lower_deficit (rho : ℕ→ℝ) (hρ : ∀ k,rho k∈Set.Icc (0:ℝ) 1) (k n : ℕ) :
    1-(∑ i∈range n,(1-rho (k+i)))≤tailSurvival rho k n := by
  induction n with
  | zero => simp [tailSurvival,survival]
  | succ n ih =>
    rw [Finset.sum_range_succ,tailSurvival_succ]
    have h := mul_nonneg (sub_nonneg.mpr (tailSurvival_mem rho hρ k n).2) (sub_nonneg.mpr (hρ (k+n)).2)
    nlinarith

theorem finite_deficit_tailSurvival_interior (rho : ℕ→ℝ) (hρ : ∀ k,rho k∈Set.Ico (0:ℝ) 1)
    (D : ℝ) (hlim : Tendsto (fun n=>∑ i∈range n,(1-rho i)) atTop (𝓝 D)) :
    ∃ K : ℕ,∀ k,K≤k→∃ s∈Set.Ioo (0:ℝ) 1,Tendsto (tailSurvival rho k) atTop (𝓝 s) := by
  let hρ' : ∀ i,rho i∈Set.Icc (0:ℝ) 1 := fun i=>⟨(hρ i).1,(hρ i).2.le⟩
  obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp hlim (1/4) (by norm_num)
  refine ⟨K,?_⟩
  intro k hk
  let a := tailSurvival rho k
  have ha : Antitone a := tailSurvival_antitone rho hρ' k
  have hbdd : BddBelow (Set.range a) := ⟨0,by rintro _ ⟨n,rfl⟩; exact (tailSurvival_mem rho hρ' k n).1⟩
  let s := ⨅ n,a n
  have hs : Tendsto a atTop (𝓝 s) := tendsto_atTop_ciInf ha hbdd
  have hbound (n : ℕ) : (1/2:ℝ)≤a n := by
    have h1 := hK k hk
    have h2 := hK (k+n) (by omega)
    rw [Real.dist_eq,abs_lt] at h1 h2
    rw [Finset.sum_range_add] at h2
    have h3 := tailSurvival_lower_deficit rho hρ' k n
    change _ ≤ tailSurvival rho k n
    linarith
  have hlo : (1/2:ℝ) ≤ s := ge_of_tendsto hs (Filter.Eventually.of_forall hbound)
  have hhi : s ≤ rho k := by
    have h := ciInf_le hbdd 1
    simpa [s,a,tailSurvival,survival] using h
  exact ⟨s,⟨by linarith,hhi.trans_lt (hρ k).2⟩,hs⟩

theorem thinMass_zero_one_pos (p : Mass) (s : ℝ) (hs : s∈Set.Ioo (0:ℝ) 1)
    (hn : ∃ j : ℕ,0<j ∧ 0<p.p j) :
    0<(thinMass p s ⟨hs.1.le,hs.2.le⟩).p 0 ∧ 0<(thinMass p s ⟨hs.1.le,hs.2.le⟩).p 1 := by
  obtain ⟨j,hj,hpj⟩ := hn
  let hs' : s∈Set.Icc (0:ℝ) 1 := ⟨hs.1.le,hs.2.le⟩
  have hpos (i : ℕ) (hi : i≤1) : 0<(binomialMass j s hs').p i := by
    change 0<binomialCoeff j s i
    unfold binomialCoeff
    have hchoice : 0<j.choose i := Nat.choose_pos (by omega)
    exact mul_pos (mul_pos (by exact_mod_cast hchoice) (pow_pos hs.1 _)) (pow_pos (sub_pos.mpr hs.2) _)
  have hv (i : ℕ) (hi : i≤1) : 0<(thinMass p s hs').p i := by
    unfold thinMass
    rw [mixMass_coeff]
    have hh : Summable (fun k=>p.p k*(binomialMass k s hs').p i) :=
      Summable.of_nonneg_of_le (fun k=>mul_nonneg (p.nonneg k) ((binomialMass k s hs').nonneg _))
        (fun k=>mul_le_of_le_one_right (p.nonneg k) (mass_coeff_le_one _ _)) p.sum_one.summable
    exact (mul_pos hpj (hpos i hi)).trans_le (hh.le_tsum j (fun k _=>mul_nonneg (p.nonneg k) ((binomialMass k s hs').nonneg _)))
  exact ⟨hv 0 (by omega),hv 1 le_rfl⟩

theorem convMass_adjacent_positive (v q : Mass) (hv0 : 0<v.p 0) (hv1 : 0<v.p 1) :
    ∃ h : ℕ,0<(convMass v q).p h ∧ 0<(convMass v q).p (h+1) := by
  have hq : ∃ h:ℕ,0<q.p h := by
    by_contra! hh
    have he (j:ℕ) : q.p j=0 := le_antisymm (hh j) (q.nonneg j)
    have h := q.sum_one.tsum_eq
    simp [he] at h
  obtain ⟨h,hh⟩ := hq
  refine ⟨h,?_ ,?_⟩
  · rw [convMass_coeff]
    exact (mul_pos hv0 hh).trans_le (Finset.single_le_sum (f:=fun ij : ℕ×ℕ=>v.p ij.1*q.p ij.2)
      (fun ij _=>mul_nonneg (v.nonneg _) (q.nonneg _)) (a:=(0,h)) (by simp [Finset.mem_antidiagonal]))
  · rw [convMass_coeff]
    exact (mul_pos hv1 hh).trans_le (Finset.single_le_sum (f:=fun ij : ℕ×ℕ=>v.p ij.1*q.p ij.2)
      (fun ij _=>mul_nonneg (v.nonneg _) (q.nonneg _)) (a:=(1,h)) (by simp [Finset.mem_antidiagonal,Nat.add_comm]))

theorem fixed_cut_limit_decomposition (rho : ℕ→ℝ) (imm : ℕ→Mass) (initial p : Mass)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hlimit : ∀ j,Tendsto (fun n=>(runMassFrom initial rho imm hρ 0 n).p j) atTop (𝓝 (p.p j)))
    (k : ℕ) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1)
    (hslim : Tendsto (tailSurvival rho k) atTop (𝓝 s)) :
    ∃ q : Mass,∀ j,p.p j=(convMass (thinMass (runMassFrom initial rho imm hρ 0 k) s hs) q).p j := by
  let ps := runMassFrom initial rho imm hρ 0
  let v := ps k
  let qs := runMassFrom zeroMass rho imm hρ k
  let a := tailSurvival rho k
  have hps := coefficient_limit_massL1 ps p hlimit
  have hfin : Tendsto (fun n:ℕ=>k+n) atTop atTop :=
    tendsto_atTop_mono (fun n=>Nat.le_add_left n k) tendsto_id
  have hlimFin := hps.comp hfin
  have hfactor (n : ℕ) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
      pgf (ps (k+n)) z=pgf v (thinArg (a n) z)*pgf (qs n) z := by
    unfold ps v a qs
    rw [runMassFrom_cut]
    exact runMassFrom_pgf_factor _ _ _ _ _ _ hz
  have hdom : ∀ n z,z∈Set.Icc (0:ℝ) 1→pgf (ps (k+n)) z≤pgf (qs n) z := by
    intro n z hz
    rw [hfactor n hz]
    apply mul_le_of_le_one_left (pgf_nonneg _ hz)
    exact pgf_le_one _ (thinArg_mem (tailSurvival_mem rho hρ _ _) hz)
  obtain ⟨q,φ,hφ,hq⟩ := residual_mass_compactness qs (fun n=>ps (k+n)) p hlimFin hdom
  refine ⟨q,?_⟩
  apply pgf_eq_coeff
  intro z hz
  rw [pgf_convMass _ _ hz,thinMass_pgf _ _ _ hz]
  have ha : ∀ n,thinArg (a n) z∈Set.Icc (0:ℝ) 1 :=
    fun n=>thinArg_mem (tailSurvival_mem rho hρ _ _) hz
  have hb := thinArg_mem hs hz
  have halim : Tendsto (fun n=>thinArg (a n) z) atTop (𝓝 (thinArg s z)) := by
    have h := ((tendsto_const_nhds (x:=(1:ℝ))).sub hslim).add (hslim.mul_const z)
    simpa [thinArg,a] using h
  have hleft := (massL1_pgf_limit (fun n=>ps (k+n)) p hlimFin (fun _=>z) z (fun _=>hz) hz tendsto_const_nhds).comp hφ.tendsto_atTop
  have hfirst := ((pgf_continuousOn v _ hb).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨halim,Filter.Eventually.of_forall ha⟩)).comp hφ.tendsto_atTop
  have hsecond := massL1_pgf_limit (fun n=>qs (φ n)) q hq (fun _=>z) z (fun _=>hz) hz tendsto_const_nhds
  have hright := (hfirst.mul hsecond).congr' (Filter.Eventually.of_forall (fun n=>(hfactor (φ n) hz).symm))
  exact tendsto_nhds_unique hleft hright

theorem strict_nearCritical_nonzero_limit_adjacent (rho : ℕ→ℝ) (imm : ℕ→Mass) (initial p : Mass)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hlimit : ∀ j,Tendsto (fun n=>(runMassFrom initial rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n).p j) atTop (𝓝 (p.p j)))
    (hn : ∃ j : ℕ,0<j ∧ 0<p.p j) :
    ∃ h : ℕ,0<p.p h ∧ 0<p.p (h+1) := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  have hmono : Monotone (fun n=>∑ i∈range n,(1-rho i)) := by
    apply monotone_nat_of_le_succ
    intro n
    rw [Finset.sum_range_succ]
    exact le_add_of_nonneg_right (sub_nonneg.mpr (hρ n).2.le)
  rcases tendsto_atTop_of_monotone hmono with hdiv|⟨D,hD⟩
  · have hDSD := proper_INAR_limit_DSD rho imm initial p hρ' hnear hdiv hlimit
    exact ⟨0,DSD_mass_zero_pos p hDSD,DSD_nontrivial_one_pos p hDSD hn⟩
  · obtain ⟨K,hK⟩ := finite_deficit_tailSurvival_interior rho hρ D hD
    obtain ⟨j,hj,hpj⟩ := hn
    have hpos := (hlimit j).eventually (eventually_gt_nhds hpj)
    obtain ⟨N,hN⟩ := eventually_atTop.mp hpos
    let k := max K N
    obtain ⟨s,hs,hslim⟩ := hK k (Nat.le_max_left _ _)
    obtain ⟨q,hq⟩ := fixed_cut_limit_decomposition rho imm initial p hρ' hlimit k s ⟨hs.1.le,hs.2.le⟩ hslim
    have hv := thinMass_zero_one_pos (runMassFrom initial rho imm hρ' 0 k) s hs
      ⟨j,hj,hN k (Nat.le_max_right _ _)⟩
    obtain ⟨h,h0,h1⟩ := convMass_adjacent_positive _ q hv.1 hv.2
    exact ⟨h,by rw [hq]; exact h0,by rw [hq]; exact h1⟩

theorem strict_nearCritical_even_only_nonzero_impossible (rho : ℕ→ℝ) (imm : ℕ→Mass) (initial p : Mass)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hlimit : ∀ j,Tendsto (fun n=>(runMassFrom initial rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n).p j) atTop (𝓝 (p.p j)))
    (hn : ∃ j : ℕ,0<j ∧ 0<p.p j)
    (heven : ∀ j, j%2=1→p.p j=0) : False := by
  obtain ⟨h,h0,h1⟩ := strict_nearCritical_nonzero_limit_adjacent rho imm initial p hρ hnear hlimit hn
  by_cases hh : h%2=1
  · rw [heven h hh] at h0
    linarith
  · rw [heven (h+1) (by omega)] at h1
    linarith

theorem doublePoisson_odd_zero (a : ℝ) (ha : 0≤a) (j : ℕ) (hj : j%2=1) :
    (doublePoisson a ha).p j=0 := by
  unfold doublePoisson
  rw [mixMass_coeff]
  have he : ∀ k,(pointMass (2*k)).p j=0 := by
    intro k
    have hk : j≠2*k := by omega
    simp [pointMass,hk]
  simp [he]
theorem doublePoisson_not_attainable_strict_nearCritical (a : ℝ) (ha : 0<a) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1)) :
    ¬∃ imm : ℕ→Mass,∀ j,Tendsto (fun n=>(runMassFrom zeroMass rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n).p j)
      atTop (𝓝 ((doublePoisson a ha.le).p j)) := by
  rintro ⟨imm,hlimit⟩
  exact strict_nearCritical_even_only_nonzero_impossible rho imm zeroMass _ hρ hnear hlimit
    ⟨2,by norm_num,doublePoisson_two_pos a ha⟩ (doublePoisson_odd_zero a ha.le)
#print axioms doublePoisson_not_attainable_strict_nearCritical
#print axioms tailSurvival_lower_deficit
#print axioms finite_deficit_tailSurvival_interior
#print axioms thinMass_zero_one_pos
#print axioms convMass_adjacent_positive
#print axioms fixed_cut_limit_decomposition
#print axioms strict_nearCritical_nonzero_limit_adjacent
#print axioms strict_nearCritical_even_only_nonzero_impossible
end INAR
