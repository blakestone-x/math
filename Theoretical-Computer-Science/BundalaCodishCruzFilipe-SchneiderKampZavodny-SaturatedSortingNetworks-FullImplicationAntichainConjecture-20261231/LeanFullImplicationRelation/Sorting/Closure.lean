import Sorting.NoDiamond
namespace Sorting
variable {I : Type*} [DecidableEq I]

def closed (L : Layer I) (U : Set I) : Prop := ∀ i∈U,L.mate i∈U

theorem closed_block (L : Layer I) (U : Set I) (hc : closed L U) {i a : I}
    (hi : i∈U) (ha : a∈L.block i) : a∈U := by
  rcases (L.mem_block i a).1 ha with rfl|rfl
  · exact hi
  · exact hc i hi

theorem closed_block_iff (L : Layer I) (U : Set I) (hc : closed L U) {i a : I}
    (ha : a∈L.block i) : a∈U ↔ i∈U := by
  have hh := L.block_same ha
  have hi : i∈L.block a := by rw [hh]; exact (L.mem_block i i).2 (Or.inl rfl)
  exact ⟨fun h => closed_block L U hc h hi,fun h => closed_block L U hc h ha⟩

omit [DecidableEq I] in
theorem closed_compl (L : Layer I) (U : Set I) (hc : closed L U) : closed L Uᶜ := by
  intro i hi hm
  exact hi (by simpa [L.inv i] using hc (L.mate i) hm)

theorem strict_closed (F S : Layer I) (hn : noRepeat F S) (U : Set I)
    (hF : closed F U) (hS : closed S U) {i j : I} (h : strict F S i j) :
    i∈U ↔ j∈U := by
  have hh := (complete_local_rule F S hn i j h.1).1 h.2
  rcases hh with hs|⟨_,⟨_,_,a,ha,b,hb,he⟩|⟨hal,_⟩⟩
  · exact (closed_block_iff S U hS ((S.mem_block i j).2 (Or.inr hs.1.symm))).symm
  · exact ((closed_block_iff S U hS ha).symm.trans
      ((closed_block_iff F U hF ((F.mem_block a b).2 (Or.inr he.1.symm))).symm.trans
        (closed_block_iff S U hS hb)))
  · obtain ⟨b,hb,he⟩ := hal.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
    exact ((closed_block_iff F U hF ((F.mem_block i b).2 (Or.inr he.1.symm))).symm.trans
      (closed_block_iff S U hS hb))

theorem closure_from_implication (F S G T : Layer I) (hnC : noRepeat F S) (hnD : noRepeat G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) (U : Set I)
    (hF : closed F U) (hS : closed S U) : closed G U ∧ closed T U := by
  have hT : closed T U := by
    intro i hi
    by_cases hm : T.mate i=i
    · rwa [hm]
    have he := T.edgeAt_edge i hm
    have hs : strict G T (T.edgeAt i).1 (T.edgeAt i).2 :=
      ⟨he.2.1,fun b => T.run_admissible (G.run b) _ _ he⟩
    have hh := strict_closed F S hnC U hF hS (hincl _ _ hs)
    rcases T.edgeAt_endpoints i with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
    · rw [h₁,h₂] at hh
      exact hh.1 hi
    · rw [h₁,h₂] at hh
      exact hh.2 hi
  refine ⟨?_,hT⟩
  intro i hi
  by_cases hm : G.mate i=i
  · rwa [hm]
  have he := G.edgeAt_edge i hm
  have hs := first_projection_imp G T hnD he
  have hh := strict_closed F S hnC U hF hS (hincl _ _ hs)
  have hlow := closed_block_iff T U hT (T.lowOut_mem (G.edgeAt i).1)
  have hhigh := closed_block_iff T U hT (T.highOut_mem (G.edgeAt i).2)
  have hEq := hlow.symm.trans (hh.trans hhigh)
  rcases G.edgeAt_endpoints i with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
  · rw [h₁,h₂] at hEq
    exact hEq.1 hi
  · rw [h₁,h₂] at hEq
    exact hEq.2 hi

theorem aligned_disjoint (F S : Layer I) (hn : noRepeat F S) {i j : I}
    (ha : aligned F S i j) : j∉S.block i := by
  intro h
  have hh := S.block_same h
  obtain ⟨b,hb,he⟩ := ha.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
  rw [hh,S.mem_block] at hb
  have hm : b=S.mate i := hb.resolve_left he.2.1.symm
  exact hn i (he.1.symm ▸ Ne.symm he.2.1) (hm.symm.trans he.1.symm)

def diamond (S : Layer I) (i j : I) : Set I := S.block i∪S.block j

theorem diamond_closed_second (S : Layer I) (i j : I) : closed S (diamond S i j) := by
  intro a h
  rcases h with h|h
  · left
    rw [← S.block_same h]
    exact (S.mem_block a _).2 (Or.inr rfl)
  · right
    rw [← S.block_same h]
    exact (S.mem_block a _).2 (Or.inr rfl)

theorem diamond_closed_first (F S : Layer I) {i j : I} (ha : aligned F S i j) :
    closed F (diamond S i j) := by
  intro a h
  rcases h with hi|hj
  · obtain ⟨b,hb,he⟩ := ha.2.2 a hi
    exact Or.inr (he.1.symm ▸ hb)
  · obtain ⟨b,hb,he⟩ := aligned_dest F S i j ha a hj
    exact Or.inl ((F.edge_mate b a he).symm ▸ hb)

theorem diamond_fully_paired (F S : Layer I) {i j : I} (ha : aligned F S i j)
    {a : I} (hm : a∈diamond S i j) : F.mate a≠a ∧ S.mate a≠a := by
  rcases hm with hi|hj
  · obtain ⟨b,_,he⟩ := ha.2.2 a hi
    refine ⟨by rw [he.1]; exact he.2.1.symm,?_⟩
    rcases (S.mem_block i a).1 hi with h|h
    · rw [h];exact ha.1
    · rw [h,S.inv];exact Ne.symm ha.1
  · obtain ⟨b,_,he⟩ := aligned_dest F S i j ha a hj
    refine ⟨by rw [F.edge_mate b a he];exact he.2.1,?_⟩
    rcases (S.mem_block j a).1 hj with h|h
    · rw [h];exact ha.2.1
    · rw [h,S.inv];exact Ne.symm ha.2.1
end Sorting

#print axioms Sorting.closed
#print axioms Sorting.closed_block
#print axioms Sorting.closed_block_iff
#print axioms Sorting.closed_compl
#print axioms Sorting.strict_closed
#print axioms Sorting.closure_from_implication
#print axioms Sorting.aligned_disjoint
#print axioms Sorting.diamond
#print axioms Sorting.diamond_closed_second
#print axioms Sorting.diamond_closed_first
#print axioms Sorting.diamond_fully_paired
