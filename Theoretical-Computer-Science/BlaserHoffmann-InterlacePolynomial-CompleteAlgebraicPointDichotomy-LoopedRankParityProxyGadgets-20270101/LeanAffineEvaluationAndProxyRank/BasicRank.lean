import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.FieldTheory.Finiteness
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Finset.Interval
import Mathlib.Tactic

namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
abbrev F := ZMod 2

theorem bit_cases (a:F):a=0∨a=1 := by fin_cases a <;> (first | exact Or.inl rfl | exact Or.inr rfl)

def char (a:F):ℤ := (-1)^a.val

@[simp] theorem char_zero:char 0=1:=rfl
@[simp] theorem char_one:char 1= -1:=rfl
theorem char_add (a b:F):char (a+b)=char a*char b := by
  rcases bit_cases a with rfl|rfl <;> rcases bit_cases b with rfl|rfl <;> decide

theorem char_sq (a:F):char a*char a=1 := by
  rcases bit_cases a with rfl|rfl <;> decide

theorem char_cast (n:ℕ):char (n:F)=(-1:ℤ)^n := by
  induction n with
  | zero=>rfl
  | succ n ih=>rw [Nat.cast_succ,char_add,ih,char_one,pow_succ]

theorem bit_add_self (x:F):x+x=0:=by rcases bit_cases x with rfl|rfl <;> decide

variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def support (x:ι→F):Finset ι:=Finset.univ.filter (fun i=>x i≠0)
def zeroSet (A:Matrix ι ι F) (d x:ι→F):Finset ι:=Finset.univ.filter (fun i=>(A *ᵥ x) i=d i)

omit [DecidableEq ι] in
theorem mem_support (x:ι→F) (i:ι):i∈support x↔x i=1:=by
  rcases bit_cases (x i) with h|h <;> simp [support,h]

omit [DecidableEq ι] in
theorem sum_support (x:ι→F):((support x).card:F)=∑i,x i := by
  unfold support
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro i _
  rcases bit_cases (x i) with h|h <;> simp [h]

omit [DecidableEq ι] in
theorem sign_support (x:ι→F):(-1:ℤ)^(support x).card=char (∑i,x i) := by rw [←sum_support,char_cast]

def principal (A:Matrix ι ι F) (S:Finset ι):Matrix S S F :=
  A.submatrix Subtype.val Subtype.val

def restrict (S:Finset ι) (x:ι→F):S→F:=fun i=>x i.val

def extend (S:Finset ι) (x:S→F):ι→F:=fun i=>if h:i∈S then x ⟨i,h⟩ else 0

omit [Fintype ι] in
@[simp] theorem restrict_extend (S:Finset ι) (x:S→F):restrict S (extend S x)=x := by
  funext i
  simp [restrict,extend,i.property]

theorem extend_restrict (S:Finset ι) (x:ι→F) (h:support x⊆S):
    extend S (restrict S x)=x := by
  funext i
  by_cases hi:i∈S
  · simp [extend,restrict,hi]
  · have hz:x i=0:=by by_contra hn; exact hi (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hn⟩))
    simp [extend,hi,hz]

theorem support_extend (S:Finset ι) (x:S→F):support (extend S x)⊆S := by
  intro i hi
  by_contra hn
  have H:extend S x i≠0:=(Finset.mem_filter.mp hi).2
  exact H (by simp [extend,hn])

theorem principal_mulVec_extend (A:Matrix ι ι F) (S:Finset ι) (x:S→F) (i:S):
    (principal A S *ᵥ x) i=(A *ᵥ extend S x) i.val := by
  classical
  change (∑j:S,A i.val j.val*x j)=∑j:ι,A i.val j*extend S x j
  have h (j:ι) (hj:j∈S):A i.val j*extend S x j=A i.val j*x ⟨j,hj⟩ := by simp [extend,hj]
  calc
    _ = ∑j:S,A i.val j.val*extend S x j.val := by
      apply Finset.sum_congr rfl
      intro j _
      exact (h j.val j.property).symm
    _ = ∑j∈S,A i.val j*extend S x j := (Finset.sum_subtype S (fun j=>Iff.rfl) (fun j=>A i.val j*extend S x j)).symm
    _ = _ := by
      apply Finset.sum_subset (Finset.subset_univ _)
      intro j _ hj
      simp [extend,hj]

def PrincipalSol (A:Matrix ι ι F) (d:ι→F) (S:Finset ι) :=
  {x:S→F // principal A S *ᵥ x=restrict S d}

noncomputable instance principalSolFintype (A:Matrix ι ι F) (d:ι→F) (S:Finset ι):
    Fintype (PrincipalSol A d S) := by
  classical
  unfold PrincipalSol
  infer_instance

noncomputable def extendSolEquiv (A:Matrix ι ι F) (d:ι→F) (S:Finset ι):
    PrincipalSol A d S ≃ {x:ι→F // support x⊆S ∧ S⊆zeroSet A d x} where
  toFun x:=⟨extend S x.val,support_extend S x.val,fun i hi=>by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    rw [←principal_mulVec_extend A S x.val ⟨i,hi⟩]
    exact congrFun x.property ⟨i,hi⟩⟩
  invFun x:=⟨restrict S x.val,by
    funext i
    rw [principal_mulVec_extend,extend_restrict S x.val x.property.1]
    exact (Finset.mem_filter.mp (x.property.2 i.property)).2⟩
  left_inv x:=Subtype.ext (restrict_extend S x.val)
  right_inv x:=Subtype.ext (extend_restrict S x.val x.property.1)

theorem principal_sum (A:Matrix ι ι F) (d:ι→F) (S:Finset ι) (w:(ι→F)→ℤ):
    (∑x:PrincipalSol A d S,w (extend S x.val))=
      ∑x:ι→F,if support x⊆S ∧ S⊆zeroSet A d x then w x else 0 := by
  classical
  let e:=extendSolEquiv A d S
  change (∑x:PrincipalSol A d S,w (e x).val)=_
  rw [Equiv.sum_comp e (fun x=>w x.val)]
  rw [←Finset.sum_subtype (Finset.univ.filter (fun x:ι→F=>support x⊆S ∧ S⊆zeroSet A d x)) (by simp) w]
  rw [Finset.sum_ite]
  simp

end InterlaceGF2
#print axioms InterlaceGF2.bit_cases
#print axioms InterlaceGF2.char_add
#print axioms InterlaceGF2.char_sq
#print axioms InterlaceGF2.char_cast
#print axioms InterlaceGF2.bit_add_self
#print axioms InterlaceGF2.mem_support
#print axioms InterlaceGF2.sum_support
#print axioms InterlaceGF2.sign_support
#print axioms InterlaceGF2.restrict_extend
#print axioms InterlaceGF2.extend_restrict
#print axioms InterlaceGF2.support_extend
#print axioms InterlaceGF2.principal_mulVec_extend
#print axioms InterlaceGF2.principal_sum
