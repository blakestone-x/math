import Exact

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

abbrev Node (F : Formula X J) :=
  ((Occ F × Fin 4) ⊕ (J × (Fin 3 ⊕ Fin 3))) ⊕ (Fin (6*Fintype.card J) × Bool)

noncomputable def nodeEncode (F : Formula X J) : Node F → Vertex F
| .inl (.inl (x,i)) => varVertex F x i
| .inl (.inr (j,i)) => oldClauseVertex F j i
| .inr (d,b) => dummyVertex F d b

noncomputable def nodeDecode (F : Formula X J) : Vertex F → Node F
| (.inl p,false) => .inl (.inl (F.occur.symm p,0))
| (.inl (j,i),true) => .inl (.inr (j,.inl i))
| (.inr (.inl (x,i)),false) => .inl (.inl (x,⟨i.val+1,by omega⟩))
| (.inr (.inr (j,i)),false) => .inl (.inr (j,.inr i))
| (.inr s,true) => .inr (singletonPairs F s)

theorem node_decode_encode (F : Formula X J) (v : Node F) : nodeDecode F (nodeEncode F v) = v := by
  rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
  · fin_cases i <;> simp [nodeEncode,nodeDecode,varVertex]
  · cases i <;> rfl
  · simp [nodeEncode,nodeDecode,dummyVertex]

theorem node_encode_decode (F : Formula X J) (v : Vertex F) : nodeEncode F (nodeDecode F v) = v := by
  obtain ⟨c,b⟩ := v
  rcases c with ⟨j,i⟩|(⟨x,i⟩|⟨j,i⟩)
  · cases b <;> simp [nodeEncode,nodeDecode,varVertex,oldClauseVertex]
  · cases b
    · fin_cases i <;> rfl
    · simp [nodeEncode,nodeDecode,dummyVertex]
  · cases b
    · rfl
    · simp [nodeEncode,nodeDecode,dummyVertex]

noncomputable def nodeEquiv (F : Formula X J) : Node F ≃ Vertex F :=
  ⟨nodeEncode F,nodeDecode F,node_decode_encode F,node_encode_decode F⟩

def nextOcc (F : Formula X J) (x : Occ F) : Occ F :=
  ⟨x.1,finRotate (F.r x.1) x.2⟩

omit [Fintype X] [Fintype J] in
theorem prevOcc_next (F : Formula X J) (x : Occ F) : prevOcc F (nextOcc F x) = x := by
  obtain ⟨x,j⟩ := x
  change (⟨x, (finRotate (F.r x)).symm ((finRotate (F.r x)) j)⟩ : Occ F) = ⟨x,j⟩
  rw [Equiv.symm_apply_apply]

omit [Fintype X] [Fintype J] in
theorem nextOcc_prev (F : Formula X J) (x : Occ F) : nextOcc F (prevOcc F x) = x := by
  obtain ⟨x,j⟩ := x
  change (⟨x, (finRotate (F.r x)) ((finRotate (F.r x)).symm j)⟩ : Occ F) = ⟨x,j⟩
  rw [Equiv.apply_symm_apply]

omit [Fintype X] [Fintype J] in
theorem prevOcc_eq_iff (F : Formula X J) (x y : Occ F) :
    prevOcc F x = y ↔ x = nextOcc F y := by
  constructor
  · intro h
    rw [←h,nextOcc_prev]
  · intro h
    rw [h,prevOcc_next]

def ev {F : Formula X J} (x : Occ F) (i : Fin 4) : Edge F := .inl (.inl (x,i))
def ec {F : Formula X J} (j : J) (i : Fin 7) : Edge F := .inl (.inr (j,i))
def nv {F : Formula X J} (x : Occ F) (i : Fin 4) : Node F := .inl (.inl (x,i))
def nc {F : Formula X J} (j : J) (i : Fin 3 ⊕ Fin 3) : Node F := .inl (.inr (j,i))

def nodeEnds (F : Formula X J) : Edge F → Node F × Node F
| .inl (.inl (x,⟨0,_⟩)) => (nv (prevOcc F x) 3,nv x 0)
| .inl (.inl (x,⟨1,_⟩)) => (nv x 0,nv x 1)
| .inl (.inl (x,⟨2,_⟩)) => (nv x 1,nv x 2)
| .inl (.inl (x,⟨3,_⟩)) => (nv x 2,nv x 3)
| .inl (.inr (j,⟨0,_⟩)) => (nc j (.inr 0),nc j (.inl 0))
| .inl (.inr (j,⟨1,_⟩)) => (nc j (.inr 0),nc j (.inl 1))
| .inl (.inr (j,⟨2,_⟩)) => (nc j (.inr 0),nc j (.inl 2))
| .inl (.inr (j,⟨3,_⟩)) => (nc j (.inr 1),nc j (.inl 0))
| .inl (.inr (j,⟨4,_⟩)) => (nc j (.inr 1),nc j (.inl 1))
| .inl (.inr (j,⟨5,_⟩)) => (nc j (.inr 2),nc j (.inl 1))
| .inl (.inr (j,⟨6,_⟩)) => (nc j (.inr 2),nc j (.inl 2))
| .inr d => (.inr (d,false),.inr (d,true))

