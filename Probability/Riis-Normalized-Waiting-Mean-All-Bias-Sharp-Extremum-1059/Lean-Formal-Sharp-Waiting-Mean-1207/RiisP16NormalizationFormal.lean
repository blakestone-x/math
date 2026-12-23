import Mathlib
import RiisP16MeanFormal
import RiisRenewalMeanFormal
/-! Distinct positive border letter counts for actual words; supplies the
    small-composition normalized mean bound at p=1/16. -/
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisBorderCounts
open RiisUnequal RiisProfile RiisBorderGeometry

def oneSet (w : Bits) (m : Nat) : Finset Nat := (range m).filter (fun i=> w i=true)

theorem ones_card (w : Bits) (m : Nat) : ones w m=(oneSet w m).card := by
  unfold ones oneSet
  rw [← sum_filter]
  simp

theorem ones_mono (w : Bits) {j m : Nat} (h : j ≤ m) : ones w j ≤ ones w m := by
  unfold ones
  exact sum_le_sum_of_subset_of_nonneg (range_mono h) (fun i _ _=> by split <;> omega)

theorem zeros_mono (w : Bits) {j m : Nat} (hj : j ≤ m) : j-ones w j ≤ m-ones w m := by
  have H := ones_increment w j (m-j)
  rw [Nat.add_sub_cancel' hj] at H
  have H1 := ones_le w j
  have H2 := ones_le w m
  omega

/-- A proper genuine border cannot contain all occurrences of a letter,
    if it contains a positive count of that letter. -/
theorem proper_border_positive_strict (w : Bits) {m j : Nat} (hj : j < m)
    (hb : border w m j) (hpos : 0 < ones w j) : ones w j < ones w m := by
  have Hle := ones_mono w hj.le
  by_contra! H
  have he : ones w j=ones w m := by omega
  have Hsub : oneSet w j⊆oneSet w m := by
    intro i hi
    have H := mem_filter.mp hi
    exact mem_filter.mpr ⟨mem_range.mpr ((mem_range.mp H.1).trans_le hj.le),H.2⟩
  have Hset : oneSet w j=oneSet w m := eq_of_subset_of_card_le Hsub (by
    rw [← ones_card,← ones_card,he])
  have Hnon : (oneSet w m).Nonempty := card_pos.mp (by rw [← ones_card,← he];exact hpos)
  let i := (oneSet w m).max' Hnon
  have him : i∈oneSet w m := max'_mem _ _
  have hij : i∈oneSet w j := Hset.symm ▸ him
  have hi := mem_filter.mp hij
  have hi' : i < j := mem_range.mp hi.1
  have hs := hb.2 i (by have := hb.1;omega)
  have Hshift : m-j+i∈oneSet w m := mem_filter.mpr ⟨mem_range.mpr (by omega),hs.trans hi.2⟩
  have Hmax := le_max' (oneSet w m) _ Hshift
  change m-j+i ≤ i at Hmax
  omega

theorem distinct_positive_counts (w : Bits) {m j k : Nat}
    (hj : border w m j) (hk : border w m k) (hne : j≠k)
    (hpj : 0 < ones w j) (hpk : 0 < ones w k) :
    ones w j≠ones w k := by
  rcases lt_or_gt_of_ne hne with H|H
  · exact (proper_border_positive_strict w H (borderNested w m j k H.le hj hk) hpj).ne
  · exact (proper_border_positive_strict w H (borderNested w m k j H.le hk hj) hpk).ne'

end RiisBorderCounts
#print axioms RiisBorderCounts.proper_border_positive_strict
#print axioms RiisBorderCounts.distinct_positive_counts


namespace RiisP16Normalization
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisRenewalMean RiisKernelIdentity
def p : Real := 1/16
def q : Real := 15/16
theorem hp : 0 < p := by norm_num [p]
theorem hq : p < 1 := by norm_num [p]
theorem qp : 1-p=q := by norm_num [p,q]

theorem coin_formula (w : Bits) (m : Nat) :
    coin p w m=p^(ones w m)*q^(m-ones w m) := by rw [coin_ones,qp]

theorem suffix_coin_formula (w : Bits) (n d : Nat) (hd : d ≤ n) :
    coin p (fun i=> w (n-d+i)) d =
      p^(ones w n-ones w (n-d))*q^((n-ones w n)-((n-d)-ones w (n-d))) := by
  have ho := ones_mono w (Nat.sub_le n d)
  have hz := zeros_mono w (Nat.sub_le n d)
  have HE := RiisRenewalMean.coin_split p w n d hd
  have HC : coin p (fun i=> w (n-d+i)) d=coin p w n/coin p w (n-d) := by
    apply (eq_div_iff (RiisRenewalMean.coin_pos hp hq w _).ne').2
    rw [mul_comm]
    exact HE.symm
  rw [HC,coin_formula,coin_formula]
  have H1 : p^(ones w n)=p^(ones w (n-d))*p^(ones w n-ones w (n-d)) := by
    rw [← pow_add,Nat.add_sub_of_le ho]
  have H2 : q^(n-ones w n)=q^((n-d)-ones w (n-d))*q^((n-ones w n)-((n-d)-ones w (n-d))) := by
    rw [← pow_add,Nat.add_sub_of_le hz]
  rw [H1,H2]
  have hq0 : 0 < q := by norm_num [q]
  field_simp [(pow_pos hp _).ne',(pow_pos hq0 _).ne']
  ring

theorem ret_formula (w : Bits) (n d : Nat) (hd : d ≤ n) :
    ret p w n d=if overlap w n d then
      p^(ones w n-ones w (n-d))*q^((n-ones w n)-((n-d)-ones w (n-d))) else 0 := by
  rw [ret_short p w n d hd,suffix_coin_formula w n d hd]

def posSet (w : Bits) (n : Nat) : Finset Nat :=
  ((range n).erase 0).filter (fun d=> overlap w n d ∧ 0 < ones w (n-d))
def zeroSet (w : Bits) (n : Nat) : Finset Nat :=
  ((range n).erase 0).filter (fun d=> overlap w n d ∧ ones w (n-d)=0)

theorem ret_zero (w : Bits) (n : Nat) : ret p w n 0=1 := by
  rw [ret_short p w n 0 (by omega)]
  simp [overlap,coin]

theorem normalized_mean_split (w : Bits) (n : Nat) (hn : 0 < n) :
    coin p w n*mean (lawOf hp hq w n)=
      1+(∑ d∈posSet w n,ret p w n d)+(∑ d∈zeroSet w n,ret p w n d) := by
  unfold mean
  rw [mul_sum]
  have H (d : Nat) : coin p w n*h (lawOf hp hq w n) d=ret p w n d := by
    change coin p w n*(ret p w n d/coin p w n)=_
    field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']
  simp_rw [H]
  rw [← sum_erase_add (range n) (fun d=> ret p w n d) (mem_range.mpr hn),ret_zero]
  unfold posSet zeroSet
  rw [sum_filter,sum_filter]
  have HE :
      (∑ d∈(range n).erase 0,ret p w n d)=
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
      simp [hO,ret_formula w n d hdn.le]
  rw [HE]
  ring

theorem posSet_properties (w : Bits) (n d : Nat) (hd : d∈posSet w n) :
    0 < d ∧ d < n ∧ overlap w n d ∧ 0 < ones w (n-d) := by
  have H := mem_filter.mp hd
  have H' := mem_erase.mp H.1
  exact ⟨Nat.pos_of_ne_zero H'.1,mem_range.mp H'.2,H.2⟩

theorem zeroSet_properties (w : Bits) (n d : Nat) (hd : d∈zeroSet w n) :
    0 < d ∧ d < n ∧ overlap w n d ∧ ones w (n-d)=0 := by
  have H := mem_filter.mp hd
  have H' := mem_erase.mp H.1
  exact ⟨Nat.pos_of_ne_zero H'.1,mem_range.mp H'.2,H.2⟩

theorem posSet_inj (w : Bits) (n : Nat) :
    Set.InjOn (fun d=> ones w n-ones w (n-d)) ↑(posSet w n) := by
  intro a ha b hb H
  have HA := posSet_properties w n a ha
  have HB := posSet_properties w n b hb
  have h1 := ones_mono w (Nat.sub_le n a)
  have h2 := ones_mono w (Nat.sub_le n b)
  change ones w n-ones w (n-a)=ones w n-ones w (n-b) at H
  have he : ones w (n-a)=ones w (n-b) := by omega
  by_cases hh : a=b
  · exact hh
  · exfalso
    have han := HA.2.1
    have hbn := HB.2.1
    have hne : n-a≠n-b := by omega
    have hba : border w n (n-a) := ⟨Nat.sub_le _ _,by rw [show n-(n-a)=a by omega]; exact HA.2.2.1⟩
    have hbb : border w n (n-b) := ⟨Nat.sub_le _ _,by rw [show n-(n-b)=b by omega]; exact HB.2.2.1⟩
    exact distinct_positive_counts w hba hbb hne HA.2.2.2 HB.2.2.2 he

theorem posSet_image (w : Bits) (n : Nat) :
    (posSet w n).image (fun d=> ones w n-ones w (n-d)) ⊆ (range (ones w n)).erase 0 := by
  intro r hr
  obtain ⟨d,hd,rfl⟩ := mem_image.mp hr
  have H := posSet_properties w n d hd
  have hB : border w n (n-d) := ⟨Nat.sub_le _ _,by rw [show n-(n-d)=d by have := H.2.1; omega]; exact H.2.2.1⟩
  have hs := proper_border_positive_strict w (show n-d < n by omega) hB H.2.2.2
  exact mem_erase.mpr ⟨by omega,mem_range.mpr (by omega)⟩

theorem pos_ret_sum_le (w : Bits) (n : Nat) :
    (∑ d∈posSet w n,ret p w n d)≤∑ i∈(range (ones w n)).erase 0,p^i := by
  calc
    _ ≤ ∑ d∈posSet w n,p^(ones w n-ones w (n-d)) := by
      apply sum_le_sum
      intro d hd
      have H := posSet_properties w n d hd
      rw [ret_formula w n d H.2.1.le,if_pos H.2.2.1]
      exact mul_le_of_le_one_right (pow_nonneg hp.le _) (pow_le_one₀ (by norm_num [q]) (by norm_num [q]))
    _ = ∑ d∈(posSet w n).image (fun d=> ones w n-ones w (n-d)),p^d := by
      rw [sum_image]
      exact posSet_inj w n
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (posSet_image w n) (fun i _ _=> pow_nonneg hp.le _)

theorem zeroSet_inj (w : Bits) (n : Nat) :
    Set.InjOn (fun d=>(n-ones w n)-(n-d)) ↑(zeroSet w n) := by
  intro a ha b hb he
  have HA := zeroSet_properties w n a ha
  have HB := zeroSet_properties w n b hb
  have HA' := zeros_mono w (Nat.sub_le n a)
  have HB' := zeros_mono w (Nat.sub_le n b)
  rw [HA.2.2.2,Nat.sub_zero] at HA'
  rw [HB.2.2.2,Nat.sub_zero] at HB'
  change (n-ones w n)-(n-a)=(n-ones w n)-(n-b) at he
  have han := HA.2.1
  have hbn := HB.2.1
  omega

theorem zero_ret_sum_le (w : Bits) (n : Nat) :
    (∑ d∈zeroSet w n,ret p w n d)≤
      p^(ones w n)*(∑ i∈range (n-ones w n+1),q^i) := by
  have he : (∑ d∈zeroSet w n,ret p w n d)=
      p^(ones w n)*(∑ d∈zeroSet w n,q^((n-ones w n)-(n-d))) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro d hd
    have H := zeroSet_properties w n d hd
    rw [ret_formula w n d H.2.1.le,if_pos H.2.2.1,H.2.2.2,Nat.sub_zero,Nat.sub_zero]
  rw [he]
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg hp.le _)
  calc
    _ = ∑ i∈(zeroSet w n).image (fun d=>(n-ones w n)-(n-d)),q^i := by
      rw [sum_image]
      exact zeroSet_inj w n
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (by
        intro i hi
        obtain ⟨d,hd,rfl⟩ := mem_image.mp hi
        exact mem_range.mpr (by omega)) (fun i _ _=> pow_nonneg (by norm_num [q]) _)

theorem geo_le (r : Real) (h0 : 0 ≤ r) (h1 : r < 1) (k : Nat) :
    (∑ i∈range k,r^i)≤ 1/(1-r) := by
  apply (le_div_iff₀ (sub_pos.mpr h1)).2
  have H := geom_sum_mul_neg r k
  linarith [pow_nonneg h0 k]

theorem pos_geo_le (k : Nat) (hk : 0 < k) :
    (∑ i∈(range k).erase 0,p^i)≤ 1/15 := by
  have H := geo_le p hp.le hq k
  rw [← sum_erase_add (range k) (fun i=> p^i) (mem_range.mpr hk),pow_zero] at H
  norm_num [p] at H ⊢
  linarith

theorem p16_normalized_mean_bound (w : Bits) (n : Nat) (ho : 2 ≤ ones w n) :
    coin p w n*mean (lawOf hp hq w n)≤ 9/8 := by
  have Hn : 0 < n := by have := ones_le w n;omega
  rw [normalized_mean_split w n Hn]
  have H1 := pos_ret_sum_le w n
  have H2 := zero_ret_sum_le w n
  have Hq := geo_le q (by norm_num [q]) (by norm_num [q]) (n-ones w n+1)
  have hqinv : 1/(1-q)=16 := by norm_num [q]
  rw [hqinv] at Hq
  have H3 := mul_le_mul_of_nonneg_left Hq (pow_nonneg hp.le (ones w n))
  have Hzero := H2.trans H3
  by_cases H : ones w n=2
  · rw [H] at H1 Hzero
    have Hpos : (∑ i∈(range 2).erase 0,p^i)=1/16 := by norm_num [p]
    rw [Hpos] at H1
    have HZ : p^2*16=1/16 := by norm_num [p]
    rw [HZ] at Hzero
    linarith
  · have H4 := H1.trans (pos_geo_le (ones w n) (by omega))
    have H5 : p^(ones w n)*16≤1/256 := by
      calc
        _ ≤ p^3*16 := mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hp.le hq.le (by omega)) (by norm_num)
        _ = _ := by norm_num [p]
    have H6 := Hzero.trans H5
    linarith

end RiisP16Normalization
#print axioms RiisP16Normalization.p16_normalized_mean_bound

