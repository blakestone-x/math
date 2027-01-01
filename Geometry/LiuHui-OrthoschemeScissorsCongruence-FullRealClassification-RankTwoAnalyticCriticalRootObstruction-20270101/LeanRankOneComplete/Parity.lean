import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic
namespace Orthoscheme
theorem odd_sq_mod8 {n : ℕ} (h : n%2=1) : n^2%8=1 := by
  rw [pow_two,Nat.mul_mod]
  have H : n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 := by omega
  rcases H with H|H|H|H <;> rw [H]
theorem odd_difference_sq_eight {a b : ℕ} (ha : a%2=1) (hb : b%2=1) (hab : a<b) :
    8∣b^2-a^2 := by
  have H := odd_sq_mod8 ha
  have H' := odd_sq_mod8 hb
  have hab' : a^2≤b^2 := Nat.pow_le_pow_left hab.le _
  omega
theorem opposite_parity_difference_sq_odd {a b : ℕ} (h : a%2≠b%2) (hab:a<b) :
    (b^2-a^2)%2=1 := by
  have H : a^2%2=a%2 := by
    rw [pow_two,Nat.mul_mod]
    have hh : a%2=0 ∨ a%2=1 := by omega
    rcases hh with he|he <;> rw [he]
  have H' : b^2%2=b%2 := by
    rw [pow_two,Nat.mul_mod]
    have hh : b%2=0 ∨ b%2=1 := by omega
    rcases hh with he|he <;> rw [he]
  have hab' : a^2≤b^2 := Nat.pow_le_pow_left hab.le _
  omega
theorem odd_sum_difference_two_vals {C D : ℕ} (hC : C%2=1) (hD : D%2=1) (hCD : C<D) :
    1≤padicValNat 2 (D-C) ∧ 1≤padicValNat 2 (D+C) ∧
      min (padicValNat 2 (D-C)) (padicValNat 2 (D+C))=1 ∧
      2≤max (padicValNat 2 (D-C)) (padicValNat 2 (D+C)) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hdm : D-C≠0 := by omega
  have hdp : D+C≠0 := by omega
  have h1 : 2∣D-C := by omega
  have h2 : 2∣D+C := by omega
  have h1' := one_le_padicValNat_of_dvd hdm h1
  have h2' := one_le_padicValNat_of_dvd hdp h2
  have H : (4∣D-C ∧ ¬4∣D+C) ∨ (4∣D+C ∧ ¬4∣D-C) := by omega
  refine ⟨h1',h2',?_,?_⟩
  · rcases H with H|H
    · have hm : 2≤padicValNat 2 (D-C) := (padicValNat_dvd_iff_le hdm).mp (show 2^2∣D-C from H.1)
      have hp : ¬2≤padicValNat 2 (D+C) := fun h => H.2 ((padicValNat_dvd_iff_le hdp).mpr h)
      have hp' : padicValNat 2 (D+C)=1 := by omega
      rw [hp',min_eq_right h1']
    · have hm : 2≤padicValNat 2 (D+C) := (padicValNat_dvd_iff_le hdp).mp (show 2^2∣D+C from H.1)
      have hp : ¬2≤padicValNat 2 (D-C) := fun h => H.2 ((padicValNat_dvd_iff_le hdm).mpr h)
      have hp' : padicValNat 2 (D-C)=1 := by omega
      rw [hp',min_eq_left h2']
  · rcases H with H|H
    · exact ((padicValNat_dvd_iff_le hdm).mp (show 2^2∣D-C from H.1)).trans (le_max_left _ _)
    · exact ((padicValNat_dvd_iff_le hdp).mp (show 2^2∣D+C from H.1)).trans (le_max_right _ _)
end Orthoscheme
#print axioms Orthoscheme.odd_sq_mod8
#print axioms Orthoscheme.odd_difference_sq_eight
#print axioms Orthoscheme.opposite_parity_difference_sq_odd
#print axioms Orthoscheme.odd_sum_difference_two_vals
