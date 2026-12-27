import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Algebra.MvPolynomial.Basic

noncomputable section
namespace RankOnePencil
set_option linter.unusedSectionVars false
open Matrix Finset
open scoped BigOperators

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

def minor (G : Matrix ι ι R) (S : Finset ι) : Matrix S S R :=
  G.submatrix Subtype.val Subtype.val

def selected (G : Matrix ι ι R) (S : Finset ι) : Matrix ι ι R :=
  fun i => if i ∈ S then G i else (1 : Matrix ι ι R) i

theorem det_selected (G : Matrix ι ι R) (S : Finset ι) :
    (selected G S).det = (minor G S).det := by
  classical
  let e := Equiv.sumCompl (fun i : ι => i ∈ S)
  rw [← Matrix.det_submatrix_equiv_self e]
  have h : (selected G S).submatrix e e =
      Matrix.fromBlocks (minor G S) (G.submatrix (fun i : S => (i : ι))
        (fun j : {i : ι // i ∉ S} => j.val)) 0 1 := by
    ext i j
    cases i with
    | inl i =>
      cases j with
      | inl j => simp [e, selected, minor, i.property]
      | inr j => simp [e, selected, i.property]
    | inr i =>
      cases j with
      | inl j =>
        have hne : i.val ≠ j.val := by
          intro h
          exact i.property (h ▸ j.property)
        simp [e, selected, i.property, hne]
      | inr j =>
        simp [e, selected, i.property, Matrix.one_apply, Subtype.ext_iff]
  rw [h, Matrix.det_fromBlocks_zero₂₁, Matrix.det_one, mul_one]

theorem det_principal_expansion (G : Matrix ι ι R) (z : R) (w : ι → R) :
    (z • (1 : Matrix ι ι R) - Matrix.diagonal w * G).det =
      ∑ S : Finset ι, ((∏ i ∈ S, -w i) * z ^ (Fintype.card ι - S.card)) *
        (minor G S).det := by
  classical
  let A : Matrix ι ι R := fun i j => -w i * G i j
  let B : Matrix ι ι R := z • 1
  have he : z • (1 : Matrix ι ι R) - Matrix.diagonal w * G = A + B := by
    ext i j
    simp [A, B, Matrix.diagonal_mul]
    ring
  rw [he]
  change Matrix.detRowAlternating (A + B) = _
  refine (AlternatingMap.map_add_univ Matrix.detRowAlternating A B).trans ?_
  apply Finset.sum_congr rfl
  intro S hS
  have hs : S.piecewise A B = fun i => (S.piecewise (fun i => -w i) (fun _ => z) i) • selected G S i := by
    funext i j
    by_cases hi : i ∈ S <;> simp [selected, A, B, hi]
  rw [hs, AlternatingMap.map_smul_univ]
  change (∏ i, S.piecewise (fun i => -w i) (fun _ => z) i) * (selected G S).det = _
  rw [Finset.prod_piecewise, Finset.univ_inter]
  rw [← Finset.compl_eq_univ_sdiff]
  simp [Finset.card_compl, det_selected]

theorem det_basis_pencil (V U G : Matrix ι ι R) (z : R) (w : ι → R)
    (hVU : V * U = 1) :
    (z • (1 : Matrix ι ι R) - V * Matrix.diagonal w * G * U).det =
      (z • (1 : Matrix ι ι R) - Matrix.diagonal w * G).det := by
  have h : z • (1 : Matrix ι ι R) - V * Matrix.diagonal w * G * U =
      V * (z • (1 : Matrix ι ι R) - Matrix.diagonal w * G) * U := by
    rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_one, hVU, ← Matrix.mul_assoc]
  rw [h, Matrix.det_mul, Matrix.det_mul, mul_assoc, mul_comm
    (z • (1 : Matrix ι ι R) - Matrix.diagonal w * G).det U.det,
    ← mul_assoc, ← Matrix.det_mul, hVU, Matrix.det_one, one_mul]



theorem det_rankOne_basis (V U : Matrix ι ι R) [StarRing R] (z : R)
    (w : ι → R) (hVU : V * U = 1) :
    (z • (1 : Matrix ι ι R) - V * Matrix.diagonal w * Vᴴ).det =
      ∑ S : Finset ι, ((∏ i ∈ S, -w i) * z ^ (Fintype.card ι - S.card)) *
        (minor (Vᴴ * V) S).det := by
  rw [← det_principal_expansion]
  have h : V * Matrix.diagonal w * Vᴴ =
      V * Matrix.diagonal w * (Vᴴ * V) * U := by
    simp [Matrix.mul_assoc, hVU]
  rw [h, det_basis_pencil V U _ _ _ hVU]

theorem det_rankOne_normalized {κ : Type*} [Fintype κ] [DecidableEq κ]
    [StarRing R] (V : Matrix κ ι R) (w : ι → R) :
    ((1 : Matrix κ κ R) - V * Matrix.diagonal w * Vᴴ).det =
      ∑ S : Finset ι, (∏ i ∈ S, -w i) * (minor (Vᴴ * V) S).det := by
  rw [Matrix.det_one_sub_mul_comm]
  have h : Vᴴ * (V * Matrix.diagonal w) = (Vᴴ * V) * Matrix.diagonal w :=
    (Matrix.mul_assoc _ _ _).symm
  rw [h, Matrix.det_one_sub_mul_comm]
  simpa using det_principal_expansion (Vᴴ * V) (1 : R) w


open MvPolynomial

def powers (S : Finset ι) : ι →₀ ℕ := Finsupp.indicator S (fun _ _ => 1)

theorem powers_apply (S : Finset ι) (i : ι) :
    powers S i = if i ∈ S then 1 else 0 := by
  simp [powers, Finsupp.indicator_apply]

theorem powers_inj : Function.Injective (powers : Finset ι → ι →₀ ℕ) := by
  intro S T h
  ext i
  have hh := congrArg (fun f : ι →₀ ℕ => f i) h
  change powers S i = powers T i at hh
  rw [powers_apply,powers_apply] at hh
  split_ifs at hh with hS hT <;> simp_all

def symbolicPencil (G : Matrix ι ι R) (z : R) : MvPolynomial ι R :=
  ((C z : MvPolynomial ι R) • (1 : Matrix ι ι (MvPolynomial ι R)) -
    Matrix.diagonal X * G.map C).det

theorem symbolic_expansion (G : Matrix ι ι R) (z : R) :
    symbolicPencil G z = ∑ S : Finset ι,
      monomial (powers S) (((-1 : R) ^ S.card * z ^ (Fintype.card ι - S.card)) *
        (minor G S).det) := by
  classical
  rw [symbolicPencil, det_principal_expansion]
  apply Finset.sum_congr rfl
  intro S _
  have hm : minor (G.map (C : R →+* MvPolynomial ι R)) S = (minor G S).map C := rfl
  rw [hm]
  have hd : ((minor G S).map (C : R →+* MvPolynomial ι R)).det = C (minor G S).det :=
    ((C : R →+* MvPolynomial ι R).map_det (minor G S)).symm
  rw [hd]
  simp only [← map_pow]
  rw [show (∏ i ∈ S, -(X i : MvPolynomial ι R)) =
        C ((-1:R)^S.card) * monomial (powers S) 1 by
    calc
      (∏ i ∈ S, -(X i : MvPolynomial ι R)) =
          ∏ i ∈ S, (C (-1:R) * X i) := by
            apply Finset.prod_congr rfl
            intro i _
            simp
      _ = _ := by
        rw [Finset.prod_mul_distrib, Finset.prod_const, ← map_pow]
        congr 1
        simpa [powers, pow_one] using (MvPolynomial.prod_X_pow (R := R) (fun _ : ι => 1) S)]
  rw [MvPolynomial.monomial_eq]
  simp only [MvPolynomial.monomial_eq, map_mul, map_one, one_mul]
  ring

theorem symbolic_coeff (G : Matrix ι ι R) (z : R) (T : Finset ι) :
    coeff (powers T) (symbolicPencil G z) =
      ((-1 : R) ^ T.card * z ^ (Fintype.card ι - T.card)) * (minor G T).det := by
  classical
  rw [symbolic_expansion, MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_monomial, powers_inj.eq_iff]
  simp

theorem symbolic_coeff_nonsquarefree (G : Matrix ι ι R) (z : R)
    (a : ι →₀ ℕ) (i : ι) (hi : 1 < a i) :
    coeff a (symbolicPencil G z) = 0 := by
  classical
  rw [symbolic_expansion, MvPolynomial.coeff_sum]
  apply Finset.sum_eq_zero
  intro S _
  rw [MvPolynomial.coeff_monomial, if_neg]
  intro h
  have hh := congrArg (fun f : ι →₀ ℕ => f i) h
  change _ = _ at hh
  simp only [powers_apply] at hh
  split_ifs at hh <;> omega


theorem rankOne_entry {κ : Type*} [Fintype κ] [DecidableEq κ] [StarRing R]
    (V : Matrix κ ι R) (w : ι → R) (a b : κ) :
    (V * Matrix.diagonal w * Vᴴ) a b =
      ∑ i : ι, w i * V a i * star (V b i) := by
  simp only [Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro i _
  have h : (∑ j : ι, V a j * Matrix.diagonal w j i) = V a i * w i := by
    simp [Matrix.diagonal_apply]
  rw [h, Matrix.conjTranspose_apply]
  ring

end RankOnePencil



#print axioms RankOnePencil.det_selected
#print axioms RankOnePencil.det_principal_expansion
#print axioms RankOnePencil.det_basis_pencil
#print axioms RankOnePencil.det_rankOne_basis
#print axioms RankOnePencil.det_rankOne_normalized
#print axioms RankOnePencil.powers_apply
#print axioms RankOnePencil.powers_inj
#print axioms RankOnePencil.symbolic_expansion
#print axioms RankOnePencil.symbolic_coeff
#print axioms RankOnePencil.symbolic_coeff_nonsquarefree
#print axioms RankOnePencil.rankOne_entry
