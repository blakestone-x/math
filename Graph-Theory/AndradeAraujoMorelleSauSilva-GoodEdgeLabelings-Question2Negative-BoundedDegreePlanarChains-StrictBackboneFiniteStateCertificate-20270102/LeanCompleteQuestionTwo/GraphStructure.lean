import GraphEventEmbedding
namespace GelLower

def cCandidate (M j : ℕ) : ChainVertex M := Sum.inl ⟨j%(M+3),Nat.mod_lt _ (by omega)⟩

def pCandidate (M j : ℕ) (hM : 0<M) (t : Fin 4) : ChainVertex M :=
  Sum.inr (⟨j%M,Nat.mod_lt _ hM⟩,t)

def neighborsList (M : ℕ) (hM : 0<M) : ChainVertex M→List (ChainVertex M)
  | Sum.inl j=>[cCandidate M (j.val-1),cCandidate M (j.val+1),
      pCandidate M j.val hM 0,pCandidate M (j.val-2) hM 0,pCandidate M (j.val-3) hM 1,
      pCandidate M (j.val-1) hM 2,pCandidate M (j.val-1) hM 3]
  | Sum.inr (i,t)=>
      match t.val with
      | 0=>[cCandidate M i.val,cCandidate M (i.val+2),Sum.inr (i,1)]
      | 1=>[Sum.inr (i,0),cCandidate M (i.val+3),Sum.inr (i,2),Sum.inr (i,3)]
      | _=>[cCandidate M (i.val+1),Sum.inr (i,1)]

theorem neighborList_length (M : ℕ) (hM : 0<M) (a : ChainVertex M) :
    (neighborsList M hM a).length≤7 := by
  cases a with
  | inl j=>norm_num [neighborsList]
  | inr a=>rcases a with ⟨i,t⟩; fin_cases t <;> norm_num [neighborsList]

theorem gadget_neighbor_list (M : ℕ) (hM : 0<M) (i : Fin M) (x y : Fin 8) (h:gadget x y) :
    gadgetEmbedding M i y∈neighborsList M hM (gadgetEmbedding M i x) := by
  fin_cases x <;> fin_cases y <;> simp [gadget,gadgetEdges] at h
  all_goals
    simp (disch:=omega) [neighborsList,gadgetEmbedding,cCandidate,pCandidate,Nat.mod_eq_of_lt]


theorem chain_neighbor_list (M : ℕ) (hM : 0<M) (a b : ChainVertex M) (h:chainGraph M a b) :
    b∈neighborsList M hM a := by
  obtain ⟨i,x,y,h,rfl,rfl⟩:=h
  exact gadget_neighbor_list M hM i x y h

noncomputable def chainDegree (M : ℕ) (a : ChainVertex M) : ℕ := by
  classical
  exact (Finset.univ.filter (chainGraph M a)).card

theorem chain_degree_bound (M : ℕ) (hM : 0<M) (a : ChainVertex M) : chainDegree M a≤7 := by
  classical
  have hs : Finset.univ.filter (chainGraph M a)⊆(neighborsList M hM a).toFinset := by
    intro b hb
    exact List.mem_toFinset.mpr (chain_neighbor_list M hM a b (Finset.mem_filter.mp hb).2)
  have hlen : (neighborsList M hM a).toFinset.card≤(neighborsList M hM a).length := List.toFinset_card_le _
  exact (Finset.card_le_card hs).trans (hlen.trans (neighborList_length M hM a))

def gadgetBag (M : ℕ) (i : Fin M) : Finset (ChainVertex M) :=
  Finset.univ.image (gadgetEmbedding M i)

theorem gadgetBag_card (M : ℕ) (i : Fin M) : (gadgetBag M i).card=8 := by
  unfold gadgetBag
  rw [Finset.card_image_of_injective _ (gadgetEmbedding_injective M i),Finset.card_univ,Fintype.card_fin]

theorem gadgetBag_backbone (M : ℕ) (i : Fin M) (j : Fin (M+3)) :
    Sum.inl j∈gadgetBag M i ↔ (i.val ≤ j.val ∧ j.val ≤ i.val+3) := by
  constructor
  · intro h
    obtain ⟨x,_,hx⟩:=Finset.mem_image.mp h
    fin_cases x <;> simp [gadgetEmbedding,Fin.ext_iff] at hx <;> omega
  · rintro ⟨h1,h2⟩
    have h : j.val=i.val ∨ j.val=i.val+1 ∨ j.val=i.val+2 ∨ j.val=i.val+3 := by omega
    rcases h with h|h|h|h
    · exact Finset.mem_image.mpr ⟨4,Finset.mem_univ _,by simp [gadgetEmbedding,Fin.ext_iff,h]⟩
    · exact Finset.mem_image.mpr ⟨0,Finset.mem_univ _,by simp [gadgetEmbedding,Fin.ext_iff,h]⟩
    · exact Finset.mem_image.mpr ⟨6,Finset.mem_univ _,by simp [gadgetEmbedding,Fin.ext_iff,h]⟩
    · exact Finset.mem_image.mpr ⟨7,Finset.mem_univ _,by simp [gadgetEmbedding,Fin.ext_iff,h]⟩

