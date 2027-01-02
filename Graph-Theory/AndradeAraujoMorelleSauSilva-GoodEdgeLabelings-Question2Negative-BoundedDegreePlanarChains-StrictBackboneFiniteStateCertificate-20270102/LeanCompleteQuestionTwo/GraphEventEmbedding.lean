import RankGood
namespace GelChain

theorem advanceHistory_preserves (k : Nat) (es events : List (Nat×Nat)) (e : Nat×Nat) (h : e∈es) :
    e∈advanceHistory k es events := by
  induction events generalizing es with
  | nil=>exact h
  | cons a as ih=>exact ih _ (List.mem_cons_of_mem _ h)

theorem advanceHistory_event (k : Nat) (es events : List (Nat×Nat)) (e : Nat×Nat) (h:e∈events) :
    absEvent k e∈advanceHistory k es events := by
  induction events generalizing es with
  | nil=>simp at h
  | cons a as ih=>
      rcases List.mem_cons.mp h with rfl|h
      · exact advanceHistory_preserves k _ as _ (by simp)
      · exact ih _ h

theorem absoluteHistory_preserves (M : Nat) (t : Int) (k n : Nat) (es : List (Nat×Nat))
    (e : Nat×Nat) (h:e∈es) : e∈absoluteHistory M t k n es := by
  induction n generalizing t k es with
  | zero=>exact h
  | succ n ih=>exact ih (t+1) (k+5) _ (advanceHistory_preserves _ _ _ _ h)

theorem absoluteHistory_event (M : Nat) (t : Int) (k n j : Nat) (es : List (Nat×Nat))
    (hj:j<n) (q : Nat×Nat) (hq:q∈schedule M (t+j)) :
    absEvent (k+5*(j+1)) q∈absoluteHistory M t k n es := by
  induction j generalizing t k n es with
  | zero=>
      cases n with
      | zero=>omega
      | succ n=>
          have hh : q∈schedule M t := by simpa using hq
          simpa [absoluteHistory] using absoluteHistory_preserves M (t+1) (k+5) n _
            (absEvent (k+5) q) (advanceHistory_event (k+5) es (schedule M t) q hh)
  | succ j ih=>
      cases n with
      | zero=>omega
      | succ n=>
          have hh : q∈schedule M (t+1+j) := by
            have he : t+((j+1:Nat):Int)=t+1+j := by push_cast; ring
            rw [he] at hq
            exact hq
          have h := ih (t+1) (k+5) n (advanceHistory (k+5) es (schedule M t)) (by omega) hh
          have he : k+5*(j+1+1)=k+5+5*(j+1) := by omega
          simpa [absoluteHistory,he] using h

end GelChain

namespace GelLower
open GelChain GelToken

def vertexCode {M : Nat} : ChainVertex M→Nat
  | Sum.inl v=>5*(v.val+8)+1
  | Sum.inr (i,t)=>5*(i.val+8)+(if t.val=0 then 0 else t.val+1)

theorem vertexCode_injective (M : Nat) : Function.Injective (vertexCode (M:=M)) := by
  intro a b h
  cases a with
  | inl a=>
      cases b with
      | inl b=>congr 1; apply Fin.ext; simp [vertexCode] at h; omega
      | inr b=>rcases b with ⟨i,t⟩; fin_cases t <;> simp [vertexCode] at h <;> omega
  | inr a=>
      rcases a with ⟨i,t⟩
      cases b with
      | inl b=>fin_cases t <;> simp [vertexCode] at h <;> omega
      | inr b=>
          rcases b with ⟨j,u⟩
          fin_cases t <;> fin_cases u <;> simp [vertexCode] at h ⊢
          all_goals omega

