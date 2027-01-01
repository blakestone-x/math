import CycloPrime
import PadicNormalized
import Observation
import AnglesVal
noncomputable section
namespace Orthoscheme
theorem root_order_gt_two {x:ℂ} (hx:∃ n:ℕ,0<n ∧ x^n=1) (hx1:x≠1) (hxm:x≠-1) :
    2<orderOf x := by
  have hN0 : 0<orderOf x := (isOfFinOrder_iff_pow_eq_one.mpr hx).orderOf_pos
  by_contra! H
  have H' : orderOf x=1 ∨ orderOf x=2 := by omega
  rcases H' with h|h
  · have he:=pow_orderOf_eq_one x
    rw [h,pow_one] at he
    exact hx1 he
  · have he:=pow_orderOf_eq_one x
    rw [h] at he
    have H' : (x-1)*(x+1)=0 := by linear_combination he
    rcases mul_eq_zero.mp H' with H|H
    · exact hx1 (sub_eq_zero.mp H)
    · exact hxm (by linear_combination H)
theorem normalized_two_root_difference {v:AddValuation ℂ (WithTop ℝ)} (hv:NormalizedPlace 2 v)
    {x:ℂ} (hx:∃ n:ℕ,0<n ∧ x^n=1) (hx1:x≠1) (hxm:x≠-1) :
    val v (1-x)≤1/2 ∧ (val v (1-x)=1/2 → x^4=1) := by
  have hN:=root_order_gt_two hx hx1 hxm
  have hPrim : IsPrimitiveRoot x (orderOf x) := ⟨pow_orderOf_eq_one x,fun _ h=>orderOf_dvd_of_pow_eq_one h⟩
  by_cases hpos:0<val v (1-x)
  · obtain ⟨k,hk,hNk,hform⟩:=primitive_positive_place_prime_power Nat.prime_two hv (by omega : 1<orderOf x) hPrim hpos
    have hk2 : 2≤k := by
      by_contra! H
      have h : k=1 := by omega
      rw [h,pow_one] at hNk
      omega
    have htot : (orderOf x).totient=2^(k-1) := by
      rw [hNk,Nat.totient_prime_pow Nat.prime_two hk]
      norm_num
    have htot2 : 2≤(orderOf x).totient := by
      rw [htot]
      exact (show 2^1≤2^(k-1) from Nat.pow_le_pow_right (by norm_num : 0<2) (show 1≤k-1 by omega))
    have H : (0:ℝ)<(orderOf x).totient := by exact_mod_cast Nat.totient_pos.mpr (by omega : 0<orderOf x)
    have hval : val v (1-x)=1/((orderOf x).totient:ℝ) := by
      apply (eq_div_iff H.ne').mpr
      linarith
    have hbound : val v (1-x)≤1/2 := by
      rw [hval]
      apply (div_le_div_iff₀ H (by norm_num : (0:ℝ)<2)).mpr
      exact_mod_cast (show 1*2≤1*(orderOf x).totient by omega)
    refine ⟨hbound,?_⟩
    intro he
    have ht2 : (orderOf x).totient=2 := by
      rw [he] at hform
      have H : ((orderOf x).totient:ℝ)=2 := by linarith
      exact_mod_cast H
    have Hk : k=2 := by
      rw [htot] at ht2
      have hh : 2^(k-1)=2^1 := by simpa using ht2
      have h := Nat.pow_right_injective (by norm_num : 2≤2) hh
      omega
    have h' := pow_orderOf_eq_one x
    rw [hNk,Hk] at h'
    norm_num at h'
    exact h'
  · exact ⟨by linarith,fun h=>False.elim (hpos (by linarith))⟩
theorem val_minus_csum_of_root {v:AddValuation ℂ (WithTop ℝ)} {x:ℂ}
    (hx:∃ n:ℕ,0<n ∧ x^n=1) (hx1:x≠1) :
    2-csum x≠0 ∧ val v (2-csum x)=2*val v (1-x) := by
  have hx0 := (root_phase_integral hx).2.2
  have h1 : 1-x≠0 := sub_ne_zero.mpr (Ne.symm hx1)
  have he : 2-csum x= -(1-x)^2/x := by
    rw [csum]
    field_simp
    ring
  rw [he]
  refine ⟨div_ne_zero (neg_ne_zero.mpr (pow_ne_zero _ h1)) hx0,?_⟩
  rw [val_div v (neg_ne_zero.mpr (pow_ne_zero _ h1)) hx0,val_neg,val_pow v h1,val_root_one v hx]
  ring
theorem rational_phase_orthogonal_orders {v:AddValuation ℂ (WithTop ℝ)} (hv:NormalizedPlace 2 v)
    {x y z:ℂ} (hx:∃ n:ℕ,0<n ∧ x^n=1) (hy:∃ n:ℕ,0<n ∧ y^n=1) (hz:∃ n:ℕ,0<n ∧ z^n=1)
    (hx1:x≠1) (hxm:x≠-1) (hy1:y≠1) (hym:y≠-1)
    (hrel:2+csum z=(2-csum x)*(2-csum y)/4) :
    x^4=1 ∧ y^4=1 := by
  have ⟨hxne,hxv⟩:=val_minus_csum_of_root (v:=v) hx hx1
  have ⟨hyne,hyv⟩:=val_minus_csum_of_root (v:=v) hy hy1
  have hz0 := (root_phase_integral hz).2.2
  have hzne : 2+csum z≠0 := by rw [hrel]; exact div_ne_zero (mul_ne_zero hxne hyne) (by norm_num)
  have hVz := plus_zero_val_nonneg v hz0 (val_root_one v hz) (by simpa [csum,add_assoc] using hzne)
  have h4 : val v (4:ℂ)=2 := by
    letI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    rw [show (4:ℂ)=((4:ℕ):ℂ) by norm_num,hv 4 (by norm_num)]
    have hcheck : padicValNat 2 4=2 := by
      rw [show (4:ℕ)=2^2 by norm_num,padicValNat.pow _ (by norm_num),padicValNat_self,mul_one]
    rw [hcheck]
    norm_num
  have H : 0≤val v (2+csum z) := by simpa [csum,add_assoc] using hVz
  rw [hrel,val_div v (mul_ne_zero hxne hyne) (by norm_num),val_mul v hxne hyne,hxv,hyv,h4] at H
  obtain ⟨hxB,hxE⟩:=normalized_two_root_difference hv hx hx1 hxm
  obtain ⟨hyB,hyE⟩:=normalized_two_root_difference hv hy hy1 hym
  exact ⟨hxE (by linarith),hyE (by linarith)⟩
end Orthoscheme
#print axioms Orthoscheme.root_order_gt_two
#print axioms Orthoscheme.normalized_two_root_difference
#print axioms Orthoscheme.val_minus_csum_of_root
#print axioms Orthoscheme.rational_phase_orthogonal_orders
