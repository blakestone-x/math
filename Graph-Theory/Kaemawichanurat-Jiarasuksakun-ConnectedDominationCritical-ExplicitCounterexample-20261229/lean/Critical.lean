import Regular
import Lower
namespace DomCrit
open Finset SimpleGraph Kind

theorem regular_plus_CD {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i0:Fin r} (hi0:i0∈T)
    {H:SimpleGraph (V r)} (hbase:base r≤H)
    (p q:V r) (hpq:H.Adj p q)
    (hjoin:∃ z∈regular s T,H.Adj z p)
    (hmiss:∀ i:Fin r,i∉T→∀ k:Kind,
      (i,k)∈regular s T∪{p,q}∨∃ v∈regular s T∪{p,q},H.Adj (i,k) v):
    CD H (regular s T∪{p,q}):=by
  let D:=regular s T∪{p,q}
  have subR:regular s T⊆D:=subset_union_left
  have hp:p∈D:=by simp [D]
  have hq:q∈D:=by simp [D]
  have hroot:(i0,endpoint (s i0))∈D:=subR (reg_end s T hi0)
  refine ⟨conn_from_root _ hroot ?_,?_⟩
  · obtain ⟨z,hz,hzp⟩:=hjoin
    have reachP:(H.induce (D:Set (V r))).Reachable ⟨(i0,endpoint (s i0)),hroot⟩ ⟨p,hp⟩:=
      (reg_reach s T hi0 hbase subR z hz).trans (induced_adj_reach _ _ hzp)
    have reachQ:(H.induce (D:Set (V r))).Reachable ⟨(i0,endpoint (s i0)),hroot⟩ ⟨q,hq⟩:=
      reachP.trans (induced_adj_reach _ _ hpq)
    intro v hv
    rcases mem_union.mp hv with hv|hv
    · exact reg_reach s T hi0 hbase subR v hv
    · simp at hv
      rcases hv with rfl|rfl
      · exact reachP
      · exact reachQ
  · rintro ⟨i,k⟩
    by_cases hi:i∈T
    · rcases reg_dominates s T hi k hbase with hd|⟨v,hv,he⟩
      · exact Or.inl (subR hd)
      · exact Or.inr ⟨v,subR hv,he⟩
    · exact hmiss i hi k

theorem regular_plus_small {r:ℕ} (hr:0<r) (s:Fin r→Bool) (j:Fin r) (p q:V r):
    (regular s (univ.erase j)∪{p,q}).card<3*r:=by
  have h:=card_union_le (regular s (univ.erase j)) ({p,q}:Finset (V r))
  have hR:=reg_card_le s (univ.erase j)
  have hpq:({p,q}:Finset (V r)).card≤2:=card_le_two
  have hc:(univ.erase j:Finset (Fin r)).card=r-1:=by simp
  rw [hc] at hR
  omega

def localAdj (k l:Kind):Prop:=k≠l∧((IsC k∧IsC l)∨Local k l)
def localPlus (k l p q:Kind):Prop:=localAdj p q∨((p=k∧q=l∨p=l∧q=k)∧p≠q)
instance (k:Kind):Decidable (IsC k):=by cases k <;> simp [IsC] <;> infer_instance
instance (k:Kind):Decidable (IsI k):=by cases k <;> simp [IsI] <;> infer_instance
instance (k l:Kind):Decidable (Local k l):=by cases k <;> cases l <;> simp [Local] <;> infer_instance
instance (k l:Kind):Decidable (localAdj k l):=by unfold localAdj; infer_instance
instance (k l p q:Kind):Decidable (localPlus k l p q):=by unfold localPlus; infer_instance

theorem base_local_iff {r:ℕ} (i:Fin r) (k l:Kind):
    (base r).Adj (i,k) (i,l)↔localAdj k l:=by simp [base,localAdj]

theorem localPlus_transfer {r:ℕ} (i:Fin r) {k l p q:Kind} (h:localPlus k l p q):
    (addEdge (base r) (i,k) (i,l)).Adj (i,p) (i,q):=by
  rcases h with h|h
  · exact Or.inl ((base_local_iff i p q).2 h)
  · rcases h with ⟨⟨hp,hq⟩|⟨hp,hq⟩,hne⟩
    · rw [hp,hq] at hne ⊢
      exact add_adj _ (by simpa using hne)
    · rw [hp,hq] at hne ⊢
      exact (add_adj (base r) (u:=(i,k)) (v:=(i,l)) (by simpa using Ne.symm hne)).symm

theorem local_pair : ∀ k l:Kind,k≠l→¬localAdj k l→∃ p q:Kind,
    IsC p∧localPlus k l p q∧∀ z:Kind,z=p∨z=q∨localPlus k l z p∨localPlus k l z q := by
  decide

theorem cross_pair : ∀ k:Kind,¬IsC k→∃ q:Kind,
    localAdj k q ∧ ∀ z:Kind,¬IsC z→z=k∨z=q∨localAdj z k∨localAdj z q := by
  decide

