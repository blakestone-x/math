import Mathlib.Data.Int.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace Erdos318
theorem distinct_multiples_distance {U m n : ℤ} (hU : 0<U) (hm : U∣m) (hn : U∣n)
    (hne : m≠n) : U≤|m-n| := by
  obtain ⟨a,ha⟩ := hm
  obtain ⟨b,hb⟩ := hn
  have hab : a≠b := fun h=>hne (by rw [ha,hb,h])
  have hdiff : (1:ℤ)≤|a-b| := by
    have hn0 : a-b≠0 := sub_ne_zero.mpr hab
    have hp := abs_pos.mpr hn0
    omega
  rw [ha,hb,←mul_sub,abs_mul,abs_of_pos hU]
  exact le_mul_of_one_le_right hU.le hdiff
theorem near_multiple_unique {U h m n E : ℤ} (hU : 2*E<U) (hE : 0≤E)
    (hm : U∣m) (hn : U∣n) (hmh : |h-m|≤E) (hnh : |h-n|≤E) : m=n := by
  by_contra hne
  have hdist := distinct_multiples_distance (by omega : 0<U) hm hn hne
  have htri : |m-n|≤|h-m|+|h-n| := by
    calc
      _ = |(m-h)+(h-n)| := by congr 1; ring
      _ ≤ |m-h|+|h-n| := abs_add_le ..
      _ = _ := by rw [abs_sub_comm m h]
  omega
theorem common_near_multiple {U h E : ℤ} {Q : Finset ℤ} (hU : 2*E<U) (hE : 0≤E)
    (hQ : Q.Nonempty) (hgood : ∀ q∈Q,∃ m : ℤ,(U*q)∣m ∧ |h-m|≤E) :
    ∃ m : ℤ,U∣m ∧ |h-m|≤E ∧ ∀ q∈Q,(U*q)∣m := by
  obtain ⟨q,hq⟩ := hQ
  obtain ⟨m,hm,hnear⟩ := hgood q hq
  have hmU : U∣m := (dvd_mul_right U q).trans hm
  refine ⟨m,hmU,hnear,?_⟩
  intro q' hq'
  obtain ⟨n,hn,hnear'⟩ := hgood q' hq'
  have hnU : U∣n := (dvd_mul_right U q').trans hn
  rw [near_multiple_unique hU hE hmU hnU hnear hnear']
  exact hn
theorem forbidden_factor_distance {U b h m E : ℤ} (hU : 0<U)
    (hm : U∣m) (hbad : ¬(b*U)∣m) (hnear : |h-m|≤E) :
    ∀ z : ℤ,U-E≤|h-(b*U)*z| := by
  intro z
  have hz : U∣(b*U)*z := (dvd_mul_left U b).trans (dvd_mul_right _ _)
  have hne : m≠(b*U)*z := fun he=>hbad ⟨z,he⟩
  have hdist := distinct_multiples_distance hU hm hz hne
  have htri : |m-(b*U)*z|≤|h-m|+|h-(b*U)*z| := by
    calc
      _ = |(m-h)+(h-(b*U)*z)| := by congr 1; ring
      _ ≤ |m-h|+|h-(b*U)*z| := abs_add_le ..
      _ = _ := by rw [abs_sub_comm m h]
  omega
theorem forbidden_factor_normalized {U b h m E : ℤ} (hU : 0<U) (hb : 0<b)
    (hE : 2*E≤U) (hm : U∣m) (hbad : ¬(b*U)∣m) (hnear : |h-m|≤E) (z : ℤ) :
    (1:ℝ)/(2*(b:ℝ))≤(|h-(b*U)*z|:ℤ)/((b:ℝ)*(U:ℝ)) := by
  have hd := forbidden_factor_distance hU hm hbad hnear z
  have hb' : 0<(b:ℝ) := by exact_mod_cast hb
  have hU' : 0<(U:ℝ) := by exact_mod_cast hU
  apply (le_div_iff₀ (mul_pos hb' hU')).2
  rw [div_mul_eq_mul_div, mul_div_assoc]
  field_simp
  norm_cast
  omega
end Erdos318

#print axioms Erdos318.distinct_multiples_distance
#print axioms Erdos318.near_multiple_unique
#print axioms Erdos318.common_near_multiple
#print axioms Erdos318.forbidden_factor_distance
#print axioms Erdos318.forbidden_factor_normalized
