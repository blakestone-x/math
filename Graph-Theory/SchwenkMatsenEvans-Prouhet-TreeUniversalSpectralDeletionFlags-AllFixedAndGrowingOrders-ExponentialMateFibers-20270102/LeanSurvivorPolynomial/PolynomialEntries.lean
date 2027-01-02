import ActualCounts

namespace TreeNormalized
open TreeProfile TreeAllocation TreeFirstLevel Matrix
noncomputable section
attribute [local instance] Classical.propDecidable

def IsPolynomial (a:DegreeField) : Prop :=
  ∃p:DegreePoly, algebraMap DegreePoly DegreeField p=a

def PolynomialEntries {U W:Type*} (A:Matrix U W DegreeField) : Prop :=
  ∀i j,IsPolynomial (A i j)

theorem isPolynomial_zero : IsPolynomial 0 := ⟨0,map_zero _⟩
theorem isPolynomial_one : IsPolynomial 1 := ⟨1,map_one _⟩
theorem isPolynomial_degree (d:ℕ) : IsPolynomial (degreeFieldVar d) := ⟨degreeVar d,rfl⟩
theorem isPolynomial_edge : IsPolynomial edgeFieldVar := ⟨edgeVar,rfl⟩

theorem polynomial_map {U W:Type*} (A:Matrix U W DegreePoly) :
    PolynomialEntries (A.map (algebraMap DegreePoly DegreeField)) := fun i j=>⟨A i j,rfl⟩

theorem polynomial_reindex {U W A B:Type*} {M:Matrix U W DegreeField}
    (h:PolynomialEntries M) (e:U≃A) (f:W≃B) : PolynomialEntries (Matrix.reindex e f M) :=
  fun i j=>h (e.symm i) (f.symm j)

theorem polynomial_fromBlocks {U W A B:Type*}
    {M:Matrix U A DegreeField} {N:Matrix U B DegreeField}
    {P:Matrix W A DegreeField} {Q:Matrix W B DegreeField}
    (hm:PolynomialEntries M) (hn:PolynomialEntries N) (hp:PolynomialEntries P) (hq:PolynomialEntries Q) :
    PolynomialEntries (Matrix.fromBlocks M N P Q) := by
  intro i j
  cases i <;> cases j
  · exact hm _ _
  · exact hn _ _
  · exact hp _ _
  · exact hq _ _

theorem polynomial_zero_matrix {U W:Type*} : PolynomialEntries (0:Matrix U W DegreeField) :=
  fun _ _=>isPolynomial_zero

def PolynomialBranch (b:Branch DegreeField) : Prop :=
  PolynomialEntries b.absent ∧ PolynomialEntries b.present

theorem deletedBranch_polynomial {L:Type*} {t:Shape} (f:Partial L (Vertex t)) :
    PolynomialBranch (deletedBranch f) := by
  have h0 : (deletedPencil degreeVar edgeVar f false).map (algebraMap DegreePoly DegreeField)=deletedPencil degreeFieldVar edgeFieldVar f false := deletedPencil_map _ _ _ _ _
  have h1 : (deletedPencil degreeVar edgeVar f true).map (algebraMap DegreePoly DegreeField)=deletedPencil degreeFieldVar edgeFieldVar f true := deletedPencil_map _ _ _ _ _
  constructor
  · change PolynomialEntries (Matrix.reindex _ _ (deletedPencil degreeFieldVar edgeFieldVar f false))
    apply polynomial_reindex
    rw [←h0]
    exact polynomial_map _
  · change PolynomialEntries (Matrix.reindex _ _ (deletedPencil degreeFieldVar edgeFieldVar f true))
    apply polynomial_reindex
    rw [←h1]
    exact polynomial_map _

theorem attached_polynomial {b:Branch DegreeField} (hb:PolynomialBranch b) :
    PolynomialEntries (branchAttached edgeFieldVar b).mat ∧ PolynomialEntries (branchAttached edgeFieldVar b).row := by
  unfold branchAttached
  cases b.survivingRoot with
  | none=>exact ⟨hb.2,polynomial_zero_matrix⟩
  | some r=>
    refine ⟨hb.2,?_⟩
    intro i j
    change IsPolynomial (if j=r then edgeFieldVar else 0)
    split
    · exact isPolynomial_edge
    · exact isPolynomial_zero

theorem detached_polynomial {b:Branch DegreeField} (hb:PolynomialBranch b) :
    PolynomialEntries (branchDetached b).mat := hb.1

