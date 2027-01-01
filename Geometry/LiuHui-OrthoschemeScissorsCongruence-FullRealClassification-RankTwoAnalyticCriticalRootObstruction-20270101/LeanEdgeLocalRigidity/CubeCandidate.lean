import EdgeRoot
import Mathlib.NumberTheory.Niven
noncomputable section
namespace Orthoscheme
open Complex
open scoped ComplexConjugate
theorem primitive_cube_csum {x:ℂ} (hx:IsPrimitiveRoot x 3) : csum x= -1 := by
  have hx0:=hx.ne_zero (by norm_num)
  have hx1 : x≠1 := by
    intro h
    have H:=hx.dvd_of_pow_eq_one 1 (by rw [h,one_pow])
    norm_num at H
  have H : (x-1)*(x^2+x+1)=0 := by linear_combination hx.pow_eq_one
  have H' := (mul_eq_zero.mp H).resolve_left (sub_ne_zero.mpr hx1)
  have he : x⁻¹=x^2 := by
    apply (mul_left_inj' hx0).mp
    rw [inv_mul_cancel₀ hx0]
    linear_combination -hx.pow_eq_one
  rw [csum,he]
  linear_combination H'
theorem csum_unit_real {x:ℂ} (hx:‖x‖=1) : csum x=(2*x.re:ℝ) := by
  rw [csum,Complex.inv_eq_conj hx]
  apply Complex.ext <;> simp [Complex.add_re,Complex.add_im]; ring
theorem unit_same_real_positive_im {x y:ℂ} (hx:‖x‖=1) (hy:‖y‖=1)
    (hre:x.re=y.re) (hxi:0<x.im) (hyi:0<y.im) : x=y := by
  have hx2:=Complex.sq_norm x
  have hy2:=Complex.sq_norm y
  rw [hx,one_pow,Complex.normSq_apply] at hx2
  rw [hy,one_pow,Complex.normSq_apply] at hy2
  rw [hre] at hx2
  apply Complex.ext hre
  apply (sq_eq_sq₀ hxi.le hyi.le).mp
  nlinarith
theorem cube_candidate_impossible {x y z:ℂ} {m n:ℕ}
    (hx:IsPrimitiveRoot x 3) (hy:‖y‖=1) (hz:‖z‖=1)
    (hyi:0<y.im) (hzi:0<z.im) (hm:0<m) (hn:n=2*m)
    (hyrel : let S:ℂ := (2-csum x)/4; csum y=2-4*(S-(1/2:ℂ)^2)/(S*(1-(1/2:ℂ)^2)))
    (hzrel : let S:ℂ := (2-csum x)/4; csum z=4*(S-(1/2:ℂ)^2)/(1-(1/2:ℂ)^2)-2)
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1) : False := by
  dsimp only at hyrel hzrel
  rw [primitive_cube_csum hx] at hyrel hzrel
  norm_num at hyrel hzrel
  have hyr : y.re= -7/9 := by
    rw [csum_unit_real hy] at hyrel
    have H := congrArg Complex.re hyrel
    norm_num at H
    linarith
  have hzr : z.re=1/3 := by
    rw [csum_unit_real hz] at hzrel
    have H := congrArg Complex.re hzrel
    norm_num at H
    linarith
  have hz2n : ‖z^2‖=1 := by rw [norm_pow,hz,one_pow]
  have hz2r : (z^2).re= -7/9 := by
    have h := Complex.sq_norm z
    rw [hz,one_pow,Complex.normSq_apply] at h
    rw [pow_two,Complex.mul_re,hzr]
    nlinarith
  have hz2i : 0<(z^2).im := by rw [pow_two,Complex.mul_im,hzr]; linarith [mul_pos (by norm_num : (0:ℝ)<1/3) hzi]
  have he : y=z^2 := unit_same_real_positive_im hy hz2n (hyr.trans hz2r.symm) hyi hz2i
  obtain ⟨k,hk,h⟩ := hphase
  rw [he,hn,← pow_mul,← pow_add,← pow_mul] at h
  have hzroot : ∃ j:ℕ,0<j ∧ z^j=1 := ⟨(2*m+2*m)*k,by positivity,h⟩
  obtain ⟨hI,hInv,_⟩:=root_phase_integral hzroot
  have hsum := hI.add hInv
  have e : z+z⁻¹=(2/3:ℂ) := by simpa [csum] using hzrel
  rw [e] at hsum
  have hrat : IsIntegral ℤ (2/3:ℚ) := (isIntegral_algebraMap_iff (FaithfulSMul.algebraMap_injective ℚ ℂ)).mp (by simpa using hsum)
  obtain ⟨a,ha⟩ := IsIntegrallyClosed.isIntegral_iff.mp hrat
  change (a:ℚ)=2/3 at ha
  have H : (a:ℚ)*3=2 := by linarith
  have H' : a*3=2 := by exact_mod_cast H
  omega
end Orthoscheme
#print axioms Orthoscheme.primitive_cube_csum
#print axioms Orthoscheme.csum_unit_real
#print axioms Orthoscheme.unit_same_real_positive_im
#print axioms Orthoscheme.cube_candidate_impossible
