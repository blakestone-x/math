import Physical
namespace HGM
open Matrix
open scoped ComplexOrder
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem bilin_add (A B : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin (A+B) x y = Bilin A x y + Bilin B x y := by
  simp [Bilin,Matrix.add_mulVec,dotProduct_add]

omit [DecidableEq ι] in
theorem bilin_sub (A B : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin (A-B) x y = Bilin A x y - Bilin B x y := by
  simp [Bilin,Matrix.sub_mulVec,dotProduct_sub]

omit [DecidableEq ι] in
theorem bilin_neg_mat (A : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin (-A) x y = -Bilin A x y := by rw [Bilin,Bilin,Matrix.neg_mulVec,dotProduct_neg]

omit [DecidableEq ι] in
theorem bilin_neg_left (A : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin A (-x) y = -Bilin A x y := by simp [Bilin]

omit [DecidableEq ι] in
theorem bilin_neg_right (A : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin A x (-y) = -Bilin A x y := by rw [Bilin,Bilin,Matrix.mulVec_neg,dotProduct_neg]

omit [DecidableEq ι] in
theorem bilin_tau (J C : Mat (ι:=ι)) (x : ι → ℝ) :
    Bilin (Tau J C) x x = Bilin C (J*ᵥx) (J*ᵥx) := by
  unfold Bilin Tau
  rw [← Matrix.mulVec_mulVec,← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,Matrix.vecMul_transpose]

theorem bilin_J_square (J : Mat (ι:=ι)) (x : ι → ℝ) (hJJ : J*J = -1) :
    Bilin J x (- (J*ᵥx)) = Bilin (1 : Mat (ι:=ι)) x x := by
  rw [bilin_neg_right]
  unfold Bilin
  rw [Matrix.mulVec_mulVec,hJJ,Matrix.neg_mulVec,dotProduct_neg]
  simp

theorem physical_uncertainty (J C : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hC : Cᵀ=C) (hphys : (PhysMat C J).PosSemidef) :
    (C+Tau J C-1).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
  · unfold Matrix.IsHermitian
    rw [Matrix.conjTranspose_eq_transpose_of_trivial,transpose_sub,transpose_add,
      hC,tau_symmetric J C hC,transpose_one]
  · intro x
    rw [star_trivial]
    change 0 ≤ Bilin (C+Tau J C-1) x x
    let y : ι → ℝ := -(J*ᵥx)
    have hnon := hphys.re_dotProduct_nonneg (Cvec x y)
    change 0 ≤ (star (Cvec x y) ⬝ᵥ (PhysMat C J *ᵥ Cvec x y)).re at hnon
    rw [physical_expect_re C J x y] at hnon
    have hskew : Bilin J y x = -Bilin J x y := by
      rw [←bilin_transpose J x y,hJ,bilin_neg_mat]
    have hy : Bilin J x y = Bilin (1 : Mat (ι:=ι)) x x := bilin_J_square J x hJJ
    have hc : Bilin C y y = Bilin (Tau J C) x x := by
      unfold y
      rw [bilin_neg_left,bilin_neg_right,neg_neg,bilin_tau]
    rw [hskew,hy,hc] at hnon
    rw [bilin_sub,bilin_add]
    linarith

theorem HGM_finite_stationary_physical_drift (J A B C : Mat (ι:=ι)) (μ : ι → ℝ)
    (hJ : Jᵀ=-J) (hJJ : J*J=-1) (hAB : (A+B)ᵀ=A+B)
    (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+B)*H)=0)
    (hB : B.PosSemidef) (hC : Cᵀ=C) (hphys : (PhysMat C J).PosSemidef) :
    CombinedDrift J A B C μ ≤ 0 :=
  stationary_combined_drift J A B C μ hJ hJJ hAB hstat hB
    (physical_uncertainty J C hJ hJJ hC hphys)

end HGM

#print axioms HGM.bilin_add
#print axioms HGM.bilin_sub
#print axioms HGM.bilin_neg_mat
#print axioms HGM.bilin_neg_left
#print axioms HGM.bilin_neg_right
#print axioms HGM.bilin_tau
#print axioms HGM.bilin_J_square
#print axioms HGM.physical_uncertainty
#print axioms HGM.HGM_finite_stationary_physical_drift
