import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Block
open Matrix
namespace HanResidual

variable {R : Type*} [CommRing R]
variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

theorem schur_exact (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D : Matrix n n R) (hA : IsUnit A.det) :
    (Matrix.fromBlocks A B C D).det =
      A.det*(D-C*A⁻¹*B).det := by
  let L : Matrix (m⊕n) (m⊕n) R := Matrix.fromBlocks 1 0 (-C*A⁻¹) 1
  have hL : L.det=1 := by simp [L]
  have hprod : L*Matrix.fromBlocks A B C D =
      Matrix.fromBlocks A B 0 (D-C*A⁻¹*B) := by
    simp [L,Matrix.fromBlocks_multiply,Matrix.neg_mul,Matrix.mul_assoc,
      Matrix.nonsing_inv_mul A hA,sub_eq_add_neg,add_comm]
  have hh := congrArg Matrix.det hprod
  rw [Matrix.det_mul,hL,one_mul,Matrix.det_fromBlocks_zero₂₁] at hh
  exact hh

theorem schur_scaled (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D T : Matrix n n R) (hA : IsUnit A.det)
    (p : R) (h : D-C*A⁻¹*B=p • T) :
    (Matrix.fromBlocks A B C D).det = A.det*p^(Fintype.card n)*T.det := by
  rw [schur_exact A B C D hA,h,Matrix.det_smul]
  ring

def red27 : ZMod 27 →+* ZMod 3 := ZMod.castHom (by decide) _

theorem two_corank_mod27 {m : Type*} [Fintype m] [DecidableEq m]
    (A : Matrix m m (ZMod 27)) (B : Matrix m (Fin 2) (ZMod 27))
    (C : Matrix (Fin 2) m (ZMod 27)) (D T : Matrix (Fin 2) (Fin 2) (ZMod 27))
    (hA : IsUnit A.det) (h : D-C*A⁻¹*B=(3:ZMod 27) • T)
    (ht : (T.map red27).det≠0) :
    let z := (Matrix.fromBlocks A B C D).det
    (9:ZMod 27) ∣ z ∧ z≠0 := by
  have hcalc := schur_scaled A B C D T hA 3 h
  simp only [Fintype.card_fin] at hcalc
  have ha : red27 A.det≠0 := (hA.map red27).ne_zero
  have hT : red27 T.det≠0 := by
    rw [red27.map_det]
    exact ht
  have hm : red27 (A.det*T.det)≠0 := by rw [map_mul]; exact mul_ne_zero ha hT
  have hc : ∀ a : ZMod 27, red27 a≠0 → (9:ZMod 27)*a≠0 := by decide
  change (9:ZMod 27) ∣ (Matrix.fromBlocks A B C D).det ∧
    (Matrix.fromBlocks A B C D).det≠0
  rw [hcalc,show (3:ZMod 27)^2=9 by decide]
  rw [show A.det*9*T.det=9*(A.det*T.det) by ring]
  exact ⟨⟨_,rfl⟩,hc _ hm⟩

theorem one_corank_mod27 {m : Type*} [Fintype m] [DecidableEq m]
    (A : Matrix m m (ZMod 27)) (B : Matrix m (Fin 1) (ZMod 27))
    (C : Matrix (Fin 1) m (ZMod 27)) (D T : Matrix (Fin 1) (Fin 1) (ZMod 27))
    (hA : IsUnit A.det) (h : D-C*A⁻¹*B=(3:ZMod 27) • T)
    (ht : (T.map red27).det≠0) :
    let z := (Matrix.fromBlocks A B C D).det
    (3:ZMod 27) ∣ z ∧ ¬ (9:ZMod 27) ∣ z := by
  have hcalc := schur_scaled A B C D T hA 3 h
  simp only [Fintype.card_fin,pow_one] at hcalc
  have ha : red27 A.det≠0 := (hA.map red27).ne_zero
  have hT : red27 T.det≠0 := by rw [red27.map_det]; exact ht
  have hm : red27 (A.det*T.det)≠0 := by rw [map_mul]; exact mul_ne_zero ha hT
  have hc : ∀ a b : ZMod 27, red27 a≠0 → (9:ZMod 27)*b≠3*a := by decide
  change (3:ZMod 27) ∣ (Matrix.fromBlocks A B C D).det ∧
    ¬ (9:ZMod 27) ∣ (Matrix.fromBlocks A B C D).det
  rw [hcalc,show A.det*3*T.det=3*(A.det*T.det) by ring]
  exact ⟨⟨_,rfl⟩, fun ⟨b,hb⟩ => hc _ b hm hb.symm⟩

-- Literal lower-row extraction, no matrix inverse.
theorem row_factor (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D : Matrix n n R) (p : R) :
    (Matrix.fromBlocks A B (p • C) (p • D)).det =
      p^(Fintype.card n)*(Matrix.fromBlocks A B C D).det := by
  let L : Matrix (m⊕n) (m⊕n) R := Matrix.fromBlocks 1 0 0 (p • (1:Matrix n n R))
  have hL : L.det=p^(Fintype.card n) := by
    simp [L]
  have hprod : L*Matrix.fromBlocks A B C D =
      Matrix.fromBlocks A B (p • C) (p • D) := by
    simp [L,Matrix.fromBlocks_multiply,Matrix.smul_mul]
  rw [← hprod,Matrix.det_mul,hL]

def redInt3 : ℤ →+* ZMod 3 := Int.castRingHom _

