import Dowker.Natural
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*} (C : Cover V I)

theorem graph_class_surj (x : graphClasses (F:=F) C) :
    ∃ z : Chain F V,z∈cycles (unionEdge C) ∧ gQ C z=x.val := x.property

theorem nerve_class_surj (x : nerveClasses (F:=F) C) :
    ∃ z : Chain F I,z∈cycles (nerveEdge C) ∧ nQ C z=x.val := x.property

theorem graph_class_eq_iff (z z' : Chain F V) :
    gQ C z=gQ C z' ↔ z-z'∈K C := Submodule.Quotient.eq _

theorem nerve_class_eq_iff (z z' : Chain F I) :
    nQ C z=nQ C z' ↔ z-z'∈B C := Submodule.Quotient.eq _

theorem canonical_graph_rep [LinearOrder V] (hE : ∀ u v,C.E u v→C.E v u)
    (x : graphClasses (F:=F) C) :
    ∃ z : Chain F V,z∈cycles (fun u v=>unionEdge C u v∧u<v) ∧ gQ C z=x.val := by
  obtain ⟨z,hz,hq⟩:=graph_class_surj C x
  have hSym : ∀ u v,unionEdge C u v→unionEdge C v u := by
    rintro u v ⟨i,h⟩
    exact ⟨i,hE u v h.1,h.2.2,h.2.1⟩
  exact ⟨orient z,orientation_cycle hSym z hz,(graph_orientation_rep C hE z hz.1).trans hq⟩

theorem canonical_nerve_rep [LinearOrder I] (x : nerveClasses (F:=F) C) :
    ∃ z : Chain F I,z∈cycles (fun i j=>nerveEdge C i j∧i<j) ∧ nQ C z=x.val := by
  obtain ⟨z,hz,hq⟩:=nerve_class_surj C x
  have hSym : ∀ i j,nerveEdge C i j→nerveEdge C j i := by
    rintro i j ⟨v,hi,hj⟩
    exact ⟨v,hj,hi⟩
  exact ⟨orient z,orientation_cycle hSym z hz,(nerve_orientation_rep C z hz.1).trans hq⟩

end Dowker

#print axioms Dowker.graph_class_surj
#print axioms Dowker.nerve_class_surj
#print axioms Dowker.graph_class_eq_iff
#print axioms Dowker.nerve_class_eq_iff
#print axioms Dowker.canonical_graph_rep
#print axioms Dowker.canonical_nerve_rep
