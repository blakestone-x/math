import K6Borel
namespace K6
open Set Metric Classical
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] [ProperSpace E]

omit [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_Borel_rank_obstruction {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder)
    {n : ℕ} (hn : ¬DeltaClass (2+4*n) (boundaryDomain Γ)) : ¬ConvRank n (realized Γ) := by
  letI : CompactSpace (sphere (0:E) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere (0:E) 1)
  intro h
  have H := finite_generation_Borel_projection (fun u : sphere (0:E) 1 => (u:E)) continuous_subtype_val h
  rw [realized_projection hΓ] at H
  exact hn H

theorem actual_Borel_rank_obstruction {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder)
    (hunique : ∀ x∈Γ,∀ y∈Γ,x.1=y.1 → x=y) (hG : IsGδ Γ)
    (hn : ∀ n, ¬DeltaClass n (boundaryDomain Γ)) :
    Convex ℝ (realized Γ) ∧ IsGδ (realized Γ) ∧ closure (realized Γ)=solidCylinder ∧
      ∀ n, ¬ConvRank n (realized Γ) :=
  ⟨realized_convex hΓ hunique,realized_gdelta hG,realized_closure hΓ,fun _ => realized_Borel_rank_obstruction hΓ (hn _)⟩
end
end K6

#print axioms K6.realized_Borel_rank_obstruction
#print axioms K6.actual_Borel_rank_obstruction
