import Mathlib.FieldTheory.Finite.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Tactic
namespace CameronH77
inductive Letter
  | A | Ai | B | Bi
  deriving DecidableEq
open Letter
def exponent : List Letter→ℤ
  | []=>0
  | A::w=>exponent w+1
  | Ai::w=>exponent w-1
  | B::w=>exponent w
  | Bi::w=>exponent w
def countA : List Letter→ℕ
  | []=>0
  | A::w=>countA w+1
  | Ai::w=>countA w+1
  | B::w=>countA w
  | Bi::w=>countA w
def countB : List Letter→ℕ
  | []=>0
  | A::w=>countB w
  | Ai::w=>countB w
  | B::w=>countB w+1
  | Bi::w=>countB w+1
theorem length_counts (w:List Letter):w.length=countA w+countB w := by
  induction w with
  | nil=>rfl
  | cons l w ih=>cases l <;> simp [countA,countB,ih] <;> omega
theorem exponent_le_countA (w:List Letter):(exponent w).natAbs≤countA w := by
  induction w with
  | nil=>decide
  | cons l w ih=>cases l <;> simp only [exponent,countA] <;> omega
def Positive (w:List Letter):Prop:=∀ l∈w,l=A∨l=B
def letterPerm {α:Type*} (a b:Equiv.Perm α):Letter→Equiv.Perm α
  | A=>a
  | Ai=>a.symm
  | B=>b
  | Bi=>b.symm
def eval {α:Type*} (a b:Equiv.Perm α) : List Letter→α→α
  | []=>id
  | l::w=>fun x=>eval a b w (letterPerm a b l x)
theorem eval_append {α:Type*} (a b:Equiv.Perm α) (u v:List Letter) (x:α):
    eval a b (u++v) x=eval a b v (eval a b u x) := by
  induction u generalizing x with
  | nil=>rfl
  | cons l u ih=>exact ih (letterPerm a b l x)
theorem eval_repeat_A {α:Type*} (a b:Equiv.Perm α) (n:ℕ) (x:α) :
    eval a b (List.replicate n A) x=(a^n) x := by
  induction n generalizing x with
  | zero=>rfl
  | succ n ih=>
    rw [List.replicate_succ]
    change eval a b (List.replicate n A) (a x)=_
    rw [ih,pow_succ]
    rfl
def Derangement {α:Type*} (a b:Equiv.Perm α) (w:List Letter):Prop:=∀ x,eval a b w x≠x
def multPerm {K:Type*} [Field K] (c:Kˣ):Equiv.Perm K where
  toFun x:=(c:K)*x
  invFun x:=((c⁻¹:Kˣ):K)*x
  left_inv x:=by
    change ((c⁻¹:Kˣ):K)*((c:K)*x)=x
    rw [←mul_assoc,←Units.val_mul,inv_mul_cancel,Units.val_one,one_mul]
  right_inv x:=by
    change (c:K)*(((c⁻¹:Kˣ):K)*x)=x
    rw [←mul_assoc,←Units.val_mul,mul_inv_cancel,Units.val_one,one_mul]
def transPerm (K:Type*) [AddGroup K] [One K]:Equiv.Perm K where
  toFun x:=x+1
  invFun x:=x-1
  left_inv x:=add_sub_cancel_right x 1
  right_inv x:=sub_add_cancel x 1
