import SetCount
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

theorem ambient_context_set_counts (c:RootContext.{0}) (M j:ℕ) (hj:j<M)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    graphSetHist (c.fill (parityGraph M true)) j z=
      graphSetHist (c.fill (parityGraph M false)) j z := by
  have h:=graphProfileEq_set (arbitrary_context_parity_counts (L:=Fin j) c M) (univ:Finset (Fin j))
    (by simpa using hj) z
  simpa using h

theorem histogram_pushforward {A B G H:Type*} (X:Finset A) (Y:Finset B) (p:A→G) (q:B→G) (F:G→H)
    (he:∀z:G,(X.filter (fun a=>p a=z)).card=(Y.filter (fun a=>q a=z)).card) (w:H) :
    (X.filter (fun a=>F (p a)=w)).card=(Y.filter (fun a=>F (q a)=w)).card := by
  let Z:Finset G := (X.image p∪Y.image q).filter (fun z=>F z=w)
  let X':Finset A:=X.filter (fun a=>F (p a)=w)
  let Y':Finset B:=Y.filter (fun a=>F (q a)=w)
  have hx:∀a∈X',p a∈Z:=by
    intro a ha
    obtain ⟨ha,hw⟩:=mem_filter.mp ha
    exact mem_filter.mpr ⟨mem_union_left _ (mem_image_of_mem p ha),hw⟩
  have hy:∀a∈Y',q a∈Z:=by
    intro a ha
    obtain ⟨ha,hw⟩:=mem_filter.mp ha
    exact mem_filter.mpr ⟨mem_union_right _ (mem_image_of_mem q ha),hw⟩
  change X'.card=Y'.card
  rw [Finset.card_eq_sum_card_fiberwise hx,Finset.card_eq_sum_card_fiberwise hy]
  apply Finset.sum_congr rfl
  intro z hz
  have hF: F z=w:=(mem_filter.mp hz).2
  have h0:X'.filter (fun a=>p a=z)=X.filter (fun a=>p a=z) := by
    ext a
    simp only [X',mem_filter]
    constructor
    · rintro ⟨⟨ha,_⟩,hp⟩; exact ⟨ha,hp⟩
    · rintro ⟨ha,hp⟩; exact ⟨⟨ha,by rw [hp,hF]⟩,hp⟩
  have h1:Y'.filter (fun a=>q a=z)=Y.filter (fun a=>q a=z) := by
    ext a
    simp only [Y',mem_filter]
    constructor
    · rintro ⟨⟨ha,_⟩,hp⟩; exact ⟨ha,hp⟩
    · rintro ⟨ha,hp⟩; exact ⟨⟨ha,by rw [hp,hF]⟩,hp⟩
  rw [h0,h1,he z]

def graphSetDetHist {V:Type*} [Fintype V] (g:RootedGraph V) (j:ℕ) (z:DegreePoly) : ℕ :=
  ((univ:Finset (Finset V)).filter (fun S=>S.card=j ∧ (graphSetOutput g S).2.1=z)).card

theorem graphSetDetHist_preserves {V W:Type*} [Fintype V] [Fintype W] (g:RootedGraph V) (h:RootedGraph W)
    (j:ℕ) (he:∀z:ℤ×DegreePoly×DegreePoly×DegreePoly,graphSetHist g j z=graphSetHist h j z)
    (z:DegreePoly) :
    graphSetDetHist g j z=graphSetDetHist h j z := by
  let X:Finset (Finset V):=univ.filter (fun S=>S.card=j ∧ (graphSetOutput g S).2.1=z)
  let Y:Finset (Finset W):=univ.filter (fun S=>S.card=j ∧ (graphSetOutput h S).2.1=z)
  let Z:Finset (ℤ×DegreePoly×DegreePoly×DegreePoly):=
    ((X.image (graphSetOutput g))∪(Y.image (graphSetOutput h))).filter (fun w=>w.2.1=z)
  have hx:∀a∈X,graphSetOutput g a∈Z:=by
    intro a ha
    exact mem_filter.mpr ⟨mem_union_left _ (mem_image_of_mem _ ha),(mem_filter.mp ha).2.2⟩
  have hy:∀a∈Y,graphSetOutput h a∈Z:=by
    intro a ha
    exact mem_filter.mpr ⟨mem_union_right _ (mem_image_of_mem _ ha),(mem_filter.mp ha).2.2⟩
  change X.card=Y.card
  rw [Finset.card_eq_sum_card_fiberwise hx,Finset.card_eq_sum_card_fiberwise hy]
  apply Finset.sum_congr rfl
  intro w hw
  have hz:w.2.1=z:=(mem_filter.mp hw).2
  have h0:(X.filter (fun a=>graphSetOutput g a=w)).card=graphSetHist g j w := by
    unfold graphSetHist
    congr 1
    ext a
    simp only [X,mem_filter,mem_univ,true_and]
    constructor
    · rintro ⟨⟨ha,_⟩,hw⟩; exact ⟨ha,hw⟩
    · rintro ⟨ha,hw⟩; exact ⟨⟨ha,by rw [hw,hz]⟩,hw⟩
  have h1:(Y.filter (fun a=>graphSetOutput h a=w)).card=graphSetHist h j w := by
    unfold graphSetHist
    congr 1
    ext a
    simp only [Y,mem_filter,mem_univ,true_and]
    constructor
    · rintro ⟨⟨ha,_⟩,hw⟩; exact ⟨ha,hw⟩
    · rintro ⟨ha,hw⟩; exact ⟨⟨ha,by rw [hw,hz]⟩,hw⟩
  rw [h0,h1,he]

theorem ambient_context_actual_deletion_flags (c:RootContext.{0}) (M j:ℕ) (hj:j<M)
    (z:DegreePoly) :
    graphSetDetHist (c.fill (parityGraph M true)) j z=
      graphSetDetHist (c.fill (parityGraph M false)) j z :=
  graphSetDetHist_preserves _ _ j (ambient_context_set_counts c M j hj) z

#print axioms ambient_context_set_counts
#print axioms histogram_pushforward
#print axioms graphSetDetHist_preserves
#print axioms ambient_context_actual_deletion_flags

end
end TreeGraphBridge
