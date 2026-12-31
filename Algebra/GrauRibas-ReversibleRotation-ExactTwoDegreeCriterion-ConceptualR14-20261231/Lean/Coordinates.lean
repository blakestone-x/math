import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Pi
namespace GrauR14
open scoped BigOperators
abbrev F := ZMod 2
abbrev Vec := Fin 14 → F
def normalTerms : List Bool → List (Fin 14)
  | [] => [0]
  | [false] => [1]
  | [true] => [2]
  | [false,false] => [3]
  | [false,true] => [4]
  | [true,false] => [5]
  | [true,true] => [6]
  | [false,false,false] => [7,9,10,11]
  | [false,false,true] => [7,8,9]
  | [false,true,false] => [8,9,10]
  | [false,true,true] => [7]
  | [true,false,false] => [8]
  | [true,false,true] => [9]
  | [true,true,false] => [10]
  | [true,true,true] => [11]
  | [false,false,false,false] => []
  | [false,false,false,true] => [13]
  | [false,false,true,false] => [12]
  | [false,false,true,true] => [13]
  | [false,true,false,false] => [13]
  | [false,true,false,true] => [13]
  | [false,true,true,false] => [12]
  | [false,true,true,true] => [12]
  | [true,false,false,false] => [12]
  | [true,false,false,true] => [12]
  | [true,false,true,false] => [12]
  | [true,false,true,true] => [13]
  | [true,true,false,false] => [13]
  | [true,true,false,true] => [12]
  | [true,true,true,false] => [13]
  | [true,true,true,true] => []
  | _ => []
def basisWord : Fin 14 → List Bool := ![[],[false],[true],[false,false],[false,true],[true,false],[true,true],[false,true,true],[true,false,false],[true,false,true],[true,true,false],[true,true,true],[false,false,true,false],[false,false,false,true]]
def shortWord : Fin 31 → List Bool := ![[],[false],[true],[false,false],[false,true],[true,false],[true,true],[false,false,false],[false,false,true],[false,true,false],[false,true,true],[true,false,false],[true,false,true],[true,true,false],[true,true,true],[false,false,false,false],[false,false,false,true],[false,false,true,false],[false,false,true,true],[false,true,false,false],[false,true,false,true],[false,true,true,false],[false,true,true,true],[true,false,false,false],[true,false,false,true],[true,false,true,false],[true,false,true,true],[true,true,false,false],[true,true,false,true],[true,true,true,false],[true,true,true,true]]
def basis (i:Fin 14) : Vec := fun k=>if i=k then 1 else 0

def termsEval (L:List (Fin 14)) : Vec := (L.map basis).sum

def wordEval (w:List Bool) : Vec := termsEval (normalTerms w)

def mulBasis (i j:Fin 14) : Vec := wordEval (basisWord i++basisWord j)

def mulVec (a b:Vec) : Vec := ∑ i:Fin 14,∑ j:Fin 14,(a i*b j) • mulBasis i j

def sparseProd (L K:List (Fin 14)) : List (Fin 14) :=
    L.flatMap fun i=>K.flatMap fun j=>normalTerms (basisWord i++basisWord j)

lemma basis_apply (i k:Fin 14) : basis i k=if i=k then 1 else 0 := rfl
lemma termsEval_nil : termsEval []=0 := rfl
lemma termsEval_cons (i:Fin 14) (L:List (Fin 14)) : termsEval (i::L)=basis i+termsEval L := rfl
lemma termsEval_append (L K:List (Fin 14)) : termsEval (L++K)=termsEval L+termsEval K := by simp [termsEval]
lemma wordEval_basis (i:Fin 14) : wordEval (basisWord i)=basis i := by
  funext k
  fin_cases i <;> fin_cases k <;> decide
#print axioms wordEval_basis
lemma basis_expansion (a:Vec) : ∑ i:Fin 14,a i • basis i=a := by
  funext k
  simp [Finset.sum_apply,basis,Pi.smul_apply,smul_eq_mul,mul_ite]
#print axioms basis_expansion
lemma mulVec_add_left (a b c:Vec) : mulVec (a+b) c=mulVec a c+mulVec b c := by
  simp [mulVec,Pi.add_apply,add_mul,add_smul,Finset.sum_add_distrib]
lemma mulVec_add_right (a b c:Vec) : mulVec a (b+c)=mulVec a b+mulVec a c := by
  simp [mulVec,Pi.add_apply,mul_add,add_smul,Finset.sum_add_distrib]