theorem forestMatrix_polynomial (cs:List (Child DegreeField))
    (h:∀c∈cs,PolynomialEntries c.mat) : PolynomialEntries (forestMatrix cs) := by
  induction cs with
  | nil=>exact polynomial_zero_matrix
  | cons c cs ih=>
    change PolynomialEntries (Matrix.fromBlocks c.mat 0 0 (forestMatrix cs))
    exact polynomial_fromBlocks (h c (by simp)) polynomial_zero_matrix polynomial_zero_matrix
      (ih (fun d hd=>h d (by simp [hd])))

theorem forestRow_polynomial (cs:List (Child DegreeField))
    (h:∀c∈cs,PolynomialEntries c.row) : PolynomialEntries (forestRow cs) := by
  induction cs with
  | nil=>exact polynomial_zero_matrix
  | cons c cs ih=>
    intro i j
    cases j with
    | inl a=>exact h c (by simp) i a
    | inr b=>exact ih (fun d hd=>h d (by simp [hd])) i b

theorem assembledMatrix_polynomial (bs:List (Branch DegreeField)) (p:ℕ)
    (h:∀b∈bs,PolynomialBranch b) :
    PolynomialEntries (assembledMatrix degreeFieldVar edgeFieldVar p bs) := by
  unfold assembledMatrix outerRoot
  have hm:∀c∈bs.map (branchAttached edgeFieldVar),PolynomialEntries c.mat := by
    intro c hc
    obtain ⟨b,hb,rfl⟩:=List.mem_map.mp hc
    exact (attached_polynomial (h b hb)).1
  have hr:∀c∈bs.map (branchAttached edgeFieldVar),PolynomialEntries c.row := by
    intro c hc
    obtain ⟨b,hb,rfl⟩:=List.mem_map.mp hc
    exact (attached_polynomial (h b hb)).2
  have hrow:=forestRow_polynomial _ hr
  exact polynomial_fromBlocks (fun _ _=>isPolynomial_degree _) hrow (fun i j=>hrow j i) (forestMatrix_polynomial _ hm)

theorem removedMatrix_polynomial (bs:List (Branch DegreeField))
    (h:∀b∈bs,PolynomialBranch b) : PolynomialEntries (rootRemovedMatrix bs) := by
  unfold rootRemovedMatrix
  apply forestMatrix_polynomial
  intro c hc
  obtain ⟨b,hb,rfl⟩:=List.mem_map.mp hc
  exact detached_polynomial (h b hb)

theorem assembledAlive_polynomial (bs:List (Branch DegreeField))
    (h:∀b∈bs,PolynomialBranch b) :
    PolynomialBranch (assembledAliveBranch degreeFieldVar edgeFieldVar bs) := by
  exact ⟨polynomial_reindex (assembledMatrix_polynomial bs 0 h) _ _,
    polynomial_reindex (assembledMatrix_polynomial bs 1 h) _ _⟩

theorem assembledDeleted_polynomial (bs:List (Branch DegreeField))
    (h:∀b∈bs,PolynomialBranch b) :
    PolynomialBranch (assembledDeletedBranch bs) :=
  ⟨polynomial_reindex (removedMatrix_polynomial bs h) _ _,polynomial_reindex (removedMatrix_polynomial bs h) _ _⟩

