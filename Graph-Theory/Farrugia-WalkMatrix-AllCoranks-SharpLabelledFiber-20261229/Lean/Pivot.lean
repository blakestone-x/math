import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
namespace WalkFiber
open Finset
open scoped BigOperators
variable {V W I:Type*} [Fintype I] [DecidableEq I]

abbrev Mat (V:Type*):=V→V→ℝ

def Simple (A:Mat V):Prop:=(∀ v,A v v=0) ∧ (∀ v w,A v w=A w v) ∧ (∀ v w,A v w=0∨A v w=1)
def Pivot (Q:V→I→ℝ) (p:I→V):Prop:=∀ i j,Q (p i) j=if i=j then 1 else 0
noncomputable def perturb (Q:V→I→ℝ) (B:Mat I) (v w:V):ℝ:=
  ∑ i,∑ j,Q v i*B i j*Q w j
noncomputable def candidate (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (R:Mat I):Mat V:=
  fun v w=>A0 v w+perturb Q (fun i j=>R i j-A0 (p i) (p j)) v w

theorem pivot_eval (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p) (B:Mat I) (i j:I):
    perturb Q B (p i) (p j)=B i j:=by
  classical
  unfold Pivot at h
  unfold perturb
  simp only [h]
  simp [mul_ite,Finset.sum_ite_eq,mul_comm]

theorem candidate_pivot (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p) (A0:Mat V) (R:Mat I) (i j:I):
    candidate Q p A0 R (p i) (p j)=R i j:=by
  unfold candidate
  rw [pivot_eval Q p h]
  ring

omit [Fintype I] in theorem pivot_injective (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p):Function.Injective p:=by
  intro i j he
  by_contra hh
  have h1:=h i i
  have h2:=h j i
  rw [he] at h1
  simp [Ne.symm hh] at h1 h2
  linarith

theorem candidate_injective (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p) (A0:Mat V):
    Function.Injective (candidate Q p A0):=by
  intro R S he
  funext i j
  calc
    R i j= candidate Q p A0 R (p i) (p j):=(candidate_pivot Q p h A0 R i j).symm
    _=candidate Q p A0 S (p i) (p j):=by rw [he]
    _=S i j:=candidate_pivot Q p h A0 S i j

theorem parameter_injection (Q:V→I→ℝ) (p:I→V) (h:Pivot Q p) (A0:Mat V)
    (A A':Mat V) (B B':Mat I)
    (hA:∀ v w,A v w=A0 v w+perturb Q B v w)
    (hA':∀ v w,A' v w=A0 v w+perturb Q B' v w)
    (hP:∀ i j,A (p i) (p j)=A' (p i) (p j)):A=A':=by
  have he:B=B':=by
    funext i j
    have h1:=hA (p i) (p j)
    have h2:=hA' (p i) (p j)
    rw [pivot_eval Q p h] at h1 h2
    linarith [hP i j]
  funext v w
  rw [hA,hA',he]

omit [DecidableEq I] in theorem perturb_sub (Q:V→I→ℝ) (B C:Mat I) (v w:V):
    perturb Q (fun i j=>B i j-C i j) v w=perturb Q B v w-perturb Q C v w:=by
  unfold perturb
  rw [←Finset.sum_sub_distrib]
  apply sum_congr rfl
  intro i hi
  rw [←Finset.sum_sub_distrib]
  apply sum_congr rfl
  intro j hj
  ring

omit [DecidableEq I] in theorem candidate_delta (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (R S:Mat I) (v w:V):
    candidate Q p A0 R v w-candidate Q p A0 S v w=
      perturb Q (fun i j=>R i j-S i j) v w:=by
  unfold candidate
  rw [perturb_sub Q R,perturb_sub Q S,perturb_sub]
  ring

noncomputable def edge (i j:I):Mat I:=fun a b=>if (a=i ∧ b=j)∨(a=j ∧ b=i) then 1 else 0

omit [Fintype I] in theorem edge_simple (i j:I) (h:i≠j):Simple (edge i j):=by
  refine ⟨?_,?_,?_⟩
  · intro v
    unfold edge
    have hn:¬((v=i ∧ v=j)∨(v=j ∧ v=i)):=by aesop
    rw [if_neg hn]
  · intro a b
    unfold edge
    congr 1
    aesop
  · intro a b
    unfold edge
    split <;> simp

omit [Fintype I] [DecidableEq I] in theorem zero_simple : Simple (fun (_ _:I)=>(0:ℝ)):=by simp [Simple]

theorem edge_perturb (Q:V→I→ℝ) (i j:I) (h:i≠j) (v w:V):
    perturb Q (edge i j) v w=Q v i*Q w j+Q v j*Q w i:=by
  classical
  have he (a b:I):edge i j a b=(if a=i ∧ b=j then 1 else 0)+(if a=j ∧ b=i then 1 else 0):=by
    unfold edge
    by_cases h1:a=i ∧ b=j <;> by_cases h2:a=j ∧ b=i
    · exact False.elim (h (h1.1.symm.trans h2.1))
    · simp only [if_pos (Or.inl h1),if_pos h1,if_neg h2,add_zero]
    · simp only [if_pos (Or.inr h2),if_neg h1,if_pos h2,zero_add]
    · simp only [if_neg (not_or.mpr ⟨h1,h2⟩),if_neg h1,if_neg h2,add_zero]
  unfold perturb
  simp_rw [he,mul_add,add_mul,Finset.sum_add_distrib]
  simp only [ite_mul,mul_ite,mul_one,mul_zero,zero_mul]
  have hf (a x y:I): (∑ b,if a=x ∧ b=y then Q v a*Q w b else 0)=
      if a=x then Q v a*Q w y else 0:=by
    by_cases hh:a=x <;> simp [hh]
  simp_rw [hf]
  simp

end WalkFiber

#print axioms WalkFiber.pivot_eval
#print axioms WalkFiber.candidate_pivot
#print axioms WalkFiber.pivot_injective
#print axioms WalkFiber.candidate_injective
#print axioms WalkFiber.parameter_injection
#print axioms WalkFiber.perturb_sub
#print axioms WalkFiber.candidate_delta
#print axioms WalkFiber.edge_simple
#print axioms WalkFiber.zero_simple
#print axioms WalkFiber.edge_perturb