lemma mulVec_zero_left (a:Vec) : mulVec 0 a=0 := by simp [mulVec]
lemma mulVec_zero_right (a:Vec) : mulVec a 0=0 := by simp [mulVec]
lemma mulVec_smul_left (r:F) (a b:Vec) : mulVec (r•a) b=r•mulVec a b := by
  simp [mulVec,Pi.smul_apply,smul_eq_mul,mul_assoc,←smul_smul,Finset.smul_sum]
lemma mulVec_smul_right (r:F) (a b:Vec) : mulVec a (r•b)=r•mulVec a b := by
  simp [mulVec,Pi.smul_apply,smul_eq_mul,mul_left_comm,←smul_smul,Finset.smul_sum]
lemma mulVec_basis (i j:Fin 14) : mulVec (basis i) (basis j)=mulBasis i j := by
  unfold mulVec
  simp [basis,mul_ite,ite_smul]
#print axioms mulVec_basis

lemma termsEval_flatMap_right (i:Fin 14) (K:List (Fin 14)) :
    termsEval (K.flatMap fun j=>normalTerms (basisWord i++basisWord j))=
      mulVec (basis i) (termsEval K) := by
  induction K with
  | nil => simp [termsEval,mulVec_zero_right]
  | cons j K ihK =>
    simp only [List.flatMap_cons]
    rw [termsEval_append,ihK,termsEval_cons,mulVec_add_right,mulVec_basis]
    rfl
lemma termsEval_flatMap_left (L K:List (Fin 14)) :
    termsEval (L.flatMap fun i=>K.flatMap fun j=>normalTerms (basisWord i++basisWord j))=
      mulVec (termsEval L) (termsEval K) := by
  induction L with
  | nil => simp [termsEval,mulVec_zero_left]
  | cons i L ih =>
    simp only [List.flatMap_cons]
    rw [termsEval_append,ih,termsEval_cons,mulVec_add_left,termsEval_flatMap_right]
lemma mulVec_wordEval_sparse (u v:List Bool) :
    mulVec (wordEval u) (wordEval v)=termsEval (sparseProd (normalTerms u) (normalTerms v)) := by
  exact (termsEval_flatMap_left _ _).symm
#print axioms mulVec_wordEval_sparse

lemma normalTerms_long (w:List Bool) (h:4<w.length) : normalTerms w=[] := by
  rcases w with _|⟨a,w⟩; simp at h
  rcases w with _|⟨b,w⟩; simp at h
  rcases w with _|⟨c,w⟩; simp at h
  rcases w with _|⟨d,w⟩; simp at h
  rcases w with _|⟨e,w⟩; simp at h
  cases a <;> cases b <;> cases c <;> cases d <;> rfl
lemma shortWord_surj (w:List Bool) (h:w.length≤4) : ∃ i:Fin 31,shortWord i=w := by
  rcases w with _|⟨a,w⟩; exact ⟨0,rfl⟩
  rcases w with _|⟨b,w⟩; cases a <;> decide
  rcases w with _|⟨c,w⟩; cases a <;> cases b <;> decide
  rcases w with _|⟨d,w⟩; cases a <;> cases b <;> cases c <;> decide
  rcases w with _|⟨e,w⟩
  · cases a <;> cases b <;> cases c <;> cases d <;> decide
  · simp at h; omega

-- This finite certificate checks normal-word multiplication, not reversibility.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
lemma shortWord_product : ∀ i j:Fin 31,∀ k:Fin 14,
    termsEval (sparseProd (normalTerms (shortWord i)) (normalTerms (shortWord j))) k=
    wordEval (shortWord i++shortWord j) k := by
  intro i
  fin_cases i <;> decide
#print axioms shortWord_product

theorem wordEval_mul (u v:List Bool) : mulVec (wordEval u) (wordEval v)=wordEval (u++v) := by
  by_cases hu:4<u.length
  · have hlong:4<(u++v).length:=by simp; omega
    have h0:wordEval u=0:=by rw [wordEval,normalTerms_long _ hu,termsEval_nil]
    rw [h0,mulVec_zero_left,wordEval,normalTerms_long _ hlong,termsEval_nil]
  by_cases hv:4<v.length
  · have hlong:4<(u++v).length:=by simp; omega
    have h0:wordEval v=0:=by rw [wordEval,normalTerms_long _ hv,termsEval_nil]
    rw [h0,mulVec_zero_right,wordEval,normalTerms_long _ hlong,termsEval_nil]
  obtain ⟨i,rfl⟩:=shortWord_surj u (by omega)
  obtain ⟨j,rfl⟩:=shortWord_surj v (by omega)
  rw [mulVec_wordEval_sparse]
  funext k; exact shortWord_product i j k
#print axioms wordEval_mul
end GrauR14
