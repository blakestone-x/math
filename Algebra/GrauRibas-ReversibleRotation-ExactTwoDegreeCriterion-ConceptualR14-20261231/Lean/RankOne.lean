import GradeModel
noncomputable section
namespace GrauR14
open scoped BigOperators
abbrev Cubic := Fin 8→F
abbrev Row := Fin 4→F
abbrev Col := Fin 2→F

def cubeWord : Fin 8 → List Bool := ![[false,false,false],[false,false,true],[false,true,false],[false,true,true],[true,false,false],[true,false,true],[true,true,false],[true,true,true]]
def reduce3 (t:Cubic) : Vec := ∑ i:Fin 8,t i • wordEval (cubeWord i)

def rref (a b c:F) : Cubic := ![a,b,c,a+b,b+c,a+b+c,a+c,a]

def row0 (t:Cubic) : Row := ![t 0,t 1,t 2,t 3]
def row1 (t:Cubic) : Row := ![t 4,t 5,t 6,t 7]

def tensor12 (a:Col) (b:Row) : Cubic := ![a 0*b 0,a 0*b 1,a 0*b 2,a 0*b 3,a 1*b 0,a 1*b 1,a 1*b 2,a 1*b 3]
def tensor21 (a:Row) (b:Col) : Cubic := ![a 0*b 0,a 0*b 1,a 1*b 0,a 1*b 1,a 2*b 0,a 2*b 1,a 3*b 0,a 3*b 1]

def rotate3 (t:Cubic) : Cubic := ![t 0,t 4,t 1,t 5,t 2,t 6,t 3,t 7]

lemma F_neg_self (a:F) : -a=a := by revert a; decide
lemma F_eq01 (a:F) : a=0∨a=1 := by revert a; decide

