import MarkedPath
namespace H94
open Classical FirstOrder
noncomputable section
def eqFormula {n:ℕ} (i j:Fin n) : PathLanguage.BoundedFormula Empty n :=
  .equal (.var (Sum.inr i)) (.var (Sum.inr j))
def edgeFormula {n:ℕ} (i j:Fin n) : PathLanguage.BoundedFormula Empty n :=
  .rel .successor (Fin.cases (.var (Sum.inr i)) (fun _=>.var (Sum.inr j)))
def markerFormula {n:ℕ} (i:Fin n) : PathLanguage.BoundedFormula Empty n :=
  .rel .marker (fun _=>.var (Sum.inr i))
theorem realize_eq {X:Type*} (A:RelGraph X) {n:ℕ} (i j:Fin n) (xs:Fin n→X) :
    realizeGraph A (eqFormula i j) xs↔xs i=xs j := Iff.rfl
theorem realize_edge {X:Type*} (A:RelGraph X) {n:ℕ} (i j:Fin n) (xs:Fin n→X) :
    realizeGraph A (edgeFormula i j) xs↔A.E (xs i) (xs j) := Iff.rfl
theorem realize_marker {X:Type*} (A:RelGraph X) {n:ℕ} (i:Fin n) (xs:Fin n→X) :
    realizeGraph A (markerFormula i) xs↔A.U (xs i) := Iff.rfl
theorem realize_all {X:Type*} (A:RelGraph X) {n:ℕ} (φ:PathLanguage.BoundedFormula Empty (n+1)) (xs:Fin n→X) :
    realizeGraph A (.all φ) xs↔∀ x,realizeGraph A φ (Fin.snoc xs x) := Iff.rfl
theorem realize_imp {X:Type*} (A:RelGraph X) {n:ℕ} (φ ψ:PathLanguage.BoundedFormula Empty n) (xs:Fin n→X) :
    realizeGraph A (.imp φ ψ) xs↔(realizeGraph A φ xs → realizeGraph A ψ xs) := Iff.rfl
theorem realize_ex {X:Type*} (A:RelGraph X) {n:ℕ} (φ:PathLanguage.BoundedFormula Empty (n+1)) (xs:Fin n→X) :
    realizeGraph A φ.ex xs↔∃ x,realizeGraph A φ (Fin.snoc xs x) := by
  letI:=pathStructure A
  exact Language.BoundedFormula.realize_ex
theorem realize_not {X:Type*} (A:RelGraph X) {n:ℕ} (φ:PathLanguage.BoundedFormula Empty n) (xs:Fin n→X) :
    realizeGraph A φ.not xs↔¬realizeGraph A φ xs := Iff.rfl
theorem realize_and {X:Type*} (A:RelGraph X) {n:ℕ} (φ ψ:PathLanguage.BoundedFormula Empty n) (xs:Fin n→X) :
    realizeGraph A (φ⊓ψ) xs↔realizeGraph A φ xs∧realizeGraph A ψ xs := by
  letI:=pathStructure A
  exact Language.BoundedFormula.realize_inf
def walkFormula : ∀ (_m:ℕ) {n:ℕ},Fin n→Fin n→PathLanguage.BoundedFormula Empty n
  | 0,_,i,j=>eqFormula i j
  | m+1,n,i,j=>(edgeFormula i.castSucc (Fin.last n) ⊓ walkFormula m (Fin.last n) j.castSucc).ex
theorem realize_walk {X:Type*} (A:RelGraph X) (m:ℕ) {n:ℕ} (i j:Fin n) (xs:Fin n→X) :
    realizeGraph A (walkFormula m i j) xs↔WalkLen A m (xs i) (xs j) := by
  induction m generalizing n with
  | zero=>exact realize_eq A i j xs
  | succ m ih=>
    rw [walkFormula,realize_ex]
    simp_rw [realize_and,realize_edge,ih,Fin.snoc_castSucc,Fin.snoc_last]
    rfl
