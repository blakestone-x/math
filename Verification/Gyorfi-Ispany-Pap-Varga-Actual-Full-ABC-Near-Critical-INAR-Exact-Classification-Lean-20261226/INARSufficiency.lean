import INARPrefix
import INARArrayLimit
open Filter Set Finset
open scoped BigOperators Topology
namespace INAR
noncomputable def massRawMoment (p : Mass) (j : ℕ) : ℝ := ∑' k,p.p k*(k:ℝ)^j
theorem nonneg_pow_add_bound (a b : ℝ) (ha : 0≤a) (hb : 0≤b) (j : ℕ) :
    (a+b)^j≤(2:ℝ)^j*(a^j+b^j) := by
  by_cases h:a≤b
  · calc
      _ ≤ (2*b)^j := pow_le_pow_left₀ (add_nonneg ha hb) (by linarith) _
      _ = 2^j*b^j := mul_pow _ _ _
      _ ≤ _ := mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (pow_nonneg ha _)) (by positivity)
  · calc
      _ ≤ (2*a)^j := pow_le_pow_left₀ (add_nonneg ha hb) (by linarith [le_of_not_ge h]) _
      _ = 2^j*a^j := mul_pow _ _ _
      _ ≤ _ := mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (pow_nonneg hb _)) (by positivity)
