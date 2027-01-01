import ActualLeakage
namespace BosonicTwoUse
open Matrix Finset
def frobeniusSq {I J:Type*} [Fintype I] [Fintype J] (M:Matrix I J ℝ) : ℝ :=
  ∑ i,∑ j,M i j^2
def frobeniusDot {I J:Type*} [Fintype I] [Fintype J] (M N:Matrix I J ℝ) : ℝ :=
  ∑ i,∑ j,M i j*N i j
theorem V0_norm (t r:ℝ) : frobeniusSq (V0 t r)=t^2+r^2 := by
  simp [frobeniusSq,V0,Fin.sum_univ_three]
theorem V1_norm (a b:ℝ) : frobeniusSq (V1 a b)=2*a^2+b^2 := by
  simp [frobeniusSq,V1,Fin.sum_univ_three]; ring
theorem V01_orthogonal (t r a b:ℝ) : frobeniusDot (V0 t r) (V1 a b)=0 := by
  simp [frobeniusDot,V0,V1,Fin.sum_univ_three]
theorem G_norm (t r a b s:ℝ) :
    frobeniusSq (G t r a b s)=2*s^2*(t^2+r^2)*(2*a^2+b^2) := by
  unfold frobeniusSq
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_prod_type]
  simp [G,V0,V1,Fin.sum_univ_three]
  ring
theorem H_norm (t r a b s:ℝ) :
    frobeniusSq (H t r a b s)=2*s^2*(t^2+r^2)*(2*a^2+b^2) := by
  unfold frobeniusSq
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_prod_type]
  simp [H,V0,V1,Fin.sum_univ_three]
  ring
theorem GH_orthogonal (t r a b s:ℝ) : frobeniusDot (G t r a b s) (H t r a b s)=0 := by
  unfold frobeniusDot
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_prod_type]
  simp [G,H,V0,V1,Fin.sum_univ_three]
  ring
theorem beam_params_norm (τ:ℝ) (ht:0≤τ) (hτ:τ≤1) :
    beamT τ^2+beamR τ^2=1 ∧ 2*beamA τ^2+beamB τ^2=1 := by
  unfold beamT beamR beamA beamB
  simp only [beamT,beamR,mul_pow,Real.sq_sqrt ht,Real.sq_sqrt (by linarith : 0≤1-τ),
    Real.sq_sqrt (by norm_num : 0≤(2:ℝ))]
  constructor <;> ring
theorem beam_actual_norms (τ:ℝ) (ht:0≤τ) (hτ:τ≤1) :
    frobeniusSq (G (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS)=1 ∧
    frobeniusSq (H (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS)=1 ∧
    frobeniusDot (G (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS)
      (H (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS)=0 := by
  obtain ⟨h1,h2⟩:=beam_params_norm τ ht hτ
  rw [G_norm,H_norm,GH_orthogonal,beamS_sq,h1,h2]
  norm_num
end BosonicTwoUse

#print axioms BosonicTwoUse.frobeniusSq
#print axioms BosonicTwoUse.frobeniusDot
#print axioms BosonicTwoUse.V0_norm
#print axioms BosonicTwoUse.V1_norm
#print axioms BosonicTwoUse.V01_orthogonal
#print axioms BosonicTwoUse.G_norm
#print axioms BosonicTwoUse.H_norm
#print axioms BosonicTwoUse.GH_orthogonal
#print axioms BosonicTwoUse.beam_params_norm
#print axioms BosonicTwoUse.beam_actual_norms
