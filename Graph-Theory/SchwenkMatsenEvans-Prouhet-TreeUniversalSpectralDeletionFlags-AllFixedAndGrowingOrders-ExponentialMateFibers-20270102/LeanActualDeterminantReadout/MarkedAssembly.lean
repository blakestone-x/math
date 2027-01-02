import Assembly
import FirstLevel

namespace TreeNormalized
open TreeProfile TreeAllocation TreeFirstLevel Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def branchList {L:Type*} {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) : ∀n,Partial L (vertexUnion V n)→List (Valid DegreeField)
  | 0,_=>[]
  | n+1,f=>branchList p n (left f)++[p n (right f)]

theorem branchList_length {L:Type*} {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (n:ℕ) (f:Partial L (vertexUnion V n)) :
    (branchList p n f).length=n := by
  induction n with
  | zero=>rfl
  | succ n ih=>simp [branchList,ih]

theorem branchList_regular {L:Type*} {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,Regular (raw (p i f))) (n:ℕ)
    (f:Partial L (vertexUnion V n)) : ∀b∈branchList p n f,Regular (raw b) := by
  induction n with
  | zero=>intro b hb; simp [branchList] at hb
  | succ n ih=>
    intro b hb
    simp only [branchList,List.mem_append,List.mem_singleton] at hb
    rcases hb with hb|rfl
    · exact ih (left f) b hb
    · exact hp n (right f)

theorem branchList_normProduct {L:Type*} {V:ℕ→Type*}
    (base:Group DegreeField) (p:∀i,Partial L (V i)→Valid DegreeField) (n:ℕ)
    (f:Partial L (vertexUnion V n)) :
    normProduct base (branchList p n f)=profileProduct (fun i f=>normalized base (p i f)) n f := by
  induction n with
  | zero=>rfl
  | succ n ih=>
    change normProduct base (branchList p n (left f)++[p n (right f)])=_
    unfold normProduct
    rw [List.map_append,List.prod_append,List.map_singleton,List.prod_singleton]
    change normProduct base (branchList p n (left f))*normalized base (p n (right f))=_
    rw [ih]
    rfl

def assembleMarked {L:Type*} [Fintype L] {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,Regular (raw (p i f))) (n:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion V n)) : Valid DegreeField :=
  let bs:=branchList p n (right f)
  if TreeAllocation.support (left f)=∅ then validAlive bs (branchList_regular p hp n (right f))
  else validDeleted bs (branchList_regular p hp n (right f))

theorem assembleMarked_regular {L:Type*} [Fintype L] {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,Regular (raw (p i f))) (n:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion V n)) : Regular (raw (assembleMarked p hp n f)) := by
  unfold assembleMarked
  dsimp
  split
  · exact validAlive_regular _ _
  · exact validDeleted_regular _ _

theorem assembleMarked_output {L:Type*} [Fintype L] {V:ℕ→Type*}
    (base:Group DegreeField) (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,Regular (raw (p i f))) (n:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    actualOutput (assembleMarked p hp n f)=
      rootedProfile (rootReadAlive degreeFieldVar edgeFieldVar base n) (rootReadDeleted base n)
        (profileProduct (fun i f=>normalized base (p i f)) n) f := by
  unfold assembleMarked rootedProfile
  dsimp
  let bs:=branchList p n (right f)
  have hn:bs.length=n:=branchList_length p n (right f)
  have he:normProduct base bs=profileProduct (fun i f=>normalized base (p i f)) n (right f) :=
    branchList_normProduct base p n (right f)
  split
  · rename_i h
    rw [validAlive_output,←he]
    change rootAlive degreeFieldVar edgeFieldVar (rawProduct bs)=rootReadAlive degreeFieldVar edgeFieldVar base n (normProduct base bs)
    rw [←hn,rootReadAlive,raw_restored]
  · rename_i h
    rw [validDeleted_output,←he]
    change rootDeleted (rawProduct bs)=rootReadDeleted base n (normProduct base bs)
    rw [←hn,rootReadDeleted,raw_restored]

theorem assembleMarked_normalized {L:Type*} [Fintype L] {V:ℕ→Type*}
    (base:Group DegreeField) (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,Regular (raw (p i f))) (n:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    normalized (firstBase degreeFieldVar edgeFieldVar base n) (assembleMarked p hp n f)=
      rootedProfile (firstReadAlive degreeFieldVar edgeFieldVar base n) (firstReadDeleted degreeFieldVar edgeFieldVar base n)
        (profileProduct (fun i f=>normalized base (p i f)) n) f := by
  rw [←normOfOutput_valid,assembleMarked_output base p hp]
  unfold rootedProfile firstReadAlive firstReadDeleted
  split <;> rfl

#print axioms branchList_length
#print axioms branchList_regular
#print axioms branchList_normProduct
#print axioms assembleMarked_regular
#print axioms assembleMarked_output
#print axioms assembleMarked_normalized

end
end TreeNormalized
