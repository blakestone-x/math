import INARPGF
open Filter Finset Set
open scoped BigOperators Topology
set_option linter.unnecessarySeqFocus false
namespace INAR
def Levy (mu : ℕ→ℝ) : Prop := (∀ k,0≤ mu k) ∧ Summable mu
def DescendingCanonical (mu : ℕ→ℝ) : Prop :=
    Antitone (fun n : ℕ=>((n:ℝ)+1)*mu n)
noncomputable def thinRate (mu : ℕ→ℝ) (s : ℝ) (l : ℕ) : ℝ :=
    ∑' k : ℕ,mu (l+k)*((l+k+1).choose (l+1):ℝ)*s^(l+1)*(1-s)^k
noncomputable def residualRate (mu : ℕ→ℝ) (s : ℝ) (l : ℕ) : ℝ :=
    mu l-thinRate mu s l
theorem canonical_binomial_compare (mu : ℕ→ℝ) (hmu : DescendingCanonical mu) (l k : ℕ) :
    mu (l+k)*((l+k+1).choose (l+1):ℝ)≤ mu l*((l+k).choose l:ℝ) := by
  have h := hmu (show l≤l+k by omega)
  push_cast at h
  have hchoose : ((l+k:ℕ)+1:ℝ)*((l+k).choose l:ℝ) =
      ((l+k+1).choose (l+1):ℝ)*((l:ℝ)+1) := by
    exact_mod_cast Nat.add_one_mul_choose_eq (l+k) l
  have hpos : (0:ℝ)<((l+k:ℕ):ℝ)+1 := by positivity
  apply le_of_mul_le_mul_right _ hpos
  have hm := mul_le_mul_of_nonneg_right h (show (0:ℝ)≤((l+k+1).choose (l+1):ℝ) by positivity)
  calc
    _ = (((l:ℝ)+k)+1)*mu (l+k)*((l+k+1).choose (l+1):ℝ) := by push_cast; ring
    _ ≤ ((l:ℝ)+1)*mu l*((l+k+1).choose (l+1):ℝ) := hm
    _ = _ := by
      have hc := congrArg (fun x : ℝ=>mu l*x) hchoose
      push_cast at hc ⊢
      linarith only [hc]
theorem negBinomial_hasSum (l : ℕ) {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) :
    HasSum (fun k : ℕ=>((l+k).choose l:ℝ)*s^(l+1)*(1-s)^k) 1 := by
  have hnorm : ‖(1-s:ℝ)‖<1 := by
    rw [Real.norm_eq_abs,abs_of_nonneg (by linarith : 0≤1-s)]
    linarith
  have hh := (hasSum_choose_mul_geometric_of_norm_lt_one l hnorm).mul_left (s^(l+1))
  have he : s^(l+1)*(1/(1-(1-s))^(l+1))=1 := by
    rw [show 1-(1-s:ℝ)=s by ring]
    field_simp [ne_of_gt (pow_pos hs0 _)]
  rw [he] at hh
  convert hh using 1
  funext k
  rw [Nat.add_comm k l]
  ring
theorem thinRate_summable (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) (l : ℕ) :
    Summable (fun k : ℕ=>mu (l+k)*((l+k+1).choose (l+1):ℝ)*s^(l+1)*(1-s)^k) := by
  have hsum := (negBinomial_hasSum l hs0 hs1).summable.mul_left (mu l)
  exact Summable.of_nonneg_of_le (fun k=>by positivity [hmu.1 (l+k),show 0≤1-s by linarith])
    (fun k=>by
      have hh := canonical_binomial_compare mu hc l k
      have h1 := mul_le_mul_of_nonneg_right hh (pow_nonneg hs0.le (l+1))
      have h2 := mul_le_mul_of_nonneg_right h1 (pow_nonneg (by linarith : 0≤1-s) k)
      convert h2 using 1 <;> ring) hsum
