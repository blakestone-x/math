import IntegerPotential
namespace H94
open Classical
noncomputable section
def MarkedExists {X:Type*} (A:RelGraph X) : Prop := ∃ x,A.U x
def MarkedSuccessor {X:Type*} (A:RelGraph X) : Prop := ∀ x,A.U x→∃ y,A.U y∧A.E x y
def MarkedPredecessor {X:Type*} (A:RelGraph X) : Prop := ∀ x,A.U x→∃ y,A.U y∧A.E y x
def markedNext {X:Type*} (A:RelGraph X) (h:MarkedSuccessor A) (x:{x//A.U x}) : {x//A.U x} :=
  ⟨Classical.choose (h x.val x.property),(Classical.choose_spec (h x.val x.property)).1⟩
def markedPrev {X:Type*} (A:RelGraph X) (h:MarkedPredecessor A) (x:{x//A.U x}) : {x//A.U x} :=
  ⟨Classical.choose (h x.val x.property),(Classical.choose_spec (h x.val x.property)).1⟩
theorem markedNext_edge {X:Type*} (A:RelGraph X) (h:MarkedSuccessor A) (x:{x//A.U x}) :
    A.E x.val (markedNext A h x).val := (Classical.choose_spec (h x.val x.property)).2
theorem markedPrev_edge {X:Type*} (A:RelGraph X) (h:MarkedPredecessor A) (x:{x//A.U x}) :
    A.E (markedPrev A h x).val x.val := (Classical.choose_spec (h x.val x.property)).2
def markedForward {X:Type*} (A:RelGraph X) (h:MarkedSuccessor A) (x:{x//A.U x}) : ℕ→{x//A.U x}
  | 0=>x
  | n+1=>markedNext A h (markedForward A h x n)
def markedBackward {X:Type*} (A:RelGraph X) (h:MarkedPredecessor A) (x:{x//A.U x}) : ℕ→{x//A.U x}
  | 0=>x
  | n+1=>markedPrev A h (markedBackward A h x n)
def markedInteger {X:Type*} (A:RelGraph X) (hs:MarkedSuccessor A) (hp:MarkedPredecessor A)
    (x:{x//A.U x}) : ℤ→{x//A.U x}
  | Int.ofNat n=>markedForward A hs x n
  | Int.negSucc n=>markedBackward A hp x (n+1)
theorem markedInteger_edge {X:Type*} (A:RelGraph X) (hs:MarkedSuccessor A) (hp:MarkedPredecessor A)
    (x:{x//A.U x}) (z:ℤ) : A.E (markedInteger A hs hp x z).val (markedInteger A hs hp x (z+1)).val := by
  cases z with
  | ofNat n =>
    change A.E (markedForward A hs x n).val (markedNext A hs (markedForward A hs x n)).val
    exact markedNext_edge A hs _
  | negSucc n =>
    cases n with
    | zero =>
      change A.E (markedPrev A hp x).val x.val
      exact markedPrev_edge A hp _
    | succ n =>
      change A.E (markedPrev A hp (markedBackward A hp x (n+1))).val (markedBackward A hp x (n+1)).val
      exact markedPrev_edge A hp _
theorem marked_Z_hom {X:Type*} (A:RelGraph X) (he:MarkedExists A) (hs:MarkedSuccessor A) (hp:MarkedPredecessor A) :
    HomExists ZPlus A := by
  obtain ⟨x,hx⟩:=he
  refine ⟨fun z=>(markedInteger A hs hp ⟨x,hx⟩ z).val,?_,?_⟩
  · intro z w h
    change w=z+1 at h
    subst w
    exact markedInteger_edge A hs hp _ _
  · intro z _
    exact (markedInteger A hs hp ⟨x,hx⟩ z).property

theorem marked_acyclic_hom_equiv {X:Type*} (A:RelGraph X)
    (hout:UniqueOut A) (hin:UniqueIn A) (hac:Acyclic A)
    (he:MarkedExists A) (hs:MarkedSuccessor A) (hp:MarkedPredecessor A) :
    HomEquiv A ZPlus :=
  ⟨⟨_,integerMap_hom A hout hin hac⟩,marked_Z_hom A he hs hp⟩
end
end H94

#print axioms H94.MarkedExists
#print axioms H94.MarkedSuccessor
#print axioms H94.MarkedPredecessor
#print axioms H94.markedNext
#print axioms H94.markedPrev
#print axioms H94.markedNext_edge
#print axioms H94.markedPrev_edge
#print axioms H94.markedForward
#print axioms H94.markedBackward
#print axioms H94.markedInteger
#print axioms H94.markedInteger_edge
#print axioms H94.marked_Z_hom
#print axioms H94.marked_acyclic_hom_equiv
