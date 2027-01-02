import DeletedBase

namespace TreeNormalized
open TreeAllocation TreeFirstLevel TreeProfile Matrix
noncomputable section
attribute [local instance] Classical.propDecidable

def specializes (a:DegreeField) (r:ℚ) : Prop :=
  ∃p q:DegreePoly, allDiagEval p=r ∧ allDiagEval q=1 ∧
    a=algebraMap DegreePoly DegreeField p/algebraMap DegreePoly DegreeField q

theorem fieldMap_ne_zero {p:DegreePoly} (h:allDiagEval p≠0) :
    algebraMap DegreePoly DegreeField p≠0 := by
  intro hp
  have hz:p=0 := (IsFractionRing.injective DegreePoly DegreeField) (by simpa using hp)
  exact h (by rw [hz,map_zero])

theorem specializes_poly (p:DegreePoly) :
    specializes (algebraMap DegreePoly DegreeField p) (allDiagEval p) :=
  ⟨p,1,rfl,map_one _,by rw [map_one,div_one]⟩

theorem specializes_nonzero {a:DegreeField} {r:ℚ} (h:specializes a r) (hr:r≠0) : a≠0 := by
  obtain ⟨p,q,hp,hq,rfl⟩:=h
  exact div_ne_zero (fieldMap_ne_zero (by rw [hp]; exact hr)) (fieldMap_ne_zero (by rw [hq]; exact one_ne_zero))

theorem specializes_zero : specializes 0 0 := by simpa using specializes_poly (0:DegreePoly)
theorem specializes_one : specializes 1 1 := by simpa using specializes_poly (1:DegreePoly)
theorem specializes_degree (d:ℕ) : specializes (degreeFieldVar d) 1 := by
  simpa [degreeFieldVar,allDiagEval_degree] using specializes_poly (degreeVar d)
theorem specializes_edge : specializes edgeFieldVar 0 := by
  simpa [edgeFieldVar,allDiagEval_edge] using specializes_poly edgeVar

theorem specializes_add {a b:DegreeField} {r s:ℚ} (ha:specializes a r) (hb:specializes b s) :
    specializes (a+b) (r+s) := by
  obtain ⟨p,q,hp,hq,rfl⟩:=ha
  obtain ⟨u,v,hu,hv,rfl⟩:=hb
  refine ⟨p*v+u*q,q*v,by simp [hp,hq,hu,hv],by simp [hq,hv],?_⟩
  simp only [map_add,map_mul]
  have hq':algebraMap DegreePoly DegreeField q≠0 := fieldMap_ne_zero (by rw [hq]; exact one_ne_zero)
  have hv':algebraMap DegreePoly DegreeField v≠0 := fieldMap_ne_zero (by rw [hv]; exact one_ne_zero)
  field_simp

theorem specializes_mul {a b:DegreeField} {r s:ℚ} (ha:specializes a r) (hb:specializes b s) :
    specializes (a*b) (r*s) := by
  obtain ⟨p,q,hp,hq,rfl⟩:=ha
  obtain ⟨u,v,hu,hv,rfl⟩:=hb
  refine ⟨p*u,q*v,by simp [hp,hu],by simp [hq,hv],?_⟩
  simp only [map_mul]
  rw [div_mul_div_comm]

theorem specializes_neg {a:DegreeField} {r:ℚ} (ha:specializes a r) :
    specializes (-a) (-r) := by
  obtain ⟨p,q,hp,hq,rfl⟩:=ha
  exact ⟨-p,q,by simp [hp],hq,by rw [map_neg,neg_div]⟩

theorem specializes_sub {a b:DegreeField} {r s:ℚ} (ha:specializes a r) (hb:specializes b s) :
    specializes (a-b) (r-s) := by
  simpa only [sub_eq_add_neg] using specializes_add ha (specializes_neg hb)

theorem specializes_inv_one {a:DegreeField} (ha:specializes a 1) :
    specializes a⁻¹ 1 := by
  obtain ⟨p,q,hp,hq,rfl⟩:=ha
  exact ⟨q,p,hq,hp,by rw [inv_div]⟩

theorem specializes_div_one {a b:DegreeField} {r:ℚ} (ha:specializes a r) (hb:specializes b 1) :
    specializes (a/b) r := by
  simpa only [div_eq_mul_inv,mul_one] using specializes_mul ha (specializes_inv_one hb)

def Regular (g:Group DegreeField) : Prop :=
  specializes (det0 g) 1 ∧ specializes (det1 g) 1 ∧ ∃r,specializes (ratioB g) r