lemma reduce3_coord7 (t:Cubic) : reduce3 t 7=t 0+t 1+t 3 := by
  simp [reduce3,cubeWord,wordEval,normalTerms,termsEval,basis,Fin.sum_univ_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  ring
lemma reduce3_coord8 (t:Cubic) : reduce3 t 8=t 1+t 2+t 4 := by
  simp [reduce3,cubeWord,wordEval,normalTerms,termsEval,basis,Fin.sum_univ_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  ring
lemma reduce3_coord9 (t:Cubic) : reduce3 t 9=t 0+t 1+t 2+t 5 := by
  simp [reduce3,cubeWord,wordEval,normalTerms,termsEval,basis,Fin.sum_univ_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  ring
lemma reduce3_coord10 (t:Cubic) : reduce3 t 10=t 0+t 2+t 6 := by
  simp [reduce3,cubeWord,wordEval,normalTerms,termsEval,basis,Fin.sum_univ_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  ring
lemma reduce3_coord11 (t:Cubic) : reduce3 t 11=t 0+t 7 := by
  simp [reduce3,cubeWord,wordEval,normalTerms,termsEval,basis,Fin.sum_univ_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]

lemma relation_kernel_rref (t:Cubic) (ht:reduce3 t=0) : t=rref (t 0) (t 1) (t 2) := by
  have h3:=congrFun ht (7:Fin 14)
  have h4:=congrFun ht (8:Fin 14)
  have h5:=congrFun ht (9:Fin 14)
  have h6:=congrFun ht (10:Fin 14)
  have h7:=congrFun ht (11:Fin 14)
  rw [reduce3_coord7,Pi.zero_apply] at h3
  rw [reduce3_coord8,Pi.zero_apply] at h4
  rw [reduce3_coord9,Pi.zero_apply] at h5
  rw [reduce3_coord10,Pi.zero_apply] at h6
  rw [reduce3_coord11,Pi.zero_apply] at h7
  have eq3:t 3=t 0+t 1 := by rw [eq_neg_of_add_eq_zero_left h3,F_neg_self]
  have eq4:t 4=t 1+t 2 := by rw [eq_neg_of_add_eq_zero_left h4,F_neg_self]
  have eq5:t 5=t 0+t 1+t 2 := by rw [eq_neg_of_add_eq_zero_left h5,F_neg_self]
  have eq6:t 6=t 0+t 2 := by rw [eq_neg_of_add_eq_zero_left h6,F_neg_self]
  have eq7:t 7=t 0 := by rw [eq_neg_of_add_eq_zero_left h7,F_neg_self]
  funext i
  fin_cases i <;> simp [rref,eq3,eq4,eq5,eq6,eq7]
#print axioms relation_kernel_rref

lemma rref_in_kernel : ∀ a b c:F,reduce3 (rref a b c)=0 := by decide
#print axioms rref_in_kernel

theorem relation_kernel_exact (t:Cubic) : reduce3 t=0↔∃ a b c:F,t=rref a b c := by
  constructor
  · intro h; exact ⟨t 0,t 1,t 2,relation_kernel_rref t h⟩
  · rintro ⟨a,b,c,rfl⟩; exact rref_in_kernel _ _ _
#print axioms relation_kernel_exact

-- Exact seven nonzero combinations of the three independent cubic relations have
-- nonzero and distinct flattening rows. This is a small relation-space certificate.
lemma nonzero_relation_rows : ∀ a b c:F, a≠0∨b≠0∨c≠0→
    row0 (rref a b c)≠0 ∧ row1 (rref a b c)≠0 ∧ row0 (rref a b c)≠row1 (rref a b c) := by decide
#print axioms nonzero_relation_rows

lemma row0_tensor (a:Col) (b:Row) : row0 (tensor12 a b)=a 0•b := by
  funext k; fin_cases k <;> rfl
lemma row1_tensor (a:Col) (b:Row) : row1 (tensor12 a b)=a 1•b := by
  funext k; fin_cases k <;> rfl
lemma tensor_rows_rank1 (a:Col) (b:Row) : row0 (tensor12 a b)=0∨row1 (tensor12 a b)=0∨row0 (tensor12 a b)=row1 (tensor12 a b) := by
  rw [row0_tensor,row1_tensor]
  rcases F_eq01 (a 0) with ha|ha
  · simp [ha]
  rcases F_eq01 (a 1) with hb|hb
  · simp [hb]
  · simp [ha,hb]
lemma tensor12_ne_zero (a:Col) (b:Row) (ha:a≠0) (hb:b≠0) : tensor12 a b≠0 := by
  intro hz
  have h0:=congrArg row0 hz
  have h1:=congrArg row1 hz
  rw [row0_tensor] at h0
  rw [row1_tensor] at h1
  have hz0:row0 (0:Cubic)=0:=by decide
  have hz1:row1 (0:Cubic)=0:=by decide
  rw [hz0] at h0; rw [hz1] at h1
  have ha0:a 0=0 := by
    rcases F_eq01 (a 0) with h|h
    · exact h
    · rw [h,one_smul] at h0; contradiction
  have ha1:a 1=0 := by
    rcases F_eq01 (a 1) with h|h
    · exact h
    · rw [h,one_smul] at h1; contradiction
  apply ha; funext k; fin_cases k <;> assumption

theorem no_rank_one_12 (a:Col) (b:Row) (ha:a≠0) (hb:b≠0) : reduce3 (tensor12 a b)≠0 := by
  intro hz
  have hn:=tensor12_ne_zero a b ha hb
  obtain ⟨x,y,z,h⟩:=relation_kernel_exact _ |>.mp hz
  have hxyz:x≠0∨y≠0∨z≠0 := by
    by_contra! hh
    rw [h,hh.1,hh.2.1,hh.2.2] at hn
    exact hn (by decide)
  have hrows:=nonzero_relation_rows x y z hxyz
  rcases tensor_rows_rank1 a b with h0|h1|he
  · exact hrows.1 (h ▸ h0)
  · exact hrows.2.1 (h ▸ h1)
  · exact hrows.2.2 (h ▸ he)
#print axioms no_rank_one_12
lemma rotate3_rref_kernel : ∀ a b c:F,reduce3 (rotate3 (rref a b c))=0 := by decide
lemma rotate3_preserves_kernel (t:Cubic) (h:reduce3 t=0) : reduce3 (rotate3 t)=0 := by
  obtain ⟨a,b,c,rfl⟩:=relation_kernel_exact t |>.mp h
  exact rotate3_rref_kernel a b c
#print axioms rotate3_preserves_kernel
lemma rotate3_twice_tensor (a:Row) (b:Col) : rotate3 (rotate3 (tensor21 a b))=tensor12 b a := by
  funext k; fin_cases k <;> simp [rotate3,tensor21,tensor12,mul_comm]

theorem no_rank_one_21 (a:Row) (b:Col) (ha:a≠0) (hb:b≠0) : reduce3 (tensor21 a b)≠0 := by
  intro hz
  have h:=rotate3_preserves_kernel _ (rotate3_preserves_kernel _ hz)
  rw [rotate3_twice_tensor] at h
  exact no_rank_one_12 b a hb ha h
#print axioms no_rank_one_21
end GrauR14
