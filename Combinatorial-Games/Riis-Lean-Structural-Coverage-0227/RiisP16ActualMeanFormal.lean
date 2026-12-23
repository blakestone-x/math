import Mathlib
import RiisP16NormalizationFormal
namespace RiisP16MeanInjectivity
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation

theorem datum_full (w : Bits) (m : Nat) (hm : 0 < m) :
    datum w m m=some (m-ones w m) := by
  apply datum_some _ _ _ hm
  exact ⟨le_rfl,by rw [Nat.sub_self]; exact full_overlap w m⟩

theorem datum_equal_length (a b : Bits) (m n : Nat) (hm : 0 < m) (hn : 0 < n)
    (H : ∀ j, datum a m j=datum b n j) : m=n := by
  have ha : datum b n m=some (m-ones a m) := (H m).symm.trans (datum_full a m hm)
  have hb : datum a m n=some (n-ones b n) := (H n).trans (datum_full b n hn)
  exact Nat.le_antisymm (datum_some_bound b n m _ ha).2.2.1
      (datum_some_bound a m n _ hb).2.2.1

theorem datum_equal_sameProfile (a b : Bits) (m : Nat)
    (H : ∀ j, datum a m j=datum b m j) : sameProfile a b m := by
  intro j hj hj0
  constructor
  · constructor
    · intro ha
      exact (datum_agree_counts a b m m j (H j) hj0 ⟨hj,ha⟩).1.2
    · intro hb
      exact (datum_agree_counts b a m m j (H j).symm hj0 ⟨hj,hb⟩).1.2
  · intro ha
    exact (datum_agree_counts a b m m j (H j) hj0 ⟨hj,ha⟩).2

/-- Equal exact reciprocal sums for two nonempty words imply an actual
    half-credit tie at p=1/16, by reconstructed first-hit laws. -/
theorem equal_borderMean_ties (a b : Bits) (m n N : Nat)
    (hm0 : 0 < m) (hn0 : 0 < n) (hm : m ≤ N) (hn : n ≤ N)
    (he : borderMeanN a m N=borderMeanN b n N) :
    W (1/16:Real) m n a b=1/2 := by
  have H := borderMean_injective a b m n N hm hn he
  have hlen := datum_equal_length a b m n hm0 hn0 H
  subst n
  have H' := datum_equal_sameProfile a b m H
  have hp : 0 <(1/16:Real) := by norm_num
  have hq : (1/16:Real)< 1 := by norm_num
  rw [profile_race_left hp hq H' b m]
  have HS := score_swap (lawOf hp hq b m) (lawOf hp hq b m) m m
  rw [score_half_unequal hp hq] at HS
  linarith

end RiisP16MeanInjectivity
#print axioms RiisP16MeanInjectivity.equal_borderMean_ties

namespace RiisP16ActualMean
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation RiisP16MeanInjectivity
open RiisRenewalMean RiisKernelIdentity RiisP16Normalization
open Finset
open scoped BigOperators
set_option maxHeartbeats 2000000
theorem inv_coin_formula (w : Bits) (j : Nat) :
    1/coin p w j=(16:Real)^j/(15:Real)^(j-ones w j) := by
  rw [coin_formula]
  unfold p q
  rw [div_pow,div_pow,one_pow,div_mul_div_comm]
  rw [← pow_add,Nat.add_sub_of_le (ones_le w j)]
  field_simp

noncomputable def val (w : Bits) (m j : Nat) : Real :=
  match datum w m j with
  | none => 0
  | some z => (16:Real)^j/(15:Real)^z

theorem val_above (w : Bits) (m j : Nat) (h : m < j) : val w m j=0 := by
  unfold val datum
  have H : ¬ (0 < j ∧ border w m j) := fun H=> (not_le_of_gt h) H.2.1
  rw [if_neg H]

theorem val_zero (w : Bits) (m : Nat) : val w m 0=0 := by simp [val,datum]

theorem actual_mean_eq (w : Bits) (m N : Nat) (hN : m ≤ N) :
    mean (lawOf hp hq w m)=(borderMeanN w m N:Real) := by
  unfold mean borderMeanN
  push_cast
  have Hr : (∑ i∈range (N+1), ((match datum w m i with | none => 0 | some z => (16:Rat)^i/(15:Rat)^z):Rat):Real) =
    ∑ i∈range (N+1),val w m i := by
    push_cast
    apply sum_congr rfl
    intro i hi
    cases H : datum w m i <;> simp [H,val]
  refine Eq.trans ?_ Hr.symm
  have Htrim : (∑ i∈range (N+1),val w m i)=∑ i∈range (m+1),val w m i := by
    symm
    apply sum_subset (range_mono (by omega))
    intro i hi hnot
    have Hnot : ¬ i < m + 1 := fun H => hnot (mem_range.mpr H)
    exact val_above w m i (by omega)
  rw [Htrim,sum_range_succ',val_zero,add_zero]
  rw [← sum_range_reflect]
  apply sum_congr rfl
  intro d hd
  have hdm := mem_range.mp hd
  rw [actual_h_border hp hq w m (m-1-d) (by omega)]
  have Hidx : m-(m-1-d)=d+1 := by omega
  rw [Hidx]
  unfold val datum
  by_cases H : overlap w m (m-1-d)
  · have Hb : border w m (d+1) := ⟨by omega,by rw [show m-(d+1)=m-1-d by omega];exact H⟩
    rw [if_pos H,if_pos (show 0<d+1 ∧ border w m (d+1) from ⟨by omega,Hb⟩)]
    exact inv_coin_formula w (d+1)
  · rw [if_neg H,if_neg]
    intro K
    exact H (by have E:=K.2.2; rwa [show m-(d+1)=m-1-d by omega] at E)

theorem equal_actual_means_tie (a b : Bits) (m n : Nat) (hm : 0 < m) (hn : 0 < n)
    (h : mean (lawOf hp hq a m)=mean (lawOf hp hq b n)) :
    W p m n a b=1/2 := by
  let N := max m n
  have H1 := actual_mean_eq a m N (le_max_left m n)
  have H2 := actual_mean_eq b n N (le_max_right m n)
  have H : borderMeanN a m N=borderMeanN b n N := by exact_mod_cast H1.symm.trans (h.trans H2)
  exact equal_borderMean_ties a b m n N hm hn (le_max_left m n) (le_max_right m n) H
end RiisP16ActualMean
#print axioms RiisP16ActualMean.equal_actual_means_tie

