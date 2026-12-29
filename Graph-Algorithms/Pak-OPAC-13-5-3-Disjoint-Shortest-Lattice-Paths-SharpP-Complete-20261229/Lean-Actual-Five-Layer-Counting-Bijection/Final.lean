import Translation
namespace Pak
open Step
theorem positive_move_z (p:Point) (s:Step) (hs:Positive s):pz p≤pz (move p s) := by
  rcases hs with rfl|rfl|rfl <;> simp [move,px,py,pz]
theorem positive_endpoint_z (p:Point) (l:List Step) (h:∀ s∈l,Positive s):
    pz p≤pz (endpoint p l) := by
  induction l generalizing p with
  | nil=>rfl
  | cons s l ih=>
    exact (positive_move_z p s (h s (by simp))).trans
      (ih (move p s) (fun a ha=>h a (List.mem_cons_of_mem _ ha)))
theorem positive_vertices_z (p:Point) (l:List Step) (h:∀ s∈l,Positive s)
    (q:Point) (hq:q∈vertices p l):pz p≤pz q ∧ pz q≤pz (endpoint p l) := by
  induction l generalizing p with
  | nil=>simp [vertices] at hq; subst q; exact ⟨le_rfl,le_rfl⟩
  | cons s l ih=>
    have hp:=positive_move_z p s (h s (by simp))
    have ht:∀ s∈l,Positive s:=fun a ha=>h a (List.mem_cons_of_mem _ ha)
    rcases List.mem_cons.mp hq with rfl|he
    · exact ⟨le_rfl,hp.trans (positive_endpoint_z _ _ ht)⟩
    · have hh:=ih (move p s) ht he
      exact ⟨hp.trans hh.1,hh.2⟩
variable {H V:Type*} [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V] (L:Layout H V)
omit [DecidableEq H] [DecidableEq V] in theorem positive_collection_five_layers (c:PairId L→List Step) (hc:PositiveCollection L c) (p:PairId L)
    (q:Point) (hq:q∈vertices (shiftedStart L p) (c p)) :
    PosPt q ∧ 1≤pz q ∧ pz q≤5 := by
  have hshort:=(hc.1 p).1
  obtain ⟨hx,hy,hz⟩:=shifted_endpoint_monotone L p
  have hpos:=shortest_monotone _ _ _ hshort hx hy hz
  obtain ⟨hlo,hhi⟩:=positive_vertices_z _ _ hpos q hq
  rw [hshort.1] at hhi
  have hend:=shifted_five_levels L p
  exact ⟨(hc.1 p).2 q hq,by omega,by omega⟩
omit [DecidableEq H] [DecidableEq V] in theorem nonempty_paths (c:PairId L→List Step) (hc:PositiveCollection L c) (p:PairId L):
    0<(c p).length := by
  by_contra! hn
  have hlen:(c p).length=0:=by omega
  have hnil:=List.length_eq_zero_iff.mp hlen
  have he:shiftedStart L p=shiftedFinish L p:=by
    have h:=(hc.1 p).1.1
    rw [hnil] at h
    exact h
  exact pair_start_ne_finish L p (shift_injective _ _ _ he)
theorem parsimonious_five_layer_lattice :
    Nat.card {S:Finset (H⊕V)//IndependentSet L S}=
      Nat.card {c:PairId L→List Step//PositiveCollection L c} ∧
    Function.Injective (fun p:PairId L × Bool=>if p.2 then shiftedFinish L p.1 else shiftedStart L p.1) ∧
    (∀ c:PairId L→List Step,PositiveCollection L c→∀ p,
      0<(c p).length ∧ ∀ q∈vertices (shiftedStart L p) (c p),PosPt q ∧ 1≤pz q ∧ pz q≤5) := by
  exact ⟨positiveCountEquality L,shifted_all_terminals_distinct L,
    fun c hc p=>⟨nonempty_paths L c hc p,fun q hq=>positive_collection_five_layers L c hc p q hq⟩⟩
end Pak

#print axioms Pak.positive_move_z
#print axioms Pak.positive_endpoint_z
#print axioms Pak.positive_vertices_z
#print axioms Pak.positive_collection_five_layers
#print axioms Pak.nonempty_paths
#print axioms Pak.parsimonious_five_layer_lattice
