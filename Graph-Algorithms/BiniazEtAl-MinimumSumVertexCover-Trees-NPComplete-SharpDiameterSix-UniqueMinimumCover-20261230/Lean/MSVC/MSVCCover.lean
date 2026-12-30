import MSVCTopology

namespace MSVCCover
open MSVC MSVCGraph MSVCForest MSVCX3C MSVCTopology Finset
open scoped BigOperators
variable {s:ℕ} {J:Type*} [Fintype J] (F:J→Finset (Fin s)) (q:ℕ) (L:ℤ)

def isCenter : TV F q L→Bool
  | .inl none=>true
  | .inl (some _)=>false
  | .inr ⟨_,.inl _⟩=>true
  | .inr ⟨_,.inr _⟩=>false

def centers : Finset (TV F q L):=univ.filter fun v=>isCenter F q L v=true

theorem center_cover:vertexCover (tLeft F q L) (tRight F q L) (centers F q L):=by
  intro e
  apply Or.inl
  simp only [centers,mem_filter,mem_univ,true_and]
  rcases e with e|x
  · rcases e with ⟨i,x⟩
    rcases x with j|y
    · rfl
    · rcases y with y|y <;> rfl
  · rcases x with i|i <;> rfl

theorem A_two (hs:3≤s) (i:Index F q L):2≤Acount F q L i:=by
  rcases i with i|i
  · simp [Acount]
  · rcases i with i|i
    · simp [Acount,baseThreshold]; omega
    · rcases i with i|i
      · simp [Acount]
      · simp [Acount]; omega

theorem B_two (hs:3≤s) (i:Index F q L) (j:Fin (Tcount F q L i)):2≤Bcount F q L i j:=by
  rcases i with i|i
  · have hh: s+2≤sortedBase (F i) j:=(sortedBase_bounds (F i) j).1
    exact le_trans (by omega) hh
  · exact Fin.elim0 j

def privateLeafCandidate (hs:3≤s) (v:TV F q L) (j:Fin 2):TV F q L:=
  match v with
  | .inl none=>.inl (some (Fin.castLE (by unfold hubDegree; omega) j))
  | .inr ⟨i,.inl none⟩=>.inr ⟨i,.inr (.inl (Fin.castLE (A_two F q L hs i) j))⟩
  | .inr ⟨i,.inl (some k)⟩=>.inr ⟨i,.inr (.inr ⟨k,Fin.castLE (B_two F q L hs i k) j⟩)⟩
  | v=>v

def slot : TV F q L→ℕ
  | .inl (some i)=>i.val
  | .inr ⟨_,.inr (.inl i)⟩=>i.val
  | .inr ⟨_,.inr (.inr x)⟩=>x.2.val
  | _=>0

def parent : TV F q L→Option (TV F q L):=fun v=>(incoming F q L v).map (tLeft F q L)

theorem private_candidate_properties (hs:3≤s) (v:TV F q L) (hv:v∈centers F q L) (j:Fin 2):
    privateLeafCandidate F q L hs v j∉centers F q L ∧
      parent F q L (privateLeafCandidate F q L hs v j)=some v ∧
      slot F q L (privateLeafCandidate F q L hs v j)=j.val ∧
      Adj F q L v (privateLeafCandidate F q L hs v j):=by
  rcases v with v|v
  · cases v with
    | none=>
      refine ⟨?_,rfl,rfl,?_⟩
      · simp [centers,isCenter,privateLeafCandidate]
      · exact ⟨Sum.inr (Sum.inr (Fin.castLE (by unfold hubDegree; omega) j)),Or.inl ⟨rfl,rfl⟩⟩
    | some i=>simp [centers,isCenter] at hv
  · rcases v with ⟨i,v⟩
    rcases v with v|v
    · cases v with
      | none=>
        refine ⟨?_,rfl,rfl,?_⟩
        · simp [centers,isCenter,privateLeafCandidate]
        · exact ⟨Sum.inl ⟨i,Sum.inr (Sum.inl (Fin.castLE (A_two F q L hs i) j))⟩,Or.inl ⟨rfl,rfl⟩⟩
      | some k=>
        refine ⟨?_,rfl,rfl,?_⟩
        · simp [centers,isCenter,privateLeafCandidate]
        · exact ⟨Sum.inl ⟨i,Sum.inr (Sum.inr ⟨k,Fin.castLE (B_two F q L hs i k) j⟩)⟩,Or.inl ⟨rfl,rfl⟩⟩
    · simp [centers,isCenter] at hv

theorem literal_unique_cover (hs:3≤s) (K:Finset (TV F q L))
    (hK:vertexCover (tLeft F q L) (tRight F q L) K):
    K.card≥(centers F q L).card ∧ (K.card=(centers F q L).card→K=centers F q L):=by
  classical
  let P:=centers F q L
  let leaf:P×Fin 2→TV F q L:=fun x=>privateLeafCandidate F q L hs x.1.1 x.2
  have hprop:∀ (v:P) (i:Fin 2),leaf (v,i)∉P ∧ parent F q L (leaf (v,i))=some v.1 ∧
    slot F q L (leaf (v,i))=i.val ∧ Adj F q L v.1 (leaf (v,i)):=
    fun v i=>private_candidate_properties F q L hs v.1 v.2 i
  have hinj:Function.Injective leaf:=by
    rintro ⟨v,i⟩ ⟨w,j⟩ he
    have hp:=congrArg (parent F q L) he
    rw [(hprop v i).2.1,(hprop w j).2.1] at hp
    have hslot:=congrArg (slot F q L) he
    rw [(hprop v i).2.2.1,(hprop w j).2.2.1] at hslot
    exact Prod.ext (Subtype.ext (Option.some.inj hp)) (Fin.ext hslot)
  exact unique_cover_private_pairs (tLeft F q L) (tRight F q L) P K
      (center_cover F q L) hK leaf hinj (fun v i=>(hprop v i).1) (fun v i=>by
        obtain ⟨e,he|he⟩:=(hprop v i).2.2.2
        · exact ⟨e,Or.inl he⟩
        · exact ⟨e,Or.inr ⟨he.2,he.1⟩⟩)

end MSVCCover

#print axioms MSVCCover.center_cover
#print axioms MSVCCover.A_two
#print axioms MSVCCover.B_two
#print axioms MSVCCover.private_candidate_properties
#print axioms MSVCCover.literal_unique_cover
