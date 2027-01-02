import Chain
namespace GelLower

theorem backbone_edge_exists (M : ℕ) (hM : 0<M) (j : Fin (M+2)) :
    chainGraph M (Sum.inl ⟨j.val,by omega⟩) (Sum.inl ⟨j.val+1,by omega⟩) := by
  by_cases hj:j.val<M
  · refine ⟨⟨j.val,hj⟩,4,0,by decide,?_,?_⟩ <;> simp [gadgetEmbedding]
  · let i : Fin M:=⟨M-1,by omega⟩
    by_cases he:j.val=M
    · refine ⟨i,0,6,by decide,?_,?_⟩ <;> simp [gadgetEmbedding,i] <;> omega
    · have he':j.val=M+1 := by omega
      refine ⟨i,6,7,by decide,?_,?_⟩ <;> simp [gadgetEmbedding,i] <;> omega

noncomputable def chainLabelSet (M : ℕ) (l : ChainVertex M→ChainVertex M→ℝ) : Finset ℝ := by
  classical
  exact (Finset.univ.filter (fun e : ChainVertex M×ChainVertex M=>chainGraph M e.1 e.2)).image
    (fun e=>l e.1 e.2)

theorem chain_label_count (M : ℕ) (hM : 0<M) (l : ChainVertex M→ChainVertex M→ℝ)
    (hl : ∀ a b,l a b=l b a) (hg : Good (chainGraph M) l) :
    M+2≤(chainLabelSet M l).card := by
  classical
  let f : Fin (M+2)→ℝ:=fun j=>backboneLabel M l j.val
  have hinj : Function.Injective f := chain_at_least_labels M hM l hl hg
  have hsubset : (Finset.univ.image f)⊆chainLabelSet M l := by
    intro x hx
    obtain ⟨j,_,rfl⟩:=Finset.mem_image.mp hx
    unfold chainLabelSet
    apply Finset.mem_image.mpr
    refine ⟨(Sum.inl ⟨j.val,by omega⟩,Sum.inl ⟨j.val+1,by omega⟩),?_,?_⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,backbone_edge_exists M hM j⟩
    · simp [f,backboneLabel]
  have hc := Finset.card_le_card hsubset
  rw [Finset.card_image_of_injective _ hinj,Finset.card_univ,Fintype.card_fin] at hc
  exact hc

end GelLower

#print axioms GelLower.backbone_edge_exists
#print axioms GelLower.chainLabelSet
#print axioms GelLower.chain_label_count
