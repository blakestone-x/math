import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic
namespace Orthoscheme
theorem three_pow_ge_three_mul (v : ℕ) (hv : 0<v) : 3*v ≤ 3^v := by
  induction v with
  | zero => omega
  | succ k ih =>
    by_cases hk : k=0
    · subst k; decide
    · have hk' : 0<k := by omega
      have H := ih hk'
      rw [pow_succ]
      omega
theorem three_pow_large_linear (m : ℕ) (hm : 2≤m) : 8*m < 3*3^m := by
  induction m with
  | zero => omega
  | succ k ih =>
    by_cases hk : k≤1
    · have he : k=1 := by omega
      subst k; decide
    · have H := ih (by omega)
      rw [pow_succ]
      omega
theorem shared_prime_size_bound {A h m v p g : ℕ}
    (hA : 0<A) (hv : 0<v) (hp : 3≤p) (hcop : Nat.Coprime A h)
    (he : 2*A*m=h*v) (hh : p^v ∣ h) (hg : p^m ∣ g) (hh0 : 0<h) (hg0 : 0<g) :
    g>A+h := by
  have hAv : A ∣ v := hcop.dvd_of_dvd_mul_left (show A ∣ h*v from ⟨2*m,by rw [← he]; ring⟩)
  have hAv' : A≤v := Nat.le_of_dvd hv hAv
  have hvh : 3*v≤h := (three_pow_ge_three_mul v hv).trans
    ((Nat.pow_le_pow_left hp _).trans (Nat.le_of_dvd hh0 hh))
  have hh3 : 3≤h := by omega
  have hm : h≤2*m := by
    by_contra! H
    have hmul := Nat.mul_lt_mul_of_pos_right H hA
    have hmul' := Nat.mul_le_mul_left h hAv'
    nlinarith
  have hm2 : 2≤m := by omega
  have h3 := three_pow_large_linear m hm2
  have hpow := Nat.pow_le_pow_left hp m
  have hg' := Nat.le_of_dvd hg0 hg
  omega
theorem two_shared_divisors_impossible {g1 g2 D1 D2 : ℕ}
    (h1 : g1>D1) (h2 : g2>D2) (hdiv1 : g1 ∣ D2) (hdiv2 : g2 ∣ D1)
    (hD1 : 0<D1) (hD2 : 0<D2) : False := by
  have h := Nat.le_of_dvd hD1 hdiv2
  have H := Nat.le_of_dvd hD2 hdiv1
  omega
end Orthoscheme

#print axioms Orthoscheme.three_pow_ge_three_mul
#print axioms Orthoscheme.three_pow_large_linear
#print axioms Orthoscheme.shared_prime_size_bound
#print axioms Orthoscheme.two_shared_divisors_impossible
