import Prune
namespace PerfectOrder
open Finset
variable {V:Type*} [DecidableEq V]
noncomputable def stableSizes (G:SimpleGraph V) (S:Finset V) : Finset ℕ := by
  classical
  exact (S.powerset.filter (stable G)).image card
omit [DecidableEq V] in theorem mem_stableSizes (G:SimpleGraph V) (S:Finset V) (k:ℕ) :
    k∈stableSizes G S↔∃ A⊆S,stable G A∧A.card=k := by
  classical
  simp [stableSizes,and_assoc]
omit [DecidableEq V] in theorem stableSizes_nonempty (G:SimpleGraph V) (S:Finset V) : (stableSizes G S).Nonempty := by
  refine ⟨0,(mem_stableSizes G S 0).mpr ⟨∅,empty_subset _,?_,rfl⟩⟩
  simp [stable]
noncomputable def stableValue (G:SimpleGraph V) (S:Finset V) : ℕ :=
  (stableSizes G S).max' (stableSizes_nonempty G S)
omit [DecidableEq V] in theorem stableValue_attained (G:SimpleGraph V) (S:Finset V) :
    ∃ A⊆S,stable G A∧A.card=stableValue G S :=
  (mem_stableSizes G S _).mp (max'_mem _ _)
omit [DecidableEq V] in theorem stableValue_upper (G:SimpleGraph V) (A S:Finset V) (hAS:A⊆S) (hA:stable G A) :
    A.card≤stableValue G S :=
  le_max' _ _ ((mem_stableSizes G S _).mpr ⟨A,hAS,hA,rfl⟩)
omit [DecidableEq V] in theorem stableValue_mono (G:SimpleGraph V) : Monotone (stableValue G) := by
  intro A S hAS
  obtain ⟨B,hBA,hB,hcard⟩:=stableValue_attained G A
  rw [←hcard]
  exact stableValue_upper G B S (hBA.trans hAS) hB
theorem stable_prune_exact (G:SimpleGraph V) (l:List V) (S:Finset V) (hlist:∀ v∈S,v∈l) :
    stable G (prune (stableValue G) l S) ∧
    (prune (stableValue G) l S).card=stableValue G S ∧
    prune (stableValue G) l S⊆S :=
  prune_optimum _ (stableValue_mono G) (stable G) (stableValue_attained G) (stableValue_upper G) l S hlist
end PerfectOrder

#print axioms PerfectOrder.stableSizes
#print axioms PerfectOrder.mem_stableSizes
#print axioms PerfectOrder.stableSizes_nonempty
#print axioms PerfectOrder.stableValue
#print axioms PerfectOrder.stableValue_attained
#print axioms PerfectOrder.stableValue_upper
#print axioms PerfectOrder.stableValue_mono
#print axioms PerfectOrder.stable_prune_exact
