import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
open scoped BigOperators
namespace FourSheetLift
abbrev Sheet := Bool × Bool
variable {I : Type*} [Fintype I] [DecidableEq I]
def liftAdj (A : I → I → Bool) (u v : I × Sheet) : Prop :=
  if u.1 = v.1 then u.2 ≠ v.2
  else if A u.1 v.1 then u.2.1 = v.2.1 else u.2.2 = v.2.2
def liftGraph (A : I → I → Bool) (hsym : ∀ i j, A i j = A j i) :
  SimpleGraph (I × Sheet) where
  Adj := liftAdj A
  symm := by
    intro u v h
    unfold liftAdj at *
    by_cases hv : u.1 = v.1
    · rw [if_pos hv] at h
      rw [if_pos hv.symm]
      exact Ne.symm h
    · rw [if_neg hv] at h
      rw [if_neg (Ne.symm hv),← hsym u.1 v.1]
      cases hb : A u.1 v.1
      · simp only [hb, Bool.false_eq_true, if_false] at h ⊢
        exact h.symm
      · simp only [hb, if_true] at h ⊢
        exact h.symm
  loopless := by
    constructor
    intro u
    simp [liftAdj]
instance liftAdjDecidable (A : I → I → Bool) (u v : I×Sheet) : Decidable (liftAdj A u v) := by
  unfold liftAdj
  infer_instance
omit [Fintype I] in
theorem lift_connected_two (A : I → I → Bool) (u v : I×Sheet) :
  u = v ∨ liftAdj A u v ∨ ∃ w, liftAdj A u w ∧ liftAdj A w v := by
  by_cases he : u = v
  · exact Or.inl he
  · right
    by_cases hf : u.1 = v.1
    · left
      simp only [liftAdj, hf, if_pos]
      exact fun h => he (Prod.ext hf h)
    · by_cases hA : A u.1 v.1
      · by_cases hg : u.2.1 = v.2.1
        · exact Or.inl (by simp [liftAdj,hf,hA,hg])
        · right
          refine ⟨(v.1,(u.2.1,v.2.2)),?_,?_⟩
          · simp [liftAdj,hf,hA]
          · simp [liftAdj]
            intro h
            have hh := congrArg (fun p : Sheet => p.1) h
            exact hg hh
      · by_cases hg : u.2.2 = v.2.2
        · exact Or.inl (by simp [liftAdj,hf,hA,hg])
        · right
          refine ⟨(v.1,(v.2.1,u.2.2)),?_,?_⟩
          · simp [liftAdj,hf,hA]
          · simp [liftAdj]
            intro h
            have hh := congrArg (fun p : Sheet => p.2) h
            exact hg hh
def neighborCount (A : I → I → Bool) (u : I×Sheet) : ℕ :=
  (Finset.univ.filter fun v => liftAdj A u v).card
omit [Fintype I] in
theorem sheet_count (A : I → I → Bool) (i j : I) (g : Sheet) :
  (∑ h : Sheet, if liftAdj A (i,g) (j,h) then (1:ℕ) else 0) =
    if i = j then 3 else 2 := by
  obtain ⟨g1,g2⟩ := g
  by_cases he : i = j
  · cases g1 <;> cases g2 <;> simp [liftAdj,he,Fintype.sum_prod_type]
  · cases ha : A i j <;> cases g1 <;> cases g2 <;> simp [liftAdj,he,ha]
    all_goals decide
theorem exact_degree (A : I → I → Bool) (u : I×Sheet) :
  neighborCount A u = 2*Fintype.card I + 1 := by
  classical
  rw [neighborCount, Finset.card_eq_sum_ones]
  simp only [Finset.sum_filter]
  rw [Fintype.sum_prod_type]
  simp_rw [sheet_count]
  have h : (∑ j : I, if u.1 = j then (3:ℕ) else 2) =
      ∑ j : I, (2 + if j = u.1 then 1 else 0) := by
    apply Finset.sum_congr rfl
    intro j hj
    by_cases he : j = u.1
    · simp [he]
    · simp [he,Ne.symm he]
  rw [h,Finset.sum_add_distrib]
  simp
  ring
variable {R : Type*} [CommRing R]
def chi (g : Sheet) : R := if g.1 then -1 else 1
def binary (b : Bool) : R := if b then 1 else 0
def liftedMatrix (A : I → I → Bool) : Matrix (I×Sheet) (I×Sheet) R :=
  fun u v => if liftAdj A u v then 1 else 0
def sourceMatrix (A : I → I → Bool) : Matrix I I R :=
  fun i j => if i = j then -1 else 2 * binary (A i j)
