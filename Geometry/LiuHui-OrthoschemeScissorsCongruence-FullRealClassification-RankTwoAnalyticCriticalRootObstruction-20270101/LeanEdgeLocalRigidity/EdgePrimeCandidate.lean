import EdgeArithmetic
noncomputable section
namespace Orthoscheme
theorem edge_nonunit_forces_prime_candidate {p N m n : ℕ} (hp:p.Prime)
    {v:AddValuation ℂ (WithTop ℝ)} (hv:NormalizedPlace p v)
    {x y z S:ℂ} {r:ℚ} (hN:2<N) (hx:IsPrimitiveRoot x N)
    (hy:y≠0) (hz:z≠0) (hr:0<r) (hr1:r<1)
    (hm:0<m) (hn:0<n) (hmn:r=(m:ℚ)/n)
    (hS:S=(2-csum x)/4)
    (hcos:2+csum z=S*(2-csum y))
    (hzrel:csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2)
    (hphase:∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1)
    (hvy:val v y≠0) :
    p≠2 ∧ N=p ∧ r=((p-1:ℕ):ℚ)/((p+1:ℕ):ℚ) := by
  have hmn' : (r:ℝ)=(m:ℝ)/n := by simpa using congrArg (fun q:ℚ => (q:ℝ)) hmn
  have hmnlt : m<n := by
    have hn' : (0:ℝ)<n := by exact_mod_cast hn
    have H : (m:ℝ)/n<1 := by rw [← hmn']; exact_mod_cast hr1
    exact_mod_cast (div_lt_one hn').mp H
  have ⟨hSrel,hSpos⟩ := edge_sine_place_value (hx.ne_zero (by omega)) hy hz hm hn hmnlt hS hcos hphase hvy
  rw [← hmn'] at hSrel
  have hS0 : S≠0 := by
    intro H
    rw [H,val] at hSpos
    simp at hSpos
  obtain ⟨hp2,k,hk,hNk,hSv⟩:=positive_sine_valuation_prime_power hp hv hN hx hS hSpos
  have hpodd : p%2=1 := by
    rcases hp.eq_two_or_odd with H|H
    · exact False.elim (hp2 H)
    · exact H
  let H:=N.totient/2
  have htot : N.totient=p^(k-1)*(p-1) := by rw [hNk,Nat.totient_prime_pow hp hk]
  have hH : 2*H=N.totient := by
    have h2 : 2∣p-1 := by omega
    have H' : 2∣N.totient := by rw [htot]; exact dvd_mul_of_dvd_right h2 _
    exact Nat.mul_div_cancel' H'
  have hH0 : 0<H := by
    have hpH := Nat.totient_pos.mpr (by omega : 0<N)
    omega
  have hsH : val v S=1/(H:ℝ) := by
    have he : (N.totient:ℝ)=2*(H:ℝ) := by exact_mod_cast hH.symm
    rw [hSv,he]
    ring
  letI : Fact p.Prime := ⟨hp⟩
  have h4 : val v (4:ℂ)=0 := by
    have hnd : ¬p∣4 := by
      intro h
      have h' : p∣2 := hp.dvd_of_dvd_pow (n:=2) (by norm_num at h ⊢; exact h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h')
    rw [show (4:ℂ)=((4:ℕ):ℂ) by norm_num,hv 4 (by norm_num),padicValNat.eq_zero_of_not_dvd hnd,Nat.cast_zero]
  have hzrel' : 2+csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2) := by rw [hzrel]; ring
  obtain ⟨e,he,hrat,hV⟩ := edge_rational_place_candidate hp hp2 hv h4 hr hr1 hm hn hmn' hS0 hy hz hH0 hsH hzrel' hphase hvy hSrel
  obtain ⟨hk1,he1,hH'⟩ := edge_candidate_arithmetic hp hk he (hH.trans htot) hV
  refine ⟨hp2,by simpa [hk1] using hNk,?_⟩
  have Hp : p=2*H+1 := by omega
  rw [hrat,he1,one_mul,Hp]
  push_cast
  field_simp
  ring
end Orthoscheme
#print axioms Orthoscheme.edge_nonunit_forces_prime_candidate
