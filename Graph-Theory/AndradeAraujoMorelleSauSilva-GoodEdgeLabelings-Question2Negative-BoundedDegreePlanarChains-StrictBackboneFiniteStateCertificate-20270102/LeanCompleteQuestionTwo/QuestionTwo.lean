import DegreeAttainment
namespace GelLower

theorem gadget_loopless (v : Fin 8) : ¬gadget v v := by fin_cases v <;> decide

theorem chain_loopless (M : Nat) (a : ChainVertex M) : ¬chainGraph M a a := by
  rintro ⟨i,x,y,h,ha,hb⟩
  have he : x=y := gadgetEmbedding_injective M i (ha.symm.trans hb)
  subst y
  exact gadget_loopless x h

/-- Literal negative bounded-degree labeling theorem: a finite simple graph of
    degree at most seven, admitting a good real labeling, but all good labelings
    require more than any prescribed K distinct labels. -/
theorem degree_seven_unbounded_labels (K : Nat) :
    ∃ M : Nat, 0<M ∧
      (∀ a:ChainVertex M,¬chainGraph M a a) ∧
      (∀ a:ChainVertex M,chainDegree M a≤7) ∧
      (∃ l : ChainVertex M→ChainVertex M→ℝ,(∀ a b,l a b=l b a) ∧ Good (chainGraph M) l) ∧
      (∀ l : ChainVertex M→ChainVertex M→ℝ,(∀ a b,l a b=l b a)→Good (chainGraph M) l→K<(chainLabelSet M l).card) := by
  let M:=K+1
  have hM:0<M := by omega
  refine ⟨M,hM,chain_loopless M,chain_degree_bound M hM,chain_admits_good M hM,?_⟩
  intro l hl hg
  have h:=chain_label_count M hM l hl hg
  have hk : K<M+2 := by dsimp [M]; omega
  exact hk.trans_le h

end GelLower

#print axioms GelLower.gadget_loopless
#print axioms GelLower.chain_loopless
#print axioms GelLower.degree_seven_unbounded_labels
