import Bell
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.BigOperators.Field
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
theorem rayleigh_hermitian_congruence {n : Type*} [Fintype n]
    (K F : Matrix n n ℂ) (w : n→ℂ) (hF : F.IsHermitian) :
    star w ⬝ᵥ ((F*K*F).mulVec w) = star (F.mulVec w) ⬝ᵥ (K.mulVec (F.mulVec w)) := by
  simp only [Matrix.star_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_vecMul,hF.eq]
theorem rayleigh_cancellation {n : Type*} [Fintype n]
    (K F : Matrix n n ℂ) (v w : n→ℂ) (N : ℝ)
    (hF : F.IsHermitian) (hFw : F.mulVec w=v) (hK : K.mulVec v=(-N:ℂ) • v)
    (hv : star v ⬝ᵥ v=1) :
    star w ⬝ᵥ ((F*K*F).mulVec w)=(-N:ℂ) := by
  rw [rayleigh_hermitian_congruence K F w hF,hFw,hK,dotProduct_smul,hv,smul_eq_mul,mul_one]
def firstSign (i : Qubit) : ℝ := if i=0 then 1 else -1
def schmidtFilter (e : ℝ) : Matrix QPair QPair ℂ :=
    Matrix.diagonal (fun p => (Real.sqrt (1+e*firstSign p.1):ℂ))
def schmidtInverseVector (e : ℝ) (v : QPair→ℂ) : QPair→ℂ :=
    fun p => v p / (Real.sqrt (1+e*firstSign p.1):ℂ)
theorem schmidtFactor_positive (e : ℝ) (he : 0≤e) (he1 : e<1) (i : Qubit) :
    0<1+e*firstSign i := by
  by_cases hi : i=0 <;> simp [firstSign,hi] <;> linarith
theorem schmidtFilter_hermitian (e : ℝ) : (schmidtFilter e).IsHermitian := by
  unfold schmidtFilter
  apply Matrix.isHermitian_diagonal_of_self_adjoint
  funext p
  exact Complex.conj_ofReal _
theorem schmidt_inverse_exact (e : ℝ) (he : 0≤e) (he1 : e<1) (v : QPair→ℂ) :
    (schmidtFilter e).mulVec (schmidtInverseVector e v)=v := by
  funext p
  rw [schmidtFilter,Matrix.mulVec_diagonal]
  change (Real.sqrt (1+e*firstSign p.1):ℂ)*(v p / (Real.sqrt (1+e*firstSign p.1):ℂ))=v p
  have h : (Real.sqrt (1+e*firstSign p.1):ℂ)≠0 := by exact_mod_cast (Real.sqrt_pos.mpr (schmidtFactor_positive e he he1 p.1)).ne'
  field_simp
theorem normSq_inverse_real_sqrt (z : ℂ) (a : ℝ) (ha : 0<a) :
    Complex.normSq (z/(Real.sqrt a:ℂ))=Complex.normSq z/a := by
  rw [Complex.normSq_div,Complex.normSq_ofReal,Real.mul_self_sqrt ha.le]
theorem inverse_schmidt_norm (e r : ℝ) (he : 0≤e) (he1 : e<1) (v : QPair→ℂ) (hv0 : ∑ b : Qubit,Complex.normSq (v (0,b))=(1+r)/2)
    (hv1 : ∑ b : Qubit,Complex.normSq (v (1,b))=(1-r)/2) :
    ∑ p : QPair,Complex.normSq (schmidtInverseVector e v p)=(1-e*r)/(1-e^2) := by
  simp only [schmidtInverseVector,Fintype.sum_prod_type]
  simp_rw [normSq_inverse_real_sqrt _ _ (schmidtFactor_positive e he he1 _),←Finset.sum_div]
  rw [Fin.sum_univ_two]
  simp [firstSign,hv0,hv1]
  change (1+r)/2/(1+e)+(1-r)/2/(1-e)=(1-e*r)/(1-e^2)
  have h1 : 1+e≠0 := by linarith
  have h2 : 1-e≠0 := by linarith
  have h3 : 1-e^2≠0 := by nlinarith
  field_simp [h1,h2,h3]
  ring
