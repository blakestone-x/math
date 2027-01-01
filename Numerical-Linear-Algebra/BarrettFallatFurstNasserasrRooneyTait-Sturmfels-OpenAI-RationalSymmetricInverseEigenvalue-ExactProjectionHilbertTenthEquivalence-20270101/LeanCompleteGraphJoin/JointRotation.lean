import HouseholderDense
import Mathlib.Tactic.NormNum
open Matrix
open scoped BigOperators
namespace RationalProjection
open MvPolynomial
variable {J : Type*} [Fintype J] [DecidableEq J]
noncomputable def quadPoly (C0 : Matrix J J ℚ) (i j : J) : MvPolynomial J ℚ :=
  let d := ∑ k : J, X k ^ 2
  let l := fun i => ∑ k : J, C (C0 i k) * X k
  let q := ∑ k : J, X k * l k
  C (C0 i j) * d^2 - C 2 * d * (X i*l j+l i*X j) + C 4*X i*X j*q
omit [DecidableEq J] in
theorem quadPoly_eval (C0 : Matrix J J ℚ) (i j : J) (v : J→ℚ) :
    eval v (quadPoly C0 i j) =
      C0 i j*(v⬝ᵥv)^2-2*(v⬝ᵥv)*(v i*(C0*ᵥv) j+(C0*ᵥv) i*v j)+4*v i*v j*(v⬝ᵥ(C0*ᵥv)) := by
  simp [quadPoly,map_sum,dotProduct,Matrix.mulVec,pow_two]
theorem householder_quadratic_entry (C0 : Matrix J J ℚ) (hs : C0ᵀ=C0)
    (i j : J) (v : J→ℚ) (hv : v≠0) :
    (v⬝ᵥv)^2*(JordanPair.householder v*C0*JordanPair.householder v) i j =
      eval v (quadPoly C0 i j) := by
  have hd : v⬝ᵥv≠0 := fun h => hv (dotProduct_self_eq_zero.mp h)
  have ht : v ᵥ* C0 = C0*ᵥv := by rw [← Matrix.mulVec_transpose,hs]
  rw [quadPoly_eval,JordanPair.householder]
  simp only [Matrix.sub_mul,Matrix.mul_sub,Matrix.one_mul,Matrix.mul_one,Matrix.smul_mul,Matrix.mul_smul,
    vecMulVec_mul,mul_vecMulVec,ht,Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,vecMulVec_apply,Matrix.sub_mulVec,Matrix.smul_mulVec,vecMulVec_mulVec,Pi.sub_apply,Pi.smul_apply]
  field_simp
  rw [op_smul_eq_mul,dotProduct_comm (C0*ᵥv) v]
  ring
end RationalProjection
namespace RationalProjection
open MvPolynomial
variable {J : Type*} [Fintype J] [DecidableEq J]
theorem quadPoly_zero_implies_scalar (C0 : Matrix J J ℚ) (hs : C0ᵀ=C0) (i j : J) (hij : i≠j)
    (hzero : quadPoly C0 i j=0) : ∃ a : ℚ, C0=a•1 := by
  have h : ∀ v:J→ℚ, C0 i j*(v⬝ᵥv)^2-2*(v⬝ᵥv)*(v i*(C0*ᵥv) j+(C0*ᵥv) i*v j)+4*v i*v j*(v⬝ᵥ(C0*ᵥv))=0 := by
    intro v
    rw [← quadPoly_eval,hzero,map_zero]
  have hsym : ∀ a b, C0 a b=C0 b a := fun a b => congrFun (congrFun hs b) a
  have hdot : ∀ a b : J, a≠b → (Pi.single a (1:ℚ)+Pi.single b (1:ℚ))⬝ᵥ(Pi.single a (1:ℚ)+Pi.single b (1:ℚ))=(2:ℚ) := by
    intro a b hab
    norm_num [dotProduct_add,hab,Ne.symm hab]
  have hij0 : C0 i j=0 := by
    have hh := h (Pi.single i (1:ℚ))
    simp [Ne.symm hij,Matrix.col_apply] at hh
    linarith [hsym i j]
  have hji0 : C0 j i=0 := (hsym j i).trans hij0
  have hi : ∀ k, k≠i → C0 i k=0 := by
    intro k hki
    by_cases hkj : k=j
    · simpa [hkj] using hij0
    · have hh := h (Pi.single j (1:ℚ)+Pi.single k (1:ℚ))
      rw [hdot j k (Ne.symm hkj),hij0] at hh
      simp [hij,Ne.symm hki,Ne.symm hkj,Matrix.mulVec_add,Matrix.col_apply,hij0] at hh
      linarith
  have hj : ∀ k, k≠j → C0 j k=0 := by
    intro k hkj
    by_cases hki : k=i
    · simpa [hki] using hji0
    · have hh := h (Pi.single i (1:ℚ)+Pi.single k (1:ℚ))
      rw [hdot i k (Ne.symm hki),hij0] at hh
      simp [Ne.symm hij,Ne.symm hki,Ne.symm hkj,Matrix.mulVec_add,Matrix.col_apply,hji0] at hh
      linarith
  let d : MvPolynomial J ℚ := ∑ k : J, X k^2
  let l := fun a : J => ∑ k : J, C (C0 a k)*X k
  let q := ∑ k : J, X k*l k
  have hli : l i=C (C0 i i)*X i := by
    dsimp [l]; rw [Finset.sum_eq_single i]
    · intro b _ hbi; simp [hi b hbi]
    · simp
  have hlj : l j=C (C0 j j)*X j := by
    dsimp [l]; rw [Finset.sum_eq_single j]
    · intro b _ hbj; simp [hj b hbj]
    · simp
  have hf : quadPoly C0 i j = C 2*X i*X j*(C 2*q-C (C0 i i+C0 j j)*d) := by
    change C (C0 i j)*d^2-C 2*d*(X i*l j+l i*X j)+C 4*X i*X j*q=_
    rw [hij0,hli,hlj]
    have hc : (C (4:ℚ) : MvPolynomial J ℚ)=C 2*C 2 := by rw [← map_mul]; norm_num
    simp only [map_zero,zero_mul,map_add,hc]
    ring
  have hfac : C 2*q-C (C0 i i+C0 j j)*d=0 := by
    rw [hf] at hzero
    exact (mul_eq_zero.mp hzero).resolve_left (mul_ne_zero (mul_ne_zero (by simp) (X_ne_zero i)) (X_ne_zero j))
  have hscalar : ∀ v:J→ℚ, 2*(v⬝ᵥ(C0*ᵥv))=(C0 i i+C0 j j)*(v⬝ᵥv) := by
    intro v
    have hh := congrArg (eval v) hfac
    apply sub_eq_zero.mp
    simpa [q,l,d,dotProduct,Matrix.mulVec,map_sum,pow_two] using hh
  let a := (C0 i i+C0 j j)/2
  have hdiag : ∀ k, C0 k k=a := by
    intro k
    have hh := hscalar (Pi.single k (1:ℚ))
    simp [Matrix.col_apply] at hh
    dsimp [a]
    linarith
  refine ⟨a,?_⟩
  ext k l
  by_cases hkl : k=l
  · subst l; simp [hdiag]
  · have hh := hscalar (Pi.single k (1:ℚ)+Pi.single l (1:ℚ))
    rw [hdot k l hkl] at hh
    simp [Matrix.mulVec_add,Matrix.col_apply,add_dotProduct,dotProduct_add,hdiag,hsym l k] at hh
    have ha : 2*a=C0 i i+C0 j j := by dsimp [a]; ring
    have hz : C0 k l=0 := by linarith
    simp [hkl,hz]
