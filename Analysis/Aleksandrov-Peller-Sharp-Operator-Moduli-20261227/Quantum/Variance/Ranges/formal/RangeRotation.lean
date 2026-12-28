import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-! The singular endpoint in the proof by rotating the isometric part.
Homogenizing the last-column system makes two projections compact.
A square system always has a solution on the projective completion.
-/

namespace ScalarRange
open Set Metric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem singular_witness (L : V →ₗ[ℝ] V) (h : ¬ Function.Injective L) :
    ∃ x : V, ‖x‖ = 1 ∧ L x = 0 := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot'] at h
  push Not at h
  obtain ⟨x,hx,hn⟩ := h
  exact ⟨‖x‖⁻¹ • x, norm_smul_inv_norm (𝕜 := ℝ) hn, by rw [map_smul, hx, smul_zero]⟩

theorem unit_between (L : V →ₗ[ℝ] V) (b : V) (x y : V) (u : ℝ)
    (hx : ‖x‖ ≤ 1) (hy : ‖y‖ = 1) (hu : u ∈ Icc (0 : ℝ) 1)
    (hL : L x = b) (hM : L y = u • b) :
    ∃ z : V, ‖z‖ = 1 ∧ L z = b := by
  obtain ⟨w,hw,hw'⟩ : ∃ w : V, 1 ≤ ‖w‖ ∧ L w = b := by
    by_cases h : u = 0
    · subst u
      rw [zero_smul] at hM
      refine ⟨x + (2 : ℝ) • y, ?_, by rw [map_add, map_smul, hL, hM, smul_zero, add_zero]⟩
      have hb := norm_sub_le (x + (2 : ℝ) • y) x
      rw [add_sub_cancel_left, norm_smul, hy, Real.norm_eq_abs, abs_of_pos (by norm_num)] at hb
      linarith
    · refine ⟨u⁻¹ • y, ?_, by rw [map_smul, hM, inv_smul_smul₀ h]⟩
      have hpos : 0 < u := lt_of_le_of_ne hu.1 (Ne.symm h)
      rw [norm_smul,hy,mul_one,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hpos)]
      exact (one_le_inv₀ hpos).mpr hu.2
  let f (s : ℝ) := ‖x + s • (w - x)‖
  have hf : Continuous f :=
    (continuous_const.add (continuous_id.smul continuous_const)).norm
  have h0 : f 0 ≤ 1 := by simpa [f] using hx
  have h1 : 1 ≤ f 1 := by simpa [f] using hw
  obtain ⟨s,_,hs⟩ := intermediate_value_Icc (zero_le_one' ℝ) hf.continuousOn
    (show (1:ℝ) ∈ Icc (f 0) (f 1) from ⟨h0,h1⟩)
  exact ⟨x + s • (w-x), hs, by simp [map_add,map_smul,map_sub,hL,hw']⟩

variable [FiniteDimensional ℝ V]

variable {T : Type*} [TopologicalSpace T] [CompactSpace T] [T2Space T] [PreconnectedSpace T]

/-- The parameter may belong to any compact connected Hausdorff space. -/
theorem rotation_endpoint (A : T → V →ₗ[ℝ] V) (b : T → V)
    (ha : Continuous (fun p : T × V => A p.1 p.2)) (hb : Continuous b)
    (start finish : T) (x : V) (hx : ‖x‖ ≤ 1) (initial : A start x = b start)
    (singular : ¬ Function.Injective (A finish)) :
    ∃ (t : T) (z : V), ‖z‖ = 1 ∧ A t z = b t := by
  let S := {t | ∃ x : V, ‖x‖ ≤ 1 ∧ A t x = b t}
  let R := {t | ∃ (y : V) (u : ℝ), ‖y‖ = 1 ∧ u ∈ Icc (0 : ℝ) 1 ∧ A t y = u • b t}
  have hs : IsClosed S := by
    have hc := ((isCompact_univ (X := T)).prod (isCompact_closedBall (0:V) 1)).inter_right
      (isClosed_eq ha (hb.comp continuous_fst))
    have hh := (hc.image continuous_fst).isClosed
    convert hh using 1
    ext t
    simp [S]
  have hr : IsClosed R := by
    have hc := ((isCompact_univ (X := T)).prod ((isCompact_sphere (0:V) 1).prod
        (isCompact_Icc (a := (0:ℝ)) (b := 1)))).inter_right
      (isClosed_eq (ha.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))
        ((continuous_snd.comp continuous_snd).smul (hb.comp continuous_fst)))
    have hh := (hc.image continuous_fst).isClosed
    convert hh using 1
    ext t
    simp [R, and_assoc]
  have sn : (univ ∩ S).Nonempty := ⟨start, mem_univ _, x, hx, initial⟩
  have rmem : ∀ t, ¬ Function.Injective (A t) → t ∈ R := by
    intro t h
    obtain ⟨v,hv,hk⟩ := singular_witness _ h
    exact ⟨v, 0, hv, ⟨le_rfl, zero_le_one⟩, by rw [zero_smul,hk]⟩
  have rn : (univ ∩ R).Nonempty := ⟨finish, mem_univ _, rmem _ singular⟩
  have cover : univ ⊆ S ∪ R := by
    intro t _
    by_cases h : Function.Injective (A t)
    · obtain ⟨v,hv⟩ := LinearMap.surjective_of_injective h (b t)
      rcases le_or_gt ‖v‖ 1 with hle | hgt
      · exact Or.inl ⟨v, hle, hv⟩
      have hp : 0 < ‖v‖ := by linarith
      exact Or.inr ⟨‖v‖⁻¹ • v, ‖v‖⁻¹, norm_smul_inv_norm (𝕜:=ℝ) (norm_pos_iff.mp hp),
        ⟨(inv_pos.mpr hp).le,(inv_le_one₀ hp).mpr hgt.le⟩,by rw [map_smul,hv]⟩
    · exact Or.inr (rmem _ h)
  obtain ⟨t,_,⟨z,hz,eq⟩,y,u,hy,hu,ey⟩ :=
    isPreconnected_closed_iff.mp isPreconnected_univ S R hs hr cover sn rn
  exact ⟨t,unit_between (A t) (b t) z y u hz hy hu eq ey⟩

end ScalarRange

#print axioms ScalarRange.singular_witness
#print axioms ScalarRange.unit_between
#print axioms ScalarRange.rotation_endpoint
