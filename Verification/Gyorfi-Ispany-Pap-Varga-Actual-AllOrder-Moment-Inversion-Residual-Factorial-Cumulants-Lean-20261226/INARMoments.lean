import INARConverse
open Filter Set Finset
open scoped Topology BigOperators
namespace INAR
noncomputable def levyFactorialMoment (mu : ℕ→ℝ) (j : ℕ) : ℝ :=
    ∑' k,mu k*((k+1).descFactorial j:ℕ)
def AllLevyFactorialMoments (mu : ℕ→ℝ) : Prop :=
    ∀ j : ℕ,Summable (fun k=>mu k*((k+1).descFactorial j:ℕ))
theorem allShiftAlternating_absolute (L : ℕ→ℝ) (hL : ∀ j,0≤L j)
    (h : ∀ j : ℕ,0<j→Summable (fun i=>((-1:ℝ)^i)*L (j+i)/(i.factorial:ℕ)))
    (j : ℕ) (hj : 0<j) :
    Summable (fun i=>L (j+i)/(i.factorial:ℕ)) := by
  have ht := (h (j+2) (by omega)).tendsto_atTop_zero
  have ha := ht.abs
  rw [abs_zero] at ha
  have ht' : Tendsto (fun n=>L (j+2+n)/(n.factorial:ℕ)) atTop (𝓝 0) := by
    refine (ha.congr' (Filter.Eventually.of_forall (fun n=>by
      simp [abs_div,abs_mul,abs_pow,abs_of_nonneg (hL _),abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) n.factorial)])))
  obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp ht' 1 (by norm_num)
  apply (summable_nat_add_iff 2).mp
  apply (summable_nat_add_iff N).mp
  have hs : Summable (fun n:ℕ=>1/((n:ℝ)+1)^2) := by
    simpa [Nat.cast_succ] using (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1<2))
  have hsN := (summable_nat_add_iff N).mpr hs
  apply Summable.of_nonneg_of_le _ _ hsN
  · intro n
    exact div_nonneg (hL _) (Nat.cast_nonneg _)
  · intro n
    have hsmall := hN (n+N) (Nat.le_add_left _ _)
    rw [Real.dist_eq,sub_zero,abs_of_nonneg (div_nonneg (hL _) (Nat.cast_nonneg _))] at hsmall
    let k := n+N
    have he : j+(k+2)=j+2+k := by omega
    change L (j+(k+2))/((k+2).factorial:ℕ)≤1/((k:ℝ)+1)^2
    rw [he,Nat.factorial_succ,Nat.factorial_succ]
    push_cast
    have hk0 : (0:ℝ)<(k.factorial:ℕ) := by exact_mod_cast Nat.factorial_pos _
    have hk1 : 0<(k:ℝ)+1 := by positivity
    have hk2 : 0<(k:ℝ)+2 := by positivity
    change L (j+2+k)/(k.factorial:ℕ)<1 at hsmall
    have hLe : L (j+2+k)≤(k.factorial:ℕ) := by simpa using ((div_lt_iff₀ hk0).mp hsmall).le
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    nlinarith [mul_nonneg (sub_nonneg.mpr hLe) (sq_nonneg ((k:ℝ)+1)),Nat.cast_nonneg (α:=ℝ) k]
theorem descFactorial_split_real (n j i : ℕ) :
    (n.descFactorial (j+i):ℝ)/(i.factorial:ℕ)=(n.descFactorial j:ℝ)*((n-j).choose i:ℝ) := by
  have he := Nat.descFactorial_mul_descFactorial (n:=n) (k:=j) (m:=j+i) (by omega)
  rw [Nat.add_sub_cancel_left] at he
  rw [←he,Nat.descFactorial_eq_factorial_mul_choose (n-j)]
  push_cast
  field_simp [show (i.factorial:ℝ)≠0 by positivity]