theorem nodeEnds_correct (F : Formula X J) (e : Edge F) :
    edgeEnds F e = (nodeEncode F (nodeEnds F e).1,nodeEncode F (nodeEnds F e).2) := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · fin_cases i <;> rfl
  · fin_cases i <;> rfl
  · rfl

def incidentList (F : Formula X J) : Node F → List (Edge F)
| .inl (.inl (x,⟨0,_⟩)) => [ev x 0,ev x 1]
| .inl (.inl (x,⟨1,_⟩)) => [ev x 1,ev x 2]
| .inl (.inl (x,⟨2,_⟩)) => [ev x 2,ev x 3]
| .inl (.inl (x,⟨3,_⟩)) => [ev x 3,ev (nextOcc F x) 0]
| .inl (.inr (j,.inl ⟨0,_⟩)) => [ec j 0,ec j 3]
| .inl (.inr (j,.inl ⟨1,_⟩)) => [ec j 1,ec j 4,ec j 5]
| .inl (.inr (j,.inl ⟨2,_⟩)) => [ec j 2,ec j 6]
| .inl (.inr (j,.inr ⟨0,_⟩)) => [ec j 0,ec j 1,ec j 2]
| .inl (.inr (j,.inr ⟨1,_⟩)) => [ec j 3,ec j 4]
| .inl (.inr (j,.inr ⟨2,_⟩)) => [ec j 5,ec j 6]
| .inr (d,_) => [.inr d]

omit [Fintype X] in
theorem incident_complete (F : Formula X J) (v : Node F) (e : Edge F) :
    e ∈ incidentList F v ↔ (nodeEnds F e).1 = v ∨ (nodeEnds F e).2 = v := by
  rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
  · rcases e with (⟨y,k⟩|⟨l,k⟩)|z
    · fin_cases i <;> fin_cases k <;>
        simp [incidentList,nodeEnds,ev,nv,prevOcc_eq_iff]
    · fin_cases i <;> fin_cases k <;> simp [incidentList,nodeEnds,ev,nc]
    · fin_cases i <;> simp [incidentList,nodeEnds,ev]
  · rcases e with (⟨y,k⟩|⟨l,k⟩)|z
    · cases i with
      | inl i => fin_cases i <;> fin_cases k <;> simp [incidentList,nodeEnds,ec,nv]
      | inr i => fin_cases i <;> fin_cases k <;> simp [incidentList,nodeEnds,ec,nv]
    · cases i with
      | inl i => fin_cases i <;> fin_cases k <;> simp [incidentList,nodeEnds,ec,nc]
      | inr i => fin_cases i <;> fin_cases k <;> simp [incidentList,nodeEnds,ec,nc]
    · cases i with
      | inl i => fin_cases i <;> simp [incidentList,nodeEnds,ec]
      | inr i => fin_cases i <;> simp [incidentList,nodeEnds,ec]
  · rcases e with (⟨y,k⟩|⟨l,k⟩)|z
    · fin_cases k <;> simp [incidentList,nodeEnds,nv]
    · fin_cases k <;> simp [incidentList,nodeEnds,nc]
    · cases b <;> simp [incidentList,nodeEnds]

omit [Fintype X] in
theorem incident_nodup (F : Formula X J) (v : Node F) :
    (incidentList F v).Nodup := by
  rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
  · fin_cases i <;> simp [incidentList,ev]
  · cases i with
    | inl i => fin_cases i <;> simp [incidentList,ec]
    | inr i => fin_cases i <;> simp [incidentList,ec]
  · simp [incidentList]

theorem actual_incident (F : Formula X J) (v : Node F) (e : Edge F) :
    e ∈ incidentList F v ↔ (edgeEnds F e).1 = nodeEncode F v ∨ (edgeEnds F e).2 = nodeEncode F v := by
  rw [nodeEnds_correct,incident_complete]
  have h : Function.Injective (nodeEncode F) := (nodeEquiv F).injective
  rw [h.eq_iff,h.eq_iff]

-- General edge occupancy constraints read directly from the actual endpoint incidence list.
structure GraphMatching (F : Formula X J) where
  select : Edge F → ℕ
  degree : ∀ v : Node F, ((incidentList F v).map select).sum ≤ 1