def liftVector (v : I → R) : I×Sheet → R := fun u => v u.1 * chi u.2
omit [Fintype I] in
theorem sheet_character_sum (A : I → I → Bool) (i j : I) (g : Sheet) :
  ∑ h : Sheet, (if liftAdj A (i,g) (j,h) then (1:R) else 0) * chi h =
    sourceMatrix A i j * chi g := by
  obtain ⟨g1,g2⟩ := g
  by_cases he : i = j
  · cases g1 <;> cases g2 <;> simp [liftAdj,he,Fintype.sum_prod_type,chi,sourceMatrix]
  · cases ha : A i j <;> cases g1 <;> cases g2 <;>
      simp [liftAdj,he,ha,Fintype.sum_prod_type,chi,sourceMatrix,binary]
theorem exact_intertwine (A : I → I → Bool) (v : I → R) :
  (liftedMatrix A).mulVec (liftVector v) = liftVector ((sourceMatrix A).mulVec v) := by
  classical
  funext u
  simp only [Matrix.mulVec, dotProduct, liftedMatrix, liftVector]
  rw [Fintype.sum_prod_type,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j hj
  rw [show (∑ h : Sheet, (if liftAdj A u (j,h) then (1:R) else 0) * (v j * chi h)) =
      v j * ∑ h : Sheet, (if liftAdj A u (j,h) then (1:R) else 0) * chi h by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro h hh
    ring]
  rw [sheet_character_sum A u.1 j u.2]
  ring
omit [Fintype I] [DecidableEq I] in
theorem lift_injective : Function.Injective (liftVector (I:=I) (R:=R)) := by
  intro v w h
  funext i
  have H := congrFun h (i,(false,false))
  simpa [liftVector,chi] using H
theorem eigenvalue_lift (A : I → I → Bool) (v : I → R) (lamb : R)
  (hv : v ≠ 0) (h : (sourceMatrix A).mulVec v = lamb • v) :
  liftVector v ≠ 0 ∧ (liftedMatrix A).mulVec (liftVector v) = lamb • liftVector v := by
  constructor
  · intro h0
    apply hv
    apply lift_injective
    rw [h0]
    funext u
    simp [liftVector]
  · rw [exact_intertwine,h]
    funext u
    simp [liftVector,mul_assoc]
omit [Fintype I] in
theorem nonadjacent_pair (A : I → I → Bool) (i j : I) (hij : i ≠ j) :
  (i,(false,false)) ≠ (j,(true,true)) ∧
    ¬liftAdj A (i,(false,false)) (j,(true,true)) := by
  constructor
  · intro h
    exact hij (congrArg Prod.fst h)
  · cases hA : A i j <;> simp [liftAdj,hij,hA]
omit [DecidableEq I] in
theorem card_vertices : Fintype.card (I×Sheet) = 4*Fintype.card I := by
  simp [Sheet,Fintype.card_prod,mul_comm]
omit [Fintype I] in
theorem source_matrix_entry (A : I → I → Bool) (hdiag : ∀ i, A i i = false) (i j : I) :
  sourceMatrix (R:=R) A i j = 2 * binary (A i j) - (if i = j then 1 else 0) := by
  by_cases he : i = j
  · subst j
    simp [sourceMatrix,binary,hdiag]
  · simp [sourceMatrix,he]
omit [Fintype I] in
theorem adjMatrix_literal (A : I → I → Bool) (hsym : ∀ i j, A i j = A j i) :
  letI : DecidableRel (liftGraph A hsym).Adj := fun u v => liftAdjDecidable A u v
  (liftGraph A hsym).adjMatrix R = liftedMatrix A := by
  rfl
theorem actual_graph_degree (A : I → I → Bool) (hsym : ∀ i j, A i j = A j i) (u : I×Sheet) :
  letI : DecidableRel (liftGraph A hsym).Adj := fun u v => liftAdjDecidable A u v
  (liftGraph A hsym).degree u = 2*Fintype.card I+1 := by
  letI : DecidableRel (liftGraph A hsym).Adj := fun u v => liftAdjDecidable A u v
  rw [SimpleGraph.degree, SimpleGraph.neighborFinset_eq_filter]
  exact exact_degree A u
def binaryMatrix (A : I → I → Bool) : Matrix I I R := fun i j => binary (A i j)
omit [Fintype I] in
theorem source_twoA_sub_I (A : I → I → Bool) (hdiag : ∀ i, A i i = false) :
  sourceMatrix (R:=R) A = 2 • binaryMatrix A - 1 := by
  ext i j
  rw [source_matrix_entry A hdiag]
  simp [binaryMatrix,Matrix.one_apply, nsmul_eq_mul]
theorem affine_eigenvalue (A : I → I → Bool) (hdiag : ∀ i, A i i = false)
  (v : I → R) (lamb : R) (h : (binaryMatrix A).mulVec v = lamb • v) :
  (sourceMatrix A).mulVec v = (2*lamb-1) • v := by
  classical
  funext i
  simp only [Matrix.mulVec,dotProduct]
  simp_rw [source_matrix_entry A hdiag,sub_mul,Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum]
  have hi := congrFun h i
  change (∑ j : I, binary (A i j) * v j) = lamb * v i at hi
  rw [hi]
  simp [Pi.smul_apply]
  ring
theorem original_eigenvalue_lift (A : I → I → Bool) (hdiag : ∀ i, A i i = false)
  (v : I → R) (lamb : R) (hv : v ≠ 0) (h : (binaryMatrix A).mulVec v = lamb • v) :
  liftVector v ≠ 0 ∧ (liftedMatrix A).mulVec (liftVector v) = (2*lamb-1) • liftVector v :=
  eigenvalue_lift A v (2*lamb-1) hv (affine_eigenvalue A hdiag v lamb h)
omit [Fintype I] in
theorem actual_ediam_le_two (A : I → I → Bool) (hsym : ∀ i j, A i j = A j i) :
  (liftGraph A hsym).ediam ≤ 2 := by
  apply SimpleGraph.ediam_le_of_edist_le
  intro u v
  rcases lift_connected_two A u v with h|h|⟨w,h1,h2⟩
  · subst v
    simp
  · have h' : (liftGraph A hsym).Adj u v := h
    rw [SimpleGraph.edist_eq_one_iff_adj.mpr h']
    decide
  · have h1' : (liftGraph A hsym).Adj u w := h1
    have h2' : (liftGraph A hsym).Adj w v := h2
    have H := (liftGraph A hsym).edist_triangle (u:=u) (v:=w) (w:=v)
    rw [SimpleGraph.edist_eq_one_iff_adj.mpr h1',SimpleGraph.edist_eq_one_iff_adj.mpr h2'] at H
    exact H
omit [Fintype I] in
theorem actual_diameter_two (A : I → I → Bool) (hsym : ∀ i j, A i j = A j i)
  (i j : I) (hij : i ≠ j) : (liftGraph A hsym).diam = 2 := by
  let u : I×Sheet := (i,(false,false))
  let v : I×Sheet := (j,(true,true))
  have hn : u ≠ v ∧ ¬liftAdj A u v := nonadjacent_pair A i j hij
  have hc : ∃ w, liftAdj A u w ∧ liftAdj A w v :=
    (lift_connected_two A u v).resolve_left hn.1 |>.resolve_left hn.2
  obtain ⟨w,h1,h2⟩ := hc
  have h1' : (liftGraph A hsym).Adj u w := h1
  have h2' : (liftGraph A hsym).Adj w v := h2
  have H : (liftGraph A hsym).edist u v = 2 := by
    apply SimpleGraph.edist_eq_two_iff.mpr
    exact ⟨hn.1,hn.2,⟨w,(liftGraph A hsym).mem_commonNeighbors.mpr ⟨h1',h2'.symm⟩⟩⟩
  have Hd : (liftGraph A hsym).ediam = 2 :=
    le_antisymm (actual_ediam_le_two A hsym) (H ▸ SimpleGraph.edist_le_ediam (G:=liftGraph A hsym) (u:=u) (v:=v))
  simp [SimpleGraph.diam,Hd]
end FourSheetLift
#print axioms FourSheetLift.Sheet
#print axioms FourSheetLift.liftAdj
#print axioms FourSheetLift.liftGraph
#print axioms FourSheetLift.lift_connected_two
#print axioms FourSheetLift.neighborCount
#print axioms FourSheetLift.sheet_count
#print axioms FourSheetLift.exact_degree
#print axioms FourSheetLift.chi
#print axioms FourSheetLift.binary
#print axioms FourSheetLift.liftedMatrix
#print axioms FourSheetLift.sourceMatrix
#print axioms FourSheetLift.liftVector
#print axioms FourSheetLift.sheet_character_sum
#print axioms FourSheetLift.exact_intertwine
#print axioms FourSheetLift.lift_injective
#print axioms FourSheetLift.eigenvalue_lift
#print axioms FourSheetLift.nonadjacent_pair
#print axioms FourSheetLift.card_vertices
#print axioms FourSheetLift.source_matrix_entry
#print axioms FourSheetLift.adjMatrix_literal
#print axioms FourSheetLift.actual_graph_degree
#print axioms FourSheetLift.binaryMatrix
#print axioms FourSheetLift.source_twoA_sub_I
#print axioms FourSheetLift.affine_eigenvalue
#print axioms FourSheetLift.original_eigenvalue_lift
#print axioms FourSheetLift.actual_ediam_le_two
#print axioms FourSheetLift.actual_diameter_two