theorem gadgetBag_private (M : ℕ) (i j : Fin M) (t : Fin 4) :
    Sum.inr (j,t)∈gadgetBag M i ↔ i=j := by
  constructor
  · intro h
    obtain ⟨x,_,hx⟩:=Finset.mem_image.mp h
    fin_cases x <;> simp [gadgetEmbedding] at hx <;> exact hx.1
  · intro h
    subst j
    fin_cases t
    · exact Finset.mem_image.mpr ⟨5,Finset.mem_univ _,rfl⟩
    · exact Finset.mem_image.mpr ⟨1,Finset.mem_univ _,rfl⟩
    · exact Finset.mem_image.mpr ⟨2,Finset.mem_univ _,rfl⟩
    · exact Finset.mem_image.mpr ⟨3,Finset.mem_univ _,rfl⟩

theorem gadgetBag_cover (M : ℕ) (hM:0<M) (a : ChainVertex M) :
    ∃ i:Fin M,a∈gadgetBag M i := by
  cases a with
  | inl j=>
      let i : Fin M:=⟨min j.val (M-1),by omega⟩
      refine ⟨i,(gadgetBag_backbone M i j).mpr ?_⟩
      by_cases h:j.val≤M-1
      · simp [i,min_eq_left h]
      · have hh:M-1≤j.val := by omega
        simp [i,min_eq_right hh]; omega
  | inr a=>rcases a with ⟨i,t⟩; exact ⟨i,(gadgetBag_private M i i t).mpr rfl⟩

theorem gadgetBag_edge (M : ℕ) (a b : ChainVertex M) (h:chainGraph M a b) :
    ∃ i:Fin M,a∈gadgetBag M i ∧ b∈gadgetBag M i := by
  obtain ⟨i,x,y,h,rfl,rfl⟩:=h
  exact ⟨i,Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩,Finset.mem_image.mpr ⟨y,Finset.mem_univ _,rfl⟩⟩

theorem gadgetBag_interval (M : ℕ) (i j k : Fin M) (a : ChainVertex M)
    (hij:i≤j) (hjk:j≤k) (hi:a∈gadgetBag M i) (hk:a∈gadgetBag M k) :
    a∈gadgetBag M j := by
  cases a with
  | inl a=>
      rw [gadgetBag_backbone] at hi hk ⊢
      omega
  | inr a=>
      rcases a with ⟨v,t⟩
      rw [gadgetBag_private] at hi hk ⊢
      exact le_antisymm (hjk.trans_eq hk) (hi.symm.le.trans hij)

/-- Literal width-seven path decomposition, with all bag axioms. -/
theorem chain_path_decomposition (M : ℕ) (hM : 0<M) :
    (∀ i:Fin M,(gadgetBag M i).card=8) ∧
    (∀ a,∃ i:Fin M,a∈gadgetBag M i) ∧
    (∀ a b,chainGraph M a b→∃ i:Fin M,a∈gadgetBag M i ∧ b∈gadgetBag M i) ∧
    (∀ i j k:Fin M,∀ a,i≤j→j≤k→a∈gadgetBag M i→a∈gadgetBag M k→a∈gadgetBag M j) :=
  ⟨gadgetBag_card M,gadgetBag_cover M hM,gadgetBag_edge M,gadgetBag_interval M⟩

end GelLower

#print axioms GelLower.cCandidate
#print axioms GelLower.pCandidate
#print axioms GelLower.neighborsList
#print axioms GelLower.neighborList_length
#print axioms GelLower.gadget_neighbor_list
#print axioms GelLower.chain_neighbor_list
#print axioms GelLower.chainDegree
#print axioms GelLower.chain_degree_bound
#print axioms GelLower.gadgetBag
#print axioms GelLower.gadgetBag_card
#print axioms GelLower.gadgetBag_backbone
#print axioms GelLower.gadgetBag_private
#print axioms GelLower.gadgetBag_cover
#print axioms GelLower.gadgetBag_edge
#print axioms GelLower.gadgetBag_interval
#print axioms GelLower.chain_path_decomposition
