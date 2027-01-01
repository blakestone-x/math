import K6Generation
namespace K6
open Set Metric Classical
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E]

def insideCylinder : Set (E×ℝ) := ball 0 1 ×ˢ Ioo 0 1
def solidCylinder : Set (E×ℝ) := closedBall 0 1 ×ˢ Icc 0 1
def lateralCylinder : Set (E×ℝ) := sphere 0 1 ×ˢ Ioo 0 1
def realized (Γ : Set (E×ℝ)) : Set (E×ℝ) := insideCylinder∪Γ

omit [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_subset_solid {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder) :
    realized Γ⊆solidCylinder := by
  intro z hz
  rcases hz with hz|hz
  · exact ⟨ball_subset_closedBall hz.1,Ioo_subset_Icc_self hz.2⟩
  · exact ⟨sphere_subset_closedBall (hΓ hz).1,Ioo_subset_Icc_self (hΓ hz).2⟩

omit [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_height {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder) (z : E×ℝ) (hz : z∈realized Γ) :
    z.2∈Ioo (0:ℝ) 1 :=
  hz.elim (fun h => h.2) (fun h => (hΓ h).2)

theorem realized_convex {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder)
    (hunique : ∀ x∈Γ, ∀ y∈Γ, x.1=y.1 → x=y) : Convex ℝ (realized Γ) := by
  intro x hx y hy a b ha hb hab
  by_cases haz:a=0
  · have hb1:b=1 := by linarith
    simpa [haz,hb1] using hy
  by_cases hbz:b=0
  · have ha1:a=1 := by linarith
    simpa [hbz,ha1] using hx
  have hap : 0<a := lt_of_le_of_ne ha (Ne.symm haz)
  have hbp : 0<b := lt_of_le_of_ne hb (Ne.symm hbz)
  have hheight : a•x.2+b•y.2∈Ioo (0:ℝ) 1 :=
    convex_Ioo (0:ℝ) 1 (realized_height hΓ x hx) (realized_height hΓ y hy) ha hb hab
  have hx' := (realized_subset_solid hΓ hx).1
  have hy' := (realized_subset_solid hΓ hy).1
  by_cases he:x.1=y.1
  · have hp : a•x.1+b•y.1=x.1 := by rw [← he,← add_smul,hab,one_smul]
    rcases hx with hx|hx
    · exact Or.inl ⟨by simpa [Prod.smul_mk,Prod.mk_add_mk,hp] using hx.1,hheight⟩
    rcases hy with hy|hy
    · exact Or.inl ⟨by change a•x.1+b•y.1∈ball 0 1; rw [hp,he]; exact hy.1,hheight⟩
    · have hxy := hunique x hx y hy he
      rw [← hxy,← add_smul,hab,one_smul]
      exact Or.inr hx
  · have hp := strictConvex_closedBall ℝ (0:E) 1 hx' hy' he hap hbp hab
    rw [interior_closedBall' ] at hp
    exact Or.inl ⟨hp,hheight⟩

omit [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_closure {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder) :
    closure (realized Γ)=solidCylinder := by
  apply Subset.antisymm
  · apply closure_minimal (realized_subset_solid hΓ)
    exact isClosed_closedBall.prod isClosed_Icc
  · have hc : closure (insideCylinder : Set (E×ℝ)) = solidCylinder := by
      rw [insideCylinder,solidCylinder,closure_prod_eq,closure_ball _ one_ne_zero,closure_Ioo (by norm_num : (0:ℝ)≠1)]
    rw [← hc]
    exact closure_mono subset_union_left

omit [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_gdelta {Γ : Set (E×ℝ)} (hΓ : IsGδ Γ) : IsGδ (realized Γ) :=
  (isOpen_ball.prod isOpen_Ioo).isGδ.union hΓ

def boundaryDomain (Γ : Set (E×ℝ)) : Set (sphere (0:E) 1) :=
    {u | ∃ s,((u:E),s)∈Γ}

omit [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_projection {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder) :
    {u : sphere (0:E) 1 | ∃ s∈Icc (0:ℝ) 1,((u:E),s)∈realized Γ}=boundaryDomain Γ := by
  ext u
  constructor
  · rintro ⟨s,hs,hz⟩
    rcases hz with hz|hz
    · have hp := hz.1
      have hh := u.property
      rw [mem_sphere] at hh
      rw [mem_ball,hh] at hp
      exact False.elim ((lt_irrefl _ hp))
    · exact ⟨s,hz⟩
  · rintro ⟨s,hs⟩
    exact ⟨s,Ioo_subset_Icc_self (hΓ hs).2,Or.inr hs⟩

omit [StrictConvexSpace ℝ E] [Nontrivial E] in
theorem realized_rank_obstruction [ProperSpace E] {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder)
    {n : ℕ} (hn : ¬Depth (1+4*n) (boundaryDomain Γ)) : ¬ConvRank n (realized Γ) := by
  letI : CompactSpace (sphere (0:E) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere (0:E) 1)
  intro h
  have H := finite_generation_projection (fun u : sphere (0:E) 1 => (u:E)) continuous_subtype_val h
  rw [realized_projection hΓ] at H
  exact hn H

theorem realized_no_finite_rank [ProperSpace E] {Γ : Set (E×ℝ)} (hΓ : Γ⊆lateralCylinder)
    (hunique : ∀ x∈Γ,∀ y∈Γ,x.1=y.1 → x=y) (hG : IsGδ Γ)
    (hn : ∀ n, ¬Depth n (boundaryDomain Γ)) :
    Convex ℝ (realized Γ) ∧ IsGδ (realized Γ) ∧ closure (realized Γ)=solidCylinder ∧
      ∀ n, ¬ConvRank n (realized Γ) :=
  ⟨realized_convex hΓ hunique,realized_gdelta hG,realized_closure hΓ,fun _ => realized_rank_obstruction hΓ (hn _)⟩
end
end K6

#print axioms K6.insideCylinder
#print axioms K6.solidCylinder
#print axioms K6.lateralCylinder
#print axioms K6.realized
#print axioms K6.realized_subset_solid
#print axioms K6.realized_height
#print axioms K6.realized_convex
#print axioms K6.realized_closure
#print axioms K6.realized_gdelta
#print axioms K6.boundaryDomain
#print axioms K6.realized_projection
#print axioms K6.realized_rank_obstruction
#print axioms K6.realized_no_finite_rank