def uniqueOutSentence : PathLanguage.Sentence :=
  .all (.all (.all (.imp (edgeFormula 0 1) (.imp (edgeFormula 0 2) (eqFormula 1 2)))))
def uniqueInSentence : PathLanguage.Sentence :=
  .all (.all (.all (.imp (edgeFormula 1 0) (.imp (edgeFormula 2 0) (eqFormula 1 2)))))
def acyclicSentence (m:ℕ) : PathLanguage.Sentence := .all (walkFormula m 0 0).not
def markedExistsSentence : PathLanguage.Sentence := (markerFormula (0:Fin 1)).ex
def markedSuccessorSentence : PathLanguage.Sentence :=
  .all (.imp (markerFormula 0) (markerFormula 1 ⊓ edgeFormula 0 1).ex)
def markedPredecessorSentence : PathLanguage.Sentence :=
  .all (.imp (markerFormula 0) (markerFormula 1 ⊓ edgeFormula 1 0).ex)
theorem realize_uniqueOut {X:Type*} (A:RelGraph X) :
    realizeGraph A uniqueOutSentence (fun i=>Fin.elim0 i) ↔ UniqueOut A := by
  unfold uniqueOutSentence UniqueOut
  simp_rw [realize_all,realize_imp,realize_edge,realize_eq]
  rfl
theorem realize_uniqueIn {X:Type*} (A:RelGraph X) :
    realizeGraph A uniqueInSentence (fun i=>Fin.elim0 i) ↔ UniqueIn A := by
  unfold uniqueInSentence UniqueIn
  simp_rw [realize_all,realize_imp,realize_edge,realize_eq]
  rfl
theorem realize_acyclic {X:Type*} (A:RelGraph X) (m:ℕ) :
    realizeGraph A (acyclicSentence m) (fun i=>Fin.elim0 i) ↔ ∀ x,¬WalkLen A m x x := by
  unfold acyclicSentence
  simp_rw [realize_all,realize_not,realize_walk]
  rfl
theorem realize_markedExists {X:Type*} (A:RelGraph X) :
    realizeGraph A markedExistsSentence (fun i=>Fin.elim0 i)↔MarkedExists A := by
  unfold markedExistsSentence MarkedExists
  simp_rw [realize_ex,realize_marker]
  rfl
theorem realize_markedSuccessor {X:Type*} (A:RelGraph X) :
    realizeGraph A markedSuccessorSentence (fun i=>Fin.elim0 i)↔MarkedSuccessor A := by
  unfold markedSuccessorSentence MarkedSuccessor
  simp_rw [realize_all,realize_imp,realize_ex,realize_and,realize_marker,realize_edge]
  rfl
theorem realize_markedPredecessor {X:Type*} (A:RelGraph X) :
    realizeGraph A markedPredecessorSentence (fun i=>Fin.elim0 i)↔MarkedPredecessor A := by
  unfold markedPredecessorSentence MarkedPredecessor
  simp_rw [realize_all,realize_imp,realize_ex,realize_and,realize_marker,realize_edge]
  rfl
end
end H94

#print axioms H94.eqFormula
#print axioms H94.edgeFormula
#print axioms H94.markerFormula
#print axioms H94.realize_eq
#print axioms H94.realize_edge
#print axioms H94.realize_marker
#print axioms H94.realize_all
#print axioms H94.realize_imp
#print axioms H94.realize_ex
#print axioms H94.realize_not
#print axioms H94.realize_and
#print axioms H94.walkFormula
#print axioms H94.realize_walk
#print axioms H94.uniqueOutSentence
#print axioms H94.uniqueInSentence
#print axioms H94.acyclicSentence
#print axioms H94.markedExistsSentence
#print axioms H94.markedSuccessorSentence
#print axioms H94.markedPredecessorSentence
#print axioms H94.realize_uniqueOut
#print axioms H94.realize_uniqueIn
#print axioms H94.realize_acyclic
#print axioms H94.realize_markedExists
#print axioms H94.realize_markedSuccessor
#print axioms H94.realize_markedPredecessor
