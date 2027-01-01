import AffineLocal
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
set_option linter.unusedSectionVars false
namespace Cameron
open Equiv
variable {A I:Type*} [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I]
def bit (x:ZMod 2) : Bool := decide (x=1)
theorem bit_add (x y:ZMod 2) : bit (x+y)=xor (bit x) (bit y) := by
  fin_cases x <;> fin_cases y <;> decide +kernel
theorem f2_add_self (x:ZMod 2) : x+x=0 := by fin_cases x <;> decide +kernel
def Satisfies (g t:I→Equiv.Perm A) (F:Set I) (R:Set (I×I×I)) (x:I→ZMod 2) : Prop :=
  (∀ i∈F,x i=0) ∧ ∀ r∈R, choose (g r.1) (t r.1) (bit (x r.1))*
       choose (g r.2.1) (t r.2.1) (bit (x r.2.1))=choose (g r.2.2) (t r.2.2) (bit (x r.2.2))
theorem satisfies_ternary {g t:I→Equiv.Perm A} (ht:∀ i,(t i).IsSwap) {F:Set I} {R:Set (I×I×I)}
    {x y z:I→ZMod 2} (hx:Satisfies g t F R x) (hy:Satisfies g t F R y) (hz:Satisfies g t F R z) :
    Satisfies g t F R (x+(y+z)) := by
  constructor
  · intro i hi
    change x i+(y i+z i)=0
    rw [hx.1 i hi,hy.1 i hi,hz.1 i hi]
    simp
  · intro r hr
    have Hx:=hx.2 r hr
    have Hy:=hy.2 r hr
    have Hz:=hz.2 r hr
    change choose (g r.1) (t r.1) (bit (x r.1+(y r.1+z r.1)))*
       choose (g r.2.1) (t r.2.1) (bit (x r.2.1+(y r.2.1+z r.2.1)))=
       choose (g r.2.2) (t r.2.2) (bit (x r.2.2+(y r.2.2+z r.2.2)))
    simp only [bit_add]
    exact local_affine_ternary _ _ _ _ _ _ (ht _) (ht _) (ht _) _ _ _ _ _ _ _ _ _ Hx Hy Hz
theorem function_f2_add_self (x:I→ZMod 2) : x+x=0 := funext (fun i=>f2_add_self (x i))
def solutionSubmodule (g t:I→Equiv.Perm A) (ht:∀ i,(t i).IsSwap) (F:Set I) (R:Set (I×I×I))
    (a:I→ZMod 2) (ha:Satisfies g t F R a) : Submodule (ZMod 2) (I→ZMod 2) where
  carrier := {x | Satisfies g t F R (x+a)}
  zero_mem' := by simpa using ha
  add_mem' := by
    intro x y hx hy
    change Satisfies g t F R (x+a) at hx
    change Satisfies g t F R (y+a) at hy
    change Satisfies g t F R ((x+y)+a)
    have H:=satisfies_ternary ht ha hx hy
    have he : a+((x+a)+(y+a))=(x+y)+a := by
      calc
        a+((x+a)+(y+a))=(a+a)+((x+y)+a) := by abel
        _=(x+y)+a:=by rw [function_f2_add_self,zero_add]
    rwa [he] at H
  smul_mem' := by
    intro c x hx
    fin_cases c
    · change Satisfies g t F R ((0:ZMod 2) • x+a)
      rw [zero_smul,zero_add]
      exact ha
    · change Satisfies g t F R ((1:ZMod 2) • x+a)
      rw [one_smul]
      exact hx
theorem affine_exact (g t:I→Equiv.Perm A) (ht:∀ i,(t i).IsSwap) (F:Set I) (R:Set (I×I×I))
    (a:I→ZMod 2) (ha:Satisfies g t F R a) (x:I→ZMod 2) :
    Satisfies g t F R x ↔ x+a∈solutionSubmodule g t ht F R a ha := by
  change Satisfies g t F R x ↔ Satisfies g t F R ((x+a)+a)
  rw [add_assoc,function_f2_add_self,add_zero]
def solutionEquiv (g t:I→Equiv.Perm A) (ht:∀ i,(t i).IsSwap) (F:Set I) (R:Set (I×I×I))
    (a:I→ZMod 2) (ha:Satisfies g t F R a) :
    {x:I→ZMod 2 // Satisfies g t F R x} ≃ solutionSubmodule g t ht F R a ha where
  toFun x:=⟨x.val+a,(affine_exact g t ht F R a ha x.val).mp x.property⟩
  invFun y:=⟨y.val+a,y.property⟩
  left_inv x:= by apply Subtype.ext; change (x.val+a)+a=x.val; rw [add_assoc,function_f2_add_self,add_zero]
  right_inv y:=by apply Subtype.ext; change (y.val+a)+a=y.val; rw [add_assoc,function_f2_add_self,add_zero]
end Cameron

#print axioms Cameron.bit
#print axioms Cameron.bit_add
#print axioms Cameron.f2_add_self
#print axioms Cameron.Satisfies
#print axioms Cameron.satisfies_ternary
#print axioms Cameron.function_f2_add_self
#print axioms Cameron.solutionSubmodule
#print axioms Cameron.affine_exact
#print axioms Cameron.solutionEquiv
