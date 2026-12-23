import Mathlib
import RiisBorderDescriptorCapsFormal
import RiisP16NormalizationFormal
/-! Exact all-bias fixed-positive-count normalized waiting-time bound.
The classical border/mean identity is credited to Guibas–Odlyzko and Riis–Paterson.
The theorem here uses injectivity of positive border counts and absorbs the
zero-border contribution in the slack of the index corresponding to count one. -/
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisAllBiasFixedCount
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisRenewalMean RiisKernelIdentity RiisBorderPeriods
open RiisP16Normalization (posSet zeroSet posSet_properties zeroSet_properties posSet_inj posSet_image zeroSet_inj)
set_option maxHeartbeats 3000000

theorem suffix_formula (p : Real) (hp : 0 < p) (hq : p < 1) (w : Bits) (n d : Nat) (hd : d≤n) :
    ret p w n d=if overlap w n d then
      p^(ones w n-ones w (n-d))*(1-p)^((n-ones w n)-((n-d)-ones w (n-d))) else 0 := by
  rw [ret_short p w n d hd]
  congr 1
  have ho:=ones_mono w (Nat.sub_le n d)
  have hz:=zeros_mono w (Nat.sub_le n d)
  have HE := RiisRenewalMean.coin_split p w n d hd
  have HC : coin p (fun i=> w (n-d+i)) d=coin p w n/coin p w (n-d) := by
    apply (eq_div_iff (RiisRenewalMean.coin_pos hp hq w _).ne').2
    rw [mul_comm]
    exact HE.symm
  rw [HC,coin_ones,coin_ones]
  have H1 : p^(ones w n)=p^(ones w (n-d))*p^(ones w n-ones w (n-d)) := by
    rw [←pow_add,Nat.add_sub_of_le ho]
  have H2 : (1-p)^(n-ones w n)=(1-p)^((n-d)-ones w (n-d))*(1-p)^((n-ones w n)-((n-d)-ones w (n-d))) := by
    rw [←pow_add,Nat.add_sub_of_le hz]
  rw [H1,H2]
  field_simp [(pow_pos hp _).ne',(pow_pos (sub_pos.mpr hq) _).ne']
  ring

theorem split_normalized (p : Real) (hp : 0 < p) (hq : p < 1) (w : Bits) (n : Nat) (hn : 0<n) :
    coin p w n*mean (lawOf hp hq w n)=
      1+(∑ d∈posSet w n,ret p w n d)+(∑ d∈zeroSet w n,ret p w n d) := by
  unfold mean
  rw [mul_sum]
  have H (d : Nat) : coin p w n*h (lawOf hp hq w n) d=ret p w n d := by
    change coin p w n*(ret p w n d/coin p w n)=_
    field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']
  simp_rw [H]
  rw [← sum_erase_add (range n) (fun d=> ret p w n d) (mem_range.mpr hn)]
  have H0:ret p w n 0=1:=by rw [ret_short p w n 0 (by omega)];simp [overlap,coin]
  rw [H0]
  unfold posSet zeroSet
  rw [sum_filter,sum_filter]
  have HE : (∑ d∈(range n).erase 0,ret p w n d)=
      (∑ d∈(range n).erase 0,if overlap w n d ∧ 0 < ones w (n-d) then ret p w n d else 0)+
      ∑ d∈(range n).erase 0,if overlap w n d ∧ ones w (n-d)=0 then ret p w n d else 0 := by
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro d hd
    by_cases hO : overlap w n d
    · by_cases hP : 0 < ones w (n-d)
      · simp [hO,hP,show ones w (n-d)≠0 by omega]
      · simp [hO,hP,show ones w (n-d)=0 by omega]
    · have hdn : d < n := mem_range.mp (mem_erase.mp hd).2
      simp [hO,suffix_formula p hp hq w n d hdn.le]
  rw [HE]
  ring

theorem zero_cap (w : Bits) (n : Nat) : ∃ b : Nat, b≤n-ones w n ∧
    ones w b=0 ∧ (∀ d∈zeroSet w n,n-d≤b) ∧ (0<b→border w n b) := by
  let L := (zeroSet w n).image (fun d=>n-d)
  by_cases H : L.Nonempty
  · let b := L.max' H
    have Hb : b∈L:=max'_mem _ _
    obtain ⟨d,hd,hb⟩:=mem_image.mp Hb
    have E:=zeroSet_properties w n d hd
    have Hbb : border w n b:=by rw [←hb];exact ⟨by omega,by rw [show n-(n-d)=d by omega];exact E.2.2.1⟩
    have hz:=zeros_mono w (Nat.sub_le n d)
    rw [E.2.2.2,Nat.sub_zero,hb] at hz
    refine ⟨b,hz,by rw [←hb];exact E.2.2.2,?_,fun _=>Hbb⟩
    intro e he
    exact le_max' L _ (mem_image.mpr ⟨e,he,rfl⟩)
  · refine ⟨0,by omega,by simp [ones],?_,by omega⟩
    intro d hd
    exact False.elim (H ⟨n-d,mem_image.mpr ⟨d,hd,rfl⟩⟩)

theorem period_zero_loss (w : Bits) (n d b : Nat) (hd : 0<d) (hdn : d≤n)
    (H : overlap w n d) (ho : 0<ones w n) (hb : ones w b=0) :
    b≤(n-ones w n)-((n-d)-ones w (n-d)) := by
  have hp : period w n d := (period_iff_overlap w n d hdn).2 H
  have hb' : b<d := by
    by_contra! h
    have he:=ones_mono w h
    have h0:ones w d=0:=by omega
    have hr:=ones_mono w (Nat.mod_lt n hd).le
    have Hf:=period_full_count w n d hp
    rw [h0,mul_zero,zero_add] at Hf
    omega
  have hzero:=zeros_mono w hb'.le
  rw [hb,Nat.sub_zero] at hzero
  have E:=period_chain_count w n d 1 hp ((Nat.le_div_iff_mul_le hd).2 (by simpa using hdn))
  have Hmono := zeros_mono w hdn
  simp only [one_mul] at E
  omega

theorem zero_sum_cap (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n b : Nat)
    (hb : b≤n-ones w n) (H : ∀ d∈zeroSet w n,n-d≤b) (ho : 0<ones w n) :
    (∑ d∈zeroSet w n,ret p w n d)≤p^(ones w n-1)*(1-p)^(n-ones w n-b)*(1-(1-p)^b) := by
  let z:=n-ones w n
  let q:=1-p
  have hq0 : 0<q:=by dsimp [q];linarith
  have hq1 : q<1:=by dsimp [q];linarith
  have he : (∑ d∈zeroSet w n,ret p w n d)=p^(ones w n)*(∑ d∈zeroSet w n,q^(z-(n-d))) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro d hd
    have E:=zeroSet_properties w n d hd
    rw [suffix_formula p hp hq w n d E.2.1.le,if_pos E.2.2.1,E.2.2.2,Nat.sub_zero,Nat.sub_zero]
  rw [he]
  have HI : (zeroSet w n).image (fun d=>z-(n-d)) ⊆ (range b).image (fun i=>z-b+i) := by
    intro x hx
    obtain ⟨d,hd,rfl⟩:=mem_image.mp hx
    have E:=zeroSet_properties w n d hd
    have J:=H d hd
    change z-(n-d) ∈ _
    have hdb:b-(n-d)<b:=by omega
    refine mem_image.mpr ⟨b-(n-d),mem_range.mpr hdb,?_⟩
    omega
  have HS : (∑ d∈zeroSet w n,q^(z-(n-d)))≤q^(z-b)*(∑ i∈range b,q^i) := by
    calc
      _ = ∑ x∈(zeroSet w n).image (fun d=>z-(n-d)),q^x := by
        rw [sum_image];exact zeroSet_inj w n
      _ ≤ ∑ x∈(range b).image (fun i=>z-b+i),q^x := sum_le_sum_of_subset_of_nonneg HI (fun i _ _=>pow_nonneg hq0.le _)
      _ = _ := by
        rw [sum_image,mul_sum]
        · apply sum_congr rfl;intro i hi;rw [pow_add]
        · intro a ha c hc eq;omega
  have HG:=geom_sum_mul_neg q b
  have HH : p*(∑ i∈range b,q^i)=1-q^b := by dsimp [q] at HG ⊢;linarith
  have HO: p^(ones w n)=p^(ones w n-1)*p := by rw [←pow_succ];congr 1;omega
  calc
    _ ≤ p^(ones w n)*(q^(z-b)*(∑ i∈range b,q^i)) := mul_le_mul_of_nonneg_left HS (pow_nonneg hp.le _)
    _ = _ := by rw [HO];change _=p^(ones w n-1)*q^(z-b)*(1-q^b);rw [←HH];ring

theorem positive_sum_cap (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n b : Nat)
    (HL : ∀ d∈posSet w n,b≤(n-ones w n)-((n-d)-ones w (n-d))) (ho : 2≤ones w n) :
    (∑ d∈posSet w n,ret p w n d)≤
      (∑ k∈(range (ones w n)).erase 0,p^k)-p^(ones w n-1)*(1-(1-p)^b) := by
  let j:=ones w n
  let q:=1-p
  let F (k : Nat) : Real:=if k=j-1 then p^k*q^b else p^k
  have hq0 : 0<q:=by dsimp [q];linarith
  have hq1 : q<1:=by dsimp [q];linarith
  have Hnon (k : Nat) : 0≤F k := by unfold F;split <;> positivity
  have Hpt (d : Nat) (hd : d∈posSet w n) : ret p w n d≤F (j-ones w (n-d)) := by
    have E:=posSet_properties w n d hd
    have Hz:=HL d hd
    rw [suffix_formula p hp hq w n d E.2.1.le,if_pos E.2.2.1]
    change p^(j-ones w (n-d))*q^((n-ones w n)-((n-d)-ones w (n-d)))≤F _
    unfold F
    split
    · apply mul_le_mul_of_nonneg_left _ (pow_nonneg hp.le _)
      rw [show (n-ones w n)-((n-d)-ones w (n-d))=b+((n-ones w n)-((n-d)-ones w (n-d))-b) by omega,pow_add]
      exact mul_le_of_le_one_right (pow_nonneg hq0.le _) (pow_le_one₀ hq0.le hq1.le)
    · exact mul_le_of_le_one_right (pow_nonneg hp.le _) (pow_le_one₀ hq0.le hq1.le)
  have Hmem:j-1∈(range j).erase 0:=mem_erase.mpr ⟨by omega,mem_range.mpr (by omega)⟩
  have HE : (∑ k∈(range j).erase 0,F k)=(∑ k∈(range j).erase 0,p^k)-p^(j-1)*(1-q^b) := by
    rw [←sum_erase_add _ F Hmem,←sum_erase_add _ (fun k=> p^k) Hmem]
    have HX : (∑ k∈((range j).erase 0).erase (j-1),F k)=∑ k∈((range j).erase 0).erase (j-1),p^k := by
      apply sum_congr rfl
      intro k hk
      simp [F,(mem_erase.mp hk).1]
    rw [HX]
    simp only [F,if_pos rfl]
    ring
  calc
    _ ≤ ∑ d∈posSet w n,F (j-ones w (n-d)) := sum_le_sum Hpt
    _ = ∑ k∈(posSet w n).image (fun d=>j-ones w (n-d)),F k := by rw [sum_image];exact posSet_inj w n
    _ ≤ ∑ k∈(range j).erase 0,F k := sum_le_sum_of_subset_of_nonneg (posSet_image w n) (fun k _ _=>Hnon k)
    _ = _ := HE

/-- Actual normalized waiting mean for every binary word containing at least
    two copies of the distinguished symbol is bounded by its pure power. -/
theorem normalized_fixed_count_upper (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho : 2≤ones w n) : coin p w n*mean (lawOf hp hq w n)≤∑ k∈range (ones w n),p^k := by
  obtain ⟨b,hb,hb0,HB,_⟩:=zero_cap w n
  have H1:=zero_sum_cap p hp hq w n b hb HB (by omega)
  have H2:=positive_sum_cap p hp hq w n b (fun d hd=>by
    have E:=posSet_properties w n d hd
    exact period_zero_loss w n d b E.1 E.2.1.le E.2.2.1 (by omega) hb0) ho
  have H3 : (1-p)^(n-ones w n-b)≤1:=pow_le_one₀ (by linarith) (by linarith)
  have H4 : 0≤1-(1-p)^b:=sub_nonneg.mpr (pow_le_one₀ (by linarith) (by linarith))
  have H5 : p^(ones w n-1)*(1-p)^(n-ones w n-b)*(1-(1-p)^b)≤p^(ones w n-1)*(1-(1-p)^b) := by
    exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (pow_nonneg hp.le _) H3) H4
  rw [split_normalized p hp hq w n (by have:=ones_le w n;omega),←sum_erase_add _ (fun k=>p^k) (mem_range.mpr (show 0<ones w n by omega)),pow_zero]
  linarith

