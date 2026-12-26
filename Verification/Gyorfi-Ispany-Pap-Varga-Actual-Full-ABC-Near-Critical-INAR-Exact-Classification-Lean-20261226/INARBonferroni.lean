import INARPrefix
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
noncomputable def binomialAlternatingPartial (n m : ℕ) (s : ℝ) : ℝ :=
  ∑ i∈range m,(-1:ℝ)^i*(n.choose i:ℕ)*s^i
theorem binomialAlternatingPartial_succ (n m : ℕ) (s : ℝ) :
    binomialAlternatingPartial (n+1) (m+1) s=
      binomialAlternatingPartial n (m+1) s-s*binomialAlternatingPartial n m s := by
  unfold binomialAlternatingPartial
  rw [Finset.sum_range_succ',Finset.sum_range_succ']
  simp only [pow_zero,Nat.choose_zero_right,Nat.cast_one,mul_one]
  have he (i : ℕ) :
      (-1:ℝ)^(i+1)*((n+1).choose (i+1):ℕ)*s^(i+1)=
      (-1:ℝ)^(i+1)*(n.choose (i+1):ℕ)*s^(i+1)-s*((-1:ℝ)^i*(n.choose i:ℕ)*s^i) := by
    rw [Nat.choose_succ_succ,Nat.cast_add,pow_succ,pow_succ]
    ring
  simp_rw [he,Finset.sum_sub_distrib,←Finset.mul_sum]
  ring
theorem binomialAlternatingPartial_error (n : ℕ) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1) (m : ℕ) :
    0≤(-1:ℝ)^m*((1-s)^n-binomialAlternatingPartial n m s) := by
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => simp [binomialAlternatingPartial]
    | succ m =>
      unfold binomialAlternatingPartial
      rw [Finset.sum_range_succ']
      have hzero : (∑ i∈range m,(-1:ℝ)^(i+1)*(Nat.choose 0 (i+1):ℕ)*s^(i+1))=0 := by
        apply Finset.sum_eq_zero
        intro i _
        rw [Nat.choose_eq_zero_of_lt (by omega : 0 < i+1),Nat.cast_zero,mul_zero,zero_mul]
      simp
  | succ n ih =>
    cases m with
    | zero => simp [binomialAlternatingPartial,pow_nonneg (sub_nonneg.mpr hs.2)]
    | succ m =>
      rw [binomialAlternatingPartial_succ,pow_succ (1-s) n]
      have he : (-1:ℝ)^(m+1)*(((1-s)^n*(1-s))-
            (binomialAlternatingPartial n (m+1) s-s*binomialAlternatingPartial n m s))=
        (-1:ℝ)^(m+1)*((1-s)^n-binomialAlternatingPartial n (m+1) s)+
        s*((-1:ℝ)^m*((1-s)^n-binomialAlternatingPartial n m s)) := by
          rw [pow_succ (-1:ℝ) m]
          ring
      rw [he]
      exact add_nonneg (ih (m+1)) (mul_nonneg hs.1 (ih m))
theorem binomialFactorialAlternating_error (n l m : ℕ) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1) :
    0≤(-1:ℝ)^m*(((l.factorial:ℕ):ℝ)*binomialCoeff n s l-
      ∑ i∈range m,(-1:ℝ)^i*(n.descFactorial (l+i):ℕ)*s^(l+i)/(i.factorial:ℕ)) := by
  have hsum :
      (∑ i∈range m,(-1:ℝ)^i*(n.descFactorial (l+i):ℕ)*s^(l+i)/(i.factorial:ℕ))=
      ((n.descFactorial l:ℕ):ℝ)*s^l*binomialAlternatingPartial (n-l) m s := by
    unfold binomialAlternatingPartial
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    have he := descFactorial_split_real n l i
    rw [pow_add]
    calc
      _ = (-1:ℝ)^i*((n.descFactorial (l+i):ℝ)/(i.factorial:ℕ))*(s^l*s^i) := by ring
      _ = _ := by rw [he]; ring
  have hbin : ((l.factorial:ℕ):ℝ)*binomialCoeff n s l=
      ((n.descFactorial l:ℕ):ℝ)*s^l*(1-s)^(n-l) := by
    unfold binomialCoeff
    rw [Nat.descFactorial_eq_factorial_mul_choose]
    push_cast
    ring
  rw [hsum,hbin]
  have hh := mul_nonneg (mul_nonneg (Nat.cast_nonneg (α:=ℝ) (n.descFactorial l)) (pow_nonneg hs.1 l))
    (binomialAlternatingPartial_error (n-l) s hs m)
  convert hh using 1; ring
