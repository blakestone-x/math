import RingModel
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.TwoSidedIdeal.Kernel
import Mathlib.RingTheory.Congruence.Hom
noncomputable section
namespace GrauR14
open scoped BigOperators
abbrev WordAlg := MonoidAlgebra F (FreeMonoid Bool)

def wordAlg (w:List Bool) : WordAlg := MonoidAlgebra.of F (FreeMonoid Bool) (FreeMonoid.ofList w)

def wordMonoidHom : FreeMonoid Bool →* R14 where
  toFun w:=wordEvalR (FreeMonoid.toList w)
  map_one':=wordEval_empty_ring
  map_mul' u v:=by rw [FreeMonoid.toList_mul,wordEval_mul_ring]

def evalAlg : WordAlg →ₐ[F] R14 := MonoidAlgebra.lift F R14 (FreeMonoid Bool) wordMonoidHom
@[simp] lemma eval_word (w:List Bool) : evalAlg (wordAlg w)=wordEvalR w := by
  rw [evalAlg,wordAlg,MonoidAlgebra.lift_of]
  change wordEvalR (FreeMonoid.toList (FreeMonoid.ofList w))=wordEvalR w
  rw [FreeMonoid.toList_ofList]

-- Three explicitly specified cubic relations, in the exact Remark 10.5 order.
def rel1 : WordAlg := wordAlg [false,false,false]+wordAlg [false,true,false]+wordAlg [false,true,true]+wordAlg [true,false,false]+wordAlg [true,true,true]
def rel2 : WordAlg := wordAlg [false,false,true]+wordAlg [false,true,true]+wordAlg [true,false,false]+wordAlg [true,false,true]
def rel3 : WordAlg := wordAlg [false,false,true]+wordAlg [false,true,false]+wordAlg [false,true,true]+wordAlg [true,true,false]

def normalAlgTerms (L:List (Fin 14)) : WordAlg := (L.map fun i=>wordAlg (basisWord i)).sum

def sourceRelations : Set WordAlg := {rel1,rel2,rel3} ∪
  {r | ∃ w:List Bool,w.length=4 ∧ r=wordAlg w-normalAlgTerms (normalTerms w)} ∪
  {r | ∃ w:List Bool,5≤w.length ∧ r=wordAlg w}

def I : TwoSidedIdeal WordAlg := TwoSidedIdeal.span sourceRelations
abbrev SourceR14 := I.ringCon.Quotient

lemma eval_normalAlgTerms (L:List (Fin 14)) : evalAlg (normalAlgTerms L)=⟨termsEval L⟩ := by
  induction L with
  | nil => simp [normalAlgTerms,termsEval]; rfl
  | cons i L ih =>
    change evalAlg (wordAlg (basisWord i)+normalAlgTerms L)=_
    rw [map_add,eval_word,wordEval_basis_ring,ih]
    rfl
lemma eval_rel1 : evalAlg rel1=0 := by
  apply ring_val_injective; simp only [rel1,map_add,eval_word,ring_add,wordEvalR_val,ring_zero]
  funext k; fin_cases k <;> decide
lemma eval_rel2 : evalAlg rel2=0 := by
  apply ring_val_injective; simp only [rel2,map_add,eval_word,ring_add,wordEvalR_val,ring_zero]
  funext k; fin_cases k <;> decide
lemma eval_rel3 : evalAlg rel3=0 := by
  apply ring_val_injective; simp only [rel3,map_add,eval_word,ring_add,wordEvalR_val,ring_zero]
  funext k; fin_cases k <;> decide
#print axioms eval_rel1
#print axioms eval_rel2
#print axioms eval_rel3
lemma eval_relation (r:WordAlg) (hr:r∈sourceRelations) : evalAlg r=0 := by
  rcases hr with (h|h)|h
  · simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl
    · exact eval_rel1
    · exact eval_rel2
    · exact eval_rel3
  · obtain ⟨w,hw,rfl⟩:=h
    rw [map_sub,eval_word,eval_normalAlgTerms]
    change wordEvalR w-wordEvalR w=0
    exact sub_self _
  · obtain ⟨w,hw,rfl⟩:=h
    rw [eval_word]
    apply ring_val_injective
    rw [wordEvalR_val,wordEval,normalTerms_long _ (by omega),termsEval_nil,ring_zero]