theorem normalized_det_mod3 (A : Matrix m m ℤ) (B : Matrix m n ℤ)
    (C : Matrix n m ℤ) (D : Matrix n n ℤ) :
    redInt3 (Matrix.fromBlocks A ((3:ℤ) • B) C D).det =
      (A.map redInt3).det*(D.map redInt3).det := by
  rw [redInt3.map_det]
  have hmap : (Matrix.fromBlocks A ((3:ℤ) • B) C D).map redInt3 =
      Matrix.fromBlocks (A.map redInt3) 0 (C.map redInt3) (D.map redInt3) := by
    ext i j
    rcases i with i|i <;> rcases j with j|j <;> simp [Matrix.map_apply,Matrix.fromBlocks,redInt3,show (3:ZMod 3)=0 by decide]
  change ((Matrix.fromBlocks A ((3:ℤ) • B) C D).map redInt3).det = _
  rw [hmap,Matrix.det_fromBlocks_zero₁₂]

theorem determinant_valuation (A : Matrix m m ℤ) (B : Matrix m n ℤ)
    (C : Matrix n m ℤ) (D : Matrix n n ℤ)
    (hA : (A.map redInt3).det≠0) (hD : (D.map redInt3).det≠0) :
    let det := (Matrix.fromBlocks A ((3:ℤ) • B) ((3:ℤ) • C) ((3:ℤ) • D)).det
    (3:ℤ)^(Fintype.card n) ∣ det ∧ ¬ (3:ℤ)^(Fintype.card n+1) ∣ det := by
  let z := (Matrix.fromBlocks A ((3:ℤ) • B) C D).det
  have hz : ¬ (3:ℤ) ∣ z := by
    intro h
    have h' : redInt3 z=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd z 3).mpr h
    change redInt3 (Matrix.fromBlocks A ((3:ℤ) • B) C D).det=0 at h'
    rw [normalized_det_mod3] at h'
    exact mul_ne_zero hA hD h'
  dsimp
  rw [row_factor]
  change (3:ℤ)^Fintype.card n ∣ (3:ℤ)^Fintype.card n*z ∧
    ¬ (3:ℤ)^(Fintype.card n+1) ∣ (3:ℤ)^Fintype.card n*z
  refine ⟨⟨z,rfl⟩,?_⟩
  rintro ⟨r,hr⟩
  rw [pow_succ, mul_assoc] at hr
  exact hz ⟨r,mul_left_cancel₀ (by positivity : (3:ℤ)^Fintype.card n≠0) hr⟩

theorem prime3_coprime (z : ℤ) (hz : redInt3 z≠0) : IsCoprime (3:ℤ) z := by
  rw [Int.isCoprime_iff_nat_coprime]
  change Nat.Coprime 3 z.natAbs
  rw [(by decide : Nat.Prime 3).coprime_iff_not_dvd]
  intro h
  exact hz ((ZMod.intCast_zmod_eq_zero_iff_dvd z 3).mpr (Int.natAbs_dvd_natAbs.mp h))

theorem basis_change_valuation (M P : Matrix (m⊕n) (m⊕n) ℤ)
    (A : Matrix m m ℤ) (B : Matrix m n ℤ)
    (C : Matrix n m ℤ) (D : Matrix n n ℤ)
    (hP : redInt3 P.det≠0)
    (h : P.transpose*M*P=Matrix.fromBlocks A ((3:ℤ) • B) ((3:ℤ) • C) ((3:ℤ) • D))
    (hA : (A.map redInt3).det≠0) (hD : (D.map redInt3).det≠0) :
    (3:ℤ)^Fintype.card n ∣ M.det ∧ ¬ (3:ℤ)^(Fintype.card n+1) ∣ M.det := by
  have he := congrArg Matrix.det h
  rw [Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose] at he
  have hv := determinant_valuation A B C D hA hD
  dsimp at hv
  rw [← he, show P.det*M.det*P.det=P.det^2*M.det by ring] at hv
  refine ⟨(prime3_coprime P.det hP).pow_right.pow_left.dvd_of_dvd_mul_left hv.1,?_⟩
  intro hd
  exact hv.2 (dvd_mul_of_dvd_right hd _)

theorem residual_diagonal_two (D : Matrix (Fin 2) (Fin 2) ℤ)
    (h01 : redInt3 (D 0 1)=0) (h10 : redInt3 (D 1 0)=0)
    (h0 : redInt3 (D 0 0)≠0) (h1 : redInt3 (D 1 1)≠0) :
    (D.map redInt3).det≠0 := by
  rw [Matrix.det_fin_two]
  simp only [Matrix.map_apply,h01,h10,mul_zero,sub_zero]
  exact mul_ne_zero h0 h1

theorem exact_quotient_mod3 (A : Matrix m m ℤ) (B : Matrix m n ℤ)
    (C : Matrix n m ℤ) (D : Matrix n n ℤ) :
    redInt3 ((Matrix.fromBlocks A ((3:ℤ) • B) ((3:ℤ) • C) ((3:ℤ) • D)).det /
      (3:ℤ)^Fintype.card n) = (A.map redInt3).det*(D.map redInt3).det := by
  rw [Int.ediv_eq_of_eq_mul_right (by positivity : (3:ℤ)^Fintype.card n≠0)
    (row_factor A ((3:ℤ) • B) C D 3), normalized_det_mod3]

end HanResidual
#print axioms HanResidual.schur_exact
#print axioms HanResidual.schur_scaled
#print axioms HanResidual.two_corank_mod27
#print axioms HanResidual.one_corank_mod27
#print axioms HanResidual.row_factor
#print axioms HanResidual.normalized_det_mod3
#print axioms HanResidual.determinant_valuation
#print axioms HanResidual.prime3_coprime
#print axioms HanResidual.basis_change_valuation
#print axioms HanResidual.residual_diagonal_two
#print axioms HanResidual.exact_quotient_mod3
