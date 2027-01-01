import SharedSize
import Mathlib.NumberTheory.Padics.PadicVal.Basic
noncomputable section
namespace Orthoscheme
theorem two_pow_ge_two_mul (v : ℕ) (hv : 0<v) : 2*v ≤ 2^v := by
  induction v with
  | zero => omega
  | succ k ih =>
    by_cases hk : k=0
    · subst k; decide
    · have H := ih (by omega)
      rw [pow_succ]
      omega
theorem two_pow_large_linear (m : ℕ) (hm : 4≤m) : 3*m < 2^m := by
  induction m with
  | zero => omega
  | succ k ih =>
    by_cases hk : k≤3
    · have he : k=3 := by omega
      subst k; decide
    · have H := ih (by omega)
      rw [pow_succ]
      omega
theorem binary_equal_arithmetic {C D m k : ℕ}
    (hC : 0<C) (hCD : C<D) (hk : 2≤k) (hcop : Nat.Coprime C D)
    (hval : k=padicValNat 2 (D-C)) (heq : 2*C*m=(D-C)*(k-1)) :
    (C=1 ∧ D=5 ∧ m=2) ∨ D<2^m := by
  let h := D-C
  have hh : 0<h := by omega
  have heD : D=C+h := by omega
  have hcop' : Nat.Coprime C h := by rwa [heD,Nat.coprime_self_add_right] at hcop
  have hCdiv : C ∣ k-1 := hcop'.dvd_of_dvd_mul_left (show C∣h*(k-1) from ⟨2*m,by change 2*C*m=h*(k-1) at heq; rw [← heq]; ring⟩)
  have hCk : C≤k-1 := Nat.le_of_dvd (by omega) hCdiv
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hpow : 2^k ∣ h := by rw [hval]; exact (padicValNat_dvd_iff_le hh.ne').mpr le_rfl
  have h4 : 4∣h := dvd_trans (show 4∣2^k from by change 2^2 ∣ 2^k; exact pow_dvd_pow _ hk) hpow
  have h4' : 4≤h := Nat.le_of_dvd hh h4
  have hm : h≤2*m := by
    by_contra! H
    have hmul := Nat.mul_lt_mul_of_pos_right H hC
    have hmul' := Nat.mul_le_mul_left h hCk
    change 2*C*m=h*(k-1) at heq
    nlinarith
  by_cases hs : h=4
  · have hval' : k=2 := by
      change k=padicValNat 2 h at hval
      rw [hs,show (4:ℕ)=2^2 by decide,padicValNat.prime_pow] at hval
      exact hval
    rw [hval'] at hCk heq
    have hCe : C=1 := by omega
    change 2*C*m=h*(2-1) at heq
    rw [hCe] at heq
    rw [hs] at heq
    left
    omega
  · have h8 : 8≤h := by obtain ⟨r,hr⟩ := h4; omega
    have hkvh : 2*k≤h := (two_pow_ge_two_mul k (by omega)).trans (Nat.le_of_dvd hh hpow)
    have hm4 : 4≤m := by omega
    have h3 := two_pow_large_linear m hm4
    right
    omega
theorem binary_ratio_options {n m k : ℕ} (hk : 0<k) (hodd : ¬ 2∣k)
    (hn : n≤2*m+2)
    (hgt : k*2^(2*m)<2^n) :
    (n=2*m+1 ∧ k=1) ∨ (n=2*m+2 ∧ k=1) ∨ (n=2*m+2 ∧ k=3) := by
  have hnm : 2*m<n := by
    by_contra! H
    have H' := Nat.pow_le_pow_right (by norm_num : 1≤2) H
    have H'' : 2^(2*m)≤k*2^(2*m) := by
      calc
        2^(2*m)=1*2^(2*m) := by simp
        _ ≤ _ := Nat.mul_le_mul_right _ (by omega)
    omega
  have hn' : n=2*m+1 ∨ n=2*m+2 := by omega
  rcases hn' with hs|hs
  · rw [hs,pow_succ] at hgt
    have hlt : k<2 := by
      have H := Nat.lt_of_mul_lt_mul_right (show k*2^(2*m)<2*2^(2*m) by simpa only [Nat.mul_comm (2^(2*m)) 2] using hgt)
      exact H
    exact Or.inl ⟨hs,by omega⟩
  · rw [hs,pow_add,show (2:ℕ)^2=4 by decide] at hgt
    have hlt : k<4 := by
      have H := Nat.lt_of_mul_lt_mul_right (show k*2^(2*m)<4*2^(2*m) by simpa only [Nat.mul_comm (2^(2*m)) 4] using hgt)
      exact H
    rcases (show k=1 ∨ k=2 ∨ k=3 by omega) with he|he|he
    · exact Or.inr (Or.inl ⟨hs,he⟩)
    · exfalso; apply hodd; rw [he]
    · exact Or.inr (Or.inr ⟨hs,he⟩)
end Orthoscheme
#print axioms Orthoscheme.two_pow_ge_two_mul
#print axioms Orthoscheme.two_pow_large_linear
#print axioms Orthoscheme.binary_equal_arithmetic
#print axioms Orthoscheme.binary_ratio_options