lemma I_le_ker : I≤TwoSidedIdeal.ker evalAlg := by
  apply TwoSidedIdeal.span_le.mpr
  intro r hr; exact (TwoSidedIdeal.mem_ker (f:=evalAlg)).mpr (eval_relation r hr)
#print axioms I_le_ker

lemma normalAlgTerms_append (L K:List (Fin 14)) : normalAlgTerms (L++K)=normalAlgTerms L+normalAlgTerms K := by simp [normalAlgTerms]
lemma char2_add_self (a:WordAlg) : a+a=0 := by
  calc
    a+a = (1:F)•a+(1:F)•a := by simp
    _ = ((1:F)+1)•a := (add_smul _ _ _).symm
    _ = 0 := by rw [show (1:F)+1=0 by decide,zero_smul]
lemma char2_neg (a:WordAlg) : -a=a := by
  apply eq_of_sub_eq_zero
  rw [sub_eq_add_neg,←neg_add]
  rw [char2_add_self,neg_zero]

lemma rel1_mem : rel1∈I := TwoSidedIdeal.subset_span (by simp [sourceRelations])
lemma rel2_mem : rel2∈I := TwoSidedIdeal.subset_span (by simp [sourceRelations])
lemma rel3_mem : rel3∈I := TwoSidedIdeal.subset_span (by simp [sourceRelations])

-- Exact cubic pivot relations from the three source generators, without replacing them by
-- unproved extra relations. In characteristic two all subtraction signs are addition.
lemma pivot0_identity : wordAlg [false,false,false]-normalAlgTerms (normalTerms [false,false,false])=rel1+rel2+rel3 := by
  simp [normalTerms,normalAlgTerms,basisWord,rel1,rel2,rel3,sub_eq_add_neg,char2_neg]
  -- Cancel the duplicated coefficients of the original cubic words.
  abel_nf
  simp [two_smul,char2_add_self]
  have h3:(3:WordAlg)=1 := by
    rw [show (3:WordAlg)=(1+1)+1 by norm_num,char2_add_self,zero_add]
  rw [h3,one_mul]
lemma pivot1_identity : wordAlg [false,false,true]-normalAlgTerms (normalTerms [false,false,true])=rel2 := by
  simp [normalTerms,normalAlgTerms,basisWord,rel2,sub_eq_add_neg,char2_neg]
  abel
lemma pivot2_identity : wordAlg [false,true,false]-normalAlgTerms (normalTerms [false,true,false])=rel2+rel3 := by
  simp [normalTerms,normalAlgTerms,basisWord,rel2,rel3,sub_eq_add_neg,char2_neg]
  abel_nf
  simp [two_smul,char2_add_self]
#print axioms pivot0_identity
#print axioms pivot1_identity
#print axioms pivot2_identity

lemma word_normal_mem (w:List Bool) : wordAlg w-normalAlgTerms (normalTerms w)∈I := by
  by_cases hlong:5≤w.length
  · rw [normalTerms_long _ (by omega),normalAlgTerms,List.map_nil,List.sum_nil,sub_zero]
    exact TwoSidedIdeal.subset_span (Or.inr ⟨w,hlong,rfl⟩)
  by_cases h4:w.length=4
  · exact TwoSidedIdeal.subset_span (Or.inl (Or.inr ⟨w,h4,rfl⟩))
  have hle:w.length≤3:=by omega
  rcases w with _|⟨a,w⟩
  · simp [normalTerms,normalAlgTerms,basisWord,I]
  rcases w with _|⟨b,w⟩
  · cases a <;> simp [normalTerms,normalAlgTerms,basisWord,I]
  rcases w with _|⟨c,w⟩
  · cases a <;> cases b <;> simp [normalTerms,normalAlgTerms,basisWord,I]
  rcases w with _|⟨d,w⟩
  · cases a <;> cases b <;> cases c
    · rw [pivot0_identity]; exact I.add_mem (I.add_mem rel1_mem rel2_mem) rel3_mem
    · rw [pivot1_identity]; exact rel2_mem
    · rw [pivot2_identity]; exact I.add_mem rel2_mem rel3_mem
    all_goals simp [normalTerms,normalAlgTerms,basisWord,I]
  · simp at hle; omega
#print axioms word_normal_mem
end GrauR14
