import Acyclic
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
def trace (H : Finset (Finset V)) (R : Finset V) : Finset (Finset V) := H.image (fun e=>e∩R)
omit [Fintype V] in
theorem trace_trans_iff (H : Finset (Finset V)) (R T : Finset V) (hT : T⊆R) :
    Trans (trace H R) T ↔ Trans H T := by
  constructor
  · intro h e he
    obtain ⟨v,hv,hve⟩ := h (e∩R) (Finset.mem_image.mpr ⟨e,he,rfl⟩)
    exact ⟨v,hv,(Finset.mem_inter.mp hve).1⟩
  · intro h e he
    obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp he
    obtain ⟨v,hv,hvf⟩ := h f hf
    exact ⟨v,hv,Finset.mem_inter.mpr ⟨hvf,hT hv⟩⟩
omit [Fintype V] in
theorem trace_minimal_subset (H : Finset (Finset V)) (R T : Finset V)
    (hT : Minimal (trace H R) T) : T⊆R := by
  intro v hv
  by_contra hn
  apply ((minimal_iff_erase _ _).mp hT).2 v hv
  intro e he
  obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp he
  obtain ⟨x,hx,hxf⟩ := hT.1 (f∩R) (Finset.mem_image.mpr ⟨f,hf,rfl⟩)
  exact ⟨x,Finset.mem_erase.mpr ⟨fun h=>hn (h ▸ (Finset.mem_inter.mp hxf).2),hx⟩,hxf⟩
omit [Fintype V] in
theorem trace_minimal_iff (H : Finset (Finset V)) (R T : Finset V) :
    Minimal (trace H R) T ↔ Minimal H T ∧ T⊆R := by
  constructor
  · intro h
    have hsub := trace_minimal_subset H R T h
    refine ⟨⟨(trace_trans_iff H R T hsub).mp h.1,?_⟩,hsub⟩
    intro S hST hS
    exact h.2 S hST ((trace_trans_iff H R S (hST.1.trans hsub)).mpr hS)
  · rintro ⟨h,hsub⟩
    refine ⟨(trace_trans_iff H R T hsub).mpr h.1,?_⟩
    intro S hST hS
    exact h.2 S hST ((trace_trans_iff H R S (hST.1.trans hsub)).mp hS)
theorem trace_family (H : Finset (Finset V)) (R : Finset V) :
    minFamily (trace H R)=(minFamily H).filter (fun T=>T⊆R) := by
  ext T
  simp [trace_minimal_iff]
omit [Fintype V] in
theorem beta_trace (H : Finset (Finset V)) (hH : Beta H) (R : Finset V) :
    Beta (trace H R) := by
  intro n h
  obtain ⟨v,e,hv,he,hE,hinc⟩ := h
  have hex : ∀ j, ∃ f∈H,f∩R=e j := fun j=>Finset.mem_image.mp (hE j)
  choose f hf hfe using hex
  have hfi : Function.Injective f := by
    intro a b hab
    apply he
    rw [← hfe a,← hfe b,hab]
  have hvR : ∀ i,v i∈R := by
    intro i
    have hh := (hinc i i).mpr (Or.inl rfl)
    rw [← hfe] at hh
    exact (Finset.mem_inter.mp hh).2
  refine hH n ⟨v,f,hv,hfi,hf,?_⟩
  intro i j
  have hh := hinc i j
  rw [← hfe j,Finset.mem_inter] at hh
  simpa [hvR i] using hh
end TransversalRanks
#print axioms TransversalRanks.trace
#print axioms TransversalRanks.trace_trans_iff
#print axioms TransversalRanks.trace_minimal_subset
#print axioms TransversalRanks.trace_minimal_iff
#print axioms TransversalRanks.trace_family
#print axioms TransversalRanks.beta_trace
