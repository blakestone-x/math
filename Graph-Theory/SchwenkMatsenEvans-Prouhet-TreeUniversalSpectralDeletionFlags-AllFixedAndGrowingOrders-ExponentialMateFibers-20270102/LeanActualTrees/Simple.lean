import GraphOutput
import Mathlib.Combinatorics.SimpleGraph.Basic

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def GraphWellFormed {V:Type*} (g:RootedGraph V) : Prop := Symmetric g.adj ∧ (∀v,¬g.adj v v)

theorem shapeWellFormed (t:Shape) : GraphWellFormed (shapeGraph t) :=
  ⟨adj_symm t,adj_irrefl t⟩

theorem pullWellFormed {V W:Type*} (e:V≃W) {g:RootedGraph W} (h:GraphWellFormed g) :
    GraphWellFormed (pullGraph e g) := ⟨fun _ _ hA=>h.1 hA,fun v=>h.2 (e v)⟩

theorem sumAdj_symm {V W:Type*} {A:V→V→Prop} {B:W→W→Prop}
    (ha:Symmetric A) (hb:Symmetric B) : Symmetric (sumAdj A B) := by
  intro u v h
  cases u <;> cases v
  · exact ha h
  · exact h
  · exact h
  · exact hb h

theorem sumAdj_irrefl {V W:Type*} {A:V→V→Prop} {B:W→W→Prop}
    (ha:(∀v,¬A v v)) (hb:(∀v,¬B v v)) : (∀v,¬sumAdj A B v v) := by
  intro u
  cases u
  · exact ha _
  · exact hb _

theorem forestAdj_wellFormed {V:ℕ→Type*} (g:∀i,RootedGraph (V i))
    (h:∀i,GraphWellFormed (g i)) (n:ℕ) :
    Symmetric (forestAdj g n) ∧ (∀v,¬forestAdj g n v v) := by
  induction n with
  | zero=>exact ⟨fun a _=>PEmpty.elim a,fun a=>PEmpty.elim a⟩
  | succ n ih=>exact ⟨sumAdj_symm ih.1 (h n).1,sumAdj_irrefl ih.2 (h n).2⟩

theorem rootedForest_wellFormed {V:ℕ→Type*} (g:∀i,RootedGraph (V i))
    (h:∀i,GraphWellFormed (g i)) (n:ℕ) : GraphWellFormed (forestRooted g n) := by
  have hh:=forestAdj_wellFormed g h n
  constructor
  · intro u v huv
    cases u <;> cases v
    · exact huv
    · exact huv
    · exact huv
    · exact hh.1 huv
  · intro u
    cases u
    · exact id
    · exact hh.2 _

theorem mixedGraph_wellFormed (M s i:ℕ) : GraphWellFormed (mixedGraph M s i) := by
  unfold mixedGraph
  split
  · exact shapeWellFormed _
  · exact pullWellFormed _ (shapeWellFormed _)

theorem parityGraph_wellFormed (M:ℕ) (ε:Bool) : GraphWellFormed (parityGraph M ε) := by
  apply rootedForest_wellFormed
  intro i
  apply rootedForest_wellFormed
  exact mixedGraph_wellFormed M _

def actualParitySimpleGraph (M:ℕ) (ε:Bool) : SimpleGraph (fullVertexType (Vertex L0) M ε) :=
  ⟨(parityGraph M ε).adj,(parityGraph_wellFormed M ε).1,⟨(parityGraph_wellFormed M ε).2⟩⟩


#print axioms shapeWellFormed
#print axioms pullWellFormed
#print axioms sumAdj_symm
#print axioms sumAdj_irrefl
#print axioms forestAdj_wellFormed
#print axioms rootedForest_wellFormed
#print axioms mixedGraph_wellFormed
#print axioms parityGraph_wellFormed
#print axioms actualParitySimpleGraph

end
end TreeGraphBridge
