import BinaryArithmetic
import IntegerData
import Mathlib.Data.Nat.Factorization.Basic
noncomputable section
namespace Orthoscheme
open scoped Nat
theorem oddpart_divides_of_odd_prime_bounds {n a : ℕ} (hn : n≠0) (ha : a≠0)
    (h : ∀ p : ℕ, p.Prime → p≠2 → padicValNat p n≤2*padicValNat p a) :
    ordCompl[2] n ∣ a^2 := by
  rw [← Nat.factorization_le_iff_dvd (Nat.ordCompl_pos 2 hn).ne' (pow_ne_zero _ ha),
    Nat.factorization_ordCompl, Nat.factorization_pow]
  intro p
  by_cases hp : p=2
  · subst p; simp
  by_cases hprime : p.Prime
  · have H := h p hprime hp
    simpa [Finsupp.erase_ne hp,Nat.factorization_def _ hprime] using H
  · simp [Finsupp.erase_ne hp,Nat.factorization_eq_zero_of_not_prime _ hprime]
theorem pow_two_oddpart (n : ℕ) :
    2^(padicValNat 2 n)*ordCompl[2] n=n := by
  simpa [Nat.factorization_def _ Nat.prime_two] using Nat.ordProj_mul_ordCompl_eq_self n 2
theorem oddpart_ratio_classification {n a : ℕ} (ha : 0<a) (hgt : a^2<n)
    (hodd : ordCompl[2] n ∣ a^2)
    (hval : padicValNat 2 n ≤ 2*padicValNat 2 a+2) :
    (n:ℝ)/(a:ℝ)^2=2 ∨ (n:ℝ)/(a:ℝ)^2=4 ∨ (n:ℝ)/(a:ℝ)^2=4/3 := by
  have hn : n≠0 := by omega
  let m := padicValNat 2 a
  let j := padicValNat 2 n
  let u := ordCompl[2] (a^2)
  let t := ordCompl[2] n
  have hu : 0<u := Nat.ordCompl_pos 2 (pow_ne_zero _ ha.ne')
  have ht : 0<t := Nat.ordCompl_pos 2 hn
  have htodd : ¬2∣t := Nat.not_dvd_ordCompl Nat.prime_two hn
  have huodd : ¬2∣u := Nat.not_dvd_ordCompl Nat.prime_two (pow_ne_zero _ ha.ne')
  obtain ⟨k,hk⟩ := Nat.dvd_ordCompl_of_dvd_not_dvd hodd htodd
  change u=t*k at hk
  have hk0 : 0<k := by
    by_contra! H
    have he : k=0 := by omega
    rw [he,mul_zero] at hk
    omega
  have hkodd : ¬2∣k := by
    intro H
    apply huodd
    rw [hk]
    exact dvd_mul_of_dvd_right H _
  have huPow : 2^(2*m)*u=a^2 := by
    have H := pow_two_oddpart (a^2)
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    rw [padicValNat.pow _ ha.ne'] at H
    exact H
  have htPow : 2^j*t=n := pow_two_oddpart n
  have hh : k*2^(2*m)<2^j := by
    apply Nat.lt_of_mul_lt_mul_right (a:=t)
    calc
      (k*2^(2*m))*t = 2^(2*m)*u := by rw [hk]; ring
      _ = a^2 := huPow
      _ < n := hgt
      _ = 2^j*t := htPow.symm
  have hh' : j≤2*m+2 := hval
  have hRat : (n:ℝ)/(a:ℝ)^2=(2:ℝ)^j/((k:ℝ)*2^(2*m)) := by
    have hu' : (2:ℝ)^(2*m)*(t:ℝ)*(k:ℝ)=(a:ℝ)^2 := by
      have H : 2^(2*m)*t*k=a^2 := by rw [mul_assoc,← hk,huPow]
      exact_mod_cast H
    have ht' : (2:ℝ)^j*(t:ℝ)=n := by exact_mod_cast htPow
    rw [← hu',← ht']
    have ht0 : (t:ℝ)≠0 := by exact_mod_cast ht.ne'
    have hk' : (k:ℝ)≠0 := by exact_mod_cast hk0.ne'
    field_simp
  rw [hRat]
  rcases binary_ratio_options hk0 hkodd hh' hh with ⟨hj,hk'⟩|⟨hj,hk'⟩|⟨hj,hk'⟩
  · left; rw [hj,hk',pow_succ]; push_cast; field_simp
  · right; left; rw [hj,hk',pow_add]; push_cast; field_simp; norm_num
  · right; right; rw [hj,hk',pow_add]; push_cast; field_simp; norm_num
theorem gamma_rational_from_ratio {a b : ℝ} (ha : 0<a) (hb : 0<b)
    (h : (a^2+b^2)/a^2=2 ∨ (a^2+b^2)/a^2=4 ∨ (a^2+b^2)/a^2=4/3) :
    rationalPi (Real.arctan (a/b)) := by
  rcases h with h|h|h
  · have h' := (div_eq_iff (sq_pos_of_pos ha).ne').mp h
    have hab : a=b := by nlinarith
    rw [hab,div_self hb.ne',Real.arctan_one]
    exact ⟨1/4,by norm_num; ring⟩
  · have h' := (div_eq_iff (sq_pos_of_pos ha).ne').mp h
    have hB : b=a*Real.sqrt 3 := by
      have hs : (Real.sqrt 3)^2=3 := Real.sq_sqrt (by norm_num)
      have he : b^2=(a*Real.sqrt 3)^2 := by rw [mul_pow,hs]; nlinarith
      nlinarith [mul_pos ha (Real.sqrt_pos.mpr (by norm_num : (0:ℝ)<3))]
    rw [hB,div_mul_cancel_left₀ ha.ne',Real.arctan_inv_sqrt_three]
    exact ⟨1/6,by norm_num; ring⟩
  · have h' := (div_eq_iff (sq_pos_of_pos ha).ne').mp h
    have hB : a=b*Real.sqrt 3 := by
      have hs : (Real.sqrt 3)^2=3 := Real.sq_sqrt (by norm_num)
      have he : a^2=(b*Real.sqrt 3)^2 := by rw [mul_pow,hs]; nlinarith
      nlinarith [mul_pos hb (Real.sqrt_pos.mpr (by norm_num : (0:ℝ)<3))]
    rw [hB,mul_div_cancel_left₀ _ hb.ne',Real.arctan_sqrt_three]
    exact ⟨1/3,by norm_num; ring⟩
end Orthoscheme
#print axioms Orthoscheme.oddpart_divides_of_odd_prime_bounds
#print axioms Orthoscheme.pow_two_oddpart
#print axioms Orthoscheme.oddpart_ratio_classification
#print axioms Orthoscheme.gamma_rational_from_ratio
