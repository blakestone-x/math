import ActualCounts

namespace TreeNormalized
open TreeAllocation TreeFirstLevel TreeProfile Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def markedValue {L V:Type*} [Fintype L] (f:Partial L V) (i:TreeAllocation.support f) :
    {v:V // ∃l,f.1 l=some v} :=
  ⟨(f.1 i.1).get ((mem_support f i.1).1 i.2), ⟨i.1,(Option.some_get ((mem_support f i.1).1 i.2)).symm⟩⟩

theorem markedValue_bijective {L V:Type*} [Fintype L] (f:Partial L V) :
    Function.Bijective (markedValue f) := by
  constructor
  · intro i j h
    apply Subtype.ext
    have hh:=congrArg Subtype.val h
    have hi: f.1 i.1=some (markedValue f i).1 := (Option.some_get ((mem_support f i.1).1 i.2)).symm
    have hj: f.1 j.1=some (markedValue f j).1 := (Option.some_get ((mem_support f j.1).1 j.2)).symm
    exact f.2 i j (markedValue f i).1 hi (by rw [hh]; exact hj)
  · intro v
    obtain ⟨i,hi⟩:=v.2
    have hm:i∈TreeAllocation.support f := by rw [mem_support]; unfold active; rw [hi]; rfl
    refine ⟨⟨i,hm⟩,?_⟩
    apply Subtype.ext
    change (f.1 i).get _ = v.1
    exact Option.some.inj ((Option.some_get _).trans hi)

theorem deleted_count {L:Type*} [Fintype L] {t:Shape} (f:Partial L (Vertex t)) :
    Fintype.card (Survivors f)+(TreeAllocation.support f).card=Fintype.card (Vertex t) := by
  let e:=Equiv.ofBijective (markedValue f) (markedValue_bijective f)
  have he:=Fintype.card_congr e
  rw [Fintype.card_coe] at he
  have hcard:=Fintype.card_subtype_compl (fun v:Vertex t=>∃l,f.1 l=some v)
  have hsame : Fintype.card (Survivors f)=Fintype.card {v:Vertex t // ¬∃l,f.1 l=some v} :=
    Fintype.card_congr (Equiv.refl _)
  rw [hsame,hcard,←he]
  have hle : (TreeAllocation.support f).card≤Fintype.card (Vertex t) := by
    rw [he]
    exact Fintype.card_le_of_embedding ⟨Subtype.val,Subtype.val_injective⟩
  omega

theorem deletedBranch_count {L:Type*} [Fintype L] {t:Shape} (f:Partial L (Vertex t)) :
    (deletedValid f).1.n+(TreeAllocation.support f).card=Fintype.card (Vertex t) :=
  deleted_count f

theorem forestIndex_card {K:Type*} (cs:List (Child K)) :
    Fintype.card (ForestIndex cs)=(cs.map Child.n).sum := by
  induction cs with
  | nil=>change Fintype.card PEmpty=0; simp
  | cons c cs ih=>
    change Fintype.card (Fin c.n⊕ForestIndex cs)=c.n+(cs.map Child.n).sum
    rw [Fintype.card_sum,Fintype.card_fin,ih]

theorem branchAttached_n {K:Type*} [Field K] (z:K) (b:Branch K) :
    (branchAttached z b).n=b.n := by unfold branchAttached; cases b.survivingRoot <;> rfl

theorem assembledAlive_n {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Branch K)) :
    (assembledAliveBranch x z bs).n=1+(bs.map Branch.n).sum := by
  change Fintype.card (Unit⊕ForestIndex (bs.map (branchAttached z)))=_
  rw [Fintype.card_sum,Fintype.card_unit,forestIndex_card,List.map_map]
  congr 1
  congr 1
  apply List.map_congr_left
  intro b hb
  exact branchAttached_n z b

theorem assembledDeleted_n {K:Type*} [Field K] (bs:List (Branch K)) :
    (assembledDeletedBranch bs).n=(bs.map Branch.n).sum := by
  change Fintype.card (ForestIndex (bs.map branchDetached))=_
  rw [forestIndex_card,List.map_map]
  rfl

theorem split_card {L V W:Type*} [Fintype L] (f:Partial L (V⊕W)) :
    (TreeAllocation.support (left f)).card+(TreeAllocation.support (right f)).card=(TreeAllocation.support f).card := by
  rw [←Finset.card_union_of_disjoint ((compatible_iff_disjoint _ _).1 (split_compatible f)),
    ←support_merge,merge_split]

theorem root_support_card_lt {L:Type*} [Fintype L] (f:Partial L PUnit.{1}) :
    (TreeAllocation.support f).card≤1 := by
  obtain ⟨o,rfl⟩:=rootMark_surjective f
  cases o <;> simp [support_rootMark_none,support_rootMark_some]

theorem branchList_count {L:Type*} [Fintype L] {V:ℕ→Type*} [∀i,Fintype (V i)]
    (p:∀i,Partial L (V i)→Valid DegreeField)
    (h:∀i f,(p i f).1.n+(TreeAllocation.support f).card=Fintype.card (V i))
    (n:ℕ) (f:Partial L (vertexUnion V n)) :
    ((branchList p n f).map (fun b=>b.1.n)).sum+(TreeAllocation.support f).card=
      Fintype.card (vertexUnion V n) := by
  induction n with
  | zero=>
    have he:TreeAllocation.support f=∅ := by ext i; simp [mem_support,active,no_marks_empty]; rfl
    change 0+(TreeAllocation.support f).card=Fintype.card PEmpty
    simp [he]
  | succ n ih=>
    change ((branchList p n (left f)++[p n (right f)]).map (fun b=>b.1.n)).sum+(TreeAllocation.support f).card=
      Fintype.card (vertexUnion V n⊕V n)
    simp only [List.map_append,List.map_singleton,List.sum_append,List.sum_singleton,Fintype.card_sum]
    have hl:=ih (left f)
    have hr:=h n (right f)
    have hc: (TreeAllocation.support (left f)).card+(TreeAllocation.support (right f)).card=(TreeAllocation.support f).card := split_card (show Partial L (vertexUnion V n⊕V n) from f)
    rw [←hc]
    calc
      _ = (((branchList p n (left f)).map (fun b=>b.1.n)).sum+(TreeAllocation.support (left f)).card)+
          ((p n (right f)).1.n+(TreeAllocation.support (right f)).card) := by omega
      _ = _ := by rw [hl,hr]

theorem assembleMarked_count {L:Type*} [Fintype L] {V:ℕ→Type*} [∀i,Fintype (V i)]
    (p:∀i,Partial L (V i)→Valid DegreeField)
    (hp:∀i f,Regular (raw (p i f)))
    (hc:∀i f,(p i f).1.n+(TreeAllocation.support f).card=Fintype.card (V i))
    (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    (assembleMarked p hp n f).1.n+(TreeAllocation.support f).card=
      Fintype.card (PUnit.{1}⊕vertexUnion V n) := by
  have hb:=branchList_count p hc n (right f)
  have hs:=split_card f
  have hroot:=root_support_card_lt (left f)
  unfold assembleMarked
  dsimp
  split
  · rename_i h
    change (assembledAliveBranch degreeFieldVar edgeFieldVar _).n+_ = _
    rw [assembledAlive_n,List.map_map,Fintype.card_sum,Fintype.card_punit]
    change 1+((branchList p n (right f)).map (fun b=>b.1.n)).sum+(TreeAllocation.support f).card=
      1+Fintype.card (vertexUnion V n)
    rw [←hs,h,Finset.card_empty,zero_add,add_assoc,hb]
  · rename_i h
    change (assembledDeletedBranch _).n+_ = _
    rw [assembledDeleted_n,List.map_map,Fintype.card_sum,Fintype.card_punit]
    have hpos:(TreeAllocation.support (left f)).card≠0 := fun hz=>h (Finset.card_eq_zero.mp hz)
    have hl:(TreeAllocation.support (left f)).card=1 := by omega
    change ((branchList p n (right f)).map (fun b=>b.1.n)).sum+(TreeAllocation.support f).card=
      1+Fintype.card (vertexUnion V n)
    rw [←hs,hl]
    omega

#print axioms markedValue_bijective
#print axioms deleted_count
#print axioms deletedBranch_count
#print axioms forestIndex_card
#print axioms branchAttached_n
#print axioms assembledAlive_n
#print axioms assembledDeleted_n
#print axioms split_card
#print axioms root_support_card_lt
#print axioms branchList_count
#print axioms assembleMarked_count
theorem transport_support {L V W:Type*} [Fintype L] (e:V≃W) (f:Partial L V) :
    TreeAllocation.support (transportPartial e f)=TreeAllocation.support f := by
  ext i
  simp only [mem_support,active]
  change ((f.1 i).map e).isSome = true ↔ (f.1 i).isSome = true
  cases f.1 i <;> rfl

theorem baseBranch0_count {L:Type*} [Fintype L] (f:Partial L (Vertex L0)) :
    (baseBranch0 f).1.n+(TreeAllocation.support f).card=Fintype.card (Vertex L0) :=
  deletedBranch_count f

theorem baseBranch1_count {L:Type*} [Fintype L] (f:Partial L (Vertex L0)) :
    (baseBranch1 f).1.n+(TreeAllocation.support f).card=Fintype.card (Vertex L0) := by
  unfold baseBranch1
  rw [←transport_support baseVertexEquiv f,deletedBranch_count]
  exact (Fintype.card_congr baseVertexEquiv).symm

theorem mixedBranch_count {L:Type*} [Fintype L] (M s i:ℕ) (f:Partial L (Vertex L0)) :
    (mixedBranch M s i f).1.n+(TreeAllocation.support f).card=Fintype.card (Vertex L0) := by
  unfold mixedBranch
  split
  · exact baseBranch0_count f
  · exact baseBranch1_count f

theorem firstActualBranch_count {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    (firstActualBranch M s f).1.n+(TreeAllocation.support f).card=
      Fintype.card (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) :=
  assembleMarked_count (V:=fun _=>Vertex L0) _ _ (mixedBranch_count M s) M f

theorem parityActualChild_count {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (i:ℕ)
    (f:Partial L (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i)) :
    (parityActualChild M ε i f).1.n+(TreeAllocation.support f).card=
      Fintype.card (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i) :=
  firstActualBranch_count M _ f

theorem parityActualBranch_count {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    (parityActualBranch M ε f).1.n+(TreeAllocation.support f).card=
      Fintype.card (fullVertexType (Vertex L0) M ε) :=
  assembleMarked_count _ _ (parityActualChild_count M ε) _ f

theorem actual_matrix_order {L:Type*} [Fintype L] (M:ℕ) (hM:0<M) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    (parityActualBranch M ε f).1.n+(TreeAllocation.support f).card=1+2^(M-1)*(1+M*33) := by
  rw [parityActualBranch_count,actual_two_level_order M hM ε]

#print axioms transport_support
#print axioms baseBranch0_count
#print axioms baseBranch1_count
#print axioms mixedBranch_count
#print axioms firstActualBranch_count
#print axioms parityActualChild_count
#print axioms parityActualBranch_count
#print axioms actual_matrix_order

theorem deletedPencil_absent_parent_irrelevant {L R:Type*} [CommRing R] {t:Shape}
    (x:ℕ→R) (z:R) (f:Partial L (Vertex t)) (h:¬survives f (root t)) :
    deletedPencil x z f true=deletedPencil x z f false := by
  ext i j
  have hi:i.1≠root t := by
    intro he
    exact h (he ▸ i.2)
  simp [deletedPencil,hi]

theorem deletedBranch_absent_parent_irrelevant {L:Type*} {t:Shape}
    (f:Partial L (Vertex t)) (h:¬survives f (root t)) :
    (deletedBranch f).present=(deletedBranch f).absent := by
  unfold deletedBranch
  dsimp
  rw [deletedPencil_absent_parent_irrelevant _ _ _ h]

#print axioms deletedPencil_absent_parent_irrelevant
#print axioms deletedBranch_absent_parent_irrelevant

end
end TreeNormalized
