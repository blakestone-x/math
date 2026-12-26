import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open scoped BigOperators
namespace NBodySquare

abbrev Pair (r : ℕ) := { p : Fin r × Fin r // p.1 < p.2 }
abbrev Edge (r : ℕ) := Fin r ⊕ Pair r

variable {r : ℕ} {R : Type*} [CommRing R]

def u (e : Edge r) (i : Fin r) : R :=
  match e with
  | .inl j => if i=j then 1 else 0
  | .inr p => (if i=p.val.1 then 1 else 0) - (if i=p.val.2 then 1 else 0)

def M : Matrix (Edge r) (Edge r) R := fun e f =>
  match e with
  | .inl i => u f i * u f i
  | .inr p => u f p.val.1 * u f p.val.2

def upperBlock : Matrix (Fin r) (Pair r) R := fun i p => if i=p.val.1 ∨ i=p.val.2 then 1 else 0

theorem M_blocks : (M : Matrix (Edge r) (Edge r) R) =
  Matrix.fromBlocks 1 upperBlock 0 (-1) := by
  classical
  ext e f
  rcases e with i|p <;> rcases f with j|q
  · simp only [M,u,Matrix.fromBlocks_apply₁₁,Matrix.one_apply]
    by_cases h : i=j <;> simp [h]
  · simp only [M,u,Matrix.fromBlocks_apply₁₂,upperBlock]
    have hne := q.property.ne
    by_cases h1 : i=q.val.1 <;> by_cases h2 : i=q.val.2
    · exact False.elim (hne (h1.symm.trans h2))
    · simp [h1,h2,hne,hne.symm]
    · simp [h1,h2,hne,hne.symm]
    · simp [h1,h2,hne,hne.symm]
  · simp only [M,u,Matrix.fromBlocks_apply₂₁,Matrix.zero_apply]
    have hne := p.property.ne
    by_cases h1 : p.val.1=j <;> by_cases h2 : p.val.2=j
    · exact False.elim (hne (h1.trans h2.symm))
    · simp [h1,h2,hne,hne.symm]
    · simp [h1,h2,hne,hne.symm]
    · simp [h1,h2,hne,hne.symm]
  · simp only [M,u,Matrix.fromBlocks_apply₂₂,Matrix.neg_apply,Matrix.one_apply]
    have hp := p.property
    have hq := q.property
    by_cases h1 : p.val.1=q.val.1 <;> by_cases h2 : p.val.1=q.val.2 <;>
      by_cases h3 : p.val.2=q.val.1 <;> by_cases h4 : p.val.2=q.val.2
    all_goals
      have he : p=q ↔ p.val.1=q.val.1 ∧ p.val.2=q.val.2 := by
        constructor
        · intro h; subst q; simp
        · intro h; apply Subtype.ext; exact Prod.ext h.1 h.2
      simp [he,h1,h2,h3,h4,hp.ne,hp.ne',hq.ne,hq.ne']
      try omega
      try ring

theorem det_M_sq : (M : Matrix (Edge r) (Edge r) R).det *
    (M : Matrix (Edge r) (Edge r) R).det = 1 := by
  rw [M_blocks, Matrix.det_fromBlocks_zero₂₁]
  simp [Matrix.det_neg, ← mul_pow]

def weights (l m : Fin r → R) : Edge r → R := fun e =>
  match e with
  | .inl i => l i*m i
  | .inr p => l p.val.1*m p.val.2 + l p.val.2*m p.val.1

def mixedDiag (l m : Fin r → R) : Matrix (Edge r) (Edge r) R := fun e f =>
  (∑ i, l i*u e i*u f i)*(∑ i, m i*u e i*u f i)

def splitPair (r : ℕ) : (Fin r × Fin r) ≃ (Fin r ⊕ (Pair r ⊕ Pair r)) where
  toFun p := if h : p.1=p.2 then .inl p.1 else
    if h' : p.1<p.2 then .inr (.inl ⟨p,h'⟩) else .inr (.inr ⟨(p.2,p.1), by change p.2 < p.1; omega⟩)
  invFun p := match p with
    | .inl i => (i,i)
    | .inr (.inl p) => p.val
    | .inr (.inr p) => (p.val.2,p.val.1)
  left_inv p := by
    dsimp
    split_ifs with h h'
    · exact Prod.ext rfl h
    · rfl
    · rfl
  right_inv p := by
    rcases p with i|p
    · simp
    · rcases p with p|p
      · have hp := p.property
        have hne := hp.ne
        simp [hne,hp]
      · have hp := p.property
        have hne := hp.ne'
        have hlt : ¬p.val.2<p.val.1 := by omega
        simp [hne,hlt,show (p.val.1,p.val.2)=p.val by cases p; rfl]