theorem branchList_polynomial {L:Type*} {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (hp:∀i f,PolynomialBranch (p i f).1) (n:ℕ)
    (f:Partial L (vertexUnion V n)) : ∀b∈(branchList p n f).map Subtype.val,PolynomialBranch b := by
  have hh : ∀b∈branchList p n f,PolynomialBranch b.1 := by
    induction n with
    | zero=>intro b hb; simp [branchList] at hb
    | succ n ih=>
      intro b hb
      simp only [branchList,List.mem_append,List.mem_singleton] at hb
      rcases hb with hb|rfl
      · exact ih (left f) b hb
      · exact hp n (right f)
  intro b hb
  obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hb
  exact hh a ha

theorem assembleMarked_polynomial {L:Type*} [Fintype L] {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Valid DegreeField) (hr:∀i f,Regular (raw (p i f)))
    (hp:∀i f,PolynomialBranch (p i f).1) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    PolynomialBranch (assembleMarked p hr n f).1 := by
  unfold assembleMarked
  dsimp
  split
  · exact assembledAlive_polynomial _ (branchList_polynomial p hp n (right f))
  · exact assembledDeleted_polynomial _ (branchList_polynomial p hp n (right f))

theorem mixedBranch_polynomial {L:Type*} (M s i:ℕ) (f:Partial L (Vertex L0)) :
    PolynomialBranch (mixedBranch M s i f).1 := by
  unfold mixedBranch baseBranch0 baseBranch1
  split <;> exact deletedBranch_polynomial _

theorem firstActualBranch_polynomial {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    PolynomialBranch (firstActualBranch M s f).1 :=
  assembleMarked_polynomial _ _ (mixedBranch_polynomial M s) M f

theorem parityActualChild_polynomial {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (i:ℕ)
    (f:Partial L (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i)) :
    PolynomialBranch (parityActualChild M ε i f).1 :=
  firstActualBranch_polynomial _ _ _

theorem parityActualBranch_polynomial {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    PolynomialBranch (parityActualBranch M ε f).1 :=
  assembleMarked_polynomial _ _ (parityActualChild_polynomial M ε) _ f

theorem polynomialEntry_det {U:Type*} [Fintype U] [DecidableEq U] (A:Matrix U U DegreeField)
    (h:PolynomialEntries A) : IsPolynomial A.det := by
  let P:Matrix U U DegreePoly:=fun i j=>(h i j).choose
  have he:P.map (algebraMap DegreePoly DegreeField)=A := by
    ext i j
    exact (h i j).choose_spec
  refine ⟨P.det,?_⟩
  rw [RingHom.map_det]
  change (P.map (algebraMap DegreePoly DegreeField)).det=A.det
  rw [he]

theorem polynomialEntry_adjugate {U:Type*} [Fintype U] [DecidableEq U] (A:Matrix U U DegreeField)
    (h:PolynomialEntries A) (i j:U) : IsPolynomial (A.adjugate i j) := by
  let P:Matrix U U DegreePoly:=fun i j=>(h i j).choose
  have he:P.map (algebraMap DegreePoly DegreeField)=A := by
    ext i j
    exact (h i j).choose_spec
  refine ⟨P.adjugate i j,?_⟩
  change (((algebraMap DegreePoly DegreeField).mapMatrix P.adjugate) i j)=_
  rw [RingHom.map_adjugate]
  change ((P.map (algebraMap DegreePoly DegreeField)).adjugate i j)=_
  rw [he]

theorem polynomialOutput_of_branch (b:Valid DegreeField) (h:PolynomialBranch b.1) :
    IsPolynomial (actualOutput b).2.1 ∧ IsPolynomial (actualOutput b).2.2.1 ∧ IsPolynomial (actualOutput b).2.2.2 := by
  change IsPolynomial b.1.absent.det ∧ IsPolynomial b.1.present.det ∧ IsPolynomial (branchB b.1)
  refine ⟨polynomialEntry_det _ h.1,polynomialEntry_det _ h.2,?_⟩
  unfold branchB
  cases b.1.survivingRoot with
  | none=>exact isPolynomial_zero
  | some r=>exact polynomialEntry_adjugate _ h.2 r r

theorem actual_determinants_polynomial {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    IsPolynomial (actualOutput (parityActualBranch M ε f)).2.1 ∧
      IsPolynomial (actualOutput (parityActualBranch M ε f)).2.2.1 ∧
      IsPolynomial (actualOutput (parityActualBranch M ε f)).2.2.2 :=
  polynomialOutput_of_branch _ (parityActualBranch_polynomial M ε f)

#print axioms isPolynomial_zero
#print axioms isPolynomial_one
#print axioms isPolynomial_degree
#print axioms isPolynomial_edge
#print axioms polynomial_map
#print axioms polynomial_reindex
#print axioms polynomial_fromBlocks
#print axioms polynomial_zero_matrix
#print axioms deletedBranch_polynomial
#print axioms attached_polynomial
#print axioms detached_polynomial
#print axioms forestMatrix_polynomial
#print axioms forestRow_polynomial
#print axioms assembledMatrix_polynomial
#print axioms removedMatrix_polynomial
#print axioms assembledAlive_polynomial
#print axioms assembledDeleted_polynomial
#print axioms branchList_polynomial
#print axioms assembleMarked_polynomial
#print axioms mixedBranch_polynomial
#print axioms firstActualBranch_polynomial
#print axioms parityActualChild_polynomial
#print axioms parityActualBranch_polynomial
#print axioms polynomialEntry_det
#print axioms polynomialEntry_adjugate
#print axioms polynomialOutput_of_branch
#print axioms actual_determinants_polynomial

end
end TreeNormalized
