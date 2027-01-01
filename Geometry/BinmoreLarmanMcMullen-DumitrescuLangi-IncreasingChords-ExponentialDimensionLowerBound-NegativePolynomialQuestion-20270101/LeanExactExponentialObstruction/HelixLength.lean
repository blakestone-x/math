import HelixSpeed

open scoped BigOperators
namespace HelixChord
open Filter Set
open scoped Topology ENNReal
theorem gamma_lipschitz (m : ℕ) : LipschitzWith ((2:NNReal)^m) (gamma m) := by
  apply lipschitzWith_of_nnnorm_deriv_le (fun t => (gamma_deriv m t).differentiableAt)
  intro t
  exact_mod_cast (gamma_speed m t).le
theorem gamma_length_upper (m : ℕ) :
    eVariationOn (gamma m) (Icc (0:ℝ) 1) ≤ ENNReal.ofReal (2^m) := by
  have h := (gamma_lipschitz m).lipschitzOnWith (s:=Set.univ)
  have h1 := h.comp_eVariationOn_le (g:=id) (s:=Icc (0:ℝ) 1) (by intro x _; simp)
  have h2 := (monotone_id.monotoneOn (s:=Set.univ)).eVariationOn_le (a:=(0:ℝ)) (b:=1) (by simp) (by simp)
  simp only [Set.univ_inter,id_eq,sub_zero,ENNReal.ofReal_one] at h2
  simp only [Function.comp_id] at h1
  calc
    _ ≤ ((2:NNReal)^m : ENNReal) * eVariationOn id (Icc (0:ℝ) 1) := h1
    _ ≤ ((2:NNReal)^m : ENNReal) * 1 := by gcongr
    _ = _ := by simp
theorem chord_stationary (m : ℕ) (s t : ℝ) :
    dist (gamma m t) (gamma m s) = dist (gamma m (t-s)) (gamma m 0) := by
  have h1 := gamma_dist_sq m s t
  have h2 := gamma_dist_sq m 0 (t-s)
  rw [sub_zero] at h2
  nlinarith [dist_nonneg (x:=gamma m t) (y:=gamma m s), dist_nonneg (x:=gamma m (t-s)) (y:=gamma m 0)]
theorem mesh_lower (m n : ℕ) (hn : 0 < n) :
    ENNReal.ofReal ((n:ℝ)*dist (gamma m ((n:ℝ)⁻¹)) (gamma m 0)) ≤ eVariationOn (gamma m) (Icc (0:ℝ) 1) := by
  let u : ℕ → ℝ := fun i => (i:ℝ)/(n:ℝ)
  have hn' : (0:ℝ) < n := by exact_mod_cast hn
  have hu : MonotoneOn u (Iic n) := fun a _ b _ hab =>
    div_le_div_of_nonneg_right (by exact_mod_cast hab) hn'.le
  have hs : ∀ i≤n, u i ∈ Icc (0:ℝ) 1 := by
    intro i hi
    refine ⟨by dsimp [u]; positivity,?_⟩
    dsimp [u]
    exact (div_le_one hn').2 (by exact_mod_cast hi)
  have h := eVariationOn.sum_le_of_monotoneOn_Iic (f:=gamma m) hu hs
  have he (i : ℕ) : dist (gamma m (u (i+1))) (gamma m (u i)) =
      dist (gamma m ((n:ℝ)⁻¹)) (gamma m 0) := by
    rw [chord_stationary]
    congr 2
    simp only [u,Nat.cast_add,Nat.cast_one]
    field_simp
    ring
  simp only [edist_dist,he,Finset.sum_const,Finset.card_range,nsmul_eq_mul] at h
  rw [ENNReal.ofReal_mul (by positivity)]
  simpa using h
theorem mesh_tendsto (m : ℕ) :
    Tendsto (fun n : ℕ => (n:ℝ)*dist (gamma m ((n:ℝ)⁻¹)) (gamma m 0)) atTop (𝓝 ((2:ℝ)^m)) := by
  have h0 := (gamma_deriv m 0).tendsto_slope_zero_right
  have hx : Tendsto (fun n : ℕ => (n:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have hx' : Tendsto (fun n : ℕ => (n:ℝ)⁻¹) atTop (𝓝[>] (0:ℝ)) := by
    rw [tendsto_nhdsWithin_iff]
    refine ⟨hx,?_⟩
    filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
    change 0 < (n:ℝ)⁻¹
    exact inv_pos.mpr (by exact_mod_cast hn)
  have h := h0.comp hx'
  have hnorm := h.norm
  rw [velocity_norm] at hnorm
  have he : (fun n : ℕ => ‖((n:ℝ)⁻¹)⁻¹ • (gamma m (0+(n:ℝ)⁻¹) - gamma m 0)‖) =
      (fun n : ℕ => (n:ℝ)*dist (gamma m ((n:ℝ)⁻¹)) (gamma m 0)) := by
    funext n
    simp [norm_smul,dist_eq_norm]
  simpa only [Function.comp_def,he] using hnorm
theorem gamma_length (m : ℕ) :
    eVariationOn (gamma m) (Icc (0:ℝ) 1) = ENNReal.ofReal ((2:ℝ)^m) := by
  apply le_antisymm (gamma_length_upper m)
  have h := (ENNReal.continuous_ofReal.tendsto ((2:ℝ)^m)).comp (mesh_tendsto m)
  apply le_of_tendsto h
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  exact mesh_lower m n hn
end HelixChord

#print axioms HelixChord.gamma_lipschitz
#print axioms HelixChord.gamma_length_upper
#print axioms HelixChord.chord_stationary
#print axioms HelixChord.mesh_lower
#print axioms HelixChord.mesh_tendsto
#print axioms HelixChord.gamma_length
