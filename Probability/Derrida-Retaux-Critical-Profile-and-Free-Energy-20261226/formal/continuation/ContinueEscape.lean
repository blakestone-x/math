import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Order.IntermediateValue

/-!
A first threshold argument for analytic continuation along a path.
The height need only be continuous on the path. Application to the
discrete orbit uses the norm of its ordinary mean at a fixed index.
-/

open Set Filter Topology

namespace GeometricTransition

theorem first_hit {height : ℝ → ℝ} {R : ℝ} (hc : Continuous height)
    (hi : R < height 0) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hl : height t ≤ R) :
    ∃ b ∈ Icc (0 : ℝ) 1, height b = R ∧ ∀ s ∈ Icc (0 : ℝ) b, R ≤ height s := by
  let hits := Icc (0 : ℝ) 1 ∩ {s | height s = R}
  have hcomp : IsCompact hits := isCompact_Icc.inter_right (isClosed_eq hc continuous_const)
  obtain ⟨t', ht', he⟩ := intermediate_value_Icc' ht.1 hc.continuousOn
    (show R ∈ Icc (height t) (height 0) from ⟨hl, hi.le⟩)
  have hne : hits.Nonempty := ⟨t', ⟨ht'.1, ht'.2.trans ht.2⟩, he⟩
  obtain ⟨b, bh, least⟩ := hcomp.exists_isLeast hne
  refine ⟨b, bh.1, bh.2, ?_⟩
  intro s hs
  by_contra! hlow
  obtain ⟨u, hu, hue⟩ := intermediate_value_Icc' hs.1 hc.continuousOn
    (show R ∈ Icc (height s) (height 0) from ⟨hlow.le, hi.le⟩)
  have hbu := least (show u ∈ hits from
    ⟨⟨hu.1, hu.2.trans (hs.2.trans bh.1.2)⟩, hue⟩)
  have hsb : s = b := le_antisymm hs.2 (hbu.trans hu.2)
  exact hlow.ne (hsb.symm ▸ (show height b = R from bh.2))


theorem continue_escape {γ : ℝ → ℂ} {height : ℝ → ℝ} {R : ℝ}
    {f g : ℂ → ℂ} (hγ : Continuous γ) (hc : Continuous height)
    (hi : R < height 0)
    (hf : ∀ t ∈ Icc (0 : ℝ) 1, AnalyticAt ℂ f (γ t))
    (hg : ∀ t ∈ Icc (0 : ℝ) 1, R ≤ height t → AnalyticAt ℂ g (γ t))
    (gap : ∀ t ∈ Icc (0 : ℝ) 1, height t = R → ‖g (γ t)‖ < ‖f (γ t)‖)
    (start : f =ᶠ[𝓝 (γ 0)] g) :
    ∀ t ∈ Icc (0 : ℝ) 1, R < height t ∧ f (γ t) = g (γ t) := by
  have propagate : ∀ b ∈ Icc (0 : ℝ) 1, (∀ s ∈ Icc (0 : ℝ) b, R ≤ height s) →
      f (γ b) = g (γ b) := by
    intro b hb above
    have sub : Icc (0 : ℝ) b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc le_rfl hb.2
    have af : AnalyticOnNhd ℂ f (γ '' Icc (0 : ℝ) b) := by
      rintro z ⟨s, hs, rfl⟩
      exact hf s (sub hs)
    have ag : AnalyticOnNhd ℂ g (γ '' Icc (0 : ℝ) b) := by
      rintro z ⟨s, hs, rfl⟩
      exact hg s (sub hs) (above s hs)
    exact af.eqOn_of_preconnected_of_eventuallyEq ag
      (isPreconnected_Icc.image γ hγ.continuousOn)
      (mem_image_of_mem γ (left_mem_Icc.mpr hb.1)) start
      (mem_image_of_mem γ (right_mem_Icc.mpr hb.1))

  have stays : ∀ t ∈ Icc (0 : ℝ) 1, R < height t := by
    intro t ht
    by_contra! hl
    obtain ⟨b, hb, hit, above⟩ := first_hit hc hi ht hl
    exact (gap b hb hit).ne (congrArg norm (propagate b hb above).symm)
  intro t ht
  exact ⟨stays t ht, propagate t ht
    (fun s hs => (stays s ⟨hs.1, hs.2.trans ht.2⟩).le)⟩

#print axioms first_hit
#print axioms continue_escape

end GeometricTransition
