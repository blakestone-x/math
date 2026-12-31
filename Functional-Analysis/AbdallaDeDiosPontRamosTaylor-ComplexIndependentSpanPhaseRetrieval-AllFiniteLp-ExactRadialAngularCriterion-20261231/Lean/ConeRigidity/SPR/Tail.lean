import SPR.Rigidity
namespace SPR
open Complex
open scoped BigOperators ComplexConjugate

theorem bil_self (v : V) : bil v v=quad v := quad_herm v

theorem source_isotropic_rank (W : Submodule ℝ V)
    (h : ∀ x∈W,∀ y∈W,bil x y=0) : Module.finrank ℝ W≤2 := by
  let L := (LinearMap.fst ℝ ℂ ℂ).domRestrict W
  have hker : LinearMap.ker L=⊥ := by
    apply le_antisymm _ bot_le
    intro v hv
    rw [Submodule.mem_bot]
    have hv1 : (v : V).1=0 := LinearMap.mem_ker.mp hv
    have hvq : quad (v : V)=0 := (bil_self _).symm.trans (h _ v.property _ v.property)
    have hv2 : (v : V).2=0 := by
      unfold quad at hvq
      rw [hv1,map_zero,zero_sub,neg_eq_zero] at hvq
      exact normSq_eq_zero.mp hvq
    apply Subtype.ext
    exact Prod.ext hv1 hv2
  have hh := LinearMap.finrank_le_finrank_of_injective (LinearMap.ker_eq_bot.mp hker)
  simpa only [Complex.finrank_real_complex] using hh

theorem source_square_root_tail (S : Set V) (r : V)
    (hcone : ∀ x∈S,∀ y∈S,quad (x+y+r)=0) :
    let W := Submodule.span ℝ (diffs S)
    (∀ x∈W,∀ y∈W,bil x y=0) ∧ Module.finrank ℝ W≤2 := by
  dsimp
  have h := source_cone_orthogonality S S r hcone
  exact ⟨h,source_isotropic_rank _ h⟩

theorem source_complex_tail_phase (W : Submodule ℝ V)
    (h : ∀ x∈W,∀ y∈W,bil x y=0) (z : V) (hz : z≠0) (hm : z∈W) (hI : I • z∈W) :
    ∃ ω : ℂ,normSq ω=1 ∧ (∀ w : V,(∀ u∈W,bil u w=0)→w.1=ω*w.2) ∧
      (∀ w∈W,w.1=ω*w.2) := by
  have hzq : quad z=0 := (bil_self z).symm.trans (h _ hm _ hm)
  obtain ⟨ω,hω,_,hw⟩ := source_null_line z hz hzq
  have he (w : V) (hh : ∀ u∈W,bil u w=0) : w.1=ω*w.2 := by
    exact hw w (herm_of_bil_I_left z w (hh _ hm) (hh _ hI))
  exact ⟨ω,hω,he,fun w hw=>he w (fun u hu=>h u hu w hw)⟩

theorem source_tail_complex_line_with_remainder (S T : Set V) (r₁ r₂ : V)
    (hS : centered S) (hT : centered T)
    (hsq : ∀ x∈S,∀ y∈S,quad (x+y+r₁)=0)
    (hst : ∀ x∈S,∀ y∈T,quad (x+y+r₂)=0)
    (z : V) (hz : z≠0) (hzm : z∈Submodule.span ℝ (diffs S))
    (hzI : I • z∈Submodule.span ℝ (diffs S)) :
    ∃ ω : ℂ,normSq ω=1 ∧ (∀ x∈S,x.1=ω*x.2) ∧ (∀ y∈T,y.1=ω*y.2) := by
  obtain ⟨ω,hω,he,hw⟩ := source_complex_tail_phase _ (source_square_root_tail S r₁ hsq).1 z hz hzm hzI
  exact ⟨ω,hω,fun x hx=>hw x (hS hx),fun y hy=>he y (fun u hu=>source_cone_orthogonality S T r₂ hst u hu y (hT hy))⟩

end SPR

#print axioms SPR.bil_self
#print axioms SPR.source_isotropic_rank
#print axioms SPR.source_square_root_tail
#print axioms SPR.source_complex_tail_phase
#print axioms SPR.source_tail_complex_line_with_remainder
