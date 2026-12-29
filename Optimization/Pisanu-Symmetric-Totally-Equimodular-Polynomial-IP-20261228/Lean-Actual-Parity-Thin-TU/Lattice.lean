import Mathlib.LinearAlgebra.Matrix.Determinant.TotallyUnimodular
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
open scoped BigOperators Matrix
namespace TE
variable {I : Type*} [Fintype I] [DecidableEq I]

omit [DecidableEq I] in
theorem sign_sum_parity (H : Matrix I I ℤ) (hH : ∀ i j, H i j = 1 ∨ H i j = -1) (y : I → ℤ) (i : I) :
    (H *ᵥ y) i % 2 = (∑ j, y j) % 2 := by
  let t : I → ℤ := fun j => if H i j = 1 then 0 else -y j
  have h : (H *ᵥ y) i = (∑ j, y j) + 2*(∑ j, t j) := by
    rw [Matrix.mulVec, dotProduct, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rcases hH i j with h | h
    · simp [t,h]
    · simp [t,h]; ring
  omega

theorem lattice_exact [Nonempty I] (S H : Matrix I I ℤ) (hH : ∀ i j, H i j = 1 ∨ H i j = -1)
    (hSH : S*H = (2:ℤ) • 1) (hHS : H*S = (2:ℤ) • 1) (y : I → ℤ) :
    (∃ z : I → ℤ, S *ᵥ z = y) ↔ (∑ i, y i) % 2 = 0 := by
  constructor
  · rintro ⟨z,rfl⟩
    let i : I := Classical.arbitrary I
    have hp := sign_sum_parity H hH (S *ᵥ z) i
    rw [Matrix.mulVec_mulVec, hHS, Matrix.smul_mulVec, Matrix.one_mulVec] at hp
    change (2*z i) % 2 = _ at hp
    omega
  · intro hy
    let z : I → ℤ := fun i => (H *ᵥ y) i / 2
    have h2 : H *ᵥ y = (2:ℤ) • z := by
      funext i
      have hp := sign_sum_parity H hH y i
      change (H *ᵥ y) i = 2*((H *ᵥ y) i/2)
      omega
    have he : (2:ℤ) • y = (2:ℤ) • (S *ᵥ z) := by
      calc
        _ = (S*H) *ᵥ y := by rw [hSH, Matrix.smul_mulVec, Matrix.one_mulVec]
        _ = S *ᵥ (H *ᵥ y) := (Matrix.mulVec_mulVec _ _ _).symm
        _ = _ := by rw [h2, Matrix.mulVec_smul]
    refine ⟨z, ?_⟩
    funext i
    have hi := congrFun he i
    change 2*y i = 2*(S *ᵥ z) i at hi
    omega

theorem lattice_unique (S H : Matrix I I ℤ) (hHS : H*S = (2:ℤ) • 1) {x y : I → ℤ} (h : S *ᵥ x = S *ᵥ y) : x=y := by
  have he := congrArg (fun v => H *ᵥ v) h
  change H *ᵥ (S *ᵥ x) = H *ᵥ (S *ᵥ y) at he
  rw [Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,hHS,Matrix.smul_mulVec,Matrix.one_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec] at he
  funext i
  have hi := congrFun he i
  change 2*x i = 2*y i at hi
  omega
end TE

#print axioms TE.sign_sum_parity
#print axioms TE.lattice_exact
#print axioms TE.lattice_unique
