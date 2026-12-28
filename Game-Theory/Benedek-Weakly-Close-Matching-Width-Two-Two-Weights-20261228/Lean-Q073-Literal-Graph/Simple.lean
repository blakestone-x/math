import GraphFinal

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

def nodeColor (F : Formula X J) : Node F → Bool
| .inl (.inl (_,i)) => i.val % 2 = 0
| .inl (.inr (_,i)) => i.isLeft
| .inr (_,b) => b

omit [Fintype X] in
theorem two_color (F : Formula X J) (e : Edge F) :
    nodeColor F (nodeEnds F e).1 ≠ nodeColor F (nodeEnds F e).2 := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · fin_cases i <;> simp [nodeColor,nodeEnds,nv]
  · fin_cases i <;> simp [nodeColor,nodeEnds,nc]
  · simp [nodeColor,nodeEnds]

omit [Fintype X] in
theorem nodeEnds_injective (F : Formula X J) : Function.Injective (nodeEnds F) := by
  intro e f h
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d <;>
  rcases f with (⟨y,k⟩|⟨l,k⟩)|z
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv] at h ⊢ <;> tauto
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv,nc] at h
  · fin_cases i <;> simp [nodeEnds,nv] at h
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv,nc] at h
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nc] at h ⊢ <;> tauto
  · fin_cases i <;> simp [nodeEnds,nc] at h
  · fin_cases k <;> simp [nodeEnds,nv] at h
  · fin_cases k <;> simp [nodeEnds,nc] at h
  · simpa [nodeEnds] using h

omit [Fintype X] in
theorem nodeEnds_no_reverse (F : Formula X J) (e f : Edge F) :
    nodeEnds F e ≠ ((nodeEnds F f).2,(nodeEnds F f).1) := by
  intro h
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d <;>
  rcases f with (⟨y,k⟩|⟨l,k⟩)|z
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv] at h
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv,nc] at h
  · fin_cases i <;> simp [nodeEnds,nv] at h
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nv,nc] at h
  · fin_cases i <;> fin_cases k <;> simp [nodeEnds,nc] at h
  · fin_cases i <;> simp [nodeEnds,nc] at h
  · fin_cases k <;> simp [nodeEnds,nv] at h
  · fin_cases k <;> simp [nodeEnds,nc] at h
  · simp [nodeEnds] at h

theorem simple_edges (F : Formula X J) (e f : Edge F) :
    (edgeEnds F e = edgeEnds F f ∨ edgeEnds F e = ((edgeEnds F f).2,(edgeEnds F f).1)) → e = f := by
  have hi : Function.Injective (nodeEncode F) := (nodeEquiv F).injective
  rw [nodeEnds_correct F e,nodeEnds_correct F f]
  intro h
  rcases h with h|h
  · apply nodeEnds_injective F
    exact Prod.ext (hi (congrArg Prod.fst h)) (hi (congrArg Prod.snd h))
  · exfalso
    exact nodeEnds_no_reverse F e f (Prod.ext (hi (congrArg Prod.fst h)) (hi (congrArg Prod.snd h)))

-- Compatibility components are exactly indexed by variable, clause, or dummy edge.
abbrev Component (_F : Formula X J) := (X ⊕ J) ⊕ Fin (6*Fintype.card J)
def component (F : Formula X J) : Node F → Component F
| .inl (.inl (x,_)) => .inl (.inl x.1)
| .inl (.inr (j,_)) => .inl (.inr j)
| .inr (d,_) => .inr d

omit [Fintype X] in
theorem edge_within_component (F : Formula X J) (e : Edge F) :
    component F (nodeEnds F e).1 = component F (nodeEnds F e).2 := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · fin_cases i <;> rfl
  · fin_cases i <;> rfl
  · rfl

def componentIndex (F : Formula X J) : Node F → Fin 16
| .inl (.inl (x,i)) => ⟨4*x.2.val+i.val,by have := F.upper x.1; have := x.2.isLt; have := i.isLt; omega⟩
| .inl (.inr (_,Sum.inl i)) => ⟨i.val,by omega⟩
| .inl (.inr (_,Sum.inr i)) => ⟨3+i.val,by omega⟩
| .inr (_,b) => ⟨if b then 1 else 0,by split <;> decide⟩

omit [Fintype X] in
theorem component_index_injective (F : Formula X J) (v w : Node F)
    (hc : component F v = component F w) (hi : componentIndex F v = componentIndex F w) : v=w := by
  rcases v with (⟨⟨x,j⟩,i⟩|⟨x,i⟩)|⟨d,b⟩ <;>
  rcases w with (⟨⟨y,k⟩,l⟩|⟨y,l⟩)|⟨e,c⟩ <;>
  simp [component] at hc <;> subst_vars
  · have hi' := congrArg Fin.val hi
    simp [componentIndex] at hi'
    have hj : j=k := by apply Fin.ext; have := i.isLt; have := l.isLt; omega
    have hil : i=l := by apply Fin.ext; rw [hj] at hi'; omega
    rw [hj,hil]
  · cases i with
    | inl i =>
      cases l with
      | inl l =>
        have hi' := congrArg Fin.val hi
        simp [componentIndex] at hi'
        have he : i=l := Fin.ext hi'
        rw [he]
      | inr l =>
        have hi' := congrArg Fin.val hi
        simp [componentIndex] at hi'
        have := i.isLt; omega
    | inr i =>
      cases l with
      | inl l =>
        have hi' := congrArg Fin.val hi
        simp [componentIndex] at hi'
        have := l.isLt; omega
      | inr l =>
        have hi' := congrArg Fin.val hi
        simp [componentIndex] at hi'
        have he : i=l := by apply Fin.ext; omega
        rw [he]
  · cases b <;> cases c <;> simp_all [componentIndex]

omit [Fintype X] in
theorem component_fiber_bounded (F : Formula X J) (c : Component F) :
    Nonempty ({v : Node F // component F v = c} ↪ Fin 16) := by
  refine ⟨⟨fun v => componentIndex F v.val,?_⟩⟩
  intro v w h
  apply Subtype.ext
  exact component_index_injective F v.val w.val (v.property.trans w.property.symm) h

#print axioms nodeColor
#print axioms two_color
#print axioms nodeEnds_injective
#print axioms nodeEnds_no_reverse
#print axioms simple_edges
#print axioms Component
#print axioms component
#print axioms edge_within_component
#print axioms componentIndex
#print axioms component_index_injective
#print axioms component_fiber_bounded

end Kidney
