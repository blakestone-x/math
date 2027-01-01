import Mathlib.LinearAlgebra.Projection
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Data.Rat.Lemmas
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Algebra.Polynomial.RingDivision
open Matrix Polynomial
namespace RationalProjection
theorem scalar_id_charpoly {F M : Type*} [Field F] [AddCommGroup M] [Module F M] [FiniteDimensional F M] (c : F) :
    (c•(LinearMap.id : M→ₗ[F] M)).charpoly=(X-C c)^Module.finrank F M := by
  classical
  let b := Module.finBasis F M
  rw [← LinearMap.charpoly_toMatrix _ b]
  simp [Matrix.smul_one_eq_diagonal,Matrix.charpoly_diagonal]
theorem scaled_projection_charpoly {F ι : Type*} [Field F] [Fintype ι] [DecidableEq ι]
    (P : Matrix ι ι F) (hp : P*P=P) (c : F) :
    (c•P).charpoly= X^(Fintype.card ι-P.rank)*(X-C c)^P.rank := by
  let f := P.mulVecLin
  have hid : IsIdempotentElem f := by
    change f*f=f
    simpa [f,Matrix.mulVecLin_mul] using congrArg Matrix.mulVecLin hp
  have hproj := (LinearMap.isProj_range_iff_isIdempotentElem f).mpr hid
  let e := (LinearMap.range f).prodEquivOfIsCompl (LinearMap.ker f) hproj.isCompl
  have hconj : f=e.conj (LinearMap.prodMap LinearMap.id 0) := hproj.eq_conj_prodMap
  have hf : (c•P).mulVecLin=c•f := by ext x i; simp [f]
  have hker := f.finrank_range_add_finrank_ker
  change _+_=_ at hker
  rw [Module.finrank_pi] at hker
  have hR : Module.finrank F (LinearMap.range f)=P.rank := rfl
  have hK : Module.finrank F (LinearMap.ker f)=Fintype.card ι-P.rank := by omega
  rw [← Matrix.charpoly_mulVecLin,hf,hconj,← map_smul]
  have hh : c•LinearMap.prodMap (LinearMap.id : LinearMap.range f→ₗ[F] LinearMap.range f) (0 : LinearMap.ker f→ₗ[F] LinearMap.ker f) =
      LinearMap.prodMap (c•LinearMap.id) 0 := by ext x <;> simp
  rw [hh,LinearEquiv.charpoly_conj,LinearMap.charpoly_prodMap,scalar_id_charpoly,LinearMap.charpoly_zero,hR,hK,mul_comm]
end RationalProjection
namespace RationalProjection
theorem integer_common_scale {ι : Type*} [Fintype ι] (P : Matrix ι ι ℚ) :
    ∃ (R : ℕ) (A : Matrix ι ι ℤ), 0<R ∧ A.map (Int.castRingHom ℚ)=(R:ℚ)•P := by
  classical
  let R := ∏ ij : ι×ι, (P ij.1 ij.2).den
  have hR : 0<R := Finset.prod_pos fun ij _=>(P ij.1 ij.2).den_pos
  have hh : ∀ i j, ∃ a : ℤ, (a:ℚ)=(R:ℚ)*P i j := by
    intro i j
    obtain ⟨k,hk⟩ : (P i j).den ∣ R := Finset.dvd_prod_of_mem (fun ij : ι×ι=>(P ij.1 ij.2).den) (Finset.mem_univ (i,j))
    refine ⟨(k:ℤ)*(P i j).num,?_⟩
    push_cast
    calc
      _=((P i j).den:ℚ)*k*((P i j).num/(P i j).den) := by
        field_simp [(show ((P i j).den:ℚ) ≠0 by exact_mod_cast (P i j).den_ne_zero)]
      _=(R:ℚ)*P i j := by rw [Rat.num_div_den,hk]; push_cast; rfl
  choose a ha using hh
  exact ⟨R,a,hR,by ext i j; exact ha i j⟩
