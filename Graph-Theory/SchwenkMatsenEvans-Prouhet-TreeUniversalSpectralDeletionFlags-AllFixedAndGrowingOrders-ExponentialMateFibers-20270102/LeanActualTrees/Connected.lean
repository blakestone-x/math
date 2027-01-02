import Simple
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Logic.Relation

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
open Relation
noncomputable section
attribute [local instance] Classical.propDecidable

def RootConnected {V:Type*} (g:RootedGraph V) : Prop :=
  ∀v, ReflTransGen g.adj v g.root

theorem shape_connected (t:Shape) : RootConnected (shapeGraph t) := by
  induction t with
  | leaf=>intro v; cases v; exact ReflTransGen.refl
  | node l r hl hr=>
    intro v
    cases v with
    | inl u=>cases u; exact ReflTransGen.refl
    | inr v=>
      cases v with
      | inl i=>
        exact (ReflTransGen.lift (fun x:Vertex l=>(Sum.inr (Sum.inl x):Vertex (.node l r)))
          (fun _ _ h=>h) (hl i)).tail rfl
      | inr i=>
        exact (ReflTransGen.lift (fun x:Vertex r=>(Sum.inr (Sum.inr x):Vertex (.node l r)))
          (fun _ _ h=>h) (hr i)).tail rfl

theorem pull_connected {V W:Type*} (e:V≃W) {g:RootedGraph W} (h:RootConnected g) :
    RootConnected (pullGraph e g) := by
  intro v
  have hh := ReflTransGen.lift e.symm (p:=(pullGraph e g).adj)
    (fun a b hab=>by simpa [pullGraph] using hab) (h (e v))
  simpa [pullGraph] using hh

theorem forest_reach_root {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) (h:∀i,RootConnected (g i))
    (n:ℕ) (v:vertexUnion V n) :
    ∃w,forestRoots g n w ∧ ReflTransGen (forestAdj g n) v w := by
  induction n with
  | zero=>exact PEmpty.elim v
  | succ n ih=>
    cases v with
    | inl v=>
      obtain ⟨w,hw,hr⟩:=ih v
      exact ⟨.inl w,hw,ReflTransGen.lift Sum.inl (fun _ _ h=>h) hr⟩
    | inr v=>
      exact ⟨.inr (g n).root,rfl,ReflTransGen.lift Sum.inr (fun _ _ ha=>ha) (h n v)⟩

theorem rootedForest_connected {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) (h:∀i,RootConnected (g i)) (n:ℕ) :
    RootConnected (forestRooted g n) := by
  intro v
  cases v with
  | inl u=>cases u; exact ReflTransGen.refl
  | inr v=>
    obtain ⟨w,hw,hr⟩:=forest_reach_root g h n v
    exact (ReflTransGen.lift Sum.inr (fun _ _ ha=>ha) hr).tail hw

theorem mixedGraph_connected (M s i:ℕ) : RootConnected (mixedGraph M s i) := by
  unfold mixedGraph
  split
  · exact shape_connected _
  · exact pull_connected _ (shape_connected _)

theorem parityGraph_connected (M:ℕ) (ε:Bool) : RootConnected (parityGraph M ε) := by
  apply rootedForest_connected
  intro i
  apply rootedForest_connected
  exact mixedGraph_connected M _

theorem actualParitySimpleGraph_connected (M:ℕ) (ε:Bool) :
    (actualParitySimpleGraph M ε).Connected := by
  let G:=actualParitySimpleGraph M ε
  have h:=parityGraph_connected M ε
  change G.Connected
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨(parityGraph M ε).root,?_⟩
  intro v
  exact ((G.reachable_iff_reflTransGen _ _).2 (h v)).symm

#print axioms shape_connected
#print axioms pull_connected
#print axioms forest_reach_root
#print axioms rootedForest_connected
#print axioms mixedGraph_connected
#print axioms parityGraph_connected
#print axioms actualParitySimpleGraph_connected

end
end TreeGraphBridge