end RationalProjection
namespace RationalProjection
open MvPolynomial
variable {J V : Type*} [Fintype J] [DecidableEq J] [Fintype V]
theorem joint_dense_rotation [Nonempty J] (X : Matrix J V ℚ) (hX : ∀ j, (fun i=>X i j)≠0)
    (C0 : Matrix J J ℚ) (hs : C0ᵀ=C0) (hC : ¬∃ a : ℚ, C0=a•1) :
    ∃ U : Matrix J J ℚ, Uᵀ*U=1 ∧ Uᵀ=U ∧ (∀ i j, (U*X) i j≠0) ∧ ∀ i j, i≠j → (U*C0*U) i j≠0 := by
  classical
  let Q : MvPolynomial J ℚ := ∑ i : J, MvPolynomial.X i^2
  have hQ : Q≠0 := by
    intro h
    let i := Classical.choice (inferInstance : Nonempty J)
    have he := congrArg (eval (Pi.single i (1:ℚ))) h
    simp [Q,map_sum,Pi.single_apply] at he
  let P : MvPolynomial J ℚ := ∏ ij : J×V, JordanPair.hPoly ij.1 (fun i => X i ij.2)
  let R : MvPolynomial J ℚ := ∏ ij : {p:J×J // p.1≠p.2}, quadPoly C0 ij.val.1 ij.val.2
  have hP : P≠0 := Finset.prod_ne_zero_iff.mpr fun ij _=>JordanPair.hPoly_ne_zero ij.1 _ (hX ij.2)
  have hR : R≠0 := Finset.prod_ne_zero_iff.mpr fun ij _=>fun he=>hC (quadPoly_zero_implies_scalar C0 hs ij.val.1 ij.val.2 ij.property he)
  have hAll : Q*P*R≠0 := mul_ne_zero (mul_ne_zero hQ hP) hR
  obtain ⟨v,hv⟩ : ∃ v : J→ℚ, eval v (Q*P*R)≠0 := by
    by_contra! h
    exact hAll (MvPolynomial.funext (by intro v; simpa using h v))
  have hv0 : v≠0 := by
    intro he
    apply hv
    simp [Q,he,map_sum]
  refine ⟨JordanPair.householder v,JordanPair.householder_orthogonal v hv0,JordanPair.householder_symm v,?_,?_⟩
  · intro i j hzero
    have hh := JordanPair.householder_entry X v hv0 i j
    rw [hzero,mul_zero] at hh
    apply hv
    simp only [P,map_mul,MvPolynomial.eval_prod]
    rw [Finset.prod_eq_zero (Finset.mem_univ (i,j)) hh.symm,mul_zero,zero_mul]
  · intro i j hij hzero
    have hh := householder_quadratic_entry C0 hs i j v hv0
    rw [hzero,mul_zero] at hh
    apply hv
    simp only [R,map_mul,MvPolynomial.eval_prod]
    rw [Finset.prod_eq_zero (Finset.mem_univ (⟨(i,j),hij⟩ : {p:J×J // p.1≠p.2})) hh.symm,mul_zero]
end RationalProjection
#print axioms RationalProjection.quadPoly
#print axioms RationalProjection.quadPoly_eval
#print axioms RationalProjection.householder_quadratic_entry
#print axioms RationalProjection.quadPoly_zero_implies_scalar
#print axioms RationalProjection.joint_dense_rotation