theorem same_group_edge_decrease {r:ℕ} (hr:2≤r) (j:Fin r) (k l:Kind)
    (hne:k≠l) (hn:¬(base r).Adj (j,k) (j,l)):
    ∃ D:Finset (V r),CD (addEdge (base r) (j,k) (j,l)) D∧D.card<3*r:=by
  letI : Nontrivial (Fin r):=Fin.nontrivial_iff_two_le.mpr hr
  obtain ⟨i0,hi0⟩:=exists_ne j
  let s:Fin r→Bool:=fun _=>false
  let T:Finset (Fin r):=univ.erase j
  let H:=addEdge (base r) (j,k) (j,l)
  obtain ⟨p,q,hp,hpq,hdom⟩:=local_pair k l hne (fun h=>hn ((base_local_iff _ _ _).2 h))
  have hT:i0∈T:=by simp [T,hi0]
  refine ⟨regular s T∪{(j,p),(j,q)},regular_plus_CD s T hT (le_addEdge _ _ _) _ _
    (localPlus_transfer j hpq) ?_ ?_,regular_plus_small (by omega) s j _ _⟩
  · refine ⟨(i0,endpoint (s i0)),reg_end s T hT,Or.inl (base_clique (u:=(i0,endpoint (s i0))) (v:=(j,p)) (C_endpoint (s i0)) hp ?_)⟩
    intro he; exact hi0 (congrArg Prod.fst he)
  · intro i hi z
    have he:i=j:=by simpa [T] using hi
    subst i
    rcases hdom z with rfl|rfl|hz|hz
    · simp
    · simp
    · exact Or.inr ⟨(j,p),by simp,localPlus_transfer j hz⟩
    · exact Or.inr ⟨(j,q),by simp,localPlus_transfer j hz⟩

theorem cross_group_edge_decrease {r:ℕ} (hr:2≤r) (i j:Fin r) (hij:i≠j) (k l:Kind)
    (hl:¬IsC l):
    ∃ D:Finset (V r),CD (addEdge (base r) (i,k) (j,l)) D∧D.card<3*r:=by
  obtain ⟨v,hv⟩:=choose_orientation k
  let s:Fin r→Bool:=fun _=>v
  let T:Finset (Fin r):=univ.erase j
  let H:=addEdge (base r) (i,k) (j,l)
  obtain ⟨q,hlq,hdom⟩:=cross_pair l hl
  have hi:i∈T:=by simp [T,hij]
  refine ⟨regular s T∪{(j,l),(j,q)},regular_plus_CD s T hi (le_addEdge _ _ _) _ _
    (Or.inl ((base_local_iff _ _ _).2 hlq)) ?_ ?_,regular_plus_small (by omega) s j _ _⟩
  · exact ⟨(i,k),reg_allows_kind s T hi hv,add_adj _ (by intro he; exact hij (congrArg Prod.fst he))⟩
  · intro u hu z
    have he:u=j:=by simpa [T] using hu
    subst u
    by_cases hzC:IsC z
    · refine Or.inr ⟨(i,endpoint (s i)),mem_union_left _ (reg_end s T hi),Or.inl (base_clique hzC (C_endpoint _) ?_)⟩
      intro he; exact hij (congrArg Prod.fst he).symm
    · rcases hdom z hzC with rfl|rfl|hz|hz
      · simp
      · simp
      · exact Or.inr ⟨(j,l),by simp,Or.inl ((base_local_iff _ _ _).2 hz)⟩
      · exact Or.inr ⟨(j,q),by simp,Or.inl ((base_local_iff _ _ _).2 hz)⟩

theorem addEdge_comm {W:Type*} (G:SimpleGraph W) (u v:W):addEdge G u v=addEdge G v u:=by
  ext a b
  simp [addEdge,SimpleGraph.edge_adj,or_comm]

theorem every_nonedge_decreases {r:ℕ} (hr:2≤r) (u v:V r) (hne:u≠v) (hn:¬(base r).Adj u v):
    ∃ D:Finset (V r),CD (addEdge (base r) u v) D∧D.card<3*r:=by
  rcases u with ⟨i,k⟩; rcases v with ⟨j,l⟩
  by_cases hij:i=j
  · subst j
    exact same_group_edge_decrease hr _ _ _ (by simpa using hne) hn
  · by_cases hl:IsC l
    · have hk:¬IsC k:=fun hk=>hn (base_clique hk hl hne)
      rw [addEdge_comm]
      exact cross_group_edge_decrease hr _ _ (Ne.symm hij) _ _ hk
    · exact cross_group_edge_decrease hr _ _ hij _ _ hl

end DomCrit

#print axioms DomCrit.regular_plus_CD
#print axioms DomCrit.regular_plus_small
#print axioms DomCrit.base_local_iff
#print axioms DomCrit.localPlus_transfer
#print axioms DomCrit.local_pair
#print axioms DomCrit.cross_pair
#print axioms DomCrit.same_group_edge_decrease
#print axioms DomCrit.cross_group_edge_decrease
#print axioms DomCrit.addEdge_comm
#print axioms DomCrit.every_nonedge_decreases