theorem convMass_rawMoment_bound (p q : Mass) (j : ℕ)
    (hp : Summable (fun k=>p.p k*(k:ℝ)^j)) (hq : Summable (fun k=>q.p k*(k:ℝ)^j)) :
    Summable (fun k=>(convMass p q).p k*(k:ℝ)^j) ∧
      massRawMoment (convMass p q) j≤(2:ℝ)^j*(massRawMoment p j+massRawMoment q j) := by
  let f : ℕ→ℝ := fun k=>p.p k*(k:ℝ)^j
  let g : ℕ→ℝ := fun k=>q.p k*(k:ℝ)^j
  let A : ℕ→ℝ := fun n=>∑ ab∈Finset.antidiagonal n,f ab.1*q.p ab.2
  let B : ℕ→ℝ := fun n=>∑ ab∈Finset.antidiagonal n,p.p ab.1*g ab.2
  have hf (k : ℕ) : 0≤f k := mul_nonneg (p.nonneg _) (pow_nonneg (Nat.cast_nonneg _) _)
  have hg (k : ℕ) : 0≤g k := mul_nonneg (q.nonneg _) (pow_nonneg (Nat.cast_nonneg _) _)
  have hfS : Summable (fun k=>‖f k‖) := by simpa [Real.norm_eq_abs,abs_of_nonneg,hf] using hp
  have hgS : Summable (fun k=>‖g k‖) := by simpa [Real.norm_eq_abs,abs_of_nonneg,hg] using hq
  have hAS : Summable A := summable_sum_mul_antidiagonal_of_summable_norm' hfS hp (summable_mass_abs q) q.sum_one.summable
  have hBS : Summable B := summable_sum_mul_antidiagonal_of_summable_norm' (summable_mass_abs p) p.sum_one.summable hgS hq
  have hAs : (∑' n,A n)=massRawMoment p j := by
    have h := tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hfS (summable_mass_abs q)
    rw [q.sum_one.tsum_eq,mul_one] at h
    exact h.symm
  have hBs : (∑' n,B n)=massRawMoment q j := by
    have h := tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm (summable_mass_abs p) hgS
    rw [p.sum_one.tsum_eq,one_mul] at h
    exact h.symm
  have hBound (n : ℕ) : (convMass p q).p n*(n:ℝ)^j≤2^j*(A n+B n) := by
    rw [convMass_coeff,Finset.sum_mul]
    unfold A B
    rw [←Finset.sum_add_distrib,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro ab hab
    have hh := Finset.mem_antidiagonal.mp hab
    have he : (n:ℝ)=(ab.1:ℝ)+(ab.2:ℝ) := by exact_mod_cast hh.symm
    rw [he]
    unfold f g
    calc
      _ ≤ p.p ab.1*q.p ab.2*(2^j*((ab.1:ℝ)^j+(ab.2:ℝ)^j)) :=
        mul_le_mul_of_nonneg_left (nonneg_pow_add_bound _ _ (Nat.cast_nonneg _) (Nat.cast_nonneg _) j)
          (mul_nonneg (p.nonneg _) (q.nonneg _))
      _ = _ := by ring
  have hS := Summable.of_nonneg_of_le (fun n=>mul_nonneg ((convMass p q).nonneg _) (pow_nonneg (Nat.cast_nonneg _) _)) hBound ((hAS.add hBS).mul_left (2^j))
  refine ⟨hS,?_⟩
  unfold massRawMoment at *
  have hh := Summable.tsum_le_tsum hBound hS ((hAS.add hBS).mul_left (2^j))
  rw [tsum_mul_left,hAS.tsum_add hBS,hAs,hBs] at hh
  exact hh
theorem powerMass_rawMoment_bound (p : Mass) (j n : ℕ) (hj : 0<j)
    (hp : Summable (fun k=>p.p k*(k:ℝ)^j)) :
    Summable (fun k=>(powerMass p n).p k*(k:ℝ)^j) ∧
      massRawMoment (powerMass p n) j≤((2:ℝ)^(j+1))^n*massRawMoment p j := by
  have hM0 : 0 ≤ massRawMoment p j := tsum_nonneg (fun k=>mul_nonneg (p.nonneg _) (pow_nonneg (Nat.cast_nonneg _) _))
  induction n with
  | zero =>
    have he (k : ℕ) : zeroMass.p k*(k:ℝ)^j=0 := by
      by_cases hk:k=0
      · simp [hk,zero_pow (Nat.ne_of_gt hj)]
      · simp [zeroMass,hk]
    change Summable (fun k=>zeroMass.p k*(k:ℝ)^j) ∧ massRawMoment zeroMass j≤((2:ℝ)^(j+1))^0*massRawMoment p j
    constructor
    · simp only [he,summable_zero]
    · unfold massRawMoment
      simp only [he,tsum_zero,pow_zero,one_mul]
      exact hM0
  | succ n ih =>
    rw [powerMass]
    obtain ⟨hS,hBound⟩ := convMass_rawMoment_bound p (powerMass p n) j hp ih.1
    refine ⟨hS,hBound.trans ?_⟩
    have hA : (1:ℝ)≤2^(j+1) := one_le_pow₀ (by norm_num)
    have hAn : (1:ℝ)≤((2:ℝ)^(j+1))^n := one_le_pow₀ hA
    have hh : massRawMoment p j≤((2:ℝ)^(j+1))^n*massRawMoment p j := by
      simpa using mul_le_mul_of_nonneg_right hAn hM0
    calc
      _ ≤ 2^j*(2*(((2:ℝ)^(j+1))^n*massRawMoment p j)) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        linarith [ih.2,hh]
      _ = _ := by rw [pow_succ ((2:ℝ)^(j+1)) n,pow_succ (2:ℝ) j]; ring
#print axioms convMass_rawMoment_bound
#print axioms powerMass_rawMoment_bound

noncomputable def levyRawMoment (mu : ℕ→ℝ) (j : ℕ) : ℝ :=
  ∑' k,mu k*((k+1:ℕ):ℝ)^j
theorem massFactorialMoment_le_raw (p : Mass) (j : ℕ)
    (h : Summable (fun k=>p.p k*(k:ℝ)^j)) :
    Summable (fun k=>p.p k*(k.descFactorial j:ℕ)) ∧ massFactorialMoment p j ≤ massRawMoment p j := by
  have he (k : ℕ) : p.p k*(k.descFactorial j:ℕ)≤p.p k*(k:ℝ)^j :=
    mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.descFactorial_le_pow k j) (p.nonneg _)
  have hs := Summable.of_nonneg_of_le (fun k=>mul_nonneg (p.nonneg _) (Nat.cast_nonneg _)) he h
  exact ⟨hs,Summable.tsum_le_tsum he hs h⟩
theorem jumpMass_rawMoment (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) (j : ℕ)
    (hs : Summable (fun k=>mu k*((k+1:ℕ):ℝ)^j)) :
    Summable (fun k=>(jumpMass mu hm hp).p k*(k:ℝ)^j) ∧
      massRawMoment (jumpMass mu hm hp) j=levyRawMoment mu j/totalRate mu := by
  have hS : Summable (fun k=>(jumpMass mu hm hp).p k*(k:ℝ)^j) := by
    apply (summable_nat_add_iff 1).mp
    simp_rw [jumpMass_coeff,div_mul_eq_mul_div]
    exact hs.div_const _
  refine ⟨hS,?_⟩
  have h := hS.tsum_eq_zero_add
  rw [jumpMass_zero,zero_mul,zero_add] at h
  unfold massRawMoment levyRawMoment
  rw [h]
  simp_rw [jumpMass_coeff,div_mul_eq_mul_div,tsum_div_const]
theorem jumpMass_factorialMoment (mu : ℕ→ℝ) (hm : Levy mu) (hp : 0<totalRate mu) (j : ℕ)
    (hs : Summable (fun k=>mu k*((k+1).descFactorial j:ℕ))) :
    Summable (fun k=>(jumpMass mu hm hp).p k*(k.descFactorial j:ℕ)) ∧
      massFactorialMoment (jumpMass mu hm hp) j=levyFactorialMoment mu j/totalRate mu := by
  have hS : Summable (fun k=>(jumpMass mu hm hp).p k*(k.descFactorial j:ℕ)) := by
    apply (summable_nat_add_iff 1).mp
    simp_rw [jumpMass_coeff,div_mul_eq_mul_div]
    exact hs.div_const _
  refine ⟨hS,?_⟩
  have h := hS.tsum_eq_zero_add
  rw [jumpMass_zero,zero_mul,zero_add] at h
  unfold massFactorialMoment levyFactorialMoment
  rw [h]
  simp_rw [jumpMass_coeff,div_mul_eq_mul_div,tsum_div_const]
theorem mixMass_factorialMoment (p : Mass) (q : ℕ→Mass) (j : ℕ)
    (hMom : ∀ n,Summable (fun k=>(q n).p k*(k.descFactorial j:ℕ)))
    (hWeighted : Summable (fun n=>p.p n*massFactorialMoment (q n) j)) :
    Summable (fun k=>(mixMass p q).p k*(k.descFactorial j:ℕ)) ∧
      massFactorialMoment (mixMass p q) j=∑' n,p.p n*massFactorialMoment (q n) j := by
  let f : ℕ→ℕ→ℝ := fun n k=>p.p n*((q n).p k*(k.descFactorial j:ℕ))
  have hf0 (n k : ℕ) : 0≤f n k := mul_nonneg (p.nonneg _) (mul_nonneg ((q n).nonneg _) (Nat.cast_nonneg _))
  have hrow (n : ℕ) : Summable (f n) := (hMom n).mul_left _
  have hrowEq (n : ℕ) : (∑' k,f n k)=p.p n*massFactorialMoment (q n) j := by unfold f massFactorialMoment; rw [tsum_mul_left]
  have hcolEq (k : ℕ) : (∑' n,f n k)=(mixMass p q).p k*(k.descFactorial j:ℕ) := by
    unfold f
    simp_rw [←mul_assoc]
    rw [mixMass_coeff,tsum_mul_right]
  have hp := summable_nonneg_prod f hf0 hrow (by simpa [hrowEq] using hWeighted)
  have hcol : Summable (fun k=>∑' n,f n k) := hp.prod_symm.prod
  simp_rw [hcolEq] at hcol
  refine ⟨hcol,?_⟩
  have hh := hp.tsum_comm
  simpa [hrowEq,hcolEq,massFactorialMoment] using hh
theorem powerMass_one_factorialMoment (p : Mass) (j : ℕ) :
    massFactorialMoment (powerMass p 1) j=massFactorialMoment p j := by
  have he : ∀ k,(powerMass p 1).p k=p.p k :=
    fun k=>pgf_eq_coeff _ _ (fun z hz=>by rw [pgf_powerMass p 1 hz,pow_one]) k
  unfold massFactorialMoment
  simp_rw [he]
theorem powerMass_zero_factorialMoment (p : Mass) (j : ℕ) (hj : 0<j) :
    massFactorialMoment (powerMass p 0) j=0 := by
  unfold massFactorialMoment powerMass
  have he (k : ℕ) : zeroMass.p k*(k.descFactorial j:ℕ)=0 := by
    by_cases hk:k=0
    · simp [hk,Nat.descFactorial_eq_zero_iff_lt.mpr hj]
    · simp [zeroMass,hk]
  simp [he]
theorem compoundMass_factorial_error (mu : ℕ→ℝ) (hm : Levy mu) (j : ℕ) (hj : 0<j)
    (hs : Summable (fun k=>mu k*((k+1:ℕ):ℝ)^j)) :
    Summable (fun k=>(compoundMass mu hm).p k*(k.descFactorial j:ℕ)) ∧
      0 ≤ massFactorialMoment (compoundMass mu hm) j-Real.exp (-totalRate mu)*levyFactorialMoment mu j ∧
      massFactorialMoment (compoundMass mu hm) j-Real.exp (-totalRate mu)*levyFactorialMoment mu j ≤
        levyRawMoment mu j*totalRate mu*((2:ℝ)^(j+1))^2*Real.exp (totalRate mu*((2:ℝ)^(j+1))) := by
  let r := totalRate mu
  let A : ℝ := 2^(j+1)
  have hr0 : 0≤r := tsum_nonneg hm.1
  have hA : 0<A := by unfold A; positivity
  have hT : 0 ≤ levyRawMoment mu j := tsum_nonneg (fun k=>mul_nonneg (hm.1 _) (pow_nonneg (Nat.cast_nonneg _) _))
  have hsF : Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)) :=
    Summable.of_nonneg_of_le (fun k=>mul_nonneg (hm.1 _) (Nat.cast_nonneg _))
      (fun k=>mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.descFactorial_le_pow (k+1) j) (hm.1 _)) hs
  by_cases hr : 0<r
  · let q := jumpMass mu hm hr
    have hq := jumpMass_rawMoment mu hm hr j hs
    have hqF := jumpMass_factorialMoment mu hm hr j hsF
    have hp (n : ℕ) := powerMass_rawMoment_bound q j n hj hq.1
    have hpf (n : ℕ) := massFactorialMoment_le_raw (powerMass q n) j (hp n).1
    have hBound (n : ℕ) : massFactorialMoment (powerMass q n) j≤A^n*(levyRawMoment mu j/r) := by
      have hqR : massRawMoment q j=levyRawMoment mu j/r := hq.2
      exact (hpf n).2.trans ((hp n).2.trans_eq (by rw [hqR]))
    let w : ℕ→ℝ := fun n=>(poissonMass r hr.le).p n*massFactorialMoment (powerMass q n) j
    let u : ℕ→ℝ := fun n=>Real.exp (-r)*(r*A)^n/(n.factorial:ℕ)*(levyRawMoment mu j/r)
    have hw0 (n : ℕ) : 0≤w n := mul_nonneg ((poissonMass r hr.le).nonneg _) (tsum_nonneg (fun k=>mul_nonneg ((powerMass q n).nonneg _) (Nat.cast_nonneg _)))
    have hwu (n : ℕ) : w n≤u n := by
      calc
        _ ≤ (poissonMass r hr.le).p n*(A^n*(levyRawMoment mu j/r)) := mul_le_mul_of_nonneg_left (hBound n) ((poissonMass r hr.le).nonneg n)
        _ = _ := by
          change (Real.exp (-r)*(r^n/(n.factorial:ℕ)))*(A^n*(levyRawMoment mu j/r))=Real.exp (-r)*(r*A)^n/(n.factorial:ℕ)*(levyRawMoment mu j/r)
          rw [mul_pow]
          ring
    have huS : Summable u := by
      have h := ((NormedSpace.expSeries_div_hasSum_exp (r*A)).summable.mul_left (Real.exp (-r))).mul_right (levyRawMoment mu j/r)
      convert h using 1
      funext n
      unfold u
      ring
    have hwS := Summable.of_nonneg_of_le hw0 hwu huS
    have hmix := mixMass_factorialMoment (poissonMass r hr.le) (powerMass q) j (fun n=>(hpf n).1) hwS
    have hcp : compoundMass mu hm=mixMass (poissonMass r hr.le) (powerMass q) := by
      unfold compoundMass r q
      rw [dif_pos hr]
    refine ⟨by simpa only [hcp] using hmix.1,?_⟩
    rw [hcp,hmix.2]
    change 0≤(∑' n,w n)-Real.exp (-r)*levyFactorialMoment mu j ∧
      (∑' n,w n)-Real.exp (-r)*levyFactorialMoment mu j≤levyRawMoment mu j*r*A^2*Real.exp (r*A)
    have hwzero : w 0=0 := by unfold w; rw [powerMass_zero_factorialMoment _ _ hj,mul_zero]
    have hwone : w 1=Real.exp (-r)*levyFactorialMoment mu j := by
      unfold w
      rw [powerMass_one_factorialMoment]
      change (Real.exp (-r)*(r^1/(Nat.factorial 1:ℝ)))*massFactorialMoment q j=_
      have hqF' : massFactorialMoment q j=levyFactorialMoment mu j/r := hqF.2
      rw [hqF']
      norm_num <;> field_simp [hr.ne'] <;> ring
    have hsplit := hwS.sum_add_tsum_nat_add 2
    rw [Finset.sum_range_succ,Finset.sum_range_one,hwzero,zero_add,hwone] at hsplit
    have htail0 : 0≤∑' n,w (n+2) := tsum_nonneg (fun _=>hw0 _)
    have htail : (∑' n,w (n+2)) ≤ levyRawMoment mu j*r*A^2*Real.exp (r*A) := by
      have hvS : Summable (fun n=>levyRawMoment mu j*r*A^2*((r*A)^n/(n.factorial:ℕ))) :=
        (NormedSpace.expSeries_div_hasSum_exp (r*A)).summable.mul_left _
      calc
        _ ≤ ∑' n,levyRawMoment mu j*r*A^2*((r*A)^n/(n.factorial:ℕ)) := by
          apply Summable.tsum_le_tsum _ ((summable_nat_add_iff 2).mpr hwS) hvS
          intro n
          apply (hwu (n+2)).trans
          unfold u
          have hfac : (n.factorial:ℝ)≤((n+2).factorial:ℕ) := by exact_mod_cast Nat.factorial_le (by omega : n≤n+2)
          have hd : (0:ℝ)<(n.factorial:ℕ) := by positivity
          have hE : Real.exp (-r)≤1 := Real.exp_le_one_iff.mpr (by linarith)
          calc
            _ ≤ (r*A)^(n+2)/((n+2).factorial:ℕ)*(levyRawMoment mu j/r) := by
              apply mul_le_mul_of_nonneg_right _ (div_nonneg hT hr.le)
              apply div_le_div_of_nonneg_right _ (by positivity)
              exact mul_le_of_le_one_left (by positivity) hE
            _ ≤ (r*A)^(n+2)/(n.factorial:ℕ)*(levyRawMoment mu j/r) :=
              mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_left (by positivity) hd hfac) (div_nonneg hT hr.le)
            _ = _ := by rw [pow_add,mul_pow]; field_simp [hr.ne'] <;> ring
        _ = _ := by rw [tsum_mul_left,(NormedSpace.expSeries_div_hasSum_exp (r*A)).tsum_eq,←Real.exp_eq_exp_ℝ]
    have he : (∑' n,w n)-Real.exp (-r)*levyFactorialMoment mu j=∑' n,w (n+2) := by linarith
    rw [he]
    exact ⟨htail0,htail⟩
  · have hrzero : r=0 := le_antisymm (le_of_not_gt hr) hr0
    have he (k : ℕ) : mu k=0 := by
      have hh := hm.2.le_tsum k (fun i _=>hm.1 i)
      change mu k≤r at hh
      rw [hrzero] at hh
      exact le_antisymm hh (hm.1 _)
    have hcp : compoundMass mu hm=zeroMass := by unfold compoundMass; exact dif_neg hr
    rw [hcp]
    have hzero (k : ℕ) : zeroMass.p k*(k.descFactorial j:ℕ)=0 := by
      by_cases hk:k=0
      · simp [hk,Nat.descFactorial_eq_zero_iff_lt.mpr hj]
      · simp [zeroMass,hk]
    refine ⟨by simp [hzero],?_⟩
    simp [massFactorialMoment,levyFactorialMoment,levyRawMoment,hzero,he]
#print axioms mixMass_factorialMoment
#print axioms compoundMass_factorial_error

theorem descFactorial_raw_bound (n j : ℕ) (hn : 0<n) :
    (n:ℝ)^j≤(2:ℝ)^j*(n.descFactorial j:ℕ)+((2*j:ℕ):ℝ)^j*n := by
  by_cases h:2*j≤n
  · have hd : ((n-j:ℕ):ℝ)^j≤(n.descFactorial j:ℕ) := by exact_mod_cast descFactorial_lower n j
    have hnj : (n:ℝ)≤2*((n-j:ℕ):ℝ) := by exact_mod_cast (by omega : n≤2*(n-j))
    have hp := pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℝ) n) hnj j
    rw [mul_pow] at hp
    exact (hp.trans (mul_le_mul_of_nonneg_left hd (by positivity))).trans (le_add_of_nonneg_right (by positivity))
  · have hp : (n:ℝ)^j≤((2*j:ℕ):ℝ)^j :=
      pow_le_pow_left₀ (Nat.cast_nonneg _) (by exact_mod_cast (by omega : n≤2*j)) _
    have hn' : (1:ℝ)≤n := by exact_mod_cast (by omega : 1≤n)
    have hh : ((2*j:ℕ):ℝ)^j ≤ ((2*j:ℕ):ℝ)^j*n := by simpa using mul_le_mul_of_nonneg_left hn' (show 0≤((2*j:ℕ):ℝ)^j by positivity)
    exact hp.trans (hh.trans (le_add_of_nonneg_left (by positivity)))
theorem levyRawMoment_bound_by_factorial (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k) (j : ℕ)
    (hj : Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)))
    (h1 : Summable (fun k=>mu k*((k+1).descFactorial 1:ℕ))) :
    Summable (fun k=>mu k*((k+1:ℕ):ℝ)^j) ∧
      levyRawMoment mu j≤(2:ℝ)^j*levyFactorialMoment mu j+((2*j:ℕ):ℝ)^j*levyFactorialMoment mu 1 := by
  have he (k : ℕ) : mu k*((k+1:ℕ):ℝ)^j≤
      (2:ℝ)^j*(mu k*((k+1).descFactorial j:ℕ))+((2*j:ℕ):ℝ)^j*(mu k*((k+1).descFactorial 1:ℕ)) := by
    rw [Nat.descFactorial_one]
    have hh := mul_le_mul_of_nonneg_left (descFactorial_raw_bound (k+1) j (by omega)) (hmu k)
    convert hh using 1 <;> ring
  have hu := (hj.mul_left ((2:ℝ)^j)).add (h1.mul_left (((2*j:ℕ):ℝ)^j))
  have hs := Summable.of_nonneg_of_le (fun k=>mul_nonneg (hmu _) (by positivity)) he hu
  refine ⟨hs,?_⟩
  have hh := Summable.tsum_le_tsum he hs hu
  rw [(hj.mul_left _).tsum_add (h1.mul_left _),tsum_mul_left,tsum_mul_left] at hh
  exact hh
theorem residualRate_allFactorial (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Ioc (0:ℝ) 1) :
    AllLevyFactorialMoments (residualRate mu s) := by
  intro j
  apply Summable.of_nonneg_of_le _ _ (hMom j)
  · intro k; exact mul_nonneg ((residualRate_levy mu hm hc hs.1 hs.2).1 _) (Nat.cast_nonneg _)
  · intro k
    apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
    unfold residualRate
    apply sub_le_self
    rw [thinRate_full mu hm hc hs.1 hs.2]
    exact tsum_nonneg (fun n=>mul_nonneg (hm.1 _) (levyKernel_nonneg ⟨hs.1.le,hs.2⟩ _ _))
theorem residualRate_total_le (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Ioc (0:ℝ) 1) :
    totalRate (residualRate mu s)≤(1-s)*levyFactorialMoment mu 1 := by
  have h1 := (residualRate_allFactorial mu hm hc hMom s hs) 1
  have hres := residualRate_levy mu hm hc hs.1 hs.2
  have hh : totalRate (residualRate mu s) ≤ levyFactorialMoment (residualRate mu s) 1 :=
    Summable.tsum_le_tsum (fun k=>by
      change residualRate mu s k ≤ residualRate mu s k*((k+1).descFactorial 1:ℕ)
      rw [Nat.descFactorial_one]
      have hk : (1:ℝ)≤((k+1:ℕ):ℝ) := by exact_mod_cast (by omega : 1≤k+1)
      simpa using mul_le_mul_of_nonneg_left hk (hres.1 k)) hres.2 h1
  rw [residualRate_factorialMoment mu hm hc hMom s hs 1 (by norm_num),pow_one] at hh
  exact hh
theorem power_deficit_le_linear (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1) (j : ℕ) :
    1-s^j≤(j:ℝ)*(1-s) := by
  rw [←geom_sum_mul_neg]
  have hh : (∑ i∈range j,s^i)≤(j:ℝ) := by
    calc
      _ ≤ ∑ i∈range j,(1:ℝ) := Finset.sum_le_sum (fun i _=>pow_le_one₀ hs.1 hs.2)
      _ = _ := by simp
  exact mul_le_mul_of_nonneg_right hh (sub_nonneg.mpr hs.2)
theorem residualRate_raw_le_linear (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Ioc (0:ℝ) 1) (j : ℕ) (hj : 0<j) :
    Summable (fun k=>residualRate mu s k*((k+1:ℕ):ℝ)^j) ∧
      levyRawMoment (residualRate mu s) j≤
       ((2:ℝ)^j*j*levyFactorialMoment mu j+((2*j:ℕ):ℝ)^j*levyFactorialMoment mu 1)*(1-s) := by
  have hres := residualRate_levy mu hm hc hs.1 hs.2
  have hM := residualRate_allFactorial mu hm hc hMom s hs
  obtain ⟨hsum,hbound⟩ := levyRawMoment_bound_by_factorial _ hres.1 j (hM j) (hM 1)
  refine ⟨hsum,hbound.trans ?_⟩
  rw [residualRate_factorialMoment mu hm hc hMom s hs j hj,residualRate_factorialMoment mu hm hc hMom s hs 1 (by norm_num),pow_one]
  have hMj : 0 ≤ levyFactorialMoment mu j := tsum_nonneg (fun k=>mul_nonneg (hm.1 _) (Nat.cast_nonneg _))
  have hh := mul_le_mul_of_nonneg_right (power_deficit_le_linear s ⟨hs.1.le,hs.2⟩ j) hMj
  have hhh := mul_le_mul_of_nonneg_left hh (show 0≤(2:ℝ)^j by positivity)
  exact (add_le_add hhh le_rfl).trans_eq (by ring)
#print axioms levyRawMoment_bound_by_factorial
#print axioms residualRate_total_le
#print axioms residualRate_raw_le_linear

theorem normalized_residualRate_factorial_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (j : ℕ) (hj : 0<j) :
    Tendsto (fun n=>levyFactorialMoment (residualRate mu (rho n)) j/((j:ℝ)*(1-rho n))) atTop
      (𝓝 (levyFactorialMoment mu j)) := by
  have hs : Tendsto (fun n=>∑ i∈range j,rho n^i) atTop (𝓝 (j:ℝ)) := by
    simpa using tendsto_finset_sum (range j) (fun i _=>hnear.pow i)
  have hj' : (j:ℝ)≠0 := by exact_mod_cast Nat.ne_of_gt hj
  have h := (hs.div_const (j:ℝ)).mul_const (levyFactorialMoment mu j)
  rw [div_self hj',one_mul] at h
  apply h.congr'
  filter_upwards [hnear.eventually (eventually_ge_nhds (by norm_num : (1/2:ℝ)<1))] with n hn
  have hs0 : 0<rho n := by linarith
  change ((∑ i∈range j,rho n^i)/(j:ℝ))*levyFactorialMoment mu j=_
  rw [residualRate_factorialMoment mu hm hc hMom _ ⟨hs0,(hρ n).2.le⟩ j hj,←geom_sum_mul_neg]
  field_simp [hj',show (1-rho n)≠0 by linarith [(hρ n).2]] <;> ring
theorem residualRate_total_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1)) :
    Tendsto (fun n=>totalRate (residualRate mu (rho n))) atTop (𝓝 0) := by
  have h := ((tendsto_const_nhds (x:=(1:ℝ))).sub hnear).mul_const (levyFactorialMoment mu 1)
  rw [sub_self,zero_mul] at h
  apply squeeze_zero'
  · filter_upwards [hnear.eventually (eventually_ge_nhds (by norm_num : (1/2:ℝ)<1))] with n hn
    exact tsum_nonneg (residualRate_levy mu hm hc (by linarith : 0<rho n) (hρ n).2.le).1
  · filter_upwards [hnear.eventually (eventually_ge_nhds (by norm_num : (1/2:ℝ)<1))] with n hn
    exact residualRate_total_le mu hm hc hMom _ ⟨by linarith,(hρ n).2.le⟩
  · exact h
theorem canonicalResidualMass_normalized_factorial_limit (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (j : ℕ) (hj : 0<j) :
    Tendsto (fun n=>massFactorialMoment (canonicalResidualMass mu hm hc (rho n) ⟨(hρ n).1,(hρ n).2.le⟩) j/
      ((j:ℝ)*(1-rho n))) atTop (𝓝 (levyFactorialMoment mu j)) := by
  let A : ℝ := 2^(j+1)
  let C : ℝ := 2^j*j*levyFactorialMoment mu j+((2*j:ℕ):ℝ)^j*levyFactorialMoment mu 1
  let r : ℕ→ℝ := fun n=>totalRate (residualRate mu (rho n))
  let M : ℕ→ℝ := fun n=>levyFactorialMoment (residualRate mu (rho n)) j
  let F : ℕ→ℝ := fun n=>massFactorialMoment (canonicalResidualMass mu hm hc (rho n) ⟨(hρ n).1,(hρ n).2.le⟩) j
  let d : ℕ→ℝ := fun n=>(j:ℝ)*(1-rho n)
  have hd (n : ℕ) : 0<d n := mul_pos (Nat.cast_pos.mpr hj) (sub_pos.mpr (hρ n).2)
  have hlimM : Tendsto (fun n=>M n/d n) atTop (𝓝 (levyFactorialMoment mu j)) :=
    normalized_residualRate_factorial_limit mu hm hc hMom rho hρ hnear j hj
  have hr : Tendsto r atTop (𝓝 0) := residualRate_total_limit mu hm hc hMom rho hρ hnear
  have hE : Tendsto (fun n=>(F n-Real.exp (-r n)*M n)/d n) atTop (𝓝 0) := by
    have hbound : Tendsto (fun n=>(C/(j:ℝ))*r n*A^2*Real.exp (r n*A)) atTop (𝓝 0) := by
      have h := (((hr.const_mul (C/(j:ℝ))).mul_const (A^2)).mul (Real.continuous_exp.continuousAt.tendsto.comp (hr.mul_const A)))
      simpa using h
    apply squeeze_zero' (g := fun n=>(C/(j:ℝ))*r n*A^2*Real.exp (r n*A))
    · filter_upwards [hnear.eventually (eventually_ge_nhds (by norm_num : (1/2:ℝ)<1))] with n hn
      have hs : rho n∈Set.Ioc (0:ℝ) 1 := ⟨by linarith,(hρ n).2.le⟩
      have hres := residualRate_levy mu hm hc hs.1 hs.2
      have hraw := residualRate_raw_le_linear mu hm hc hMom _ hs j hj
      have herror := compoundMass_factorial_error _ hres j hj hraw.1
      have he : F n=massFactorialMoment (compoundMass (residualRate mu (rho n)) hres) j := by
        unfold F canonicalResidualMass
        rw [dif_pos hs.1]
      rw [he]
      exact div_nonneg herror.2.1 (hd n).le
    · filter_upwards [hnear.eventually (eventually_ge_nhds (by norm_num : (1/2:ℝ)<1))] with n hn
      have hs : rho n∈Set.Ioc (0:ℝ) 1 := ⟨by linarith,(hρ n).2.le⟩
      have hres := residualRate_levy mu hm hc hs.1 hs.2
      have hraw := residualRate_raw_le_linear mu hm hc hMom _ hs j hj
      have herror := compoundMass_factorial_error _ hres j hj hraw.1
      have he : F n=massFactorialMoment (compoundMass (residualRate mu (rho n)) hres) j := by
        unfold F canonicalResidualMass
        rw [dif_pos hs.1]
      rw [he]
      apply (div_le_iff₀ (hd n)).2
      have hrn0 : 0≤r n := tsum_nonneg hres.1
      have hA : 0<A := by unfold A; positivity
      have hcomp := mul_le_mul_of_nonneg_right hraw.2 (show 0≤r n*A^2*Real.exp (r n*A) by positivity)
      have hh : massFactorialMoment (compoundMass (residualRate mu (rho n)) hres) j-Real.exp (-r n)*M n≤
          C*(1-rho n)*(r n*A^2*Real.exp (r n*A)) := by
        exact herror.2.2.trans (by unfold r C A; convert hcomp using 1 <;> ring)
      apply hh.trans_eq
      unfold d
      field_simp [show (j:ℝ)≠0 by exact_mod_cast Nat.ne_of_gt hj] <;> ring
    · exact hbound
  have hexp : Tendsto (fun n=>Real.exp (-r n)) atTop (𝓝 1) := by
    simpa using Real.continuous_exp.continuousAt.tendsto.comp hr.neg
  have h := hE.add (hexp.mul hlimM)
  simp only [one_mul,zero_add] at h
  apply h.congr'
  exact Filter.Eventually.of_forall (fun n=>by
    change (F n-Real.exp (-r n)*M n)/d n+Real.exp (-r n)*(M n/d n)=F n/d n
    ring)
#print axioms normalized_residualRate_factorial_limit
#print axioms canonicalResidualMass_normalized_factorial_limit

theorem canonicalResidualMass_factorial_summable (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Icc (0:ℝ) 1) (j : ℕ) (hj : 0<j) :
    Summable (fun k=>(canonicalResidualMass mu hm hc s hs).p k*(k.descFactorial j:ℕ)) := by
  unfold canonicalResidualMass
  split_ifs with hp
  · have hres := residualRate_levy mu hm hc hp hs.2
    exact (compoundMass_factorial_error _ hres j hj (residualRate_raw_le_linear mu hm hc hMom s ⟨hp,hs.2⟩ j hj).1).1
  · exact (compoundMass_factorial_error mu hm j hj (levyRawMoment_bound_by_factorial mu hm.1 j (hMom j) (hMom 1)).1).1
theorem canonicalINAR_runMassFrom_eq (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Icc (0:ℝ) 1) (n : ℕ) :
    runMassFrom zeroMass rho (fun k=>canonicalResidualMass mu hm hc (rho k) (hρ k)) hρ 0 n=
      canonicalINAR mu hm hc rho hρ n := by
  induction n with
  | zero => simp [runMassFrom,canonicalINAR]
  | succ n ih => simp [runMassFrom,canonicalINAR,ih]
theorem source_moment_sufficiency_complete (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hExp : AllWeightedExponentialMoments mu)
    (rho : ℕ→ℝ) (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) :
    ∃ imm : ℕ→Mass,∃ L : ℕ→ℝ,
      (∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ))) ∧
      (∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j))) ∧
      (∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) ∧
      Tendsto (fun n=>massL1 (runMassFrom zeroMass rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n)
        (compoundMass mu hm)/2) atTop (𝓝 0) := by
  let hρ' : ∀ k,rho k∈Set.Icc (0:ℝ) 1 := fun k=>⟨(hρ k).1,(hρ k).2.le⟩
  let imm : ℕ→Mass := fun k=>canonicalResidualMass mu hm hc (rho k) (hρ' k)
  let L : ℕ→ℝ := levyFactorialMoment mu
  have hMom := allWeighted_implies_allFactorial mu hm.1 hExp
  refine ⟨imm,L,?_ ,?_ ,?_ ,?_⟩
  · intro j hj
    exact ⟨0,fun k _=>canonicalResidualMass_factorial_summable mu hm hc hMom (rho k) (hρ' k) j hj⟩
  · intro j hj
    exact canonicalResidualMass_normalized_factorial_limit mu hm hc hMom rho hρ hnear j hj
  · exact ((source_allOrderSeries_iff_exponential mu hm.1).mpr hExp).2
  · have h := canonicalINAR_totalVariation_limit mu hm hc rho hρ' hdiv
    apply h.congr'
    exact Filter.Eventually.of_forall (fun n=>by
      change massL1 (canonicalINAR mu hm hc rho hρ' n) (compoundMass mu hm)/2=
        massL1 (runMassFrom zeroMass rho imm hρ' 0 n) (compoundMass mu hm)/2
      rw [canonicalINAR_runMassFrom_eq])
#print axioms canonicalResidualMass_factorial_summable
#print axioms source_moment_sufficiency_complete

theorem source_Theorem5_exact_attainability (p : Mass) (rho : ℕ→ℝ)
    (hρ : ∀ n,rho n∈Set.Ico (0:ℝ) 1) (hnear : Tendsto rho atTop (𝓝 1))
    (hdiv : Tendsto (fun n=>∑ k∈range n,(1-rho k)) atTop atTop) :
    (∃ imm : ℕ→Mass,∃ L : ℕ→ℝ,
      (∀ j : ℕ,0<j→∃ K : ℕ,∀ k,K≤k→Summable (fun t=>(imm k).p t*(t.descFactorial j:ℕ))) ∧
      (∀ j : ℕ,0<j→Tendsto (fun k=>massFactorialMoment (imm k) j/((j:ℝ)*(1-rho k))) atTop (𝓝 (L j))) ∧
      (∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*L (j+i)/(i.factorial:ℕ))) ∧
      (∀ j : ℕ,Tendsto (fun n=>(runMassFrom zeroMass rho imm (fun k=>⟨(hρ k).1,(hρ k).2.le⟩) 0 n).p j) atTop (𝓝 (p.p j)))) ↔
    ∃ (mu : ℕ→ℝ) (hm : Levy mu),DescendingCanonical mu ∧ AllWeightedExponentialMoments mu ∧
      ∀ j,p.p j=(compoundMass mu hm).p j := by
  constructor
  · rintro ⟨imm,L,hF,hN,hA,hP⟩
    obtain ⟨hm,hc,hExp,_,hLimit⟩ := source_moment_limit_necessity_complete rho hρ hnear hdiv imm L hF hN hA
    refine ⟨sourceInvertedRate L,hm,hc,hExp,?_⟩
    intro j
    exact tendsto_nhds_unique (hP j) (massL1_limit_coefficients _ _ hLimit j)
  · rintro ⟨mu,hm,hc,hExp,he⟩
    obtain ⟨imm,L,hF,hN,hA,hLimit⟩ := source_moment_sufficiency_complete mu hm hc hExp rho hρ hnear hdiv
    refine ⟨imm,L,hF,hN,hA,?_⟩
    intro j
    rw [he j]
    have hh := hLimit.mul_const 2
    simp only [zero_mul,div_mul_cancel₀ _ (by norm_num : (2:ℝ)≠0)] at hh
    exact massL1_limit_coefficients _ _ hh j
#print axioms source_Theorem5_exact_attainability
end INAR
