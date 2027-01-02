import FiniteFourier
import Recover
open scoped BigOperators
namespace Erdos318
noncomputable def reciprocalDenWeight (d : ℕ) : ℝ := (d:ℝ)⁻¹
theorem reciprocal_sum_numerator {m : ℕ} (hm : 0<m) (V : Finset ℕ)
    (hdiv : ∀ d∈V,d∣m) :
    (m:ℝ)*weightSum reciprocalDenWeight V=(∑ d∈V,m/d : ℕ) := by
  unfold weightSum reciprocalDenWeight
  rw [Finset.mul_sum,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro d hd
  have hdpos : 0<d := Nat.pos_of_dvd_of_pos (hdiv d hd) hm
  have hdn : (d:ℝ)≠0 := by exact_mod_cast hdpos.ne'
  have he : ((m/d:ℕ):ℝ)*(d:ℝ)=(m:ℝ) := by exact_mod_cast Nat.div_mul_cancel (hdiv d hd)
  calc
    _ = ((m/d:ℕ):ℝ)*(d:ℝ)*(d:ℝ)⁻¹ := by rw [he]
    _ = _ := by field_simp
theorem exact_residue_to_reciprocal {m b : ℕ} (hm : 0<m) (hb : b<m) (V : Finset ℕ)
    (hdiv : ∀ d∈V,d∣m) (hsmall : weightSum reciprocalDenWeight V<1)
    (hres : (∑ d∈V,((m/d:ℕ):ZMod m))=(b:ZMod m)) :
    weightSum reciprocalDenWeight V=(b:ℝ)/(m:ℝ) := by
  have hnum := reciprocal_sum_numerator hm V hdiv
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have hlt : (∑ d∈V,m/d : ℕ)<m := by
    have h : ((∑ d∈V,m/d : ℕ):ℝ)<(m:ℝ) := by rw [←hnum]; nlinarith
    exact_mod_cast h
  rw [←Nat.cast_sum,ZMod.natCast_eq_natCast_iff] at hres
  have he := hres.eq_of_lt_of_lt hlt hb
  rw [he] at hnum
  apply (eq_div_iff hm'.ne').2
  linarith [mul_comm (m:ℝ) (weightSum reciprocalDenWeight V)]
end Erdos318

#print axioms Erdos318.reciprocalDenWeight
#print axioms Erdos318.reciprocal_sum_numerator
#print axioms Erdos318.exact_residue_to_reciprocal
