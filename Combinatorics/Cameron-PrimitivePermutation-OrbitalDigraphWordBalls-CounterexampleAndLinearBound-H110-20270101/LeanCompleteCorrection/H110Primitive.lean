import H110Bound
import H110Finite
namespace CameronH110
variable {α:Type*}
theorem fullSymmetric_primitive {S:Set (Equiv.Perm α)} (h:Subgroup.closure S=⊤):
    PrimitiveGenerators S := by
  classical
  refine ⟨?_,?_⟩
  · intro u v
    exact ⟨Equiv.swap u v,by rw [h];trivial,Equiv.swap_apply_left _ _⟩
  · intro R hR
    by_cases hd:∀ u v,R.r u v→u=v
    · exact Or.inl hd
    · right
      push Not at hd
      obtain ⟨u,v,huv,hne⟩:=hd
      intro a b
      by_cases hab:a=b
      · rw [hab]
      let g1:=Equiv.swap u a
      have h1:g1 u=a:=Equiv.swap_apply_left _ _
      have hv:g1 v≠a:=fun H=>hne (g1.injective (h1.trans H.symm))
      let g2:=Equiv.swap (g1 v) b
      have h2:g2 a=a:=Equiv.swap_apply_of_ne_of_ne hv.symm hab
      have h3:g2 (g1 v)=b:=Equiv.swap_apply_left _ _
      have H:=hR (g2*g1) (by rw [h];trivial) u v huv
      change R.r (g2 (g1 u)) (g2 (g1 v)) at H
      rwa [h1,h2,h3] at H
theorem S5_primitive : PrimitiveGenerators S5 := fullSymmetric_primitive S5_generates
theorem actual_H110_counterexample :
    PrimitiveGenerators S5 ∧ (1:V5)≠3∧¬Strong (Edge S5 1 3 4)∧Strong (Edge S5 1 3 5) :=
  ⟨S5_primitive,by decide,radius4_not_strong,radius5_strong⟩
end CameronH110

#print axioms CameronH110.fullSymmetric_primitive
#print axioms CameronH110.S5_primitive
#print axioms CameronH110.actual_H110_counterexample