def edgeSelection (F : Formula X J) (M : ExtendedMatching F) : Edge F → ℕ
| .inl (.inl (x,⟨0,_⟩)) => (M.base.cycle x.1).i x.2
| .inl (.inl (x,⟨1,_⟩)) => (M.base.cycle x.1).e x.2
| .inl (.inl (x,⟨2,_⟩)) => (M.base.cycle x.1).o x.2
| .inl (.inl (x,⟨3,_⟩)) => (M.base.cycle x.1).q x.2
| .inl (.inr (j,⟨0,_⟩)) => (M.base.clause j).a0
| .inl (.inr (j,⟨1,_⟩)) => (M.base.clause j).a1
| .inl (.inr (j,⟨2,_⟩)) => (M.base.clause j).a2
| .inl (.inr (j,⟨3,_⟩)) => (M.base.clause j).b0
| .inl (.inr (j,⟨4,_⟩)) => (M.base.clause j).b1
| .inl (.inr (j,⟨5,_⟩)) => (M.base.clause j).c1
| .inl (.inr (j,⟨6,_⟩)) => (M.base.clause j).c2
| .inr d => if M.dummy d then 1 else 0

def toGraph (F : Formula X J) (M : ExtendedMatching F) : GraphMatching F where
  select := edgeSelection F M
  degree := by
    intro v
    rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
    · fin_cases i
      · simpa [incidentList,ev,edgeSelection] using (M.base.cycle x.1).ie x.2
      · simpa [incidentList,ev,edgeSelection] using (M.base.cycle x.1).eo x.2
      · simpa [incidentList,ev,edgeSelection] using (M.base.cycle x.1).oq x.2
      · simpa [incidentList,ev,edgeSelection,nextOcc] using (M.base.cycle x.1).qi x.2
    · cases i with
      | inl i =>
        fin_cases i
        · simpa [incidentList,ec,edgeSelection] using (M.base.clause j).p0
        · simpa [incidentList,ec,edgeSelection,Nat.add_assoc] using (M.base.clause j).p1
        · simpa [incidentList,ec,edgeSelection] using (M.base.clause j).p2
      | inr i =>
        fin_cases i
        · simpa [incidentList,ec,edgeSelection,Nat.add_assoc] using (M.base.clause j).ar
        · simpa [incidentList,ec,edgeSelection] using (M.base.clause j).br
        · simpa [incidentList,ec,edgeSelection] using (M.base.clause j).cr
    · simp [incidentList,edgeSelection]
      split <;> omega

def fromGraph (F : Formula X J) (G : GraphMatching F) : ExtendedMatching F where
  base := {
    cycle := fun x => {
      i := fun j => G.select (ev ⟨x,j⟩ 0)
      e := fun j => G.select (ev ⟨x,j⟩ 1)
      o := fun j => G.select (ev ⟨x,j⟩ 2)
      q := fun j => G.select (ev ⟨x,j⟩ 3)
      ie := fun j => by simpa [incidentList,nv] using G.degree (nv ⟨x,j⟩ 0)
      eo := fun j => by simpa [incidentList,nv] using G.degree (nv ⟨x,j⟩ 1)
      oq := fun j => by simpa [incidentList,nv] using G.degree (nv ⟨x,j⟩ 2)
      qi := fun j => by simpa [incidentList,nv,nextOcc] using G.degree (nv ⟨x,j⟩ 3) }
    clause := fun j => {
      a0 := G.select (ec j 0)
      a1 := G.select (ec j 1)
      a2 := G.select (ec j 2)
      b0 := G.select (ec j 3)
      b1 := G.select (ec j 4)
      c1 := G.select (ec j 5)
      c2 := G.select (ec j 6)
      ar := by simpa [incidentList,nc,Nat.add_assoc] using G.degree (nc j (.inr 0))
      br := by simpa [incidentList,nc] using G.degree (nc j (.inr 1))
      cr := by simpa [incidentList,nc] using G.degree (nc j (.inr 2))
      p0 := by simpa [incidentList,nc] using G.degree (nc j (.inl 0))
      p1 := by simpa [incidentList,nc,Nat.add_assoc] using G.degree (nc j (.inl 1))
      p2 := by simpa [incidentList,nc] using G.degree (nc j (.inl 2)) } }
  dummy := fun d => G.select (.inr d) = 1

omit [Fintype X] in
theorem fromGraph_selection (F : Formula X J) (G : GraphMatching F) (e : Edge F) :
    edgeSelection F (fromGraph F G) e = G.select e := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · fin_cases i <;> rfl
  · fin_cases i <;> rfl
  · have h := G.degree (.inr (d,false))
    simp [incidentList] at h
    simp [edgeSelection,fromGraph]
    split <;> omega

#print axioms Node
#print axioms nodeEncode
#print axioms nodeDecode
#print axioms node_decode_encode
#print axioms node_encode_decode
#print axioms nodeEquiv
#print axioms nextOcc
#print axioms prevOcc_next
#print axioms nextOcc_prev
#print axioms prevOcc_eq_iff
#print axioms ev
#print axioms ec
#print axioms nv
#print axioms nc
#print axioms nodeEnds
#print axioms nodeEnds_correct
#print axioms incidentList
#print axioms incident_complete
#print axioms incident_nodup
#print axioms actual_incident
#print axioms GraphMatching
#print axioms edgeSelection
#print axioms toGraph
#print axioms fromGraph
#print axioms fromGraph_selection
#print axioms GraphMatching.mk
#print axioms GraphMatching.select
#print axioms GraphMatching.degree

end Kidney
