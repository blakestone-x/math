import Sectors
namespace BosonicTwoUse
noncomputable def kappa (τ:ℝ) : ℝ :=
  (2*(1-τ)*τ)*(1-2*τ)*
    ((1-τ)*τ*(4*(1-2*τ)^2+(1-τ)*τ)/
      (((1-2*τ)^2+τ^2)*((1-2*τ)^2+(1-τ)^2)))
theorem beam_kappa_exact (τ:ℝ) (ht:0<τ) (hτ:τ<1/2) :
    computedTwoUseLeak (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS=kappa τ := by
  have hT:0<beamT τ:=Real.sqrt_pos.mpr ht
  have hR:0<beamR τ:=Real.sqrt_pos.mpr (by linarith)
  have hA:0<beamA τ:=by unfold beamA; positivity
  have hT2:beamT τ^2=τ:=Real.sq_sqrt ht.le
  have hR2:beamR τ^2=1-τ:=Real.sq_sqrt (by linarith)
  have hA2:beamA τ^2=2*beamR τ^2*beamT τ^2 := by
    unfold beamA
    rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num)]
    ring
  have hb:beamB τ=1-2*τ:=by unfold beamB; rw [hT2,hR2]; ring
  rw [computedTwoUseLeak_eq,totalLeakage_rational (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS hT hR hA rfl hA2 beamS_sq]
  rw [hA2,hT2,hR2,hb]
  unfold kappa
  ring
theorem kappa_positive (τ:ℝ) (ht:0<τ) (hτ:τ<1/2) : 0<kappa τ := by
  rw [←beam_kappa_exact τ ht hτ]
  exact actual_two_use_single_photon_positive τ ht hτ
end BosonicTwoUse

#print axioms BosonicTwoUse.kappa
#print axioms BosonicTwoUse.beam_kappa_exact
#print axioms BosonicTwoUse.kappa_positive