theorem integer_scaled_projection {ι : Type*} [Fintype ι] [DecidableEq ι] (P : Matrix ι ι ℚ)
    (hs : Pᵀ=P) (hp : P*P=P) :
    ∃ (R : ℕ) (A : Matrix ι ι ℤ), 0<R ∧ Aᵀ=A ∧
      A.charpoly=X^(Fintype.card ι-P.rank)*(X-C (R:ℤ))^P.rank ∧
      ∀ i j, A i j≠0 ↔ P i j≠0 := by
  obtain ⟨R,A,hR,hA⟩ := integer_common_scale P
  have hRs : (R:ℚ)≠0 := by exact_mod_cast hR.ne'
  refine ⟨R,A,hR,?_,?_,?_⟩
  · have h := congrArg Matrix.transpose hA
    rw [transpose_smul,hs,← hA] at h
    ext i j
    have he := congrFun (congrFun h i) j
    change (↑(A j i):ℚ)=(↑(A i j):ℚ) at he
    exact_mod_cast he
  · apply Polynomial.map_injective (Int.castRingHom ℚ) Int.cast_injective
    rw [← Matrix.charpoly_map,hA,scaled_projection_charpoly P hp]
    simp
  · intro i j
    have h := congrFun (congrFun hA i) j
    change (↑(A i j):ℚ)=(R:ℚ)*P i j at h
    exact (by rw [← Int.cast_ne_zero (α:=ℚ),h,mul_ne_zero_iff]; simp [hRs])
end RationalProjection
namespace RationalProjection
theorem real_symmetric_two_value_identity {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℝ) (hs : Aᵀ=A) (R : ℝ) (r : ℕ)
    (hchar : A.charpoly=X^(Fintype.card ι-r)*(X-C R)^r) :
    A*A=R•A := by
  have hh : A.IsHermitian := by simpa using hs
  have hEig : ∀ i, hh.eigenvalues i=0 ∨ hh.eigenvalues i=R := by
    intro i
    have hroot : eval (hh.eigenvalues i) A.charpoly=0 := by
      rw [hh.charpoly_eq,eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp)
    rw [hchar,eval_mul,eval_pow,eval_pow,eval_sub,eval_X,eval_C] at hroot
    rcases mul_eq_zero.mp hroot with h|h
    · exact Or.inl (eq_zero_of_pow_eq_zero h)
    · exact Or.inr (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h))
  let D : Matrix ι ι ℝ := diagonal hh.eigenvalues
  have hD : D*D=R•D := by
    dsimp [D]
    rw [diagonal_mul_diagonal]
    ext i j
    by_cases hij : i=j
    · subst j
      rcases hEig i with h|h <;> simp [h]
    · simp [hij]
  have hA : A=Unitary.conjStarAlgAut ℝ _ hh.eigenvectorUnitary D := by simpa [D] using hh.spectral_theorem
  rw [hA,← map_mul,hD,map_smul]
theorem polynomial_multiplicity_two {F : Type*} [Field F] (c : F) (hc : c≠0) (a b : ℕ) :
    rootMultiplicity c (X^a*(X-C c)^b)=b := by
  rw [rootMultiplicity_mul_X_sub_C_pow (pow_ne_zero a X_ne_zero)]
  have h : rootMultiplicity c (X^a:F[X])=0 := rootMultiplicity_eq_zero (by simp [IsRoot,hc])
  simp [h]