theorem thinRate_le_self (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) (l : ℕ) : thinRate mu s l≤ mu l := by
  have hsum := (negBinomial_hasSum l hs0 hs1).mul_left (mu l)
  have hle := Summable.tsum_le_tsum
    (fun k : ℕ=>by
      have hh := canonical_binomial_compare mu hc l k
      have h1 := mul_le_mul_of_nonneg_right hh (pow_nonneg hs0.le (l+1))
      have h2 := mul_le_mul_of_nonneg_right h1 (pow_nonneg (by linarith : 0≤1-s) k)
      convert h2 using 1 <;> ring)
    (thinRate_summable mu hmu hc hs0 hs1 l) hsum.summable
  change thinRate mu s l≤∑' k,mu l*(((l+k).choose l:ℝ)*s^(l+1)*(1-s)^k) at hle
  rwa [hsum.tsum_eq,mul_one] at hle
theorem residualRate_levy (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) : Levy (residualRate mu s) := by
  have hnon : ∀ l,0≤residualRate mu s l := fun l=>sub_nonneg.mpr (thinRate_le_self mu hmu hc hs0 hs1 l)
  refine ⟨hnon,Summable.of_nonneg_of_le hnon (fun l=>?_ ) hmu.2⟩
  unfold residualRate thinRate
  apply sub_le_self
  exact tsum_nonneg (fun k=>by positivity [hmu.1 (l+k),show 0≤1-s by linarith])
noncomputable def levyKernel (s : ℝ) (j l : ℕ) : ℝ :=
    ((j+1).choose (l+1):ℝ)*s^(l+1)*(1-s)^(j-l)
theorem levyKernel_nonneg {s : ℝ} (hs : s∈Icc (0:ℝ) 1) (j l : ℕ) : 0≤levyKernel s j l := by
  unfold levyKernel
  exact mul_nonneg (mul_nonneg (by positivity) (pow_nonneg hs.1 _)) (pow_nonneg (by linarith [hs.2]) _)
theorem levyKernel_zero {s : ℝ} {j l : ℕ} (h : j<l) : levyKernel s j l=0 := by
  unfold levyKernel
  rw [Nat.choose_eq_zero_of_lt (by omega : j+1<l+1),Nat.cast_zero,zero_mul,zero_mul]
theorem thinRate_full_summable (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) (l : ℕ) :
    Summable (fun j=>mu j*levyKernel s j l) := by
  apply (summable_nat_add_iff l).mp
  have hh := thinRate_summable mu hmu hc hs0 hs1 l
  simpa [levyKernel,Nat.add_comm,Nat.add_sub_cancel,mul_assoc] using hh
theorem thinRate_full (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s : ℝ} (hs0 : 0<s) (hs1 : s≤1) (l : ℕ) :
    thinRate mu s l=∑' j,mu j*levyKernel s j l := by
  have hsum := thinRate_full_summable mu hmu hc hs0 hs1 l
  have hh := hsum.sum_add_tsum_nat_add l
  have hp : ∑ j∈range l,mu j*levyKernel s j l=0 := by
    apply Finset.sum_eq_zero
    intro j hj
    rw [levyKernel_zero (Finset.mem_range.mp hj),mul_zero]
  rw [hp,zero_add] at hh
  simpa [thinRate,levyKernel,Nat.add_comm,Nat.add_sub_cancel,mul_assoc] using hh

