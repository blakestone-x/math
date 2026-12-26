import INARConverse
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
theorem DSD_nontrivial_one_pos (p : Mass) (hDSD : DSD p)
    (hn : ∃ j : ℕ,0<j ∧ 0<p.p j) : 0<p.p 1 := by
  obtain ⟨j,hj,hpj⟩ := hn
  let s : ℝ := 1/2
  have hs : s∈Set.Ioo (0:ℝ) 1 := by norm_num [s]
  obtain ⟨q,hq⟩ := hDSD s hs
  let v : Mass := thinMass p s ⟨hs.1.le,hs.2.le⟩
  have heq : ∀ k,(convMass v q).p k=p.p k := by
    intro k
    apply pgf_eq_coeff
    intro z hz
    rw [pgf_convMass _ _ hz]
    unfold v
    rw [thinMass_pgf _ _ _ hz,←hq z hz]
  have hvcoeff : 0<v.p 1 := by
    unfold v thinMass
    rw [mixMass_coeff]
    have hpos : 0<(binomialMass j s ⟨hs.1.le,hs.2.le⟩).p 1 := by
      change 0<binomialCoeff j s 1
      unfold binomialCoeff
      rw [Nat.choose_one_right]
      positivity
    have hh : Summable (fun i=>p.p i*(binomialMass i s ⟨hs.1.le,hs.2.le⟩).p 1) :=
      Summable.of_nonneg_of_le (fun i=>mul_nonneg (p.nonneg i) ((binomialMass i s ⟨hs.1.le,hs.2.le⟩).nonneg _))
        (fun i=>mul_le_of_le_one_right (p.nonneg i) (mass_coeff_le_one _ _)) p.sum_one.summable
    exact (mul_pos hpj hpos).trans_le (hh.le_tsum j (fun i _=>mul_nonneg (p.nonneg i) ((binomialMass i s ⟨hs.1.le,hs.2.le⟩).nonneg _)))
  have hp0 := DSD_mass_zero_pos p hDSD
  have hq0 : 0<q.p 0 := by
    have hh := heq 0
    rw [←pgf_zero (convMass v q),pgf_convMass _ _ (by norm_num : (0:ℝ)∈Set.Icc 0 1),pgf_zero,pgf_zero] at hh
    by_contra! h
    have hqzero : q.p 0=0 := le_antisymm h (q.nonneg 0)
    rw [hqzero,mul_zero] at hh
    linarith
  rw [←heq 1,convMass_coeff]
  have hh := Finset.single_le_sum (f:=fun ij : ℕ×ℕ=>v.p ij.1*q.p ij.2)
    (fun ij _=>mul_nonneg (v.nonneg _) (q.nonneg _)) (a:=(1,0))
    (by simp [Finset.mem_antidiagonal] : (1,0)∈Finset.antidiagonal 1)
  exact (mul_pos hvcoeff hq0).trans_le hh
noncomputable def pointMass (k : ℕ) : Mass :=
  ⟨fun n=>if n=k then 1 else 0,fun n=>by by_cases h:n=k <;> simp [h],by exact hasSum_ite_eq k 1⟩
theorem pointMass_pgf (k : ℕ) (z : ℝ) : pgf (pointMass k) z=z^k := by
  unfold pgf pointMass
  rw [tsum_eq_single k]
  · simp
  · intro n hn; simp [hn]
noncomputable def doublePoisson (a : ℝ) (ha : 0≤a) : Mass :=
  mixMass (poissonMass a ha) (fun j=>pointMass (2*j))
theorem doublePoisson_pgf (a : ℝ) (ha : 0≤a) {z : ℝ} (hz : z∈Set.Icc (0:ℝ) 1) :
    pgf (doublePoisson a ha) z=Real.exp (a*(z^2-1)) := by
  unfold doublePoisson
  rw [pgf_mixMass _ _ hz]
  simp_rw [pointMass_pgf,pow_mul]
  change pgf (poissonMass a ha) (z^2)=_
  exact poissonMass_pgf _ _ _
theorem doublePoisson_one_zero (a : ℝ) (ha : 0≤a) : (doublePoisson a ha).p 1=0 := by
  unfold doublePoisson
  rw [mixMass_coeff]
  have he : ∀ j,(pointMass (2*j)).p 1=0 := by
    intro j
    have h : 1≠2*j := by omega
    simp [pointMass,h]
  simp [he]
theorem doublePoisson_two_pos (a : ℝ) (ha : 0<a) :
    0<(doublePoisson a ha.le).p 2 := by
  unfold doublePoisson
  rw [mixMass_coeff]
  have hf : Summable (fun j=>(poissonMass a ha.le).p j*(pointMass (2*j)).p 2) :=
    Summable.of_nonneg_of_le (fun j=>mul_nonneg ((poissonMass a ha.le).nonneg j) ((pointMass _).nonneg 2))
      (fun j=>mul_le_of_le_one_right ((poissonMass a ha.le).nonneg j) (mass_coeff_le_one _ _))
      (poissonMass a ha.le).sum_one.summable
  have hh := hf.le_tsum 1 (fun j _=>mul_nonneg ((poissonMass a ha.le).nonneg j) ((pointMass _).nonneg _))
  have hpos : 0<(poissonMass a ha.le).p 1*(pointMass (2*1)).p 2 := by
    change 0<(Real.exp (-a)*(a^1/(Nat.factorial 1:ℝ)))*(if (2:ℕ)=2*1 then 1 else 0)
    simp [ha,Real.exp_pos]
  exact hpos.trans_le hh
theorem doublePoisson_not_DSD (a : ℝ) (ha : 0<a) : ¬DSD (doublePoisson a ha.le) := by
  intro h
  have hh := DSD_nontrivial_one_pos _ h ⟨2,by norm_num,doublePoisson_two_pos a ha⟩
  rw [doublePoisson_one_zero] at hh
  exact (lt_irrefl 0) hh
theorem doublePoisson_not_attainable (a : ℝ) (ha : 0<a) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ j∈range n,(1-rho j)) atTop atTop) :
    ¬∃ imm : ℕ→Mass,∀ j,Tendsto (fun n=>(runMassFrom zeroMass rho imm hρ 0 n).p j)
      atTop (𝓝 ((doublePoisson a ha.le).p j)) := by
  rw [exact_attainable_DSD_iff _ _ hρ hnear hdiv]
  exact doublePoisson_not_DSD a ha
#print axioms DSD_nontrivial_one_pos
#print axioms doublePoisson_pgf
#print axioms doublePoisson_not_DSD
#print axioms doublePoisson_not_attainable
end INAR