theorem integer_symmetric_projection_from_spectrum {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℤ) (hs : Aᵀ=A) (R r : ℕ) (hR : 0<R)
    (hchar : A.charpoly=X^(Fintype.card ι-r)*(X-C (R:ℤ))^r) :
    ∃ P : Matrix ι ι ℚ, Pᵀ=P ∧ P*P=P ∧ P.rank=r ∧ ∀ i j, P i j≠0 ↔ A i j≠0 := by
  let Ar := A.map (Int.castRingHom ℝ)
  have hsr : Arᵀ=Ar := congrArg (fun M : Matrix ι ι ℤ => M.map (Int.castRingHom ℝ)) hs
  have hcr : Ar.charpoly=X^(Fintype.card ι-r)*(X-C (R:ℝ))^r := by
    rw [Matrix.charpoly_map,hchar]
    simp
  have hir := real_symmetric_two_value_identity Ar hsr (R:ℝ) r hcr
  let Aq := A.map (Int.castRingHom ℚ)
  have hiq : Aq*Aq=(R:ℚ)•Aq := by
    apply Matrix.ext
    intro i j
    have he := congrFun (congrFun hir i) j
    simp [Ar,Aq,Matrix.mul_apply] at he ⊢
    exact_mod_cast he
  let P := (R:ℚ)⁻¹•Aq
  have hR' : (R:ℚ)≠0 := by exact_mod_cast hR.ne'
  have hPs : Pᵀ=P := by
    change ((R:ℚ)⁻¹•Aq)ᵀ=_
    rw [transpose_smul]
    exact congrArg (fun M : Matrix ι ι ℤ => (R:ℚ)⁻¹•M.map (Int.castRingHom ℚ)) hs
  have hPi : P*P=P := by
    dsimp [P]
    rw [Matrix.smul_mul,Matrix.mul_smul,hiq,smul_smul,smul_smul]
    field_simp
  have hPA : (R:ℚ)•P=Aq := by simp [P,smul_smul,hR']
  have hpc := scaled_projection_charpoly P hPi (R:ℚ)
  rw [hPA] at hpc
  have hcq : Aq.charpoly=X^(Fintype.card ι-r)*(X-C (R:ℚ))^r := by
    rw [Matrix.charpoly_map,hchar]; simp
  have hRank : P.rank=r := by
    have hh := congrArg (rootMultiplicity (R:ℚ)) (hcq.symm.trans hpc)
    simpa only [polynomial_multiplicity_two _ hR'] using hh.symm
  refine ⟨P,hPs,hPi,hRank,?_⟩
  intro i j
  simp [P,Aq,hR']
end RationalProjection
namespace RationalProjection
theorem rational_integer_spectrum_graph_iff {ι : Type*} [Fintype ι] [DecidableEq ι]
    (H : SimpleGraph ι) (r : ℕ) :
    (∃ P : Matrix ι ι ℚ, Pᵀ=P ∧ P*P=P ∧ P.rank=r ∧ (∀ i j, i≠j → (P i j≠0 ↔ H.Adj i j))) ↔
    (∃ (R : ℕ) (A : Matrix ι ι ℤ), 0<R ∧ Aᵀ=A ∧
      A.charpoly=X^(Fintype.card ι-r)*(X-C (R:ℤ))^r ∧ (∀ i j, i≠j → (A i j≠0 ↔ H.Adj i j))) := by
  constructor
  · rintro ⟨P,hs,hp,hr,hG⟩
    obtain ⟨R,A,hR,hs',hchar,hOff⟩ := integer_scaled_projection P hs hp
    exact ⟨R,A,hR,hs',by simpa [hr] using hchar,fun i j hij=>(hOff i j).trans (hG i j hij)⟩
  · rintro ⟨R,A,hR,hs,hchar,hG⟩
    obtain ⟨P,hs',hp,hr,hOff⟩ := integer_symmetric_projection_from_spectrum A hs R r hR hchar
    exact ⟨P,hs',hp,hr,fun i j hij=>(hOff i j).trans (hG i j hij)⟩
end RationalProjection
#print axioms RationalProjection.scalar_id_charpoly
#print axioms RationalProjection.scaled_projection_charpoly
#print axioms RationalProjection.integer_common_scale
#print axioms RationalProjection.integer_scaled_projection
#print axioms RationalProjection.real_symmetric_two_value_identity
#print axioms RationalProjection.polynomial_multiplicity_two
#print axioms RationalProjection.integer_symmetric_projection_from_spectrum
#print axioms RationalProjection.rational_integer_spectrum_graph_iff
