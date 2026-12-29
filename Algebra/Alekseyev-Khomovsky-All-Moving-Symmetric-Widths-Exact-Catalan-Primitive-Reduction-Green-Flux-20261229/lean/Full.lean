import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Block
open Matrix
namespace MovingGreen
variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

def flux (T : ι → ι → R) (f g : ι → R) (A B : Finset ι) : R :=
  ∑ i ∈ A, ∑ j ∈ B, T i j*(f i*g j-g i*f j)

omit [Fintype ι] in
theorem cut_difference (T : ι → ι → R) (f g : ι → R)
    (A B : Finset ι) (c : ι) (ha : c ∉ A) (hb : c ∉ B)
    (hsym : ∀ i, T i c = T c i) :
    flux T f g (insert c A) B - flux T f g A (insert c B) =
      f c*(∑ j ∈ B, T c j*g j + ∑ i ∈ A, T c i*g i) -
        g c*(∑ j ∈ B, T c j*f j + ∑ i ∈ A, T c i*f i) := by
  unfold flux
  rw [Finset.sum_insert ha]
  simp_rw [Finset.sum_insert hb, Finset.sum_add_distrib, hsym]
  simp_rw [mul_sub, Finset.sum_sub_distrib, show ∀ i, T c i*(f c*g i)=f c*(T c i*g i) by intro i; ring,
    show ∀ i, T c i*(g c*f i)=g c*(T c i*f i) by intro i; ring,
    show ∀ i, T c i*(f i*g c)=g c*(T c i*f i) by intro i; ring,
    show ∀ i, T c i*(g i*f c)=f c*(T c i*g i) by intro i; ring, ← Finset.mul_sum]
  ring

omit [Fintype ι] in
theorem flux_preserved (T : ι → ι → R) (f g : ι → R)
    (A B : Finset ι) (c : ι) (ha : c ∉ A) (hb : c ∉ B)
    (hsym : ∀ i, T i c = T c i)
    (hf : ∑ j ∈ B, T c j*f j + ∑ i ∈ A, T c i*f i + T c c*f c = 0)
    (hg : ∑ j ∈ B, T c j*g j + ∑ i ∈ A, T c i*g i + T c c*g c = 0) :
    flux T f g (insert c A) B = flux T f g A (insert c B) := by
  apply sub_eq_zero.mp
  rw [cut_difference T f g A B c ha hb hsym]
  linear_combination f c*hg-g c*hf

def J : Matrix (ι ⊕ ι) (ι ⊕ ι) R := Matrix.fromBlocks 0 1 (-1) 0
def Ω (L : Matrix ι ι R) : Matrix (ι ⊕ ι) (ι ⊕ ι) R :=
  Matrix.fromBlocks 0 L (-L.transpose) 0
def D (L : Matrix ι ι R) : Matrix (ι ⊕ ι) (ι ⊕ ι) R :=
  Matrix.fromBlocks 1 0 0 L

theorem gauge_identity (L : Matrix ι ι R) : (D L).transpose * J * D L = Ω L := by
  simp [D,J,Ω,Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply]

theorem gauge_det (L : Matrix ι ι R) : (D L).det = L.det := by
  simp [D,Matrix.det_fromBlocks_zero₂₁]

