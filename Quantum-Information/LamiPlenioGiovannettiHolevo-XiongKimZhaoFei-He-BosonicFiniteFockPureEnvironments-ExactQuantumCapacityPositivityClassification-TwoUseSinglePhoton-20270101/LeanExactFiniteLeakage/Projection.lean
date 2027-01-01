import Kernels
namespace BosonicTwoUse
open Matrix Finset
variable {I:Type*} [Fintype I]
noncomputable def projection (w v:I→ℝ) : I→ℝ := (dotProduct w v/dotProduct w w) • w
theorem projection_dot_self (w:I→ℝ) : dotProduct w w=sqNorm w := by
  simp [dotProduct,sqNorm,pow_two]
theorem projection_dot_residual (w v:I→ℝ) (hw:0<sqNorm w) :
    dotProduct w (v-projection w v)=0 := by
  simp only [projection,dotProduct_sub,dotProduct_smul,projection_dot_self,smul_eq_mul]
  field_simp [hw.ne']; ring
theorem projection_sqNorm (w v:I→ℝ) (hw:0<sqNorm w) :
    sqNorm (projection w v)=(dotProduct w v)^2/sqNorm w := by
  unfold projection sqNorm
  rw [projection_dot_self]
  unfold sqNorm
  simp only [Pi.smul_apply,smul_eq_mul,mul_pow,←mul_sum]
  field_simp [show (∑ i,w i^2)≠0 from hw.ne']
theorem blockProjection_is_kernel (x y s:ℝ) (v:Fin 3→ℝ) :
    (blockG x y s).transpose.mulVec (projection (nullVector x y) v)=0 := by
  rw [projection,Matrix.mulVec_smul,blockG_transpose_null,smul_zero]
theorem blockProjection_residual_orthogonal (x y s:ℝ) (hx:x≠0) (hs:s≠0) (v z:Fin 3→ℝ)
    (hz:(blockG x y s).transpose.mulVec z=0) :
    dotProduct z (v-projection (nullVector x y) v)=0 := by
  obtain ⟨c,rfl⟩:=(blockG_transpose_kernel x y s hx hs z).mp hz
  rw [smul_dotProduct,projection_dot_residual,smul_zero]
  rw [nullVector_sqNorm]
  positivity
noncomputable def blockLeak (x y s:ℝ) : ℝ :=
    ∑ j:Fin 2,sqNorm (projection (nullVector x y) (fun i=>blockH x y s i j))
theorem blockLeak_formula (x y s:ℝ) (hx:x≠0) (hs:s^2=1/2) :
    blockLeak x y s=4*x^2*y^2/(2*y^2+x^2) := by
  have hw:0<sqNorm (nullVector x y):=by rw [nullVector_sqNorm]; positivity
  unfold blockLeak
  simp_rw [projection_sqNorm _ _ hw]
  rw [←sum_div]
  change sqNorm (fun j:Fin 2=>dotProduct (nullVector x y) (fun i=>blockH x y s i j))/sqNorm (nullVector x y)=_
  rw [nullVector_dot_H_sqNorm,nullVector_sqNorm,hs]
  ring
end BosonicTwoUse

#print axioms BosonicTwoUse.projection
#print axioms BosonicTwoUse.projection_dot_self
#print axioms BosonicTwoUse.projection_dot_residual
#print axioms BosonicTwoUse.projection_sqNorm
#print axioms BosonicTwoUse.blockProjection_is_kernel
#print axioms BosonicTwoUse.blockProjection_residual_orthogonal
#print axioms BosonicTwoUse.blockLeak
#print axioms BosonicTwoUse.blockLeak_formula