theorem binomial_row_sum_pow_two (n : ℕ) : (∑' i, (n.choose i:ℝ))=2^n := by
  rw [tsum_eq_sum (s:=range (n+1)) (fun i hi=>by rw [Nat.choose_eq_zero_of_lt (by simpa [Finset.mem_range] using hi),Nat.cast_zero])]
  convert (add_pow (1:ℝ) 1 n).symm using 1 <;> norm_num
theorem factorial_binomial_row_summable (n : ℕ) : Summable (fun i=>(n.choose i:ℝ)) :=
  summable_of_ne_finset_zero (s:=range (n+1)) (fun i hi=>by rw [Nat.choose_eq_zero_of_lt (by simpa [Finset.mem_range] using hi),Nat.cast_zero])
theorem levyMoment_absolute_series_iff (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (hMom : AllLevyFactorialMoments mu) (j : ℕ) :
    Summable (fun i=>levyFactorialMoment mu (j+i)/(i.factorial:ℕ)) ↔
      Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j)) := by
  let f : ℕ→ℕ→ℝ := fun k i=>mu k*((k+1).descFactorial j:ℕ)*((k+1-j).choose i:ℕ)
  have hf0 (k i : ℕ) : 0≤f k i := by unfold f; exact mul_nonneg (mul_nonneg (hmu _) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
  have hrow (k : ℕ) : Summable (f k) := (factorial_binomial_row_summable _).mul_left _
  have hrowSum (k : ℕ) : (∑' i,f k i)=mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j) := by
    unfold f
    rw [tsum_mul_left,binomial_row_sum_pow_two]
  have he (k i : ℕ) : f k i=mu k*((k+1).descFactorial (j+i):ℕ)/(i.factorial:ℕ) := by
    unfold f
    rw [mul_div_assoc,descFactorial_split_real]
    ring
  have hcol (i : ℕ) : Summable (fun k=>f k i) := by
    simp_rw [he]
    exact (hMom (j+i)).div_const _
  have hcolSum (i : ℕ) : (∑' k,f k i)=levyFactorialMoment mu (j+i)/(i.factorial:ℕ) := by
    simp_rw [he,tsum_div_const,levyFactorialMoment]
  constructor
  · intro hs
    have hp := summable_nonneg_prod (fun i k=>f k i) (fun i k=>hf0 k i) hcol (by simpa [hcolSum] using hs)
    simpa [hrowSum] using hp.prod_symm.prod
  · intro hs
    have hp := summable_nonneg_prod f hf0 hrow (by simpa [hrowSum] using hs)
    simpa [hcolSum] using hp.prod_symm.prod
#print axioms allShiftAlternating_absolute
#print axioms levyMoment_absolute_series_iff

theorem levyMoment_absolute_series_value (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (hMom : AllLevyFactorialMoments mu) (j : ℕ)
    (habs : Summable (fun i=>levyFactorialMoment mu (j+i)/(i.factorial:ℕ))) :
    (∑' i,levyFactorialMoment mu (j+i)/(i.factorial:ℕ))=
      ∑' k,mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j) := by
  let f : ℕ→ℕ→ℝ := fun k i=>mu k*((k+1).descFactorial j:ℕ)*((k+1-j).choose i:ℕ)
  have hf0 (k i : ℕ) : 0≤f k i := by unfold f; exact mul_nonneg (mul_nonneg (hmu _) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
  have hrow (k : ℕ) : Summable (f k) := (factorial_binomial_row_summable _).mul_left _
  have hrowSum (k : ℕ) : (∑' i,f k i)=mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j) := by
    unfold f; rw [tsum_mul_left,binomial_row_sum_pow_two]
  have he (k i : ℕ) : f k i=mu k*((k+1).descFactorial (j+i):ℕ)/(i.factorial:ℕ) := by
    unfold f; rw [mul_div_assoc,descFactorial_split_real]; ring
  have hcol (i : ℕ) : Summable (fun k=>f k i) := by
    simp_rw [he]; exact (hMom (j+i)).div_const _
  have hcolSum (i : ℕ) : (∑' k,f k i)=levyFactorialMoment mu (j+i)/(i.factorial:ℕ) := by
    simp_rw [he,tsum_div_const,levyFactorialMoment]
  have hp := summable_nonneg_prod (fun i k=>f k i) (fun i k=>hf0 k i) hcol (by simpa [hcolSum] using habs)
  simpa [hcolSum,hrowSum] using hp.tsum_comm.symm
theorem signed_binomial_row (n : ℕ) : (∑' i,(-1:ℝ)^i*(n.choose i:ℕ))=if n=0 then 1 else 0 := by
  rw [tsum_eq_sum (s:=range (n+1)) (fun i hi=>by rw [Nat.choose_eq_zero_of_lt (by simpa [Finset.mem_range] using hi),Nat.cast_zero,mul_zero])]
  have he := (add_pow (-1:ℝ) 1 n).symm
  simp only [one_pow,mul_one] at he
  rw [show (-1:ℝ)+1=0 by norm_num] at he
  rw [he]
  by_cases h:n=0 <;> simp [h]
theorem levyMoment_alternating_inversion (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (hMom : AllLevyFactorialMoments mu) (j : ℕ) (hj : 0<j)
    (habs : Summable (fun i=>levyFactorialMoment mu (j+i)/(i.factorial:ℕ))) :
    (∑' i,(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ))/(j.factorial:ℕ)=mu (j-1) := by
  let f : ℕ→ℕ→ℝ := fun k i=>mu k*((k+1).descFactorial j:ℕ)*((k+1-j).choose i:ℕ)
  have hf0 (k i : ℕ) : 0≤f k i := by unfold f; exact mul_nonneg (mul_nonneg (hmu _) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
  have hrow (k : ℕ) : Summable (f k) := (factorial_binomial_row_summable _).mul_left _
  have hrowSum (k : ℕ) : (∑' i,f k i)=mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j) := by
    unfold f; rw [tsum_mul_left,binomial_row_sum_pow_two]
  have he (k i : ℕ) : f k i=mu k*((k+1).descFactorial (j+i):ℕ)/(i.factorial:ℕ) := by
    unfold f; rw [mul_div_assoc,descFactorial_split_real]; ring
  have hcol (i : ℕ) : Summable (fun k=>f k i) := by
    simp_rw [he]; exact (hMom (j+i)).div_const _
  have hcolSum (i : ℕ) : (∑' k,f k i)=levyFactorialMoment mu (j+i)/(i.factorial:ℕ) := by
    simp_rw [he,tsum_div_const,levyFactorialMoment]
  have hp := summable_nonneg_prod (fun i k=>f k i) (fun i k=>hf0 k i) hcol (by simpa [hcolSum] using habs)
  let g : ℕ→ℕ→ℝ := fun k i=>(-1:ℝ)^i*f k i
  have hg : Summable (Function.uncurry (fun i k=>g k i)) :=
    Summable.of_norm_bounded hp (fun x=>by
      change ‖(-1:ℝ)^x.1*f x.2 x.1‖≤f x.2 x.1
      rw [Real.norm_eq_abs,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul,abs_of_nonneg (hf0 _ _)])
  have hgc (i : ℕ) : (∑' k,g k i)=(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ) := by
    unfold g
    rw [tsum_mul_left,hcolSum,mul_div_assoc]
  have hgr (k : ℕ) : (∑' i,g k i)=if k=j-1 then mu k*(j.factorial:ℕ) else 0 := by
    unfold g f
    simp_rw [show ∀ i,(-1:ℝ)^i*(mu k*((k+1).descFactorial j:ℕ)*((k+1-j).choose i:ℕ))=
      (mu k*((k+1).descFactorial j:ℕ))*((-1:ℝ)^i*((k+1-j).choose i:ℕ)) by intro i; ring]
    rw [tsum_mul_left,signed_binomial_row]
    by_cases hk:k=j-1
    · have hk' : k+1=j := by omega
      rw [hk',Nat.descFactorial_self,Nat.sub_self]
      simp [hk]
    · by_cases hlt:k+1<j
      · simp [hk,Nat.descFactorial_eq_zero_iff_lt.mpr hlt]
      · have hh : k+1-j≠0 := by omega
        simp [hk,hh]
  have hs : (∑' i,(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ))=
      ∑' k,if k=j-1 then mu k*(j.factorial:ℕ) else 0 := by simpa [hgc,hgr] using hg.tsum_comm.symm
  rw [hs,tsum_eq_single (j-1)]
  · simp [show (j.factorial:ℝ)≠0 by positivity]
  · intro k hk; simp [hk]
theorem descFactorial_lower (n r : ℕ) : (n-r)^r≤n.descFactorial r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.descFactorial_succ,pow_succ]
    rw [Nat.mul_comm (n-r)]
    exact Nat.mul_le_mul ((Nat.pow_le_pow_left (by omega : n-(r+1)≤n-r) r).trans ih) (by omega)
def AllWeightedExponentialMoments (mu : ℕ→ℝ) : Prop :=
    ∀ r : ℕ,Summable (fun k=>mu k*(2:ℝ)^(k+1)*((k+1:ℕ):ℝ)^r)
theorem allFactorialWeighted_iff (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k) :
    (∀ j : ℕ,0<j→Summable (fun k=>mu k*((k+1).descFactorial j:ℕ)*(2:ℝ)^(k+1-j))) ↔
      AllWeightedExponentialMoments mu := by
  constructor
  · intro h r
    let j := max r 1
    have hj : 0<j := by unfold j; omega
    apply (summable_nat_add_iff (2*j)).mp
    have hh := ((summable_nat_add_iff (2*j)).mpr (h j hj)).mul_left ((4:ℝ)^j)
    apply Summable.of_nonneg_of_le _ _ hh
    · intro n; exact mul_nonneg (mul_nonneg (hmu _) (by positivity)) (by positivity)
    · intro n
      let k := n+2*j
      change mu k*2^(k+1)*((k+1:ℕ):ℝ)^r ≤ 4^j*(mu k*((k+1).descFactorial j:ℕ)*2^(k+1-j))
      have hk : j≤k+1 := by unfold k; omega
      have hkj : (k+1:ℝ) ≤ 2*((k+1-j:ℕ):ℝ) := by
        have hh' : (k+1:ℕ)≤2*(k+1-j) := by unfold k; omega
        exact_mod_cast hh'
      have hpow := pow_le_pow_left₀ (by positivity : 0≤(k+1:ℝ)) hkj j
      rw [mul_pow] at hpow
      have hd : (((k+1-j:ℕ):ℝ)^j)≤((k+1).descFactorial j:ℕ) := by exact_mod_cast descFactorial_lower (k+1) j
      have hrr : ((k+1:ℕ):ℝ)^r≤((k+1:ℕ):ℝ)^j :=
        pow_le_pow_right₀ (by exact_mod_cast (by omega : 1≤k+1)) (le_max_left _ _)
      have hfinal : ((k+1:ℕ):ℝ)^r≤2^j*((k+1).descFactorial j:ℕ) := by
        have hpow' : ((k+1:ℕ):ℝ)^j≤2^j*((k+1-j:ℕ):ℝ)^j := by push_cast; exact hpow
        exact hrr.trans (hpow'.trans (mul_le_mul_of_nonneg_left hd (by positivity)))
      have hE : (2:ℝ)^(k+1) = (2:ℝ)^j*2^(k+1-j) := by rw [←pow_add]; congr 1; omega
      rw [hE,show (4:ℝ)^j=2^j*2^j by rw [←mul_pow]; norm_num]
      calc
        _ ≤ (mu k*(2^j*2^(k+1-j)))*(2^j*((k+1).descFactorial j:ℕ)) :=
          mul_le_mul_of_nonneg_left hfinal (mul_nonneg (hmu _) (by positivity))
        _ = _ := by ring
  · intro h j _
    apply Summable.of_nonneg_of_le _ _ (h j)
    · intro k; exact mul_nonneg (mul_nonneg (hmu _) (Nat.cast_nonneg _)) (by positivity)
    · intro k
      have hd : ((k+1).descFactorial j:ℝ)≤((k+1:ℕ):ℝ)^j := by exact_mod_cast Nat.descFactorial_le_pow (k+1) j
      have hp : (2:ℝ)^(k+1-j)≤2^(k+1) := pow_le_pow_right₀ (by norm_num) (Nat.sub_le _ _)
      calc
        _ ≤ (mu k*((k+1:ℕ):ℝ)^j)*2^(k+1) :=
          mul_le_mul (mul_le_mul_of_nonneg_left hd (hmu _)) hp (by positivity) (mul_nonneg (hmu _) (by positivity))
        _ = _ := by ring
#print axioms levyMoment_absolute_series_value
#print axioms levyMoment_alternating_inversion
#print axioms allFactorialWeighted_iff

theorem allWeighted_implies_allFactorial (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (h : AllWeightedExponentialMoments mu) : AllLevyFactorialMoments mu := by
  intro j
  apply Summable.of_nonneg_of_le _ _ (h j)
  · intro k; exact mul_nonneg (hmu _) (Nat.cast_nonneg _)
  · intro k
    have hd : ((k+1).descFactorial j:ℝ)≤((k+1:ℕ):ℝ)^j := by exact_mod_cast Nat.descFactorial_le_pow (k+1) j
    have he : (1:ℝ)≤2^(k+1) := one_le_pow₀ (by norm_num)
    calc
      _ ≤ mu k*((k+1:ℕ):ℝ)^j := mul_le_mul_of_nonneg_left hd (hmu _)
      _ ≤ (mu k*2^(k+1))*((k+1:ℕ):ℝ)^j := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        simpa using mul_le_mul_of_nonneg_left he (hmu _)
theorem source_allOrderSeries_iff_exponential (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k) :
    (AllLevyFactorialMoments mu ∧
      ∀ j : ℕ,0<j→Summable (fun i=>(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ))) ↔
      AllWeightedExponentialMoments mu := by
  constructor
  · rintro ⟨hMom,hAlt⟩
    apply (allFactorialWeighted_iff mu hmu).mp
    intro j hj
    apply (levyMoment_absolute_series_iff mu hmu hMom j).mp
    exact allShiftAlternating_absolute (levyFactorialMoment mu)
      (fun j=>tsum_nonneg (fun k=>mul_nonneg (hmu _) (Nat.cast_nonneg _))) hAlt j hj
  · intro h
    have hMom := allWeighted_implies_allFactorial mu hmu h
    refine ⟨hMom,?_⟩
    intro j hj
    have hAbs := (levyMoment_absolute_series_iff mu hmu hMom j).mpr ((allFactorialWeighted_iff mu hmu).mpr h j hj)
    apply Summable.of_norm_bounded hAbs
    intro i
    have hM0 : 0≤levyFactorialMoment mu (j+i) := tsum_nonneg (fun k=>mul_nonneg (hmu _) (Nat.cast_nonneg _))
    rw [Real.norm_eq_abs,abs_div,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul,
      abs_of_nonneg hM0,
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i.factorial)]
theorem source_exponential_moment_inversion (mu : ℕ→ℝ) (hmu : ∀ k,0 ≤ mu k)
    (h : AllWeightedExponentialMoments mu) (j : ℕ) (hj : 0<j) :
    (∑' i,(-1:ℝ)^i*levyFactorialMoment mu (j+i)/(i.factorial:ℕ))/(j.factorial:ℕ)=mu (j-1) := by
  apply levyMoment_alternating_inversion mu hmu (allWeighted_implies_allFactorial mu hmu h) j hj
  exact (levyMoment_absolute_series_iff mu hmu (allWeighted_implies_allFactorial mu hmu h) j).mpr
    ((allFactorialWeighted_iff mu hmu).mpr h j hj)
#print axioms source_allOrderSeries_iff_exponential
#print axioms source_exponential_moment_inversion

theorem choose_descFactorial_mul (n k j : ℕ) (hj : j≤k) :
    (n.choose k:ℝ)*(k.descFactorial j:ℕ)=(n.descFactorial j:ℝ)*((n-j).choose (k-j):ℕ) := by
  have he := Nat.choose_mul (n:=n) hj
  rw [Nat.descFactorial_eq_factorial_mul_choose,Nat.descFactorial_eq_factorial_mul_choose]
  push_cast
  have hh : (n.choose k:ℝ)*(k.choose j:ℕ)=(n.choose j:ℝ)*((n-j).choose (k-j):ℕ) := by exact_mod_cast he
  calc
    _ = (j.factorial:ℝ)*((n.choose k:ℝ)*(k.choose j:ℕ)) := by ring
    _ = _ := by rw [hh]; ring
theorem binomial_factorial_summable (n : ℕ) (s : ℝ) (j : ℕ) :
    Summable (fun k=>binomialCoeff n s k*(k.descFactorial j:ℕ)) :=
  summable_of_ne_finset_zero (s:=range (n+1)) (fun k hk=>by rw [binomialCoeff_zero (by simpa [Finset.mem_range] using hk),zero_mul])
theorem binomial_factorial_tsum (n : ℕ) (s : ℝ) (j : ℕ) :
    (∑' k,binomialCoeff n s k*(k.descFactorial j:ℕ))=(n.descFactorial j:ℝ)*s^j := by
  have hh := (binomial_factorial_summable n s j).sum_add_tsum_nat_add j
  have hp : (∑ k∈range j,binomialCoeff n s k*(k.descFactorial j:ℕ))=0 := by
    apply Finset.sum_eq_zero
    intro k hk
    rw [Nat.descFactorial_eq_zero_iff_lt.mpr (Finset.mem_range.mp hk),Nat.cast_zero,mul_zero]
  rw [hp,zero_add] at hh
  rw [←hh]
  have he (k : ℕ) : binomialCoeff n s (k+j)*((k+j).descFactorial j:ℕ)=
      ((n.descFactorial j:ℕ)*s^j)*binomialCoeff (n-j) s k := by
    unfold binomialCoeff
    rw [pow_add,show n-(k+j)=n-j-k by omega]
    have hchoose := choose_descFactorial_mul n (k+j) j (by omega)
    rw [Nat.add_sub_cancel] at hchoose
    calc
      _ = ((n.choose (k+j):ℝ)*((k+j).descFactorial j:ℕ))*(s^k*s^j)*(1-s)^(n-j-k) := by ring
      _ = _ := by rw [hchoose]; ring
  simp_rw [he,tsum_mul_left,binomialCoeff_sum,mul_one]
theorem levyKernel_factorial_tsum (n j : ℕ) (s : ℝ) (hj : 0<j) :
    (∑' l,levyKernel s n l*((l+1).descFactorial j:ℕ))=((n+1).descFactorial j:ℝ)*s^j := by
  have hh := (binomial_factorial_summable (n+1) s j).sum_add_tsum_nat_add 1
  rw [binomial_factorial_tsum] at hh
  simp only [Finset.sum_range_one,Nat.descFactorial_eq_zero_iff_lt.mpr hj,Nat.cast_zero,mul_zero,zero_add] at hh
  simpa only [binomialCoeff,levyKernel,Nat.add_sub_add_right] using hh
theorem thinRate_factorialMoment (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Ioc (0:ℝ) 1) (j : ℕ) (hj : 0<j) :
    levyFactorialMoment (thinRate mu s) j=s^j*levyFactorialMoment mu j := by
  let f : ℕ→ℕ→ℝ := fun n l=>mu n*levyKernel s n l*((l+1).descFactorial j:ℕ)
  have hf0 (n l : ℕ) : 0≤f n l := mul_nonneg (mul_nonneg (hm.1 _) (levyKernel_nonneg ⟨hs.1.le,hs.2⟩ _ _)) (Nat.cast_nonneg _)
  have hrow (n : ℕ) : Summable (f n) := by
    apply summable_of_ne_finset_zero (s:=range (n+1))
    intro l hl
    unfold f
    rw [levyKernel_zero (by simpa [Finset.mem_range] using hl),mul_zero,zero_mul]
  have hrowEq (n : ℕ) : (∑' l,f n l)=mu n*((n+1).descFactorial j:ℕ)*s^j := by
    unfold f
    simp_rw [mul_assoc]
    rw [tsum_mul_left,levyKernel_factorial_tsum _ _ _ hj]
  have hcolEq (l : ℕ) : (∑' n,f n l)=thinRate mu s l*((l+1).descFactorial j:ℕ) := by
    unfold f
    rw [tsum_mul_right,thinRate_full mu hm hc hs.1 hs.2]
  have hp := summable_nonneg_prod f hf0 hrow (by simp_rw [hrowEq]; exact (hMom j).mul_right _)
  have hh := hp.tsum_comm
  simp_rw [hrowEq,hcolEq,tsum_mul_right,levyFactorialMoment] at hh ⊢
  linarith
theorem residualRate_factorialMoment (mu : ℕ→ℝ) (hm : Levy mu) (hc : DescendingCanonical mu)
    (hMom : AllLevyFactorialMoments mu) (s : ℝ) (hs : s∈Set.Ioc (0:ℝ) 1) (j : ℕ) (hj : 0<j) :
    levyFactorialMoment (residualRate mu s) j=(1-s^j)*levyFactorialMoment mu j := by
  have hthin : Summable (fun l=>thinRate mu s l*((l+1).descFactorial j:ℕ)) :=
    Summable.of_nonneg_of_le (fun l=>mul_nonneg (by rw [thinRate_full mu hm hc hs.1 hs.2]; exact tsum_nonneg (fun k=>mul_nonneg (hm.1 _) (levyKernel_nonneg ⟨hs.1.le,hs.2⟩ _ _))) (Nat.cast_nonneg _))
      (fun l=>mul_le_mul_of_nonneg_right (thinRate_le_self mu hm hc hs.1 hs.2 l) (Nat.cast_nonneg _)) (hMom j)
  unfold levyFactorialMoment residualRate
  simp_rw [sub_mul]
  rw [(hMom j).tsum_sub hthin]
  change levyFactorialMoment mu j-levyFactorialMoment (thinRate mu s) j=1*levyFactorialMoment mu j-s^j*levyFactorialMoment mu j
  rw [thinRate_factorialMoment mu hm hc hMom s hs j hj,one_mul]
#print axioms binomial_factorial_tsum
#print axioms thinRate_factorialMoment
#print axioms residualRate_factorialMoment
end INAR