#print axioms binomialAlternatingPartial_error
#print axioms binomialFactorialAlternating_error

theorem thinMass_alternating_error (p : Mass) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1) (l m : ℕ)
    (hMom : ∀ i∈range m,Summable (fun n=>p.p n*(n.descFactorial (l+i):ℕ))) :
    0≤(-1:ℝ)^m*(((l.factorial:ℕ):ℝ)*(thinMass p s hs).p l-
      ∑ i∈range m,(-1:ℝ)^i*massFactorialMoment p (l+i)*s^(l+i)/(i.factorial:ℕ)) := by
  let A : ℕ→ℝ := fun n=>p.p n*binomialCoeff n s l
  let B : ℕ→ℕ→ℝ := fun i n=>p.p n*(n.descFactorial (l+i):ℕ)*(s^(l+i)*(-1:ℝ)^i/(i.factorial:ℕ))
  have hA : Summable A := Summable.of_nonneg_of_le
    (fun n=>mul_nonneg (p.nonneg _) (binomialCoeff_nonneg _ hs _))
    (fun n=>mul_le_of_le_one_right (p.nonneg _) (mass_coeff_le_one (binomialMass n s hs) l))
    p.sum_one.summable
  have hB (i : ℕ) (hi : i∈range m) : Summable (B i) := (hMom i hi).mul_right _
  have hBs : Summable (fun n=>∑ i∈range m,B i n) := by
    have hh : ∀ M : Finset ℕ,(∀ i∈M,Summable (B i))→Summable (fun n=>∑ i∈M,B i n) := by
      intro M
      induction M using Finset.induction_on with
      | empty => simp
      | insert i M hi ih =>
        intro h
        simp only [Finset.sum_insert hi]
        exact (h i (Finset.mem_insert_self _ _)).add (ih (fun k hk=>h k (Finset.mem_insert_of_mem hk)))
    exact hh _ hB
  have hAs : (∑' n,A n)=(thinMass p s hs).p l := by
    unfold thinMass A
    rw [mixMass_coeff]
    rfl
  have hBi (i : ℕ) : (∑' n,B i n)=(-1:ℝ)^i*massFactorialMoment p (l+i)*s^(l+i)/(i.factorial:ℕ) := by
    unfold B massFactorialMoment
    rw [tsum_mul_right]
    ring
  have hn (n : ℕ) : 0≤(-1:ℝ)^m*(((l.factorial:ℕ):ℝ)*A n-∑ i∈range m,B i n) := by
    have heq : (∑ i∈range m,B i n)=p.p n*(∑ i∈range m,(-1:ℝ)^i*(n.descFactorial (l+i):ℕ)*s^(l+i)/(i.factorial:ℕ)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      unfold B
      ring
    rw [heq]
    unfold A
    have h := mul_nonneg (p.nonneg n) (binomialFactorialAlternating_error n l m s hs)
    convert h using 1; ring
  have h : 0≤∑' n,(-1:ℝ)^m*(((l.factorial:ℕ):ℝ)*A n-∑ i∈range m,B i n) := tsum_nonneg hn
  rw [tsum_mul_left,(hA.mul_left _).tsum_sub hBs,tsum_mul_left,hAs,Summable.tsum_finsetSum hB] at h
  simpa only [hBi] using h
#print axioms thinMass_alternating_error

theorem truncatedAggregate_alternating_error (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (imm : ℕ→Mass) (K n l m : ℕ)
    (hMom : ∀ i∈range m,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial (l+1+i):ℕ))) :
    0≤(-1:ℝ)^m*(((l+1).factorial:ℕ)*truncatedAggregate rho hρ imm K n l-
      ∑ i∈range m,(-1:ℝ)^i*((∑' t,truncatedAggregate rho hρ imm K n t*((t+1).descFactorial (l+1+i):ℕ)))/(i.factorial:ℕ)) := by
  let a : ℕ→ℝ := fun k=>tailSurvival rho (k+1) (n-(k+1))
  let F : ℕ→ℝ := fun k=>if K≤k then (thinMass (imm k) (a k) (tailSurvival_mem rho hρ _ _)).p (l+1) else 0
  let B : ℕ→ℕ→ℝ := fun i k=>if K≤k then massFactorialMoment (imm k) (l+1+i)*(a k)^(l+1+i) else 0
  have hrow (k : ℕ) :
      0≤(-1:ℝ)^m*(((l+1).factorial:ℕ)*F k-∑ i∈range m,(-1:ℝ)^i*B i k/(i.factorial:ℕ)) := by
    by_cases hk:K≤k
    · unfold F B
      simp_rw [if_pos hk,mul_div_assoc]
      have hh := thinMass_alternating_error (imm k) (a k) (tailSurvival_mem rho hρ _ _) (l+1) m
        (fun i hi=>hMom i hi k hk)
      convert hh using 1
      congr 1
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      ring
    · simp [F,B,hk]
  have he (i : ℕ) (hi : i∈range m) :
      (∑' t,truncatedAggregate rho hρ imm K n t*((t+1).descFactorial (l+1+i):ℕ))=
      ∑ k∈range n,B i k :=
    (truncatedAggregate_factorialMoment rho hρ imm K n (l+1+i) (by omega) (hMom i hi)).2
  have hh := Finset.sum_nonneg (s:=range n) (fun k _=>hrow k)
  simp_rw [mul_sub,Finset.sum_sub_distrib,←Finset.mul_sum] at hh
  have hsum : (∑ i∈range m,(-1:ℝ)^i*((∑' t,truncatedAggregate rho hρ imm K n t*((t+1).descFactorial (l+1+i):ℕ)))/(i.factorial:ℕ))=
      ∑ k∈range n,∑ i∈range m,(-1:ℝ)^i*B i k/(i.factorial:ℕ) := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    rw [he i hi,Finset.mul_sum,Finset.sum_div]
  rw [hsum]
  have href : truncatedAggregate rho hρ imm K n l=∑ k∈range n,F k := rfl
  rw [href,mul_sub]
  exact hh
#print axioms truncatedAggregate_alternating_error

theorem fixed_cohort_nonzero_vanish (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (k l : ℕ) :
    Tendsto (fun n=>(thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1)))
      (tailSurvival_mem rho hρ _ _)).p (l+1)) atTop (𝓝 0) := by
  let a : ℕ→ℝ := fun n=>tailSurvival rho (k+1) (n-(k+1))
  let q : ℕ→Mass := fun n=>thinMass (imm k) (a n) (tailSurvival_mem rho hρ _ _)
  have ha : Tendsto a atTop (𝓝 0) := (tailSurvival_zero_limit rho hρ hdiv (k+1)).comp (tendsto_sub_atTop_nat (k+1))
  have hpgf (z : ℝ) (hz : z∈Set.Icc (0:ℝ) 1) :
      Tendsto (fun n=>pgf (q n) z) atTop (𝓝 (pgf zeroMass z)) := by
    have harg : Tendsto (fun n=>thinArg (a n) z) atTop (𝓝 1) := by
      simpa [thinArg] using ((tendsto_const_nhds (x:=(1:ℝ))).sub ha).add (ha.mul_const z)
    have hcont := (pgf_continuousOn (imm k) 1 ⟨by norm_num,le_rfl⟩).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨harg,Filter.Eventually.of_forall (fun n=>thinArg_mem (tailSurvival_mem rho hρ _ _) hz)⟩)
    rw [pgf_one] at hcont
    rw [zeroMass_pgf]
    exact hcont.congr' (Filter.Eventually.of_forall (fun n=>(thinMass_pgf _ _ _ hz).symm))
  have h := pgf_pointwise_coefficient_limit q zeroMass hpgf (l+1)
  simpa [q,a,zeroMass] using h
theorem truncatedAggregate_prefix_vanish (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1)
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (K l : ℕ) :
    Tendsto (fun n=>truncatedAggregate rho hρ imm 0 n l-truncatedAggregate rho hρ imm K n l) atTop (𝓝 0) := by
  let F : ℕ→ℕ→ℝ := fun n k=>(thinMass (imm k) (tailSurvival rho (k+1) (n-(k+1))) (tailSurvival_mem rho hρ _ _)).p (l+1)
  have h := tendsto_finset_sum (range K) (fun k _=>fixed_cohort_nonzero_vanish rho hρ hdiv imm k l)
  simp only [Finset.sum_const_zero] at h
  apply h.congr'
  filter_upwards [eventually_ge_atTop K] with n hn
  change (∑ k∈range K,F n k)=truncatedAggregate rho hρ imm 0 n l-truncatedAggregate rho hρ imm K n l
  unfold truncatedAggregate
  simp only [Nat.zero_le,if_true]
  rw [←Finset.sum_sub_distrib]
  have hsub : range K⊆range n := Finset.range_mono hn
  rw [←Finset.sum_subset hsub (fun k hkn hk=>by simp [show K≤k by simpa [Finset.mem_range] using hk])]
  apply Finset.sum_congr rfl
  intro k hk
  have hnot : ¬K≤k := by have hh:=Finset.mem_range.mp hk; omega
  simp [F,hnot]

theorem source_scaledAggregate_bound (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (l m : ℕ) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n in atTop, -ε≤(-1:ℝ)^m*(((l+1).factorial:ℕ)*truncatedAggregate rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm 0 n l-
      ∑ i∈range m,(-1:ℝ)^i*L (l+1+i)/(i.factorial:ℕ)) := by
  classical
  let J : ℕ→ℕ := fun i=>Classical.choose (hFinite (l+1+i) (by omega))
  let K := (range m).sup J
  have hMom : ∀ i∈range m,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial (l+1+i):ℕ)) := by
    intro i hi k hk
    exact Classical.choose_spec (hFinite (l+1+i) (by omega)) k ((Finset.le_sup hi).trans hk)
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  let A : ℕ→ℕ→ℝ := fun K n=>truncatedAggregate rho hρ' imm K n l
  let B : ℕ→ℝ := fun n=>∑ i∈range m,(-1:ℝ)^i*((∑' t,truncatedAggregate rho hρ' imm K n t*((t+1).descFactorial (l+1+i):ℕ)))/(i.factorial:ℕ)
  let C : ℝ := ∑ i∈range m,(-1:ℝ)^i*L (l+1+i)/(i.factorial:ℕ)
  have hA : Tendsto (fun n=>A 0 n-A K n) atTop (𝓝 0) :=
    truncatedAggregate_prefix_vanish rho hρ' hdiv imm K l
  have hB : Tendsto B atTop (𝓝 C) := by
    apply tendsto_finset_sum
    intro i hi
    exact ((truncatedAggregate_factorial_limit rho hρ hnear hdiv imm K (l+1+i) (by omega) (L (l+1+i)) (hMom i hi) (hNorm _ (by omega))).const_mul ((-1:ℝ)^i)).div_const _
  have hErr : Tendsto (fun n=>(-1:ℝ)^m*(((l+1).factorial:ℕ)*(A 0 n-A K n)+(B n-C))) atTop (𝓝 0) := by
    have h := ((hA.const_mul ((l+1).factorial:ℝ)).add (hB.sub (tendsto_const_nhds (x:=C)))).const_mul ((-1:ℝ)^m)
    simpa using h
  have hgood := hErr.eventually (eventually_ge_nhds (by linarith : -ε<(0:ℝ)))
  filter_upwards [hgood] with n hn
  have hh := truncatedAggregate_alternating_error rho hρ' imm K n l m hMom
  change 0≤(-1:ℝ)^m*(((l+1).factorial:ℕ)*A K n-B n) at hh
  change -ε≤(-1:ℝ)^m*(((l+1).factorial:ℕ)*A 0 n-C)
  nlinarith

noncomputable def sourceInvertedRate (L : ℕ→ℝ) (l : ℕ) : ℝ :=
  (∑' i,(-1:ℝ)^i*L (l+1+i)/(i.factorial:ℕ))/((l+1).factorial:ℕ)
theorem source_aggregate_pointwise_limit (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (hAlt : ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) (l K : ℕ) :
    Tendsto (fun n=>truncatedAggregate rho (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) imm K n l) atTop (𝓝 (sourceInvertedRate L l)) := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  let A : ℕ→ℕ→ℝ := fun K n=>truncatedAggregate rho hρ' imm K n l
  let C : ℕ→ℝ := fun m=>∑ i∈range m,(-1:ℝ)^i*L (l+1+i)/(i.factorial:ℕ)
  let V : ℝ := ∑' i,(-1:ℝ)^i*L (l+1+i)/(i.factorial:ℕ)
  let D : ℝ := ((l+1).factorial:ℕ)
  have hD : 0<D := by unfold D; positivity
  have hC : Tendsto C atTop (𝓝 V) := (hAlt (l+1) (by omega)).hasSum.tendsto_sum_nat
  have hScale : Tendsto (fun n=>D*A 0 n) atTop (𝓝 V) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp hC (ε/4) (by positivity)
    let m0 := 2*N
    let m1 := 2*N+1
    have h0 := hN m0 (by unfold m0; omega)
    have h1 := hN m1 (by unfold m1; omega)
    rw [Real.dist_eq,abs_lt] at h0 h1
    have hh0 := source_scaledAggregate_bound rho hρ hnear hdiv imm L hFinite hNorm l m0 (ε/4) (by positivity)
    have hh1 := source_scaledAggregate_bound rho hρ hnear hdiv imm L hFinite hNorm l m1 (ε/4) (by positivity)
    filter_upwards [hh0,hh1] with n hn0 hn1
    change -(ε/4)≤(-1:ℝ)^m0*(D*A 0 n-C m0) at hn0
    change -(ε/4)≤(-1:ℝ)^m1*(D*A 0 n-C m1) at hn1
    have hm0 : (-1:ℝ)^m0=1 := by unfold m0; rw [pow_mul]; norm_num
    have hm1 : (-1:ℝ)^m1= -1 := by unfold m1; rw [pow_succ,pow_mul]; norm_num
    rw [hm0,one_mul] at hn0
    rw [hm1,neg_one_mul] at hn1
    rw [Real.dist_eq,abs_lt]
    constructor <;> linarith [h0.1,h0.2,h1.1,h1.2]
  have hA0 : Tendsto (A 0) atTop (𝓝 (V/D)) := by
    apply (hScale.div_const D).congr'
    exact Filter.Eventually.of_forall (fun n=>by change D*A 0 n/D=A 0 n; field_simp [hD.ne'])
  have hdiff := truncatedAggregate_prefix_vanish rho hρ' hdiv imm K l
  have hfinal := hA0.sub hdiff
  rw [sub_zero] at hfinal
  apply hfinal.congr'
  exact Filter.Eventually.of_forall (fun n=>by change A 0 n-(A 0 n-A K n)=A K n; ring)
#print axioms fixed_cohort_nonzero_vanish
#print axioms truncatedAggregate_prefix_vanish
#print axioms source_aggregate_pointwise_limit

theorem source_inverted_rates_allMoments (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop)
    (imm : ℕ→Mass) (L : ℕ→ℝ)
    (hFinite : ∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ)))
    (hNorm : ∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j)))
    (hAlt : ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) :
    Levy (sourceInvertedRate L) ∧ AllWeightedExponentialMoments (sourceInvertedRate L) ∧
      ∀ j : ℕ,0<j→levyFactorialMoment (sourceInvertedRate L) j=L j := by
  let mu := sourceInvertedRate L
  have hmu0 (l : ℕ) : 0 ≤ mu l :=
    ge_of_tendsto (source_aggregate_pointwise_limit rho hρ hnear hdiv imm L hFinite hNorm hAlt l 0)
      (Filter.Eventually.of_forall (fun n=>truncatedAggregate_nonneg rho _ imm _ _ _))
  have hmom (j : ℕ) (hj : 0<j) :
      Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)) ∧ levyFactorialMoment mu j=L j := by
    obtain ⟨K,hK⟩ := hFinite j hj
    obtain ⟨K1,hK1⟩ := hFinite (j+1) (by omega)
    exact truncatedAggregate_limit_identifies_moment rho hρ hnear hdiv imm (max K K1) j hj (L j) (L (j+1)) mu hmu0
      (fun k hk=>hK k ((le_max_left _ _).trans hk)) (fun k hk=>hK1 k ((le_max_right _ _).trans hk))
      (hNorm j hj) (hNorm (j+1) (by omega))
      (fun l=>source_aggregate_pointwise_limit rho hρ hnear hdiv imm L hFinite hNorm hAlt l (max K K1))
  have hmuS : Summable mu := by
    apply Summable.of_nonneg_of_le hmu0 _ (hmom 1 (by norm_num)).1
    intro k
    rw [Nat.descFactorial_one]
    have h1 : (1:ℝ)≤((k+1:ℕ):ℝ) := by exact_mod_cast (by omega : 1≤k+1)
    simpa using mul_le_mul_of_nonneg_left h1 (hmu0 k)
  have hAll : AllLevyFactorialMoments mu := by
    intro j
    by_cases hj:j=0
    · simpa [hj] using hmuS
    · exact (hmom j (Nat.pos_of_ne_zero hj)).1
  have hAlt' (j : ℕ) (hj : 0<j) :
      Summable (fun i=>(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ)) := by
    have he (i : ℕ) : levyFactorialMoment mu (j+i)=L (j+i) := (hmom _ (by omega)).2
    simp_rw [he]
    exact hAlt j hj
  exact ⟨⟨hmu0,hmuS⟩,(source_allOrderSeries_iff_exponential mu hmu0).mp ⟨hAll,hAlt'⟩,fun j hj=>(hmom j hj).2⟩
#print axioms source_inverted_rates_allMoments
end INAR