theorem affine_word {K:Type*} [Field K] (c:Kˣ) (w:List Letter) :
    ∃ d:K,∀ x:K,eval (multPerm c) (transPerm K) w x=((c^exponent w:Kˣ):K)*x+d := by
  induction w with
  | nil=>exact ⟨0,by simp [eval,exponent]⟩
  | cons l w ih=>
    obtain ⟨d,hd⟩:=ih
    cases l with
    | A =>
      refine ⟨d,fun x=>?_⟩
      change eval (multPerm c) (transPerm K) w ((c:K)*x)=((c^(exponent w+1):Kˣ):K)*x+d
      rw [hd,zpow_add,zpow_one,Units.val_mul]
      ring
    | Ai =>
      refine ⟨d,fun x=>?_⟩
      change eval (multPerm c) (transPerm K) w (((c⁻¹:Kˣ):K)*x)=((c^(exponent w-1):Kˣ):K)*x+d
      rw [hd,zpow_sub,zpow_one,Units.val_mul]
      ring
    | B =>
      refine ⟨((c^exponent w:Kˣ):K)+d,fun x=>?_⟩
      change eval (multPerm c) (transPerm K) w (x+1)=_
      rw [hd]
      simp only [exponent]
      ring
    | Bi =>
      refine ⟨d-((c^exponent w:Kˣ):K),fun x=>?_⟩
      change eval (multPerm c) (transPerm K) w (x-1)=_
      rw [hd]
      simp only [exponent]
      ring
theorem no_fixed_requires_multiplier_one {K:Type*} [Field K] (c:Kˣ) (w:List Letter)
    (h:Derangement (multPerm c) (transPerm K) w):c^exponent w=1 := by
  obtain ⟨d,hd⟩:=affine_word c w
  by_contra hn
  have hn':((c^exponent w:Kˣ):K)≠1:=fun H=>hn (Units.ext H)
  let M:K:=((c^exponent w:Kˣ):K)
  have hnon:1-M≠0:=sub_ne_zero.mpr hn'.symm
  apply h (d/(1-M))
  rw [hd]
  change M*(d/(1-M))+d=d/(1-M)
  field_simp
  ring
theorem no_B_fixes_zero {K:Type*} [Field K] (c:Kˣ) (w:List Letter)
    (h:countB w=0):eval (multPerm c) (transPerm K) w 0=0 := by
  induction w with
  | nil=>rfl
  | cons l w ih=>
    cases l with
    | A =>
      change eval (multPerm c) (transPerm K) w ((c:K)*0)=0
      rw [mul_zero];exact ih h
    | Ai =>
      change eval (multPerm c) (transPerm K) w (((c⁻¹:Kˣ):K)*0)=0
      rw [mul_zero];exact ih h
    | B=>simp [countB] at h
    | Bi=>simp [countB] at h
theorem repeat_mult {K:Type*} [Field K] (c:Kˣ) (n:ℕ) (x:K):
    eval (multPerm c) (transPerm K) (List.replicate n A) x=((c^n:Kˣ):K)*x := by
  induction n generalizing x with
  | zero=>simp [eval]
  | succ n ih=>
    rw [List.replicate_succ]
    change eval (multPerm c) (transPerm K) (List.replicate n A) ((c:K)*x)=_
    rw [ih,pow_succ,Units.val_mul]
    ring
theorem line_witness {K:Type*} [Field K] {c:Kˣ} {n:ℕ} (hn:c^n=1) (x:K):
    eval (multPerm c) (transPerm K) (List.replicate n A++[B]) x=x+1 := by
  rw [eval_append,repeat_mult,hn]
  simp [eval,letterPerm,transPerm]
end CameronH77

#print axioms CameronH77.Letter
#print axioms CameronH77.exponent
#print axioms CameronH77.countA
#print axioms CameronH77.countB
#print axioms CameronH77.length_counts
#print axioms CameronH77.exponent_le_countA
#print axioms CameronH77.Positive
#print axioms CameronH77.letterPerm
#print axioms CameronH77.eval
#print axioms CameronH77.eval_append
#print axioms CameronH77.eval_repeat_A
#print axioms CameronH77.Derangement
#print axioms CameronH77.multPerm
#print axioms CameronH77.transPerm
#print axioms CameronH77.affine_word
#print axioms CameronH77.no_fixed_requires_multiplier_one
#print axioms CameronH77.no_B_fixes_zero
#print axioms CameronH77.repeat_mult
#print axioms CameronH77.line_witness
