import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic
namespace Ising
open Real
noncomputable def M (k t:ℕ):ℝ:=2*(t:ℝ)-k
noncomputable def W (k t:ℕ):ℝ:=(M k t^2-k)/2

noncomputable def weight (k:ℕ) (a b:ℝ) (t:ℕ):ℝ:=
  (k.choose t:ℝ)*a^(M k t)*b^(W k t)

noncomputable def pCoeff (k:ℕ) (a b η:ℝ) (t:ℕ):ℝ:=
  (k.choose t:ℝ)*a^(M k t)*(b*η)^(W k t)
noncomputable def qCoeff (k:ℕ) (a b η:ℝ) (t:ℕ):ℝ:=
  (k.choose t:ℝ)*a^(-M k t)*(b/η)^(W k t)

theorem weight_pos (k t:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b) (ht:t≤k):
    0<weight k a b t := by
  unfold weight
  have hc:0<(k.choose t:ℝ):=by exact_mod_cast Nat.choose_pos ht
  positivity

theorem choose_ratio (k t:ℕ) (ht:0<t) (hk:t≤k):
    (k.choose (t-1):ℝ)/(k.choose t:ℝ)=(t:ℝ)/((k:ℝ)-t+1) := by
  have h:=Nat.choose_succ_right_eq k (t-1)
  have ht':t-1+1=t:=by omega
  rw [ht'] at h
  have hsub:(k:ℝ)-(t:ℝ)+1=(k-(t-1):ℕ):=by
    rw [Nat.cast_sub (by omega : t-1≤k),Nat.cast_sub (by omega : 1≤t)]
    push_cast
    ring
  rw [hsub]
  apply (div_eq_div_iff (by exact_mod_cast (Nat.choose_pos hk).ne') (by exact_mod_cast (show 0<k-(t-1) by omega).ne')).2
  exact_mod_cast (h.symm.trans (Nat.mul_comm _ _))

theorem paired_choose (k t:ℕ) (ht:0<t) (hk:t≤k):
    k.choose (k+1-t)=k.choose (t-1) := by
  rw [show k+1-t=k-(t-1) by omega,Nat.choose_symm (by omega)]

theorem paired_M (k t:ℕ) (hk:t≤k):
    M k (k+1-t)=2-M k t := by
  unfold M
  rw [Nat.cast_sub (by omega : t≤k+1)]
  push_cast
  ring

theorem paired_W (k t:ℕ) (hk:t≤k):
    W k (k+1-t)-W k t= -2*(M k t-1) := by
  unfold W
  rw [paired_M k t hk]
  ring

theorem paired_weight_ratio (k t:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b) (ht:0<t) (hk:t≤k):
    weight k a b (k+1-t)/weight k a b t =
      (t:ℝ)/((k:ℝ)-t+1)*(a*b)^(-2*(M k t-1)) := by
  unfold weight
  rw [paired_choose k t ht hk]
  have hsplit:
      (k.choose (t-1):ℝ)*a^(M k (k+1-t))*b^(W k (k+1-t))/
      ((k.choose t:ℝ)*a^(M k t)*b^(W k t))=
      ((k.choose (t-1):ℝ)/(k.choose t:ℝ))*
          (a^(M k (k+1-t))/a^(M k t))*(b^(W k (k+1-t))/b^(W k t)) := by ring
  rw [hsplit,choose_ratio k t ht hk,←Real.rpow_sub ha,←Real.rpow_sub hb,paired_W k t hk]
  have he:M k (k+1-t)-M k t= -2*(M k t-1):=by rw [paired_M k t hk]; ring
  rw [he,Real.mul_rpow ha.le hb.le]
  ring

theorem prev_M (k t:ℕ) (ht:0<t):M k (t-1)=M k t-2 := by
  unfold M
  rw [Nat.cast_sub (by omega : 1≤t)]
  push_cast
  ring

theorem prev_W_diff (k t:ℕ) (ht:0<t):
    W k (t-1)-W k t= -2*(M k t-1) := by
  unfold W
  rw [prev_M k t ht]
  ring

theorem prev_W_sum (k t:ℕ) (ht:0<t):
    W k (t-1)+W k t=(M k t-1)^2+1-k := by
  unfold W
  rw [prev_M k t ht]
  ring

theorem all_parameter_ratio (k t:ℕ) (a b η:ℝ) (ha:0<a) (hb:0<b) (hη:0<η) (ht:0<t) (hk:t≤k):
    qCoeff k a b η (t-1)/pCoeff k a b η t =
      (t:ℝ)/((k:ℝ)-t+1)*(a*b)^(-2*(M k t-1))*η^(-((M k t-1)^2+1-k)) := by
  unfold pCoeff qCoeff
  rw [Real.mul_rpow hb.le hη.le,Real.div_rpow hb.le hη.le]
  have he:
      (k.choose (t-1):ℝ)*a^(-M k (t-1))*(b^(W k (t-1))/η^(W k (t-1)))/
      ((k.choose t:ℝ)*a^(M k t)*(b^(W k t)*η^(W k t)))=
      ((k.choose (t-1):ℝ)/(k.choose t:ℝ))*
      (a^(-M k (t-1))/a^(M k t))*(b^(W k (t-1))/b^(W k t))*
      (1/(η^(W k (t-1))*η^(W k t))) := by ring
  rw [he,choose_ratio k t ht hk,←Real.rpow_sub ha,←Real.rpow_sub hb,prev_W_diff k t ht,
      ←Real.rpow_add hη,prev_W_sum k t ht,one_div,←Real.rpow_neg hη.le]
  have hm:-M k (t-1)-M k t= -2*(M k t-1):=by rw [prev_M k t ht]; ring
  rw [hm,Real.mul_rpow ha.le hb.le]
  ring
end Ising

#print axioms Ising.weight_pos
#print axioms Ising.choose_ratio
#print axioms Ising.paired_choose
#print axioms Ising.paired_M
#print axioms Ising.paired_W
#print axioms Ising.paired_weight_ratio
#print axioms Ising.prev_M
#print axioms Ising.prev_W_diff
#print axioms Ising.prev_W_sum
#print axioms Ising.all_parameter_ratio
