import RankOne
noncomputable section
namespace GrauR14
open scoped BigOperators

def colOf (x:Vec) : Col := ![x 1,x 2]
def rowOf (x:Vec) : Row := ![x 3,x 4,x 5,x 6]
def embed1 (a:Col) : Vec := a 0•basis 1+a 1•basis 2
def embed2 (a:Row) : Vec := a 0•basis 3+a 1•basis 4+a 2•basis 5+a 3•basis 6

lemma mask0_eq (x:Vec) : mask 0 x=x 0•basis 0 := by
  funext k; fin_cases k <;> simp [mask,grade,basisWord,basis,Pi.smul_apply,smul_eq_mul]
lemma mask1_eq (x:Vec) : mask 1 x=embed1 (colOf x) := by
  funext k; fin_cases k <;> simp [mask,grade,basisWord,basis,embed1,colOf,Pi.smul_apply,smul_eq_mul]
lemma mask2_eq (x:Vec) : mask 2 x=embed2 (rowOf x) := by
  funext k; fin_cases k <;> simp [mask,grade,basisWord,basis,embed2,rowOf,Pi.smul_apply,smul_eq_mul]
lemma colOf_nonzero (x:Vec) (h:mask 1 x≠0) : colOf x≠0 := by
  intro hz; rw [mask1_eq,hz] at h; exact h (by simp [embed1])
lemma rowOf_nonzero (x:Vec) (h:mask 2 x≠0) : rowOf x≠0 := by
  intro hz; rw [mask2_eq,hz] at h; exact h (by simp [embed2])

lemma mulVec_embed11 (a b:Col) : mulVec (embed1 a) (embed1 b)=
    embed2 ![a 0*b 0,a 0*b 1,a 1*b 0,a 1*b 1] := by
  simp only [embed1,embed2,mulVec_add_left,mulVec_add_right,mulVec_smul_left,mulVec_smul_right,mulVec_basis]
  have h11:mulBasis 1 1=basis 3:=by rw [←wordEval_basis 3]; rfl
  have h12:mulBasis 1 2=basis 4:=by rw [←wordEval_basis 4]; rfl
  have h21:mulBasis 2 1=basis 5:=by rw [←wordEval_basis 5]; rfl
  have h22:mulBasis 2 2=basis 6:=by rw [←wordEval_basis 6]; rfl
  rw [h11,h12,h21,h22]
  simp [smul_smul,mul_comm,add_assoc,add_left_comm]
#print axioms mulVec_embed11
lemma embed2_tensor_ne_zero (a b:Col) (ha:a≠0) (hb:b≠0) :
    embed2 ![a 0*b 0,a 0*b 1,a 1*b 0,a 1*b 1]≠0 := by
  intro hz
  have e0:=congrFun hz (3:Fin 14)
  have e1:=congrFun hz (4:Fin 14)
  have e2:=congrFun hz (5:Fin 14)
  have e3:=congrFun hz (6:Fin 14)
  simp [embed2,basis,Pi.smul_apply,smul_eq_mul] at e0 e1 e2 e3
  rcases F_eq01 (a 0) with h0|h0
  · rcases F_eq01 (a 1) with h1|h1
    · apply ha; funext k; fin_cases k <;> assumption
    · rw [h1,one_mul] at e2 e3
      apply hb; funext k; fin_cases k <;> assumption
  · rw [h0,one_mul] at e0 e1
    apply hb; funext k; fin_cases k <;> assumption
#print axioms embed2_tensor_ne_zero

lemma mulVec_embed12 (a:Col) (b:Row) : mulVec (embed1 a) (embed2 b)=reduce3 (tensor12 a b) := by
  simp only [embed1,embed2,mulVec_add_left,mulVec_add_right,mulVec_smul_left,mulVec_smul_right,mulVec_basis,mulBasis,reduce3,Fin.sum_univ_succ]
  simp [basisWord,cubeWord,tensor12,smul_smul,mul_comm,add_assoc,add_left_comm]
#print axioms mulVec_embed12
set_option maxHeartbeats 0 in
lemma mulVec_embed21 (a:Row) (b:Col) : mulVec (embed2 a) (embed1 b)=reduce3 (tensor21 a b) := by
  simp only [embed1,embed2,mulVec_add_left,mulVec_add_right,mulVec_smul_left,mulVec_smul_right,mulVec_basis,mulBasis,reduce3,Fin.sum_univ_succ]
  simp [basisWord,cubeWord,tensor21,smul_smul,mul_comm,add_assoc,add_left_comm]
#print axioms mulVec_embed21

lemma mask0_nonzero_unit (x:Vec) (h:mask 0 x≠0) : mask 0 x=basis 0 := by
  rw [mask0_eq]
  rcases F_eq01 (x 0) with hz|ho
  · rw [mask0_eq,hz,zero_smul] at h; contradiction
  · rw [ho,one_smul]

theorem low_nonzero_vec (i j:ℕ) (h:i+j<4) (x y:Vec) (hx:mask i x≠0) (hy:mask j y≠0) :
    mulVec (mask i x) (mask j y)≠0 := by
  by_cases hi:i=0
  · subst i; rw [mask0_nonzero_unit x hx,mulVec_one_left]; exact hy
  by_cases hj:j=0
  · subst j; rw [mask0_nonzero_unit y hy,mulVec_one_right]; exact hx
  have hcases:(i=1∧j=1)∨(i=1∧j=2)∨(i=2∧j=1) := by omega
  rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rw [mask1_eq,mask1_eq,mulVec_embed11]
    exact embed2_tensor_ne_zero _ _ (colOf_nonzero _ hx) (colOf_nonzero _ hy)
  · rw [mask1_eq,mask2_eq,mulVec_embed12]
    exact no_rank_one_12 _ _ (colOf_nonzero _ hx) (rowOf_nonzero _ hy)
  · rw [mask2_eq,mask1_eq,mulVec_embed21]
    exact no_rank_one_21 _ _ (rowOf_nonzero _ hx) (colOf_nonzero _ hy)
#print axioms low_nonzero_vec

theorem low_nonzero_ring (i j:ℕ) (h:i+j<4) (x y:R14) (hx:piece i x≠0) (hy:piece j y≠0) :
    piece i x*piece j y≠0 := by
  intro he
  apply low_nonzero_vec i j h x.val y.val
  · intro h0; apply hx; apply ring_val_injective; exact h0
  · intro h0; apply hy; apply ring_val_injective; exact h0
  · exact congrArg R14.val he
#print axioms low_nonzero_ring
end GrauR14
