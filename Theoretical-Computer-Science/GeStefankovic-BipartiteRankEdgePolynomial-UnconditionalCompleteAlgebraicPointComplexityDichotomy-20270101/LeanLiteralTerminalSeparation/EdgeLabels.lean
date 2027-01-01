import SelectionGraph
namespace GeRank
open scoped BigOperators Matrix Sym2
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]
attribute [local instance] Classical.propDecidable

abbrev Tag (ι E:Type*):=E⊕(E⊕(ι⊕Unit))
abbrev Vertex (ι E:Type*):=ι⊕(E⊕ι)

def tagEdge (u v:E→ι) (s t:ι):Tag ι E→Sym2 (Vertex ι E)
  | Sum.inl e=>s(Sum.inl (u e),Sum.inr (Sum.inl e))
  | Sum.inr (Sum.inl e)=>s(Sum.inl (v e),Sum.inr (Sum.inl e))
  | Sum.inr (Sum.inr (Sum.inl i))=>s(Sum.inl i,Sum.inr (Sum.inr i))
  | Sum.inr (Sum.inr (Sum.inr _))=>s(Sum.inl s,Sum.inl t)

def active (p:Data ι E):Tag ι E→Bool
  | Sum.inl e=>p.1 e
  | Sum.inr (Sum.inl e)=>p.2.1 e
  | Sum.inr (Sum.inr (Sum.inl i))=>p.2.2.1 i
  | Sum.inr (Sum.inr (Sum.inr _))=>p.2.2.2

omit [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E] in
theorem tagEdge_injective (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι):
    Function.Injective (tagEdge u v s t):=by
  intro a b h
  rcases a with a|(a|(a|a)) <;> rcases b with b|(b|(b|b)) <;>
    simp [tagEdge] at h ⊢
  all_goals first
  | exact h.2
  | exact h
  | obtain ⟨h1,rfl⟩:=h; exact (huv _ h1).elim
  | obtain ⟨h1,rfl⟩:=h; exact (huv _ h1.symm).elim

theorem tag_mem (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E) (e:Tag ι E):
    tagEdge u v s t e∈(chosenGraph u v s t p).edgeSet↔active p e=true:=by
  rcases e with e|e
  · rw [tagEdge,SimpleGraph.mem_edgeSet,chosenGraph,adj_stretch_half u v huv]
    simp [active,huv e]
  · rcases e with e|e
    · rw [tagEdge,SimpleGraph.mem_edgeSet,chosenGraph,adj_stretch_half u v huv]
      simp [active,(huv e).symm]
    · rcases e with e|e
      · rw [tagEdge,SimpleGraph.mem_edgeSet,chosenGraph,adj_stretch_leaf]
        simp [active]
      · rw [tagEdge,SimpleGraph.mem_edgeSet,chosenGraph,adj_stretch_row u v _ _ _ s t s t _ hst]
        simp [active,hst,hst.symm]

theorem tag_surj (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E)
    (e:Sym2 (Vertex ι E)) (he:e∈(chosenGraph u v s t p).edgeSet):
    ∃a,active p a=true ∧ tagEdge u v s t a=e:=by
  revert he
  induction e using Sym2.inductionOn with
  | _ i j =>
    rw [SimpleGraph.mem_edgeSet]
    intro h
    cases i with
    | inl i=>
      cases j with
      | inl j=>
        obtain ⟨hb,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩:=(adj_stretch_row u v _ _ _ s t i j _ hst).1 h
        · exact ⟨Sum.inr (Sum.inr (Sum.inr ())),hb,rfl⟩
        · exact ⟨Sum.inr (Sum.inr (Sum.inr ())),hb,Sym2.eq_swap⟩
      | inr j=>
        cases j with
        | inl e=>
          rcases (adj_stretch_half u v huv _ _ _ s t i _ e).1 h with ⟨hl,rfl⟩|⟨hr,rfl⟩
          · exact ⟨Sum.inl e,hl,rfl⟩
          · exact ⟨Sum.inr (Sum.inl e),hr,rfl⟩
        | inr j=>
          obtain ⟨hl,rfl⟩:=(adj_stretch_leaf u v _ _ _ s t i j _).1 h
          exact ⟨Sum.inr (Sum.inr (Sum.inl i)),hl,rfl⟩
    | inr i=>
      cases j with
      | inl j=>
        have hh:=(chosenGraph u v s t p).symm h
        cases i with
        | inl e=>
          rcases (adj_stretch_half u v huv _ _ _ s t j _ e).1 hh with ⟨hl,rfl⟩|⟨hr,rfl⟩
          · exact ⟨Sum.inl e,hl,Sym2.eq_swap⟩
          · exact ⟨Sum.inr (Sum.inl e),hr,Sym2.eq_swap⟩
        | inr i=>
          obtain ⟨hl,rfl⟩:=(adj_stretch_leaf u v _ _ _ s t j i _).1 hh
          exact ⟨Sum.inr (Sum.inr (Sum.inl j)),hl,Sym2.eq_swap⟩
      | inr j=>exact False.elim ((adj_stretch_columns u v _ _ _ s t _ i j) h)

noncomputable def selectedTagEquiv (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E):
    {e:Tag ι E // active p e=true}≃(chosenGraph u v s t p).edgeSet :=
  Equiv.ofBijective (fun e=>⟨tagEdge u v s t e.val,(tag_mem u v huv s t hst p e.val).2 e.property⟩) ⟨
    fun a b h=>Subtype.ext (tagEdge_injective u v huv s t (congrArg Subtype.val h)),
    fun e=>by obtain ⟨a,ha,he⟩:=tag_surj u v huv s t hst p e.val e.property; exact ⟨⟨a,ha⟩,Subtype.ext he⟩⟩

omit [DecidableEq ι] [DecidableEq E] in
theorem sign_active (p:Data ι E):
    signSel p.1*signSel p.2.1*signSel p.2.2.1*signBit p.2.2.2=
      (-1:ℚ)^Nat.card {e:Tag ι E // active p e=true}:=by
  classical
  have H:signSel p.1*signSel p.2.1*signSel p.2.2.1*signBit p.2.2.2=
      ∏e:Tag ι E,signBit (active p e):=by
    simp only [Fintype.prod_sum_type,Fintype.prod_unique,active,signSel]
    ring
  rw [H]
  unfold signBit
  rw [Finset.prod_ite,Finset.prod_const,Finset.prod_const,one_pow,mul_one,←Fintype.card_subtype,Nat.card_eq_fintype_card]

theorem sign_edge_count (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E):
    signSel p.1*signSel p.2.1*signSel p.2.2.1*signBit p.2.2.2=
      (-1:ℚ)^Nat.card (chosenGraph u v s t p).edgeSet:=by
  rw [sign_active,Nat.card_congr (selectedTagEquiv u v huv s t hst p)]

end GeRank
#print axioms GeRank.tagEdge_injective
#print axioms GeRank.tag_mem
#print axioms GeRank.tag_surj
#print axioms GeRank.sign_active
#print axioms GeRank.sign_edge_count
