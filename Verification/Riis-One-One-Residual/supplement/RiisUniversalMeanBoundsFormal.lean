import Mathlib
import RiisP16NormalizationFormal
open Finset
noncomputable section
namespace RiisUniversalMeanBounds
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity RiisBorderCounts
set_option maxHeartbeats 2000000

theorem normalized_mean_sum (w : Bits) (n : Nat) :
    coin p w n*mean (lawOf hp hq w n)=∑ d∈range n,ret p w n d := by
  unfold mean
  rw [mul_sum]
  apply sum_congr rfl
  intro d hd
  change coin p w n*(ret p w n d/coin p w n)=_
  field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']

theorem ret_le_qpow (w : Bits) (n d : Nat) (hd : d≤n) : ret p w n d≤q^d := by
  rw [ret_formula w n d hd]
  split_ifs with H
  · let a:=ones w n-ones w (n-d)
    let b:=(n-ones w n)-((n-d)-ones w (n-d))
    have Ha:=ones_mono w (Nat.sub_le n d)
    have Hb:=zeros_mono w (Nat.sub_le n d)
    have Hn:=ones_le w n
    have Hm:=ones_le w (n-d)
    have E:a+b=d:=by unfold a b;omega
    change p^a*q^b≤q^d
    have H1:p^a≤q^a:=pow_le_pow_left₀ hp.le (by norm_num [p,q]) _
    have H2:=mul_le_mul_of_nonneg_right H1 (pow_nonneg (show 0≤q by norm_num [q]) b)
    rw [←pow_add,E] at H2
    exact H2
  · exact pow_nonneg (by norm_num [q]) _

theorem normalized_all_le16 (w : Bits) (n : Nat) :
    coin p w n*mean (lawOf hp hq w n)≤16 := by
  rw [normalized_mean_sum]
  have H:=sum_le_sum (fun d hd=>ret_le_qpow w n d (mem_range.mp hd).le)
  have E:=geo_le q (by norm_num [q]) (by norm_num [q]) n
  have F:1/(1-q)=16:=by norm_num [q]
  rw [F] at E
  exact H.trans E

theorem normalized_positive_le2 (w : Bits) (n : Nat) (ho : 0<ones w n) :
    coin p w n*mean (lawOf hp hq w n)≤2 := by
  by_cases H:2≤ones w n
  · exact (p16_normalized_mean_bound w n H).trans (by norm_num)
  · have h1:ones w n=1:=by omega
    have hn : 0<n:=by have:=ones_le w n;omega
    rw [normalized_mean_split w n hn]
    have Hp:=pos_ret_sum_le w n
    rw [h1] at Hp
    simp at Hp
    have Hz:=zero_ret_sum_le w n
    have HG:=geo_le q (by norm_num [q]) (by norm_num [q]) (n-ones w n+1)
    have E:1/(1-q)=16:=by norm_num [q]
    rw [E] at HG
    rw [h1,pow_one] at Hz
    rw [h1] at HG
    have HZ := Hz.trans (mul_le_mul_of_nonneg_left HG hp.le)
    have HZ1 : (∑ d∈zeroSet w n,ret p w n d)≤1 := by simpa only [show p*16=1 by norm_num [p]] using HZ
    linarith

end RiisUniversalMeanBounds
#print axioms RiisUniversalMeanBounds.normalized_all_le16
#print axioms RiisUniversalMeanBounds.normalized_positive_le2

