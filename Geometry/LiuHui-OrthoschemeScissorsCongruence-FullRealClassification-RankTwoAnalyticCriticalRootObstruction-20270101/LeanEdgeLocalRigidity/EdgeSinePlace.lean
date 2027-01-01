import EdgeVal
noncomputable section
namespace Orthoscheme
theorem normalized_rat_value {p:ℕ} {v:AddValuation ℂ (WithTop ℝ)} (hv:NormalizedPlace p v)
    {r:ℚ} (hr:0<r) : val v (r:ℂ)=padicValRat p r := by
  have hn : 0<r.num := Rat.num_pos.mpr hr
  have he : (r:ℂ)=((r.num.natAbs:ℕ):ℂ)/(r.den:ℂ) := by
    have H : (r.num.natAbs:ℤ)=r.num := Int.natAbs_of_nonneg hn.le
    have E : (r:ℂ)=(r.num:ℂ)/(r.den:ℂ) := by exact_mod_cast r.num_div_den.symm
    have H' : ((r.num.natAbs:ℕ):ℂ)=(r.num:ℂ) := by simpa only [Int.cast_natCast] using congrArg (fun z:ℤ => (z:ℂ)) H
    rw [E,H']
  rw [he,val_div v (by exact_mod_cast (Int.natAbs_ne_zero.mpr hn.ne')) (by exact_mod_cast r.den_pos.ne'),
    hv _ (Int.natAbs_ne_zero.mpr hn.ne'),hv _ r.den_pos.ne',padicValRat_def]
  simp [padicValInt]
theorem positive_sine_valuation_prime_power {p N : ℕ} (hp : p.Prime)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace p v) {x S:ℂ}
    (hN : 2<N) (hx : IsPrimitiveRoot x N) (hS : S=(2-csum x)/4)
    (hpos : 0<val v S) :
    p≠2 ∧ ∃ k:ℕ, 0<k ∧ N=p^k ∧ val v S=2/(N.totient:ℝ) := by
  have hx0 : x≠0 := hx.ne_zero (by omega)
  have hx1 : 1-x≠0 := by
    intro H
    have he : x=1 := by linear_combination -H
    have h := hx.dvd_of_pow_eq_one 1 (by rw [he,one_pow])
    have := Nat.le_of_dvd (by norm_num : 0<1) h
    omega
  have hvalx := val_root_one v ⟨N,by omega,hx.pow_eq_one⟩
  have he : S= -(1-x)^2/(4*x) := by rw [hS,csum]; field_simp; ring
  have hV : val v S=2*val v (1-x)-val v (4:ℂ) := by
    rw [he,val_div v (neg_ne_zero.mpr (pow_ne_zero _ hx1)) (mul_ne_zero (by norm_num) hx0),
      val_neg,val_pow v hx1,val_mul v (by norm_num) hx0,hvalx]
    ring
  have hD : 0<val v (1-x) := by linarith [val_four_nonneg v]
  obtain ⟨k,hk,hNk,hformula⟩:=primitive_positive_place_prime_power hp hv (by omega : 1<N) hx hD
  have ht : (0:ℝ)<N.totient := by exact_mod_cast Nat.totient_pos.mpr (by omega : 0<N)
  have hvp : val v (1-x)=1/(N.totient:ℝ) := by
    apply (eq_div_iff ht.ne').mpr
    linarith
  have hp2 : p≠2 := by
    intro hp2
    subst p
    letI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have hk2 : 2≤k := by
      by_contra! H
      have h : k=1 := by omega
      rw [h,pow_one] at hNk
      omega
    have htot : 2≤N.totient := by
      rw [hNk,Nat.totient_prime_pow Nat.prime_two hk]
      change 2≤2^(k-1)*1
      rw [mul_one]
      exact (show 2^1≤2^(k-1) from Nat.pow_le_pow_right (by norm_num : 0<2) (show 1≤k-1 by omega))
    have h4 : val v (4:ℂ)=2 := by
      rw [show (4:ℂ)=((4:ℕ):ℂ) by norm_num,hv 4 (by norm_num)]
      have hcheck : padicValNat 2 4=2 := by
        rw [show (4:ℕ)=2^2 by norm_num,padicValNat.pow _ (by norm_num),padicValNat_self,mul_one]
      rw [hcheck]
      norm_num
    rw [h4,hvp] at hV
    have H : 1/(N.totient:ℝ)≤1/2 := by
      apply (div_le_div_iff₀ ht (by norm_num : (0:ℝ)<2)).mpr
      exact_mod_cast (show 1*2≤1*N.totient by omega)
    linarith
  have h4 : val v (4:ℂ)=0 := by
    letI : Fact p.Prime := ⟨hp⟩
    have hn : ¬p∣4 := by
      intro h
      have h' : p∣2 := hp.dvd_of_dvd_pow (n:=2) (by norm_num at h ⊢; exact h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h')
    rw [show (4:ℂ)=((4:ℕ):ℂ) by norm_num,hv 4 (by norm_num),padicValNat.eq_zero_of_not_dvd hn,Nat.cast_zero]
  refine ⟨hp2,k,hk,hNk,?_⟩
  rw [hV,hvp,h4]; ring
end Orthoscheme
#print axioms Orthoscheme.normalized_rat_value
#print axioms Orthoscheme.positive_sine_valuation_prime_power
