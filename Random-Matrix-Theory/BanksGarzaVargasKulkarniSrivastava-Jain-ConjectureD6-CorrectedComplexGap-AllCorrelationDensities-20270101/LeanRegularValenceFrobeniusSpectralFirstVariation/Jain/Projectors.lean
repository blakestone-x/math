import Jain.Frobenius
open scoped BigOperators Matrix
open InnerProductSpace Matrix Module
namespace Jain
local notation "⟪" x "," y "⟫" => inner ℂ x y
noncomputable def frobSq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ∑ i,∑ j,‖A i j‖^2

theorem matrix_column_norm {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    (∑ i,‖A.toEuclideanLin (EuclideanSpace.basisFun (Fin n) ℂ i)‖^2)=frobSq A := by
  let c := EuclideanSpace.basisFun (Fin n) ℂ
  have he (i j : Fin n) : ⟪c i,A.toEuclideanLin (c j)⟫=A i j := by
    change ⟪EuclideanSpace.basisFun (Fin n) ℂ i,A.toEuclideanLin (EuclideanSpace.basisFun (Fin n) ℂ j)⟫=_
    rw [EuclideanSpace.basisFun_inner,EuclideanSpace.basisFun_apply,Matrix.toLpLin_apply,
      PiLp.ofLp_single,Matrix.mulVec_single_one]
    rfl
  change (∑ i,‖A.toEuclideanLin (c i)‖^2)=_
  calc
    _ = ∑ i,∑ j,‖⟪c j,A.toEuclideanLin (c i)⟫‖^2 := by
      apply Finset.sum_congr rfl; intro i _; exact (c.sum_sq_norm_inner_right _).symm
    _ = ∑ i,∑ j,‖A j i‖^2 := by simp only [he]
    _ = _ := by rw [Finset.sum_comm]; rfl

-- Actual spectral projectors specified by their action on a common eigenbasis.
def spectralProjectors {n : ℕ} (P : Fin n→Matrix (Fin n) (Fin n) ℂ)
    (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n))) : Prop :=
  ∀ i j, (P i).toEuclideanLin (b j)=if i=j then b j else 0

-- The canonical projectors are actual matrices, not an existence assumption.
noncomputable def eigenProjector {n : ℕ} (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n)))
    (i : Fin n) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.toEuclideanLin.symm (b.constr ℂ (fun j => if i=j then b j else 0))

theorem eigenProjector_spec {n : ℕ} (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n))) :
    spectralProjectors (eigenProjector b) b := by
  intro i j
  unfold eigenProjector
  rw [LinearEquiv.apply_symm_apply,b.constr_basis]

theorem absolute_projector_bound {n : ℕ} (P : Fin n→Matrix (Fin n) (Fin n) ℂ)
    (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n)))
    (hP : spectralProjectors P b) (S : Finset (Fin n)) (c : Fin n→ℂ) :
    (∑ i∈S,‖c i‖^2) ≤ frobSq (∑ i∈S,c i • P i) := by
  classical
  let A := ∑ i∈S,c i • P i
  let ev := fun i => if i∈S then c i else 0
  have hA (j : Fin n) : A.toEuclideanLin (b j)=ev j • b j := by
    unfold A ev
    unfold spectralProjectors at hP
    simp only [map_sum,map_smul,LinearMap.sum_apply,LinearMap.smul_apply,hP]
    simp only [smul_ite,smul_zero,Finset.sum_ite_eq',ite_smul,zero_smul]
  have h := eigenbasis_norm_bound b A.toEuclideanLin ev hA (EuclideanSpace.basisFun (Fin n) ℂ)
  rw [matrix_column_norm] at h
  have he : (∑ i,‖ev i‖^2)=∑ i∈S,‖c i‖^2 := by
    unfold ev
    simp_rw [apply_ite (fun x : ℂ => ‖x‖^2),norm_zero,zero_pow (by decide : 2 ≠ 0)]
    rw [←Finset.sum_filter]
    simp
  rw [he] at h
  exact h

theorem difference_projector_bound {n : ℕ} (P : Fin n→Matrix (Fin n) (Fin n) ℂ)
    (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n)))
    (hP : spectralProjectors P b) (S : Finset (Fin n)) (a : Fin n) (ha : a∉S)
    (c : Fin n→ℂ) :
    (∑ i∈S,‖c i‖^2)+‖∑ i∈S,c i‖^2 ≤ frobSq (∑ i∈S,c i • (P i-P a)) := by
  classical
  let d := fun i => if i=a then -(∑ i∈S,c i) else c i
  have h := absolute_projector_bound P b hP (insert a S) d
  rw [Finset.sum_insert ha,Finset.sum_insert ha] at h
  have hd : d a=-(∑ i∈S,c i) := by simp [d]
  have hdc (i) (hi : i∈S) : d i=c i := by simp [d,show i ≠ a by aesop]
  have hs : (∑ i∈S,‖d i‖^2)=∑ i∈S,‖c i‖^2 := by
    apply Finset.sum_congr rfl; intro i hi; rw [hdc i hi]
  have hs' : (∑ i∈S,d i • P i)=∑ i∈S,c i • P i := by
    apply Finset.sum_congr rfl; intro i hi; rw [hdc i hi]
  have he : d a • P a+(∑ i∈S,d i • P i)=∑ i∈S,c i • (P i-P a) := by
    rw [hd,hs',neg_smul,Finset.sum_smul]
    simp only [smul_sub,Finset.sum_sub_distrib]
    abel
  rw [he,hd,hs,norm_neg,add_comm] at h
  exact h

theorem pair_projector_bound {n : ℕ} (P : Fin n→Matrix (Fin n) (Fin n) ℂ)
    (b : Basis (Fin n) ℂ (EuclideanSpace ℂ (Fin n)))
    (hP : spectralProjectors P b) (i j : Fin n) (hij : i ≠ j) :
    2 ≤ frobSq (P j-P i) := by
  have h := difference_projector_bound P b hP {j} i (by simpa using hij) (fun _ => 1)
  norm_num at h
  exact h
end Jain

#print axioms Jain.matrix_column_norm
#print axioms Jain.eigenProjector_spec
#print axioms Jain.absolute_projector_bound
#print axioms Jain.difference_projector_bound
#print axioms Jain.pair_projector_bound