theorem gauge_inverse (L M : Matrix ι ι R) (h : L*M=1) (h' : M*L=1) :
    D L * D M = 1 ∧ D M * D L = 1 := by
  simp [D,Matrix.fromBlocks_multiply,h,h',Matrix.fromBlocks_one]

theorem moving_symplectic (L L' M : Matrix ι ι R)
    (F : Matrix (ι ⊕ ι) (ι ⊕ ι) R)
    (inv : D L * D M = 1)
    (h : F * Ω L' * F.transpose = Ω L) :
    ((D L') * F.transpose * D M).transpose * J *
      ((D L') * F.transpose * D M) = J := by
  have ht : (D M).transpose * (D L).transpose = 1 := by
    rw [← Matrix.transpose_mul,inv,Matrix.transpose_one]
  simp only [Matrix.transpose_mul,Matrix.transpose_transpose]
  calc
    _ = (D M).transpose * (F * ((D L').transpose * J * D L') * F.transpose) * D M := by
      simp only [Matrix.mul_assoc]
    _ = (D M).transpose * Ω L * D M := by rw [gauge_identity,h]
    _ = J := by
      rw [← gauge_identity]
      simp only [Matrix.mul_assoc]
      rw [inv, mul_one]
      rw [← Matrix.mul_assoc,ht,one_mul]

omit [Fintype ι] in
theorem principal_minor (L : Matrix ι ι R) :
    (D L).submatrix Sum.inl Sum.inl = (1 : Matrix ι ι R) := by
  ext i j
  rfl

theorem principal_det (L : Matrix ι ι R) :
    ((D L).submatrix Sum.inl Sum.inl).det = 1 := by rw [principal_minor,Matrix.det_one]

theorem triangular_unit {K : Type*} [Field K] [LinearOrder ι]
    (L : Matrix ι ι K) (htri : ∀ i j, i<j → L i j = 0) (hdiag : ∀ i, L i i ≠ 0) :
    IsUnit (D L).det := by
  rw [gauge_det, Matrix.det_of_lowerTriangular L (fun i j h => htri i j h)]
  exact isUnit_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr (fun i _ => hdiag i))

theorem exact_moving_gauge {K : Type*} [Field K] [LinearOrder ι]
    (L L' : Matrix ι ι K) (F : Matrix (ι ⊕ ι) (ι ⊕ ι) K)
    (htri : ∀ i j, i<j → L i j=0) (hdiag : ∀ i, L i i≠0)
    (h : F*Ω L'*F.transpose=Ω L) :
    let G := D L' * F.transpose * (D L)⁻¹
    G.transpose * J * G = J := by
  dsimp
  have hu := triangular_unit L htri hdiag
  have hL : IsUnit L.det := by simpa [gauge_det] using hu
  have hi : D L * D L⁻¹ = 1 := (gauge_inverse L L⁻¹ (Matrix.mul_nonsing_inv L hL)
    (Matrix.nonsing_inv_mul L hL)).1
  have he : D L⁻¹ = (D L)⁻¹ := by
    calc
      _ = (D L)⁻¹ * (D L * D L⁻¹) := by rw [← Matrix.mul_assoc,Matrix.nonsing_inv_mul _ hu,one_mul]
      _ = _ := by rw [hi,mul_one]
  rw [← he]
  exact moving_symplectic L L' L⁻¹ F hi h

theorem principal_mixed_minor_zero (L : Matrix ι ι R) (cols : ι → ι ⊕ ι)
    (j k : ι) (hk : cols j = Sum.inr k) :
    ((D L).submatrix Sum.inl cols).det = 0 := by
  apply Matrix.det_eq_zero_of_column_eq_zero j
  intro i
  change D L (Sum.inl i) (cols j) = 0
  rw [hk]
  rfl

theorem J_inverse : let A := J (R:=R) (ι:=ι); A*(-A)=1 ∧ (-A)*A=1 := by
  dsimp
  have hn : -J (R:=R) (ι:=ι) = Matrix.fromBlocks 0 (-1) 1 0 := by
    ext i j
    rcases i with i|i <;> rcases j with j|j <;> simp [J]
  rw [hn]
  simp [J,Matrix.fromBlocks_multiply,Matrix.fromBlocks_one]

theorem omega_unit (L : Matrix ι ι R) (hL : IsUnit L.det) : IsUnit (Ω L).det := by
  have hD : IsUnit (D L).det := by rwa [gauge_det]
  have hJ : IsUnit (J (R:=R) (ι:=ι)).det :=
    Matrix.isUnit_det_of_right_inverse (J_inverse (R:=R) (ι:=ι)).1
  rw [← gauge_identity, Matrix.det_mul, Matrix.det_mul,Matrix.det_transpose]
  exact (hD.mul hJ).mul hD

end MovingGreen
#print axioms MovingGreen.cut_difference
#print axioms MovingGreen.flux_preserved
#print axioms MovingGreen.gauge_identity
#print axioms MovingGreen.gauge_det
#print axioms MovingGreen.gauge_inverse
#print axioms MovingGreen.moving_symplectic
#print axioms MovingGreen.principal_minor
#print axioms MovingGreen.principal_det
#print axioms MovingGreen.triangular_unit
#print axioms MovingGreen.exact_moving_gauge
#print axioms MovingGreen.principal_mixed_minor_zero
#print axioms MovingGreen.J_inverse
#print axioms MovingGreen.omega_unit
