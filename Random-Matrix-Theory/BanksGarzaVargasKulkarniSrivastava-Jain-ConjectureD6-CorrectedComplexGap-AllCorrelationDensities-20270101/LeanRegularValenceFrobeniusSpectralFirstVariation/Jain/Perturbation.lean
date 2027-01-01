import Jain.Projectors
import Mathlib.LinearAlgebra.Trace
open scoped BigOperators Matrix
open Module Matrix
namespace Jain

variable {n : ℕ}
abbrev Space (n : ℕ) := EuclideanSpace ℂ (Fin n)

theorem eigen_coordinate (b : Basis (Fin n) ℂ (Space n)) (T : Space n →ₗ[ℂ] Space n)
    (ev : Fin n→ℂ) (hT : ∀ j,T (b j)=ev j • b j) (i : Fin n) (x : Space n) :
    b.repr (T x) i=ev i*b.repr x i := by
  classical
  let L : Space n →ₗ[ℂ] ℂ := (Finsupp.lapply i).comp b.repr.toLinearMap
  have hL : L.comp T=ev i • L := by
    apply b.ext
    intro j
    change b.repr (T (b j)) i=ev i*b.repr (b j) i
    rw [hT,map_smul,Finsupp.smul_apply,b.repr_self]
    by_cases h : i=j
    · subst j; simp
    · simp [h]
  exact congrArg (fun f : Space n →ₗ[ℂ] ℂ => f x) hL

theorem projector_apply (b : Basis (Fin n) ℂ (Space n)) (i : Fin n) (x : Space n) :
    (eigenProjector b i).toEuclideanLin x = b.repr x i • b i := by
  classical
  let L : Space n →ₗ[ℂ] ℂ := (Finsupp.lapply i).comp b.repr.toLinearMap
  have hL : (eigenProjector b i).toEuclideanLin = L.smulRight (b i) := by
    apply b.ext
    intro j
    rw [show (eigenProjector b i).toEuclideanLin (b j)=if i=j then b j else 0 from eigenProjector_spec b i j]
    change _=b.repr (b j) i • b i
    rw [b.repr_self]
    by_cases h : i=j
    · subst j; simp
    · simp [h]
  exact congrArg (fun f : Space n →ₗ[ℂ] Space n => f x) hL

theorem projector_trace_coordinate (b : Basis (Fin n) ℂ (Space n)) (i : Fin n)
    (E : Space n →ₗ[ℂ] Space n) :
    LinearMap.trace ℂ (Space n) ((eigenProjector b i).toEuclideanLin.comp E) =
      b.repr (E (b i)) i := by
  classical
  rw [LinearMap.trace_eq_matrix_trace ℂ b]
  unfold Matrix.trace
  simp only [Matrix.diag_apply,LinearMap.toMatrix_apply,LinearMap.comp_apply,projector_apply,map_smul,Finsupp.smul_apply,b.repr_self]
  simp [Finsupp.single_apply,mul_ite]


-- Algebraic first-order differentiated eigenvector equation, giving the exact trace.
theorem spectral_first_variation (b : Basis (Fin n) ℂ (Space n))
    (T E : Space n →ₗ[ℂ] Space n) (ev : Fin n→ℂ) (i : Fin n)
    (hT : ∀ j,T (b j)=ev j • b j) (v' : Space n) (d : ℂ)
    (hder : T v'+E (b i)=ev i • v'+d • b i) :
    d=LinearMap.trace ℂ (Space n) ((eigenProjector b i).toEuclideanLin.comp E) := by
  rw [projector_trace_coordinate]
  have h := congrArg (fun x => b.repr x i) hder
  simp only [map_add,map_smul,Finsupp.add_apply,Finsupp.smul_apply,smul_eq_mul,
    eigen_coordinate b T ev hT,b.repr_self,Finsupp.single_eq_same,mul_one] at h
  linear_combination -h

theorem spectral_matrix_first_variation (b : Basis (Fin n) ℂ (Space n))
    (T E : Matrix (Fin n) (Fin n) ℂ) (ev : Fin n→ℂ) (i : Fin n)
    (hT : ∀ j,T.toEuclideanLin (b j)=ev j • b j) (v' : Space n) (d : ℂ)
    (hder : T.toEuclideanLin v'+E.toEuclideanLin (b i)=ev i • v'+d • b i) :
    d=(eigenProjector b i*E).trace := by
  rw [spectral_first_variation b T.toEuclideanLin E.toEuclideanLin ev i hT v' d hder]
  have hmul : (eigenProjector b i*E).toEuclideanLin =
      (eigenProjector b i).toEuclideanLin.comp E.toEuclideanLin := Matrix.toLpLin_mul_same _ _ _
  rw [←hmul,Matrix.toEuclideanLin_eq_toLin_orthonormal,Matrix.trace_toLin_eq]

theorem single_entry_first_variation (b : Basis (Fin n) ℂ (Space n))
    (T : Matrix (Fin n) (Fin n) ℂ) (ev : Fin n→ℂ) (i a k : Fin n)
    (hT : ∀ j,T.toEuclideanLin (b j)=ev j • b j) (v' : Space n) (d : ℂ)
    (hder : T.toEuclideanLin v'+(Matrix.single a k (1:ℂ)).toEuclideanLin (b i)=ev i • v'+d • b i) :
    d=eigenProjector b i k a := by
  rw [spectral_matrix_first_variation b T (Matrix.single a k 1) ev i hT v' d hder,Matrix.trace_mul_single]
  simp

theorem entry_difference_jacobian (b : Basis (Fin n) ℂ (Space n))
    (T : Matrix (Fin n) (Fin n) ℂ) (ev : Fin n→ℂ) (i j : Fin n) (hij : i ≠ j)
    (hT : ∀ k,T.toEuclideanLin (b k)=ev k • b k)
    (vi vj : Fin n→Fin n→Space n) (di dj : Fin n→Fin n→ℂ)
    (hi : ∀ a k,T.toEuclideanLin (vi a k)+(Matrix.single a k (1:ℂ)).toEuclideanLin (b i)=
        ev i • vi a k+di a k • b i)
    (hj : ∀ a k,T.toEuclideanLin (vj a k)+(Matrix.single a k (1:ℂ)).toEuclideanLin (b j)=
        ev j • vj a k+dj a k • b j) :
    2 ≤ ∑ a,∑ k,‖dj a k-di a k‖^2 := by
  have hdi (a k : Fin n) : di a k=eigenProjector b i k a :=
    single_entry_first_variation b T ev i a k hT (vi a k) (di a k) (hi a k)
  have hdj (a k : Fin n) : dj a k=eigenProjector b j k a :=
    single_entry_first_variation b T ev j a k hT (vj a k) (dj a k) (hj a k)
  simp only [hdi,hdj]
  rw [Finset.sum_comm]
  exact pair_projector_bound _ b (eigenProjector_spec b) i j hij
end Jain

#print axioms Jain.eigen_coordinate
#print axioms Jain.projector_apply
#print axioms Jain.projector_trace_coordinate
#print axioms Jain.spectral_first_variation
#print axioms Jain.spectral_matrix_first_variation
#print axioms Jain.single_entry_first_variation
#print axioms Jain.entry_difference_jacobian
