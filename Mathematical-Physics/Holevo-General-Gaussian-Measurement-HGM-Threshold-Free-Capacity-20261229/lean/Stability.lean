import Uncertainty
namespace HGM
open Matrix
open scoped ComplexOrder
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem tau_anti (J H : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hanti : H*J = -J*H) : Tau J H = -H := by
  unfold Tau
  rw [hJ,Matrix.mul_assoc,hanti]
  calc
    -J * (-J*H) = (J*J)*H := by noncomm_ring
    _ = -H := by rw [hJJ]; simp

theorem anti_trace_zero (J H : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hanti : H*J = -J*H) : trace H=0 := by
  have he := tau_trace J H hJ hJJ
  rw [tau_anti J H hJ hJJ hanti,trace_neg] at he
  linarith

def Reduced (B : Mat (ι:=ι)) (b : ℝ) : Mat (ι:=ι) := B-b•(1 : Mat (ι:=ι))

omit [Fintype ι] in
theorem reduced_symmetric (A B : Mat (ι:=ι)) (b : ℝ)
    (h : (A+B)ᵀ=A+B) : (A+Reduced B b)ᵀ=A+Reduced B b := by
  unfold Reduced
  have he : A+(B-b•(1 : Mat (ι:=ι))) = (A+B)-b•(1 : Mat (ι:=ι)) := by abel
  rw [he,transpose_sub,h,transpose_smul,transpose_one]

theorem reduced_stationarity (J A B : Mat (ι:=ι)) (b : ℝ) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+B)*H)=0) :
    ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+Reduced B b)*H)=0 := by
  intro H hs ha
  unfold Reduced
  have he : A+(B-b•(1 : Mat (ι:=ι))) = (A+B)-b•(1 : Mat (ι:=ι)) := by abel
  rw [he,Matrix.sub_mul,Matrix.smul_mul,one_mul,trace_sub,trace_smul,hstat H hs ha,
    anti_trace_zero J H hJ hJJ ha]
  simp

theorem reduced_balance (J A B : Mat (ι:=ι)) (b : ℝ) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hAB : (A+B)ᵀ=A+B)
    (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+B)*H)=0) :
    Tau J (A+Reduced B b)=A+Reduced B b :=
  stationarity_balance J _ hJ hJJ (reduced_symmetric A B b hAB)
    (reduced_stationarity J A B b hJ hJJ hstat)

noncomputable def Excitation (C : Mat (ι:=ι)) (μ : ι → ℝ) : ℝ :=
  (trace C - (Fintype.card ι : ℝ)/2 + μ ⬝ᵥ μ)/2

theorem exact_reduced_drift (J A B C : Mat (ι:=ι)) (μ : ι → ℝ) (b : ℝ) :
    CombinedDrift J A B C μ =
      CombinedDrift J A (Reduced B b) C μ - 2*b*Excitation C μ := by
  unfold CombinedDrift Reduced Excitation
  simp only [Matrix.sub_mul,Matrix.smul_mul,one_mul,trace_sub,trace_smul,
    Matrix.sub_mulVec,Matrix.smul_mulVec,one_mulVec,dotProduct_sub,dotProduct_smul,
    trace_sub,trace_smul,trace_one]
  simp only [smul_eq_mul]
  ring

theorem HGM_quantitative_physical_drift (J A B C : Mat (ι:=ι)) (μ : ι → ℝ) (b : ℝ)
    (hJ : Jᵀ=-J) (hJJ : J*J=-1) (hAB : (A+B)ᵀ=A+B)
    (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace ((A+B)*H)=0)
    (hB : (Reduced B b).PosSemidef) (hC : Cᵀ=C) (hphys : (PhysMat C J).PosSemidef) :
    CombinedDrift J A B C μ ≤ -2*b*Excitation C μ := by
  have h := HGM_finite_stationary_physical_drift J A (Reduced B b) C μ hJ hJJ
    (reduced_symmetric A B b hAB) (reduced_stationarity J A B b hJ hJJ hstat) hB hC hphys
  rw [exact_reduced_drift J A B C μ b]
  linarith

theorem excitation_nonnegative (J C : Mat (ι:=ι)) (μ : ι → ℝ) (hJ : Jᵀ=-J)
    (hJJ : J*J=-1) (hC : Cᵀ=C) (hphys : (PhysMat C J).PosSemidef) :
    0 ≤ Excitation C μ := by
  have hp := (physical_uncertainty J C hJ hJJ hC hphys).trace_nonneg
  rw [trace_sub,trace_add,tau_trace J C hJ hJJ,trace_one] at hp
  have hm : 0 ≤ μ ⬝ᵥ μ := Finset.sum_nonneg fun i _ => mul_self_nonneg (μ i)
  unfold Excitation
  linarith

end HGM

#print axioms HGM.tau_anti
#print axioms HGM.anti_trace_zero
#print axioms HGM.reduced_symmetric
#print axioms HGM.reduced_stationarity
#print axioms HGM.reduced_balance
#print axioms HGM.exact_reduced_drift
#print axioms HGM.HGM_quantitative_physical_drift
#print axioms HGM.excitation_nonnegative
