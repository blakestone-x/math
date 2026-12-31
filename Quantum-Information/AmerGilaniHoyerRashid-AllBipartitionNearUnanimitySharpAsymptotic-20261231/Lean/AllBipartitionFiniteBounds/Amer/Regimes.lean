import Amer.HardLaw

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem small_domination (H : Finset ℕ) (d r : ℕ) (eta : ℝ)
    (he : 0 < eta) (heta : eta ≤ 1/32) (hw : 0 ≤ wz H eta)
    (hz : d+1 ∉ H) (hr : 1 ≤ r) (hd : d ∈ H) (hZ : d+1+r ∈ H)
    (hY : r ≠ 1 → d+r ∈ H)
    (pD pX pY pZ : Finset V → ℝ)
    (hD0 : ∀ D,0 ≤ pD D) (hX0 : ∀ D,0 ≤ pX D)
    (hY0 : ∀ D,0 ≤ pY D) (hZ0 : ∀ D,0 ≤ pZ D)
    (hD : density pD d (4/3)) (hX : density pX (d+1) eta⁻¹)
    (hy : density pY (d+r) 2) (hZ' : density pZ (d+1+r) 24)
    (hdisj : ∀ D, pX D = 0 ∨ pY D = 0)
    (D : Finset V) :
    (wz H eta*eta)*(pD D+pX D+pY D+pZ D) ≤ hardMass H (d+1) eta D := by
  have hw' : wz H eta ≤ 1 := by unfold wz; nlinarith [show 0 ≤ eta*(H.card:ℝ) by positivity]
  let q := wz H eta*eta
  have hq : 0 ≤ q := mul_nonneg hw he.le
  have hq' : q ≤ eta := by dsimp [q]; nlinarith [mul_nonneg he.le (sub_nonneg.mpr hw')]
  have hDc := scaled_density pD d (4/3) q (100*eta) hD hq (by linarith) D
  have hXc := scaled_density pX (d+1) eta⁻¹ q (wz H eta) hX hq (by
    dsimp [q]; rw [mul_assoc,mul_inv_cancel₀ he.ne',mul_one]) D
  have hYc := scaled_density pY (d+r) 2 q (100*eta) hy hq (by linarith) D
  have hYz := scaled_density pY (d+r) 2 q (wz H eta) hy hq (by
    dsimp [q]; nlinarith [mul_nonneg hw (sub_nonneg.mpr heta)]) D
  have hZc := scaled_density pZ (d+1+r) 24 q (100*eta) hZ' hq (by linarith) D
  have offD := density_off pD d (4/3) hD0 hD D
  have offX := density_off pX (d+1) eta⁻¹ hX0 hX D
  have offY := density_off pY (d+r) 2 hY0 hy D
  have offZ := density_off pZ (d+1+r) 24 hZ0 hZ' D
  change q*(pD D+pX D+pY D+pZ D) ≤ _
  by_cases h : D.card = d
  · rw [offX (by omega),offY (by omega),offZ (by omega)]
    rw [hard_at_H H _ eta D (h ▸ hd) hz,h]
    simpa using hDc
  by_cases hx : D.card = d+1
  · rw [offD h,offZ (by omega),hard_at_z H _ eta D hx]
    by_cases h1 : r=1
    · rcases hdisj D with hh | hh
      · rw [hh,zero_add,zero_add,add_zero]
        simpa [h1] using hYz
      · simpa [hh] using hXc
    · rw [offY (by omega)]
      simpa using hXc
  by_cases hy' : D.card = d+r
  · have hr' : r ≠ 1 := by omega
    rw [offD h,offX hx,offZ (by omega)]
    rw [hard_at_H H _ eta D (hy' ▸ hY hr') hz,hy']
    simpa using hYc
  by_cases hz' : D.card = d+1+r
  · rw [offD h,offX hx,offY hy']
    rw [hard_at_H H _ eta D (hz' ▸ hZ) hz,hz']
    simpa using hZc
  rw [offD h,offX hx,offY hy',offZ hz']
  simpa using hard_nonneg H (d+1) eta D he.le hw

theorem large_domination (H : Finset ℕ) (d : ℕ) (eta : ℝ)
    (he : 0 < eta) (heta : eta ≤ 1/32) (hw : 0 ≤ wz H eta)
    (hz : d+1 ∉ H) (hd : d ∈ H) (hZ : d+2 ∈ H)
    (pD pX pY pZ : Finset V → ℝ)
    (hD0 : ∀ D,0 ≤ pD D) (hX0 : ∀ D,0 ≤ pX D)
    (hY0 : ∀ D,0 ≤ pY D) (hZ0 : ∀ D,0 ≤ pZ D)
    (hD : density pD d 2) (hX : density pX (d+1) 24)
    (hy : density pY (d+1) 8) (hZ' : density pZ (d+2) 96)
    (D : Finset V) :
    (wz H eta*eta)*(pD D+pX D+pY D+pZ D) ≤ hardMass H (d+1) eta D := by
  have hw' : wz H eta ≤ 1 := by unfold wz; nlinarith [show 0 ≤ eta*(H.card:ℝ) by positivity]
  let q := wz H eta*eta
  have hq : 0 ≤ q := mul_nonneg hw he.le
  have hq' : q ≤ eta := by dsimp [q]; nlinarith [mul_nonneg he.le (sub_nonneg.mpr hw')]
  have hDc := scaled_density pD d 2 q (100*eta) hD hq (by linarith) D
  have hZc := scaled_density pZ (d+2) 96 q (100*eta) hZ' hq (by linarith) D
  have hXY : density (fun D => pX D + pY D) (d+1) 32 := by
    intro D
    have hx := hX D
    have hy' := hy D
    linarith
  have hXYc := scaled_density _ _ _ q (wz H eta) hXY hq (by
    dsimp [q]; nlinarith [mul_nonneg hw (sub_nonneg.mpr heta)]) D
  have offD := density_off pD d 2 hD0 hD D
  have offX := density_off pX (d+1) 24 hX0 hX D
  have offY := density_off pY (d+1) 8 hY0 hy D
  have offZ := density_off pZ (d+2) 96 hZ0 hZ' D
  change q*(pD D+pX D+pY D+pZ D) ≤ _
  by_cases h : D.card = d
  · rw [offX (by omega),offY (by omega),offZ (by omega)]
    rw [hard_at_H H _ eta D (h ▸ hd) hz,h]
    simpa using hDc
  by_cases hx : D.card = d+1
  · rw [offD h,offZ (by omega),hard_at_z H _ eta D hx]
    simpa using hXYc
  by_cases hz' : D.card = d+2
  · rw [offD h,offX hx,offY hx]
    rw [hard_at_H H _ eta D (hz' ▸ hZ) hz,hz']
    simpa using hZc
  rw [offD h,offX hx,offY hx,offZ hz']
  simpa using hard_nonneg H (d+1) eta D he.le hw

end Amer
#print axioms Amer.small_domination
#print axioms Amer.large_domination