theorem zero_cap_disjoint (w : Bits) (n b : Nat) (ho : 0<ones w n)
    (hb : ones w b=0) (hcap : b≤n-ones w n) (H : 0<b→border w n b) :
    2*b≤n-ones w n := by
  by_cases h : b=0
  · omega
  · have E:=H (by omega)
    have hd:n-b>0:=by omega
    have K:=period_zero_loss w n (n-b) b hd (by omega) E.2 ho hb
    rw [show n-(n-b)=b by omega,hb,Nat.sub_zero] at K
    omega

theorem mixed_border_loses_zero (w : Bits) (n d : Nat) (hm : 0<n-ones w n)
    (hd : d∈posSet w n) : 1≤(n-ones w n)-((n-d)-ones w (n-d)) := by
  have E:=posSet_properties w n d hd
  by_cases H : (n-d)-ones w (n-d)=0
  · omega
  · have HB : border (fun i=> !(w i)) n (n-d):=by
      refine ⟨by omega,?_⟩
      rw [show n-(n-d)=d by omega]
      intro i hi
      exact congrArg Bool.not (E.2.2.1 i hi)
    have Hpos : 0<ones (fun i=> !(w i)) (n-d):=by rw [complement_ones];omega
    have T:=proper_border_positive_strict (fun i=> !(w i)) (by omega) HB Hpos
    rw [complement_ones,complement_ones] at T
    omega

