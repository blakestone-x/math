import Stationarity
namespace HGM
open Matrix
open scoped MatrixOrder
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem tau_pos (J B : Mat (ι:=ι)) (hB : B.PosSemidef) : (Tau J B).PosSemidef := by
  simpa [Tau,Matrix.conjTranspose_eq_transpose_of_trivial,Matrix.mul_assoc] using
    hB.conjTranspose_mul_mul_same J

theorem trace_psd_product (B C : Mat (ι:=ι)) (hB : B.PosSemidef) (hC : C.PosSemidef) :
    0 ≤ trace (B*C) := by
  obtain ⟨X,hX⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hB.nonneg
  rw [hX,Matrix.star_eq_conjTranspose,Matrix.mul_assoc,trace_mul_comm]
  have h := hC.conjTranspose_mul_mul_same Xᴴ
  rw [Matrix.conjTranspose_conjTranspose] at h
  simpa [Matrix.mul_assoc] using h.trace_nonneg

noncomputable def CombinedDrift (J A B C : Mat (ι:=ι)) (μ : ι → ℝ) : ℝ :=
  (trace ((Tau J A-A)*C))/2 - trace (B*C) - μ ⬝ᵥ (B *ᵥ μ) + trace B/2

omit [DecidableEq ι] in
theorem balance_diff (J A B : Mat (ι:=ι)) (h : Tau J (A+B)=A+B) :
    Tau J A-A=B-Tau J B := by
  rw [tau_add] at h
  exact (sub_eq_sub_iff_add_eq_add).mpr (h.trans (add_comm A B))

omit [DecidableEq ι] in
theorem combined_drift_identity (J A B C : Mat (ι:=ι)) (μ : ι → ℝ)
    (h : Tau J (A+B)=A+B) :
    CombinedDrift J A B C μ =
      -(trace ((B+Tau J B)*C))/2 + trace B/2 - μ ⬝ᵥ (B *ᵥ μ) := by
  unfold CombinedDrift
  rw [balance_diff J A B h,Matrix.sub_mul,Matrix.add_mul,trace_sub,trace_add]
  ring

theorem weighted_uncertainty_trace (J B C : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hB : B.PosSemidef)
    (hC : (C+Tau J C-1).PosSemidef) :
    trace B ≤ trace ((B+Tau J B)*C) := by
  have hp := trace_psd_product B (C+Tau J C-1) hB hC
  rw [Matrix.mul_sub,Matrix.mul_add,mul_one,trace_sub,trace_add] at hp
  rw [Matrix.add_mul,trace_add,tau_trace_adjoint J B C hJ]
  linarith

theorem drift_nonpositive (J A B C : Mat (ι:=ι)) (μ : ι → ℝ)
    (hJ : Jᵀ=-J) (hB : B.PosSemidef) (hC : (C+Tau J C-1).PosSemidef)
    (h : Tau J (A+B)=A+B) :
    CombinedDrift J A B C μ ≤ 0 := by
  rw [combined_drift_identity J A B C μ h]
  have hp := weighted_uncertainty_trace J B C hJ hB hC
  have hm := hB.dotProduct_mulVec_nonneg μ
  simp only [star_trivial] at hm
  linarith

theorem stationary_combined_drift (J A B C : Mat (ι:=ι)) (μ : ι → ℝ)
    (hJ : Jᵀ=-J) (hJJ : J*J=-1) (hAB : (A+B)ᵀ=A+B)
    (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+B)*H)=0)
    (hB : B.PosSemidef) (hC : (C+Tau J C-1).PosSemidef) :
    CombinedDrift J A B C μ ≤ 0 :=
  drift_nonpositive J A B C μ hJ hB hC (stationarity_balance J (A+B) hJ hJJ hAB hstat)

end HGM

#print axioms HGM.tau_pos
#print axioms HGM.trace_psd_product
#print axioms HGM.balance_diff
#print axioms HGM.combined_drift_identity
#print axioms HGM.weighted_uncertainty_trace
#print axioms HGM.drift_nonpositive
#print axioms HGM.stationary_combined_drift