theorem levyKernel_deficit_finite (s z : ℝ) (j : ℕ) :
    (∑ l∈range (j+1),levyKernel s j l*(1-z^(l+1)))=1-(thinArg s z)^(j+1) := by
  let f : ℕ→ℝ := fun k=>((j+1).choose k:ℝ)*s^k*(1-s)^(j+1-k)*(1-z^k)
  have hsum : (∑ l∈range (j+1),levyKernel s j l*(1-z^(l+1)))=∑ k∈range (j+2),f k := by
    conv_rhs => rw [show j+2=j+1+1 by omega,Finset.sum_range_succ']
    have hzero : f 0=0 := by simp [f]
    rw [hzero,add_zero]
    apply Finset.sum_congr rfl
    intro l hl
    simp [f,levyKernel,Nat.add_sub_add_right]
  rw [hsum]
  have he (k : ℕ) : f k=((j+1).choose k:ℝ)*s^k*(1-s)^(j+1-k)-
      ((j+1).choose k:ℝ)*(s*z)^k*(1-s)^(j+1-k) := by
    unfold f
    rw [mul_pow]
    ring
  simp_rw [he,Finset.sum_sub_distrib]
  have h1 : (∑ k∈range (j+2),((j+1).choose k:ℝ)*s^k*(1-s)^(j+1-k))=(s+(1-s))^(j+1) := by
    rw [add_pow]
    apply Finset.sum_congr rfl
    intro k _
    ring
  have h2 : (∑ k∈range (j+2),((j+1).choose k:ℝ)*(s*z)^k*(1-s)^(j+1-k))=(s*z+(1-s))^(j+1) := by
    rw [add_pow]
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [h1,h2]
  simp [show s+(1-s)=1 by ring,thinArg,add_comm]
theorem levyKernel_deficit_summable (s z : ℝ) (j : ℕ) :
    Summable (fun l=>levyKernel s j l*(1-z^(l+1))) := by
  apply summable_of_ne_finset_zero (s:=range (j+1))
  intro l hl
  rw [levyKernel_zero (by simpa [Finset.mem_range] using hl),zero_mul]
theorem levyKernel_deficit_tsum (s z : ℝ) (j : ℕ) :
    (∑' l,levyKernel s j l*(1-z^(l+1)))=1-(thinArg s z)^(j+1) := by
  rw [tsum_eq_sum (s:=range (j+1)) (fun l hl=>by rw [levyKernel_zero (by simpa [Finset.mem_range] using hl),zero_mul])]
  exact levyKernel_deficit_finite s z j
noncomputable def deficit (mu : ℕ→ℝ) (z : ℝ) : ℝ := ∑' j,mu j*(1-z^(j+1))
theorem deficit_summable (mu : ℕ→ℝ) (hmu : Levy mu) {z : ℝ} (hz : z∈Icc (0:ℝ) 1) :
    Summable (fun j=>mu j*(1-z^(j+1))) :=
  Summable.of_nonneg_of_le (fun j=>mul_nonneg (hmu.1 j) (sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2)))
    (fun j=>mul_le_of_le_one_right (hmu.1 j) (by linarith [pow_nonneg hz.1 (j+1)])) hmu.2
theorem tsum_comm_nonneg_real (f : ℕ→ℕ→ℝ) (hn : ∀ i j,0≤f i j)
    (hrow : ∀ i,Summable (f i)) (hcol : ∀ j,Summable (fun i=>f i j))
    (hR : Summable (fun i=>∑' j,f i j)) (hC : Summable (fun j=>∑' i,f i j)) :
    (∑' i,∑' j,f i j)=∑' j,∑' i,f i j := by
  apply (ENNReal.ofReal_eq_ofReal_iff (tsum_nonneg (fun i=>tsum_nonneg (hn i)))
    (tsum_nonneg (fun j=>tsum_nonneg (fun i=>hn i j)))).mp
  rw [ENNReal.ofReal_tsum_of_nonneg (fun i=>tsum_nonneg (hn i)) hR,
      ENNReal.ofReal_tsum_of_nonneg (fun j=>tsum_nonneg (fun i=>hn i j)) hC]
  calc
    _ = ∑' i,∑' j,ENNReal.ofReal (f i j) := tsum_congr (fun i=>ENNReal.ofReal_tsum_of_nonneg (hn i) (hrow i))
    _ = ∑' j,∑' i,ENNReal.ofReal (f i j) := ENNReal.tsum_comm
    _ = _ := tsum_congr (fun j=>(ENNReal.ofReal_tsum_of_nonneg (fun i=>hn i j) (hcol j)).symm)

theorem deficit_thin_identity (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s z : ℝ} (hs0 : 0<s) (hs1 : s≤1) (hz : z∈Icc (0:ℝ) 1) :
    deficit mu (thinArg s z)=deficit (thinRate mu s) z := by
  let f : ℕ→ℕ→ℝ := fun j l=>mu j*levyKernel s j l*(1-z^(l+1))
  have hs : s∈Icc (0:ℝ) 1 := ⟨hs0.le,hs1⟩
  have hf (j l : ℕ) : 0≤f j l := mul_nonneg (mul_nonneg (hmu.1 j) (levyKernel_nonneg hs j l))
    (sub_nonneg.mpr (pow_le_one₀ hz.1 hz.2))
  have hrow (j : ℕ) : Summable (f j) := by
    apply summable_of_ne_finset_zero (s:=range (j+1))
    intro l hl
    unfold f
    rw [levyKernel_zero (by simpa [Finset.mem_range] using hl),mul_zero,zero_mul]
  have hcol (l : ℕ) : Summable (fun j=>f j l) :=
    (thinRate_full_summable mu hmu hc hs0 hs1 l).mul_right _
  have hrowEq (j : ℕ) : (∑' l,f j l)=mu j*(1-(thinArg s z)^(j+1)) := by
    change (∑' l,mu j*levyKernel s j l*(1-z^(l+1)))=_
    simp_rw [mul_assoc]
    rw [tsum_mul_left,levyKernel_deficit_tsum]
  have hcolEq (l : ℕ) : (∑' j,f j l)=thinRate mu s l*(1-z^(l+1)) := by
    unfold f
    rw [tsum_mul_right,thinRate_full mu hmu hc hs0 hs1 l]
  have hR : Summable (fun j=>∑' l,f j l) := by
    simp_rw [hrowEq]
    exact deficit_summable mu hmu (thinArg_mem hs hz)
  have hthin : Levy (thinRate mu s) := by
    refine ⟨fun l=>tsum_nonneg (fun k=>by positivity [hmu.1 (l+k),show 0≤1-s by linarith]),?_⟩
    exact Summable.of_nonneg_of_le (fun l=>tsum_nonneg (fun k=>by positivity [hmu.1 (l+k),show 0≤1-s by linarith]))
      (thinRate_le_self mu hmu hc hs0 hs1) hmu.2
  have hC : Summable (fun l=>∑' j,f j l) := by
    simp_rw [hcolEq]
    exact deficit_summable _ hthin hz
  have hh := tsum_comm_nonneg_real f hf hrow hcol hR hC
  simp_rw [hrowEq,hcolEq] at hh
  exact hh

noncomputable def compoundPGF (mu : ℕ→ℝ) (z : ℝ) : ℝ := Real.exp (-deficit mu z)
theorem residual_deficit_identity (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s z : ℝ} (hs0 : 0<s) (hs1 : s≤1) (hz : z∈Icc (0:ℝ) 1) :
    deficit (residualRate mu s) z=deficit mu z-deficit mu (thinArg s z) := by
  have hthin : Levy (thinRate mu s) := by
    have hnon : ∀ l,0≤thinRate mu s l := fun l=>tsum_nonneg (fun k=>by positivity [hmu.1 (l+k),show 0≤1-s by linarith])
    exact ⟨hnon,Summable.of_nonneg_of_le hnon (thinRate_le_self mu hmu hc hs0 hs1) hmu.2⟩
  unfold deficit residualRate
  simp_rw [sub_mul]
  rw [(deficit_summable mu hmu hz).tsum_sub (deficit_summable _ hthin hz)]
  change deficit mu z-deficit (thinRate mu s) z=deficit mu z-deficit mu (thinArg s z)
  rw [deficit_thin_identity mu hmu hc hs0 hs1 hz]
theorem compound_residual_exact (mu : ℕ→ℝ) (hmu : Levy mu) (hc : DescendingCanonical mu)
    {s z : ℝ} (hs0 : 0<s) (hs1 : s≤1) (hz : z∈Icc (0:ℝ) 1) :
    compoundPGF mu z=compoundPGF mu (thinArg s z)*compoundPGF (residualRate mu s) z := by
  unfold compoundPGF
  rw [residual_deficit_identity mu hmu hc hs0 hs1 hz,←Real.exp_add]
  congr 1
  ring
#print axioms levyKernel_deficit_tsum
#print axioms deficit_thin_identity
#print axioms residual_deficit_identity
#print axioms compound_residual_exact
#print axioms canonical_binomial_compare
#print axioms negBinomial_hasSum
#print axioms residualRate_levy
end INAR