theorem split_sum (f : Fin r → Fin r → R) :
  ∑ i, ∑ j, f i j =
    (∑ i, f i i) + ∑ p : Pair r, (f p.val.1 p.val.2 + f p.val.2 p.val.1) := by
  classical
  rw [← Fintype.sum_prod_type (fun p : Fin r × Fin r => f p.1 p.2)]
  have h := Fintype.sum_equiv (splitPair r) (fun p : Fin r × Fin r => f p.1 p.2)
    (fun e => match e with
      | .inl i => f i i
      | .inr (.inl p) => f p.val.1 p.val.2
      | .inr (.inr p) => f p.val.2 p.val.1) (by
        intro p
        dsimp [splitPair]
        split_ifs with he hl
        · simp [he]
        · rfl
        · rfl)
  rw [h]
  simp [Fintype.sum_sum_type,Finset.sum_add_distrib]

theorem diagonal_congruence (l m : Fin r → R) :
  mixedDiag l m = M.transpose * Matrix.diagonal (weights l m) * M := by
  classical
  ext e f
  rw [Matrix.mul_apply]
  simp only [mixedDiag, Matrix.mul_diagonal, Matrix.transpose_apply]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  rw [split_sum, Fintype.sum_sum_type]
  simp only [M,weights]
  congr 1
  · apply Finset.sum_congr rfl
    intro i _
    ring
  · apply Finset.sum_congr rfl
    intro i _
    ring