theorem regular_one : Regular 1 := by exact ⟨specializes_one,specializes_one,⟨0,specializes_zero⟩⟩

theorem regular_mul {g h:Group DegreeField} (hg:Regular g) (hh:Regular h) : Regular (g*h) := by
  obtain ⟨h0,h1,r,hr⟩:=hg
  obtain ⟨h0',h1',s,hs⟩:=hh
  unfold Regular
  rw [det0_mul,det1_mul,ratioB_mul]
  exact ⟨by simpa using specializes_mul h0 h0',by simpa using specializes_mul h1 h1',⟨r+s,specializes_add hr hs⟩⟩

theorem regular_div {g h:Group DegreeField} (hg:Regular g) (hh:Regular h) : Regular (g/h) := by
  obtain ⟨h0,h1,r,hr⟩:=hg
  obtain ⟨h0',h1',s,hs⟩:=hh
  have he0:det0 (g/h)=det0 g/det0 h := by change ((g.2.1/h.2.1:DegreeFieldˣ):DegreeField)=_; simp [det0]
  have he1:det1 (g/h)=det1 g/det1 h := by change ((g.2.2.1/h.2.2.1:DegreeFieldˣ):DegreeField)=_; simp [det1]
  have heB:ratioB (g/h)=ratioB g-ratioB h := rfl
  unfold Regular
  rw [he0,he1,heB]
  exact ⟨specializes_div_one h0 h0',specializes_div_one h1 h1',⟨r-s,specializes_sub hr hs⟩⟩

theorem regular_pow {g:Group DegreeField} (h:Regular g) (n:ℕ) : Regular (g^n) := by
  induction n with
  | zero=>simp [regular_one]
  | succ n ih=>rw [pow_succ]; exact regular_mul ih h

theorem deletedPencil_specializes {L:Type*} {t:Shape} (f:Partial L (Vertex t)) (p:Bool) :
    specializes (deletedPencil degreeFieldVar edgeFieldVar f p).det 1 := by
  let A:=deletedPencil degreeVar edgeVar f p
  have hmap:A.map (algebraMap DegreePoly DegreeField)=deletedPencil degreeFieldVar edgeFieldVar f p :=
    deletedPencil_map _ _ _ _ _
  have he:allDiagEval A.det=1 := by
    rw [RingHom.map_det]
    change (A.map allDiagEval).det=1
    rw [deletedPencil_identity,Matrix.det_one]
  rw [←hmap]
  change specializes ((algebraMap DegreePoly DegreeField).mapMatrix A).det 1
  rw [←RingHom.map_det,←he]
  exact specializes_poly _

theorem deletedB_specializes {L:Type*} {t:Shape} (f:Partial L (Vertex t)) :
    ∃r,specializes (branchB (deletedBranch f)) r := by
  by_cases h:survives f (root t)
  · let A:=deletedPencil degreeVar edgeVar f true
    let v:Survivors f:=⟨root t,h⟩
    let φ:=algebraMap DegreePoly DegreeField
    have hmap:A.map φ=deletedPencil degreeFieldVar edgeFieldVar f true :=
      deletedPencil_map _ _ _ _ _
    refine ⟨allDiagEval (A.adjugate v v),?_⟩
    rw [deletedBranch_B_survived _ h,←hmap]
    change specializes ((φ.mapMatrix A).adjugate v v) _
    rw [←RingHom.map_adjugate]
    change specializes (φ (A.adjugate v v)) _
    exact specializes_poly _
  · exact ⟨0,by rw [deletedBranch_B_removed _ h]; exact specializes_zero⟩

theorem deletedRaw_regular {L:Type*} {t:Shape} (f:Partial L (Vertex t)) :
    Regular (raw (deletedValid f)) := by
  unfold Regular
  change specializes (branchF0 (deletedBranch f)) 1 ∧ specializes (branchF1 (deletedBranch f)) 1 ∧
    ∃r,specializes (branchB (deletedBranch f)/branchF1 (deletedBranch f)) r
  rw [deletedBranch_F0,deletedBranch_F1]
  obtain ⟨r,hr⟩:=deletedB_specializes f
  exact ⟨deletedPencil_specializes f false,deletedPencil_specializes f true,
    ⟨r,specializes_div_one hr (deletedPencil_specializes f true)⟩⟩

