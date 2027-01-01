import PalLengthLower
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem growth_sum_bound (g k:ℕ) (hg:2 ≤ g) (hk:0<k):
    ∑i∈Finset.range k,(g:ℝ)^(i+1)/Real.sqrt (i+1:ℝ) ≤ 
      ((g:ℝ)^k/Real.sqrt k)/(1-1/Real.sqrt g):=by
  let r:=Real.sqrt (g:ℝ)
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr0:0<r:=by linarith
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  have hkg:0<Real.sqrt k:=Real.sqrt_pos.2 (by exact_mod_cast hk)
  have Hterm (i:ℕ) (hi:i<k):
      (g:ℝ)^(i+1)/Real.sqrt (i+1:ℝ) ≤ ((g:ℝ)^k/Real.sqrt k)*(1/r)^(k-1-i):=by
    let n:=i+1
    let h:=k-n
    have hn:0<n:=by omega
    have hkn:n+h=k:=by dsimp [h]; omega
    have hpow:=nat_pow_dominates g h hg
    have H1:k ≤ n*g^h:=by
      have H:=Nat.mul_le_mul_left n hpow
      have H2:h ≤ n*h:=by simpa using Nat.mul_le_mul_right h hn
      have H3:n*(h+1)=n*h+n:=by ring
      rw [H3] at H
      omega
    have H1R:(k:ℝ) ≤ (n:ℝ)*(g:ℝ)^h:=by exact_mod_cast H1
    have HnR:0<(n:ℝ):=by exact_mod_cast hn
    have Hs:0<Real.sqrt n:=Real.sqrt_pos.2 HnR
    have Hsqrt:Real.sqrt k ≤ Real.sqrt n*r^h:=by
      have HS:(k:ℝ) ≤ (Real.sqrt n*r^h)^2:=by
        rw [mul_pow,Real.sq_sqrt HnR.le,←pow_mul,Nat.mul_comm,pow_mul,hr2]
        exact H1R
      nlinarith [Real.sq_sqrt (by positivity :0 ≤ (k:ℝ)),mul_nonneg Hs.le (pow_nonneg hr0.le h)]
    have Hh:k-1-i=h:=by dsimp [h,n]; omega
    change (g:ℝ)^n/Real.sqrt (i+1:ℝ) ≤ _
    have Hni:Real.sqrt (i+1:ℝ)=Real.sqrt (n:ℝ):=by dsimp [n]; norm_cast
    rw [Hni,Hh,div_pow,one_pow,←mul_div_assoc,mul_one,div_div]
    apply (div_le_div_iff₀ Hs (mul_pos hkg (pow_pos hr0 _))).mpr
    have Hpow:(g:ℝ)^k=(g:ℝ)^n*(r^h)^2:=by
      rw [←hkn,pow_add,←pow_mul,Nat.mul_comm,pow_mul,hr2]
    rw [Hpow]
    have HH:=mul_le_mul_of_nonneg_left Hsqrt (show 0 ≤ (g:ℝ)^n*r^h by positivity)
    nlinarith only [HH]
  calc
    _  ≤  ∑i∈Finset.range k,((g:ℝ)^k/Real.sqrt k)*(1/r)^(k-1-i):=Finset.sum_le_sum (fun i hi=>Hterm i (Finset.mem_range.mp hi))
    _ = ((g:ℝ)^k/Real.sqrt k)*∑i∈Finset.range k,(1/r)^i:=by
      rw [←Finset.mul_sum,Finset.sum_range_reflect (fun i=>(1/r)^i)]
    _  ≤  ((g:ℝ)^k/Real.sqrt k)*(1/(1-1/r)):=mul_le_mul_of_nonneg_left (geom_decay_bound r hr k) (by positivity)
    _ = _:=by ring

def lengthUnion (g k:ℕ):Finset ℤ:=
  (Finset.range k).biUnion (fun i=>(Finset.range (i+1)).biUnion
    (fun d=>(numericPairs g (i+1-d) d).image (fun x=>x.1+x.2)))

theorem cumulative_upper (g:ℕ) (hg:2 ≤ g):
    ∃ C:ℝ,0<C ∧ ∀ k:ℕ,0<k → (lengthUnion g k).card ≤ C*(g:ℝ)^k/Real.sqrt k:=by
  obtain ⟨C,hC,H⟩:=length_count_upper g hg
  let r:=Real.sqrt (g:ℝ)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hden:0<1-1/r:=by
    have H:1/r<1:=(div_lt_iff₀ (by linarith :0<r)).mpr (by linarith)
    linarith
  refine ⟨C/(1-1/r),div_pos hC hden,?_⟩
  intro k hk
  have Hcard:(lengthUnion g k).card ≤ ∑i∈Finset.range k,∑d∈Finset.range (i+1),fixedCount g (i+1) d:=by
    unfold lengthUnion
    exact Finset.card_biUnion_le.trans (Finset.sum_le_sum (fun i hi=>Finset.card_biUnion_le))
  have Hcast:((lengthUnion g k).card:ℝ) ≤ ∑i∈Finset.range k,∑d∈Finset.range (i+1),(fixedCount g (i+1) d:ℝ):=by exact_mod_cast Hcard
  apply Hcast.trans
  have H1:∑i∈Finset.range k,∑d∈Finset.range (i+1),(fixedCount g (i+1) d:ℝ) ≤ 
      ∑i∈Finset.range k,C*(g:ℝ)^(i+1)/Real.sqrt (i+1:ℝ):=by
    apply Finset.sum_le_sum
    intro i hi
    have HH:=H (i+1) (by omega)
    push_cast at HH
    exact HH
  apply H1.trans
  simp_rw [mul_div_assoc,←Finset.mul_sum]
  have HH:=mul_le_mul_of_nonneg_left (growth_sum_bound g k hg hk) hC.le
  apply HH.trans_eq
  field_simp
  ring

end
end Palindrome
#print axioms Palindrome.growth_sum_bound
#print axioms Palindrome.cumulative_upper
