import Congruence
namespace Paone
open Matrix Finset
def DiagonalCertificate (M:MatrixModel) (sig:ℤ) : Prop :=
    ∃ P:Matrix M.V M.V ℚ,∃ d:M.V→ℚ,
      P.det≠0 ∧ P.transpose*M.C*P=diagonal d ∧ (∀ i,d i≠0) ∧ (∑ i,signRat (d i))=sig
theorem empty_certificate : DiagonalCertificate modelEmpty 0 := by
  refine ⟨1,fun _=>0,?_,?_,?_,?_⟩
  · simp
  · ext i; exact Empty.elim i
  · intro i; exact Empty.elim i
  · simp [modelEmpty]
theorem cons_certificate (A B:MatrixModel) (sa sb:ℤ)
    (ha:DiagonalCertificate A sa) (hb:DiagonalCertificate B sb) :
    DiagonalCertificate (modelCons A B) (sa+sb) := by
  obtain ⟨P,d,hP,hd,hn,hs⟩:=ha
  obtain ⟨Q,e,hQ,he,hm,ht⟩:=hb
  refine ⟨fromBlocks P 0 0 Q,Sum.elim d e,?_,?_,?_,?_⟩
  · change (fromBlocks P 0 0 Q).det≠0
    rw [Matrix.det_fromBlocks_zero₂₁]
    exact mul_ne_zero hP hQ
  · change (fromBlocks P 0 0 Q).transpose * fromBlocks A.C 0 0 B.C * fromBlocks P 0 0 Q=_
    rw [Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply]
    simp only [Matrix.transpose_zero,Matrix.zero_mul,Matrix.mul_zero,zero_add,add_zero]
    rw [Matrix.fromBlocks_multiply]
    simp only [Matrix.zero_mul,Matrix.mul_zero,zero_add,add_zero,hd,he,Matrix.fromBlocks_diagonal]
    rfl
  · intro i
    cases i with
    | inl i=>exact hn i
    | inr i=>exact hm i
  · change (∑ i:A.V⊕B.V,signRat (Sum.elim d e i))=sa+sb
    rw [Fintype.sum_sum_type]
    exact congrArg₂ (·+·) hs ht
theorem node_certificate (k:ℕ) (A:MatrixModel) (sa:ℤ)
    (hA:A.C.det≠0) (hAs:A.C.transpose=A.C) (hp:(k:ℚ)-1-modelResponse A≠0)
    (hc:DiagonalCertificate A sa) :
    DiagonalCertificate (modelNode k A) (sa+signRat ((k:ℚ)-1-modelResponse A)) := by
  obtain ⟨P,d,hP,hd,hn,hs⟩:=hc
  let Q:Matrix (Unit⊕A.V) (Unit⊕A.V) ℚ:=rootCongruence A.C A.u
  let T:Matrix (Unit⊕A.V) (Unit⊕A.V) ℚ:=fromBlocks 1 0 0 P
  let pv:ℚ:=(k:ℚ)-1-modelResponse A
  refine ⟨Q*T,Sum.elim (fun _=>pv) d,?_,?_,?_,?_⟩
  · change (Q*T).det≠0
    rw [Matrix.det_mul]
    unfold Q T
    rw [rootCongruence_det,Matrix.det_fromBlocks_zero₂₁,Matrix.det_one,one_mul,one_mul]
    exact hP
  · change (Q*T).transpose*rootMatrix ((k:ℚ)-1) A.C A.u*(Q*T)=_
    rw [Matrix.transpose_mul]
    calc
      _=T.transpose*(Q.transpose*rootMatrix ((k:ℚ)-1) A.C A.u*Q)*T := by noncomm_ring
      _=T.transpose*fromBlocks (fun _ _=>pv) 0 0 A.C*T := by
        unfold Q pv
        rw [root_schur_congruence _ _ _ hA hAs]
        rfl
      _=_ := by
        unfold T
        rw [Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply]
        simp only [Matrix.transpose_one,Matrix.transpose_zero,Matrix.one_mul,Matrix.zero_mul,Matrix.mul_zero,zero_add,add_zero]
        rw [Matrix.fromBlocks_multiply]
        simp only [Matrix.mul_one,Matrix.zero_mul,Matrix.mul_zero,zero_add,add_zero,hd]
        have hdiag : (fun (_ _:Unit)=>pv : Matrix Unit Unit ℚ)=diagonal (fun _=>pv) := by
          ext i j
          cases i; cases j
          simp
        rw [hdiag,Matrix.fromBlocks_diagonal]
        rfl
  · intro i
    cases i with
    | inl i=>exact hp
    | inr i=>exact hn i
  · change (∑ i:Unit⊕A.V,signRat (Sum.elim (fun _=>pv) d i))=sa+signRat pv
    rw [Fintype.sum_sum_type]
    simp [hs,add_comm]
mutual
theorem tree_diagonal_certificate (t:RootedTree) : DiagonalCertificate (treeModel t) (treeResponse t).sig := by
  cases t with
  | node f=>
    obtain ⟨hC,hr⟩:=forestModel_correct f
    have hp:((forestResponse f).count:ℚ)-1-modelResponse (forestModel f)≠0 := by
      rw [hr]
      exact root_pivot_nonzero f
    have h:=node_certificate _ _ (forestResponse f).sig hC (forestModel_symmetric f) hp (forest_diagonal_certificate f)
    rw [hr] at h
    exact h
theorem forest_diagonal_certificate (f:Forest) : DiagonalCertificate (forestModel f) (forestResponse f).sig := by
  cases f with
  | nil=>exact empty_certificate
  | cons t f=>exact cons_certificate _ _ _ _ (tree_diagonal_certificate t) (forest_diagonal_certificate f)
end
theorem actual_rooted_tree_elimination (t:RootedTree) :
    DiagonalCertificate (treeModel t) (treeResponse t).sig ∧
    (treeModel t).C.det≠0 ∧ HasParity (modelResponse (treeModel t)) 1 ∧
    (treeResponse t).sig≤0 ∧
    ((treeResponse t).sig=0→modelResponse (treeModel t)=1) ∧
    ((treeResponse t).sig= -1→modelResponse (treeModel t)<0→modelResponse (treeModel t)= -1) :=
  ⟨tree_diagonal_certificate t,actual_root_matrix_response t⟩
end Paone

#print axioms Paone.DiagonalCertificate
#print axioms Paone.empty_certificate
#print axioms Paone.cons_certificate
#print axioms Paone.node_certificate
#print axioms Paone.tree_diagonal_certificate
#print axioms Paone.forest_diagonal_certificate
#print axioms Paone.actual_rooted_tree_elimination