/-- Strict bound for every mixed word with at least two distinguished symbols. -/
theorem normalized_fixed_count_strict (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho : 2≤ones w n) (hm : 0<n-ones w n) : coin p w n*mean (lawOf hp hq w n)<∑ k∈range (ones w n),p^k := by
  obtain ⟨b,hb,hb0,HB,Hborder⟩:=zero_cap w n
  have H1:=zero_sum_cap p hp hq w n b hb HB (by omega)
  have H2:=positive_sum_cap p hp hq w n (max b 1) (fun d hd=>by
    have E:=posSet_properties w n d hd
    have H:=period_zero_loss w n d b E.1 E.2.1.le E.2.2.1 (by omega) hb0
    exact max_le H (mixed_border_loses_zero w n d hm hd)) ho
  have Hq0 : 0<1-p:=by linarith
  have Hq1 : 1-p<1:=by linarith
  have Hstrict : p^(ones w n-1)*(1-p)^(n-ones w n-b)*(1-(1-p)^b)<p^(ones w n-1)*(1-(1-p)^(max b 1)) := by
    by_cases h : b=0
    · subst b
      simp only [Nat.zero_le, max_eq_right, pow_zero,sub_self,mul_zero,pow_one]
      have H:0<1-(1-p):=by linarith
      positivity
    · rw [max_eq_left (by omega)]
      have hdisj:=zero_cap_disjoint w n b (by omega) hb0 hb Hborder
      have hz : 0<n-ones w n-b:=by omega
      have H3 : (1-p)^(n-ones w n-b)<1:=pow_lt_one₀ Hq0.le Hq1 (by omega)
      have H4 : 0<1-(1-p)^b:=sub_pos.mpr (pow_lt_one₀ Hq0.le Hq1 h)
      exact mul_lt_mul_of_pos_right (mul_lt_of_lt_one_right (pow_pos hp _) H3) H4
  rw [split_normalized p hp hq w n (by have:=ones_le w n;omega),←sum_erase_add _ (fun k=>p^k) (mem_range.mpr (show 0<ones w n by omega)),pow_zero]
  linarith