theorem mixedDiag_det (l m : Fin r → R) :
  (mixedDiag l m).det = (∏ i, l i*m i) *
    ∏ p : Pair r, (l p.val.1*m p.val.2 + l p.val.2*m p.val.1) := by
  rw [diagonal_congruence, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
  rw [mul_right_comm, det_M_sq, one_mul, Matrix.det_diagonal, Fintype.prod_sum_type]
  rfl

section General

def Qmat : Matrix (Fin r × Fin r) (Edge r) R := fun x e => u e x.1 * u e x.2

def basisMat : Matrix (Fin r × Fin r) (Edge r) R := fun x e =>
  match e with
  | .inl i => if x.1=i ∧ x.2=i then 1 else 0
  | .inr p => if (x.1=p.val.1 ∧ x.2=p.val.2) ∨ (x.1=p.val.2 ∧ x.2=p.val.1) then 1 else 0

theorem Qmat_basis : (Qmat : Matrix (Fin r × Fin r) (Edge r) R) = basisMat * M := by
  classical
  ext x e
  obtain ⟨i,j⟩ := x
  rw [Matrix.mul_apply,Fintype.sum_sum_type]
  by_cases hh : i=j
  · subst j
    have hzero (p : Pair r) : (basisMat : Matrix (Fin r × Fin r) (Edge r) R) (i,i) (.inr p) = 0 := by
      have hp := p.property
      unfold basisMat
      simp only
      split_ifs with hp'
      · rcases hp' with ⟨h1,h2⟩|⟨h1,h2⟩ <;> omega
      · rfl
    simp only [hzero,zero_mul,Finset.sum_const_zero,add_zero]
    simp [basisMat,M,Qmat]
  · have hzero (k : Fin r) : (basisMat : Matrix (Fin r × Fin r) (Edge r) R) (i,j) (.inl k) = 0 := by
      unfold basisMat
      simp only
      split_ifs with h
      · exact False.elim (hh (h.1.trans h.2.symm))
      · rfl
    rcases lt_or_gt_of_ne hh with hlt|hgt
    · let p0 : Pair r := ⟨(i,j),hlt⟩
      have hpair (p : Pair r) : (basisMat : Matrix (Fin r × Fin r) (Edge r) R) (i,j) (.inr p) =
          if p = p0 then 1 else 0 := by
        have hp := p.property
        have hrev : ¬ (i=p.val.2 ∧ j=p.val.1) := by intro h; omega
        have heq : (i=p.val.1 ∧ j=p.val.2) ↔ p=p0 := by
          constructor
          · intro h
            apply Subtype.ext
            exact Prod.ext h.1.symm h.2.symm
          · intro h; subst p; simp [p0]
        simp [basisMat,hrev,heq]
      simp only [hzero,zero_mul,Finset.sum_const_zero,zero_add,hpair]
      simp [Qmat,M,p0, apply_ite]
    · let p0 : Pair r := ⟨(j,i),hgt⟩
      have hpair (p : Pair r) : (basisMat : Matrix (Fin r × Fin r) (Edge r) R) (i,j) (.inr p) =
          if p = p0 then 1 else 0 := by
        have hp := p.property
        have hfwd : ¬(i=p.val.1 ∧ j=p.val.2) := by intro h; omega
        have heq : (i=p.val.2 ∧ j=p.val.1) ↔ p=p0 := by
          constructor
          · intro h
            apply Subtype.ext
            exact Prod.ext h.2.symm h.1.symm
          · intro h; subst p; simp [p0]
        simp [basisMat,hfwd,heq]
      simp only [hzero,zero_mul,Finset.sum_const_zero,zero_add,hpair]
      simp [Qmat,M,p0,apply_ite,mul_comm]

def tensorMat (U V : Matrix (Fin r) (Fin r) R) :
  Matrix (Fin r × Fin r) (Fin r × Fin r) R := fun x y => U x.1 y.1 * V x.2 y.2

def mixed (U V : Matrix (Fin r) (Fin r) R) : Matrix (Edge r) (Edge r) R :=
  fun e f =>
    (∑ i, ∑ j, u e i * U i j * u f j) *
    (∑ i, ∑ j, u e i * V i j * u f j)

theorem swap_outer_inner (F : Fin r → Fin r → Fin r → Fin r → R) :
    (∑ k, ∑ l, ∑ i, ∑ j, F k l i j) =
      ∑ j, ∑ l, ∑ i, ∑ k, F k l i j := by
  calc
    _ = ∑ k, ∑ l, ∑ j, ∑ i, F k l i j := by
      apply Finset.sum_congr rfl
      intro k _
      apply Finset.sum_congr rfl
      intro l _
      exact Finset.sum_comm
    _ = ∑ k, ∑ j, ∑ l, ∑ i, F k l i j := by
      apply Finset.sum_congr rfl
      intro k _
      exact Finset.sum_comm
    _ = ∑ j, ∑ k, ∑ l, ∑ i, F k l i j := Finset.sum_comm
    _ = ∑ j, ∑ l, ∑ k, ∑ i, F k l i j := by
      apply Finset.sum_congr rfl
      intro j _
      exact Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro l _
      exact Finset.sum_comm

 theorem general_tensor_representation (U V : Matrix (Fin r) (Fin r) R) :
  mixed U V = Qmat.transpose * tensorMat U V * Qmat := by
  classical
  ext e f
  simp only [mixed, Matrix.mul_apply, Matrix.transpose_apply,Qmat,tensorMat]
  simp only [Finset.sum_mul,Finset.mul_sum,Fintype.sum_prod_type]
  rw [swap_outer_inner]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro k _
  ring

def standardSquare (U V : Matrix (Fin r) (Fin r) R) : Matrix (Edge r) (Edge r) R :=
  basisMat.transpose * tensorMat U V * basisMat

theorem general_square_congruence (U V : Matrix (Fin r) (Fin r) R) :
  mixed U V = M.transpose * standardSquare U V * M := by
  rw [general_tensor_representation, Qmat_basis, Matrix.transpose_mul]
  unfold standardSquare
  simp [Matrix.mul_assoc]

theorem general_square_det (U V : Matrix (Fin r) (Fin r) R) :
  (mixed U V).det = (standardSquare U V).det := by
  rw [general_square_congruence,Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose]
  rw [mul_right_comm,det_M_sq,one_mul]

theorem mixed_of_diagonal (l m : Fin r → R) :
  mixed (Matrix.diagonal l) (Matrix.diagonal m) = mixedDiag l m := by
  classical
  ext e f
  unfold mixed mixedDiag
  congr 1 <;> apply Finset.sum_congr rfl <;> intro i _ <;>
    simp [Matrix.diagonal_apply, Finset.mul_sum,mul_ite,ite_mul,mul_comm,mul_assoc,mul_left_comm]

theorem mixed_diagonal_det (l m : Fin r → R) :
  (mixed (Matrix.diagonal l) (Matrix.diagonal m)).det =
    (∏ i, l i*m i) * ∏ p : Pair r, (l p.val.1*m p.val.2 + l p.val.2*m p.val.1) := by
  rw [mixed_of_diagonal,mixedDiag_det]

end General

#print axioms NBodySquare.swap_outer_inner
#print axioms NBodySquare.Qmat_basis
#print axioms NBodySquare.general_tensor_representation
#print axioms NBodySquare.general_square_congruence
#print axioms NBodySquare.general_square_det
#print axioms NBodySquare.mixed_of_diagonal
#print axioms NBodySquare.mixed_diagonal_det
#print axioms NBodySquare.M_blocks
#print axioms NBodySquare.det_M_sq
#print axioms NBodySquare.split_sum
#print axioms NBodySquare.diagonal_congruence
#print axioms NBodySquare.mixedDiag_det
end NBodySquare