theorem star_dot_eq_sum_normSq {n : Type*} [Fintype n] (v : n→ℂ) :
    star v ⬝ᵥ v = ((∑ i,Complex.normSq (v i):ℝ):ℂ) := by
  simp only [dotProduct,Pi.star_apply,Complex.ofReal_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [mul_comm]
  exact Complex.mul_conj _
theorem schmidt_rayleigh_exact (K : Matrix QPair QPair ℂ) (v : QPair→ℂ)
    (N e r : ℝ) (he : 0≤e) (he1 : e<1) (hr1 : r≤1)
    (hv0 : ∑ b : Qubit,Complex.normSq (v (0,b))=(1+r)/2)
    (hv1 : ∑ b : Qubit,Complex.normSq (v (1,b))=(1-r)/2)
    (hK : K.mulVec v=(-N:ℂ) • v) :
    let D := (1-e*r)/(1-e^2)
    let w := ((Real.sqrt D:ℂ)⁻¹) • schmidtInverseVector e v
    star w ⬝ᵥ w=1 ∧
    (star w ⬝ᵥ ((schmidtFilter e*K*schmidtFilter e).mulVec w)).re = -N*(1-e^2)/(1-e*r) := by
  dsimp
  let D := (1-e*r)/(1-e^2)
  let v' := schmidtInverseVector e v
  let a := (Real.sqrt D:ℂ)⁻¹
  have hp : 0<D := by
    apply div_pos
    · nlinarith [mul_le_mul_of_nonneg_left hr1 he]
    · nlinarith
  have ha : star a=a := by change (starRingEnd ℂ) a=a; simp [a]
  have hae : a*a=(1/D:ℂ) := by
    dsimp [a]
    rw [←mul_inv,←Complex.ofReal_mul,Real.mul_self_sqrt hp.le,one_div]
  have hv : star v ⬝ᵥ v=1 := by
    rw [star_dot_eq_sum_normSq,Fintype.sum_prod_type,Fin.sum_univ_two,hv0,hv1]
    norm_cast
    ring
  have hv' : star v' ⬝ᵥ v'=(D:ℂ) := by
    rw [star_dot_eq_sum_normSq,inverse_schmidt_norm e r he he1 v hv0 hv1]
  have hraw := rayleigh_cancellation K (schmidtFilter e) v v' N (schmidtFilter_hermitian e) (schmidt_inverse_exact e he he1 v) hK hv
  have hscale (M : Matrix QPair QPair ℂ) :
      star (a • v') ⬝ᵥ (M.mulVec (a • v'))=a*a*(star v' ⬝ᵥ (M.mulVec v')) := by
    simp only [Matrix.mulVec_smul,star_smul,dotProduct_smul,smul_dotProduct,smul_eq_mul,ha]
    ring
  refine ⟨?_,?_⟩
  · change star (a • v') ⬝ᵥ (a • v')=1
    have h := hscale (1 : Matrix QPair QPair ℂ)
    rw [Matrix.one_mulVec,Matrix.one_mulVec,hae,hv'] at h
    rw [h]
    rw [one_div,inv_mul_cancel₀ (by exact_mod_cast hp.ne') ]
  · change (star (a • v') ⬝ᵥ ((schmidtFilter e*K*schmidtFilter e).mulVec (a • v'))).re=_
    rw [hscale,hae,hraw]
    have h1 : (1-e*r)≠0 := by nlinarith [mul_le_mul_of_nonneg_left hr1 he]
    have h2 : (1-e^2)≠0 := by nlinarith
    norm_cast
    change (1/D)*(-N) = _
    dsimp [D]
    field_simp
end
end OwnChoi

#print axioms OwnChoi.rayleigh_hermitian_congruence
#print axioms OwnChoi.rayleigh_cancellation
#print axioms OwnChoi.firstSign
#print axioms OwnChoi.schmidtFilter
#print axioms OwnChoi.schmidtInverseVector
#print axioms OwnChoi.schmidtFactor_positive
#print axioms OwnChoi.schmidtFilter_hermitian
#print axioms OwnChoi.schmidt_inverse_exact
#print axioms OwnChoi.normSq_inverse_real_sqrt
#print axioms OwnChoi.inverse_schmidt_norm
#print axioms OwnChoi.star_dot_eq_sum_normSq
#print axioms OwnChoi.schmidt_rayleigh_exact
