import Mathlib.Tactic.NormNum
import Lattice
open scoped BigOperators Matrix
namespace TE
open Matrix
variable {R C : Type*}

def ones (R C : Type*) : Matrix R C ℤ := fun _ _ => 1

def normalized (D : Matrix R C ℤ) : Matrix (Unit ⊕ R) (Unit ⊕ C) ℤ :=
  fromBlocks (ones Unit Unit) (ones Unit C) (ones R Unit) (ones R C - (2:ℤ) • D)

def augmented (D : Matrix R C ℤ) : Matrix R (Unit ⊕ C) ℤ := fun i j => Sum.elim (fun _ => 1) (D i) j

def Thin (A : Matrix R C ℤ) : Prop := ∀ k (f : Fin k → R) (g : Fin k → C), f.Injective → g.Injective →
  (A.submatrix f g).det = 0 ∨ |(A.submatrix f g).det| = (2:ℤ)^(k-1)

theorem thin_finite {A : Matrix R C ℤ} (hA : Thin A) (T : Type) [Fintype T] [DecidableEq T]
    (f : T → R) (g : T → C) (hf : f.Injective) (hg : g.Injective) :
    (A.submatrix f g).det = 0 ∨ |(A.submatrix f g).det| = (2:ℤ)^(Fintype.card T-1) := by
  let e := (Fintype.equivFin T).symm
  have h := hA (Fintype.card T) (f ∘ e) (g ∘ e) (hf.comp e.injective) (hg.comp e.injective)
  rwa [← submatrix_submatrix, det_submatrix_equiv_self] at h

variable {T : Type} [Fintype T] [DecidableEq T]

theorem border_det (D : Matrix T T ℤ) : (normalized D).det = (-2:ℤ)^(Fintype.card T) * D.det := by
  classical
  let E : Matrix (Unit ⊕ T) (Unit ⊕ T) ℤ := fromBlocks 1 0 (-ones T Unit) 1
  have he : E.det=1 := by simp [E,det_fromBlocks_zero₁₂]
  have hprod : E * normalized D = fromBlocks (ones Unit Unit) (ones Unit T) 0 ((-2:ℤ) • D) := by
    unfold E normalized
    rw [fromBlocks_multiply]
    congr 1
    · simp
    · simp
    · ext i j; simp [ones,Matrix.mul_apply]
    · rw [one_mul]; ext i j; change (∑ k : Unit, -(1:ℤ)*1)+(1-2*D i j)= -2*D i j; simp; ring
  have h := congrArg Matrix.det hprod
  rw [det_mul,he,one_mul,det_fromBlocks_zero₂₁,det_smul] at h
  simpa [ones] using h

-- If the normalized border is thin then every square minor of D has determinant 0 or ±1.
theorem det_small {D : Matrix R C ℤ} (h : Thin (normalized D)) (f : T → R) (g : T → C)
    (hf : f.Injective) (hg : g.Injective) : |(D.submatrix f g).det| ≤ 1 := by
  let f' : Unit ⊕ T → Unit ⊕ R := Sum.map id f
  let g' : Unit ⊕ T → Unit ⊕ C := Sum.map id g
  have hf' : f'.Injective := by
    intro x y he; cases x <;> cases y <;> simp_all [f',hf.eq_iff]
  have hg' : g'.Injective := by
    intro x y he; cases x <;> cases y <;> simp_all [g',hg.eq_iff]
  have hminor : (normalized D).submatrix f' g' = normalized (D.submatrix f g) := by
    ext i j; cases i <;> cases j <;> rfl
  have hh := thin_finite h (Unit ⊕ T) f' g' hf' hg'
  rw [hminor,border_det] at hh
  rcases hh with hz|hz
  · have hh' := (mul_eq_zero.mp hz).resolve_left (by exact pow_ne_zero _ (by decide))
    simp [hh']
  · rw [abs_mul,abs_pow] at hz
    norm_num [Fintype.card_sum] at hz
    have hh' : (2:ℤ)^(Fintype.card T) ≠ 0 := pow_ne_zero _ (by decide)
    have hval : |(D.submatrix f g).det| = 1 := by
      apply mul_left_cancel₀ hh'
      simpa [Nat.add_comm] using hz
    omega
end TE

#print axioms TE.ones
#print axioms TE.normalized
#print axioms TE.augmented
#print axioms TE.Thin
#print axioms TE.thin_finite
#print axioms TE.border_det
#print axioms TE.det_small
