import Stratum
namespace SignedEntropy
open scoped BigOperators
variable {X J I L A B:Type*} [AddCommGroup X] [Module ℝ X]
variable [Fintype J] [Fintype I] [Fintype L] [Fintype B]

omit [Fintype B] in
theorem affine_reference_tangent (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B)
    (x x₀:X) (hx:x∈affineStratum eq ineq active)
    (h₀eq:∀i,value (eq i) x₀=0) (h₀act:∀i∈active,value (ineq i) x₀=0) :
    tangentTo eq ineq active (x-x₀) := by
  refine ⟨?_,?_⟩
  · intro i
    rw [affine_difference,hx.1 i,h₀eq i,sub_self]
  · intro i hi
    rw [affine_difference,hx.2.1 i hi,h₀act i hi,sub_self]

theorem extremum_reference {κ:Type*} (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B)
    (a:J→ℝ) (p:J→I→Aff X) (b:L→Aff X) (α:L→ℝ) (x x₀:X) (basis:κ→X)
    (hx:x∈affineStratum eq ineq active)
    (h₀eq:∀i,value (eq i) x₀=0) (h₀act:∀i∈active,value (ineq i) x₀=0)
    (hbasis:∀k,tangentTo eq ineq active (basis k))
    (hspan:∀v,tangentTo eq ineq active v→v∈Submodule.span ℝ (Set.range basis))
    (hprob:∀y∈affineStratum eq ineq active,∀j,(∀i,0≤value (p j i) y) ∧ (∑i,value (p j i) y)=1)
    (hext:(∀y∈affineStratum eq ineq active,objective a p b α y≤objective a p b α x) ∨
      (∀y∈affineStratum eq ineq active,objective a p b α x≤objective a p b α y)) :
    objective a p b α x=reference (supportAt p x) a p b α x x₀ := by
  have hv:tangentTo eq ineq active (x-x₀):=affine_reference_tangent eq ineq active x x₀ hx h₀eq h₀act
  have H:=stratum_directional_data eq ineq active p x (x-x₀) hx hv hprob
  exact critical_reference (supportAt p x) a p b α x x₀ basis H.2.1 (hspan _ hv)
    (fun k=>stratum_critical eq ineq active a p b α x (basis k) hx (hbasis k) hprob hext)

variable {M:Type*} [Fintype M]

theorem rational_extremum_value_graph {κ:Type*} (eq:A→Aff (M→ℝ)) (ineq:B→Aff (M→ℝ)) (active:Finset B)
    (a:J→ℚ) (p:J→I→RationalAffine M) (b:L→RationalAffine M) (α:L→ℝ) (x:M→ℝ) (x₀:M→ℚ)
    (basis:κ→(M→ℝ))
    (hx:x∈affineStratum eq ineq active)
    (h₀eq:∀i,value (eq i) (fun k=>(x₀ k:ℝ))=0)
    (h₀act:∀i∈active,value (ineq i) (fun k=>(x₀ k:ℝ))=0)
    (hbasis:∀k,tangentTo eq ineq active (basis k))
    (hspan:∀v,tangentTo eq ineq active v→v∈Submodule.span ℝ (Set.range basis))
    (hprob:∀y∈affineStratum eq ineq active,∀j,(∀i,0≤value (p j i).toAff y) ∧ (∑i,value (p j i).toAff y)=1)
    (hα:∀l,0<α l)
    (hext:(∀y∈affineStratum eq ineq active,
      objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α y≤
      objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α x) ∨
      (∀y∈affineStratum eq ineq active,
      objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α x≤
      objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α y)) :
    ∃D:ℕ,0<D ∧ ∃e:J→I→ℤ,∃f:L→ℤ,∀u:ℝ,0<u→
      (u=Real.exp (objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α x) ↔
        u^D=(∏j,∏i∈supportAt (fun j i=>(p j i).toAff) x j,(value (p j i).toAff x)^e j i)*
          (∏l,α l^f l)) := by
  have hv:=affine_reference_tangent eq ineq active x (fun k=>(x₀ k:ℝ)) hx h₀eq h₀act
  obtain ⟨hpos,hzero,_,_⟩:=stratum_directional_data eq ineq active (fun j i=>(p j i).toAff) x
    (x-(fun k=>(x₀ k:ℝ))) hx hv hprob
  have hcrit (k:κ):=stratum_critical eq ineq active (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff)
    (fun l=>(b l).toAff) α x (basis k) hx (hbasis k) hprob hext
  obtain ⟨D,hD,e,f,he,hf⟩:=rational_reference_exponents a p b x₀
  exact ⟨D,hD,e,f,fun u hu=>critical_value_graph _ _ _ _ α x (fun k=>(x₀ k:ℝ)) basis hzero
    (hspan _ hv) hcrit D hD e f hpos hα (fun j i _=>he j i) hf u hu⟩

end SignedEntropy

#print axioms SignedEntropy.affine_reference_tangent
#print axioms SignedEntropy.extremum_reference
#print axioms SignedEntropy.rational_extremum_value_graph