/-- With exactly one distinguished symbol, the explicit zero-border length
    gives the sharp discrete scalar upper bound 1+q^b−q^(2b). -/
theorem normalized_singleton_bound (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho : ones w n=1) : ∃ b : Nat, 2*b≤n-1 ∧
    coin p w n*mean (lawOf hp hq w n)≤1+(1-p)^b-(1-p)^(2*b) := by
  obtain ⟨b,hb,hb0,HB,Hborder⟩:=zero_cap w n
  have Hdisj:=zero_cap_disjoint w n b (by omega) hb0 hb Hborder
  refine ⟨b,by omega,?_⟩
  have H1:=zero_sum_cap p hp hq w n b hb HB (by omega)
  have Hnil : posSet w n=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro d hd
    have E:=posSet_properties w n d hd
    have Hbb : border w n (n-d):=⟨by omega,by rw [show n-(n-d)=d by omega];exact E.2.2.1⟩
    have T:=proper_border_positive_strict w (show n-d<n by omega) Hbb E.2.2.2
    omega
  have Hq0 : 0≤1-p:=by linarith
  have Hq1 : 1-p≤1:=by linarith
  have H3 : (1-p)^(n-ones w n-b)≤(1-p)^b:=by
    rw [show n-ones w n-b=b+(n-ones w n-2*b) by omega,pow_add]
    exact mul_le_of_le_one_right (pow_nonneg Hq0 _) (pow_le_one₀ Hq0 Hq1)
  have H4 : 0≤1-(1-p)^b:=sub_nonneg.mpr (pow_le_one₀ Hq0 Hq1)
  have H5:=mul_le_mul_of_nonneg_right H3 H4
  rw [ho,Nat.sub_self,pow_zero,one_mul] at H1
  rw [ho] at H5
  rw [split_normalized p hp hq w n (by have:=ones_le w n;omega),Hnil,sum_empty,add_zero,show 2*b=b+b by omega,pow_add]
  linarith

/-- Actual normalized first-hit expectation bound, not merely a border surrogate. -/
theorem actual_expectation_fixed_count_upper (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho : 2≤ones w n) : coin p w n*(∑' j:Nat,(j:Real)*full (lawOf hp hq w n) j)≤∑ k∈range (ones w n),p^k := by
  rw [mean_expectation _ (RiisRenewalMean.coin_pos hp hq w n)]
  exact normalized_fixed_count_upper p hp hq w n ho

end RiisAllBiasFixedCount
#print axioms RiisAllBiasFixedCount.split_normalized
#print axioms RiisAllBiasFixedCount.zero_cap
#print axioms RiisAllBiasFixedCount.period_zero_loss
#print axioms RiisAllBiasFixedCount.normalized_fixed_count_upper
#print axioms RiisAllBiasFixedCount.normalized_fixed_count_strict
#print axioms RiisAllBiasFixedCount.normalized_singleton_bound
#print axioms RiisAllBiasFixedCount.actual_expectation_fixed_count_upper