theorem edge_of_row (M : Nat) (i : Fin M) (x y : Fin 8)
    (j : Nat) (r : Row) (hj:j<M+6) (hr:r∈rows) (ha:allowed M (-2+(j:Int)) r=true)
    (he:edgeMatches (absEvent (5*(j+1)) (rowSlots r))
      (vertexCode (gadgetEmbedding M i x),vertexCode (gadgetEmbedding M i y))) :
    eventGraph (absoluteHistory M (-2) 0 (M+6) []) (vertexCode (gadgetEmbedding M i x))
      (vertexCode (gadgetEmbedding M i y)) := by
  have hq : rowSlots r∈schedule M (-2+(j:Int)) := List.mem_map.mpr ⟨r,List.mem_filter.mpr ⟨hr,ha⟩,rfl⟩
  exact ⟨_,by simpa using absoluteHistory_event M (-2) 0 (M+6) j [] hj _ hq,he⟩

theorem gadgetEdge_present (M : Nat) (i : Fin M) (x y : Fin 8) (h:(x,y)∈gadgetEdges) :
    eventGraph (absoluteHistory M (-2) 0 (M+6) []) (vertexCode (gadgetEmbedding M i x))
      (vertexCode (gadgetEmbedding M i y)) := by
  simp only [gadgetEdges,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at h
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · refine edge_of_row M i _ _ (i.val+2) ⟨0,0,1,0,1,1,true⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+3) ⟨0,0,1,0,1,1,true⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+4) ⟨21,-2,1,0,0,0,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+1) ⟨24,1,0,0,1,2,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+4) ⟨0,0,1,0,1,1,true⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+3) ⟨32,-1,2,0,0,0,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+2) ⟨33,0,2,0,1,3,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+0) ⟨15,2,1,1,3,0,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+6) ⟨26,-4,3,0,2,0,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+0) ⟨17,2,2,0,4,0,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega
  · refine edge_of_row M i _ _ (i.val+6) ⟨28,-4,4,0,1,1,false⟩ (by omega) (by decide) ?_ ?_
    · simp [allowed]; omega
    · simp [edgeMatches,absEvent,rowSlots,slot,vertexCode,gadgetEmbedding]; omega

theorem eventGraph_symm (es : List (Nat×Nat)) (a b : Nat) :
    eventGraph es a b↔eventGraph es b a := by
  simp [eventGraph,edgeMatches,or_comm]

theorem chain_event_hom (M : Nat) (a b : ChainVertex M) (h:chainGraph M a b) :
    eventGraph (absoluteHistory M (-2) 0 (M+6) []) (vertexCode a) (vertexCode b) := by
  obtain ⟨i,x,y,hxy,rfl,rfl⟩:=h
  rcases hxy with hxy|hxy
  · exact gadgetEdge_present M i x y hxy
  · exact (eventGraph_symm _ _ _).mp (gadgetEdge_present M i y x hxy)

theorem chain_admits_good (M : Nat) (hM:0<M) :
    ∃ l : ChainVertex M→ChainVertex M→ℝ,(∀ a b,l a b=l b a) ∧ Good (chainGraph M) l := by
  obtain ⟨l,hl,hg⟩:=eventGraph_good _ (absolute_all_length_noCollision M hM)
  refine ⟨fun a b=>l (vertexCode a) (vertexCode b),fun _ _=>hl _ _,?_⟩
  exact good_restrict vertexCode (vertexCode_injective M) _ _ (chain_event_hom M) l hg

theorem chain_good_unbounded (M : Nat) (hM:0<M) :
    (∃ l : ChainVertex M→ChainVertex M→ℝ,(∀ a b,l a b=l b a) ∧ Good (chainGraph M) l) ∧
    (∀ l : ChainVertex M→ChainVertex M→ℝ,(∀ a b,l a b=l b a)→Good (chainGraph M) l→M+2≤(chainLabelSet M l).card) :=
  ⟨chain_admits_good M hM,fun l hl hg=>chain_label_count M hM l hl hg⟩

end GelLower

#print axioms GelChain.advanceHistory_preserves
#print axioms GelChain.advanceHistory_event
#print axioms GelChain.absoluteHistory_preserves
#print axioms GelChain.absoluteHistory_event
#print axioms GelLower.vertexCode
#print axioms GelLower.vertexCode_injective
#print axioms GelLower.edge_of_row
#print axioms GelLower.gadgetEdge_present
#print axioms GelLower.eventGraph_symm
#print axioms GelLower.chain_event_hom
#print axioms GelLower.chain_admits_good
#print axioms GelLower.chain_good_unbounded
