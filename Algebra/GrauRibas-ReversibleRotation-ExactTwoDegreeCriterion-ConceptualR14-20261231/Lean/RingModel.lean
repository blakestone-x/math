import Coordinates
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.Module.TransferInstance
noncomputable section
namespace GrauR14
open scoped BigOperators

lemma mulVec_sum_left {ι:Type*} (s:Finset ι) (a:ι→Vec) (b:Vec) :
    mulVec (∑ i∈s,a i) b=∑ i∈s,mulVec (a i) b := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [mulVec_zero_left]
  | @insert i s hi ih => simp [Finset.sum_insert hi,mulVec_add_left,ih]
lemma mulVec_sum_right {ι:Type*} (s:Finset ι) (a:Vec) (b:ι→Vec) :
    mulVec a (∑ i∈s,b i)=∑ i∈s,mulVec a (b i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [mulVec_zero_right]
  | @insert i s hi ih => simp [Finset.sum_insert hi,mulVec_add_right,ih]

lemma mulVec_assoc_basis (i j k:Fin 14) :
    mulVec (mulVec (basis i) (basis j)) (basis k)=mulVec (basis i) (mulVec (basis j) (basis k)) := by
  simp only [←wordEval_basis,wordEval_mul,List.append_assoc]
#print axioms mulVec_assoc_basis
lemma mulVec_assoc (a b c:Vec) : mulVec (mulVec a b) c=mulVec a (mulVec b c) := by
  rw [←basis_expansion a,←basis_expansion b,←basis_expansion c]
  simp only [mulVec_sum_left,mulVec_sum_right,mulVec_smul_left,mulVec_smul_right,Finset.smul_sum,smul_smul,mul_assoc,mulVec_assoc_basis]
#print axioms mulVec_assoc
lemma mulVec_one_left (a:Vec) : mulVec (basis 0) a=a := by
  rw [←basis_expansion a]
  simp only [mulVec_sum_right,mulVec_smul_right]
  apply Finset.sum_congr rfl
  intro i hi
  rw [←wordEval_basis 0,←wordEval_basis i,wordEval_mul]
  rfl
lemma mulVec_one_right (a:Vec) : mulVec a (basis 0)=a := by
  rw [←basis_expansion a]
  simp only [mulVec_sum_left,mulVec_smul_left]
  apply Finset.sum_congr rfl
  intro i hi
  rw [←wordEval_basis 0,←wordEval_basis i,wordEval_mul]
  simp [show basisWord 0=[] by rfl]

/-- The explicit coordinate ring on the fourteen normal words, with the exact homogeneous
source multiplication. Distinct type from the pointwise-function ring. -/
structure R14 where
  val : Vec

def equivVec : R14 ≃ Vec := ⟨R14.val,R14.mk,by intro x; cases x; rfl,by intro x; rfl⟩
instance : AddCommGroup R14 := equivVec.addCommGroup
instance : Module F R14 := equivVec.module F

def basisR (i:Fin 14) : R14 := ⟨basis i⟩
def wordEvalR (w:List Bool) : R14 := ⟨wordEval w⟩

instance : Ring R14 where
  __ := (inferInstance : AddCommGroup R14)
  mul := fun a b=>⟨mulVec a.val b.val⟩
  one := basisR 0
  mul_assoc := by intro a b c; apply equivVec.injective; exact mulVec_assoc a.val b.val c.val
  one_mul := by intro a; apply equivVec.injective; exact mulVec_one_left a.val
  mul_one := by intro a; apply equivVec.injective; exact mulVec_one_right a.val
  zero_mul := by intro a; apply equivVec.injective; exact mulVec_zero_left a.val
  mul_zero := by intro a; apply equivVec.injective; exact mulVec_zero_right a.val
  left_distrib := by intro a b c; apply equivVec.injective; exact mulVec_add_right a.val b.val c.val
  right_distrib := by intro a b c; apply equivVec.injective; exact mulVec_add_left a.val b.val c.val

@[simp] lemma ring_mul (a b:R14) : (a*b).val=mulVec a.val b.val := rfl
@[simp] lemma ring_one : (1:R14).val=basis 0 := rfl
@[simp] lemma ring_smul (r:F) (a:R14) : (r•a).val=r•a.val := rfl
@[simp] lemma ring_add (a b:R14) : (a+b).val=a.val+b.val := rfl
@[simp] lemma ring_zero : (0:R14).val=(0:Vec) := rfl
@[simp] lemma ring_neg (a:R14) : (-a).val= -a.val := rfl
@[simp] lemma ring_sub (a b:R14) : (a-b).val=a.val-b.val := rfl
@[simp] lemma basisR_val (i:Fin 14) : (basisR i).val=basis i := rfl
@[simp] lemma wordEvalR_val (w:List Bool) : (wordEvalR w).val=wordEval w := rfl
lemma ring_val_injective : Function.Injective R14.val := equivVec.injective

instance : Algebra F R14 := Algebra.ofModule'
  (fun r a=>by apply ring_val_injective; rw [ring_mul,ring_smul,ring_one,mulVec_smul_left,mulVec_one_left]; rfl)
  (fun r a=>by apply ring_val_injective; rw [ring_mul,ring_smul,ring_one,mulVec_smul_right,mulVec_one_right]; rfl)

lemma algebraMap_vec (r:F) : (algebraMap F R14 r).val=r•basis 0 := rfl
lemma wordEval_mul_ring (u v:List Bool) : wordEvalR u*wordEvalR v=wordEvalR (u++v) := by
  apply ring_val_injective; exact wordEval_mul u v
lemma wordEval_empty_ring : wordEvalR []=1 := by
  apply ring_val_injective; rw [wordEvalR_val,ring_one,←wordEval_basis 0]; rfl
lemma wordEval_basis_ring (i:Fin 14) : wordEvalR (basisWord i)=basisR i := by
  apply ring_val_injective; exact wordEval_basis i
#print axioms wordEval_mul_ring
#print axioms algebraMap_vec
end GrauR14