theorem rootAlive_regular {g:Group DegreeField} (h:Regular g) :
    specializes (rootAlive degreeFieldVar edgeFieldVar g).2.1 1 ∧
    specializes (rootAlive degreeFieldVar edgeFieldVar g).2.2.1 1 ∧
    specializes (rootAlive degreeFieldVar edgeFieldVar g).2.2.2 1 := by
  obtain ⟨h0,h1,r,hr⟩:=h
  have hz:specializes (edgeFieldVar^2*ratioB g) 0 := by
    simpa [pow_two] using specializes_mul (specializes_mul specializes_edge specializes_edge) hr
  change specializes (det1 g*(degreeFieldVar (Int.toNat (eta g))-edgeFieldVar^2*ratioB g)) 1 ∧
    specializes (det1 g*(degreeFieldVar (Int.toNat (eta g)+1)-edgeFieldVar^2*ratioB g)) 1 ∧
    specializes (det1 g) 1
  exact ⟨by simpa using specializes_mul h1 (specializes_sub (specializes_degree _) hz),
    by simpa using specializes_mul h1 (specializes_sub (specializes_degree _) hz),h1⟩

theorem rootDeleted_regular {g:Group DegreeField} (h:Regular g) :
    specializes (rootDeleted g).2.1 1 ∧ specializes (rootDeleted g).2.2.1 1 ∧ specializes (rootDeleted g).2.2.2 0 :=
  ⟨h.1,h.1,specializes_zero⟩

theorem rawOfOutput_regular (r:RawOutput DegreeField)
    (h0:specializes r.2.1 1) (h1:specializes r.2.2.1 1) (hB:∃s,specializes r.2.2.2 s) :
    Regular (rawOfOutput r) ∧ r.2.1≠0 ∧ r.2.2.1≠0 := by
  have hn0:=specializes_nonzero h0 one_ne_zero
  have hn1:=specializes_nonzero h1 one_ne_zero
  refine ⟨?_,hn0,hn1⟩
  unfold rawOfOutput
  rw [dif_pos hn0,dif_pos hn1]
  unfold Regular
  obtain ⟨s,hs⟩:=hB
  exact ⟨h0,h1,⟨s,specializes_div_one hs h1⟩⟩

theorem firstBase_regular {base:Group DegreeField} (hb:Regular base) (M:ℕ) :
    Regular (firstBase degreeFieldVar edgeFieldVar base M) := by
  have h:=rootAlive_regular (regular_mul regular_one (regular_pow hb M))
  exact (rawOfOutput_regular _ h.1 h.2.1 ⟨1,h.2.2⟩).1

theorem firstReadAlive_regular {base g:Group DegreeField} (hb:Regular base) (hg:Regular g) (M:ℕ) :
    Regular (firstReadAlive degreeFieldVar edgeFieldVar base M g) ∧
      (rootReadAlive degreeFieldVar edgeFieldVar base M g).2.1≠0 ∧
      (rootReadAlive degreeFieldVar edgeFieldVar base M g).2.2.1≠0 := by
  have h:=rootAlive_regular (regular_mul hg (regular_pow hb M))
  have hh:=rawOfOutput_regular _ h.1 h.2.1 ⟨1,h.2.2⟩
  exact ⟨regular_div hh.1 (firstBase_regular hb M),hh.2⟩

theorem firstReadDeleted_regular {base g:Group DegreeField} (hb:Regular base) (hg:Regular g) (M:ℕ) :
    Regular (firstReadDeleted degreeFieldVar edgeFieldVar base M g) ∧
      (rootReadDeleted base M g).2.1≠0 ∧
      (rootReadDeleted base M g).2.2.1≠0 := by
  have h:=rootDeleted_regular (regular_mul hg (regular_pow hb M))
  have hh:=rawOfOutput_regular _ h.1 h.2.1 ⟨0,h.2.2⟩
  exact ⟨regular_div hh.1 (firstBase_regular hb M),hh.2⟩

#print axioms fieldMap_ne_zero
#print axioms specializes_poly
#print axioms specializes_nonzero
#print axioms specializes_zero
#print axioms specializes_one
#print axioms specializes_degree
#print axioms specializes_edge
#print axioms specializes_add
#print axioms specializes_mul
#print axioms specializes_neg
#print axioms specializes_sub
#print axioms specializes_inv_one
#print axioms specializes_div_one
#print axioms regular_one
#print axioms regular_mul
#print axioms regular_div
#print axioms regular_pow
#print axioms deletedPencil_specializes
#print axioms deletedB_specializes
#print axioms deletedRaw_regular
#print axioms rootAlive_regular
#print axioms rootDeleted_regular
#print axioms rawOfOutput_regular
#print axioms firstBase_regular
#print axioms firstReadAlive_regular
#print axioms firstReadDeleted_regular

end
end TreeNormalized
