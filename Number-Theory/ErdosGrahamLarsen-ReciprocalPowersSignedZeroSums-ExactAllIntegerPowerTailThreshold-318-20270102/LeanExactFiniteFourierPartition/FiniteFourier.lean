import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
open scoped BigOperators
open ZMod AddChar
namespace Erdos318
variable {A : Type*} [DecidableEq A] {m : ℕ} [NeZero m]
noncomputable def coinWeight (D V : Finset A) (P : ℂ) : ℂ :=
  (∏ _d∈V,P)*(∏ _d∈D\V,(1-P))
noncomputable def residueSum (f : A→ZMod m) (V : Finset A) : ZMod m := ∑ d∈V,f d
noncomputable def centeredCharProduct (D : Finset A) (P : ℂ) (f : A→ZMod m) (b h : ZMod m) : ℂ :=
  stdAddChar (-(h*b))*(∏ d∈D,(P*stdAddChar (h*f d)+(1-P)))
theorem char_prod_sum (D : Finset A) (f : A→ZMod m) (h : ZMod m) :
    (∏ d∈D,stdAddChar (h*f d))=stdAddChar (h*residueSum f D) := by
  unfold residueSum
  rw [Finset.mul_sum]
  induction D using Finset.induction_on with
  | empty => simp
  | insert a D ha ih =>
    rw [Finset.prod_insert ha,Finset.sum_insert ha,AddChar.map_add_eq_mul,ih]
theorem centeredCharProduct_expand (D : Finset A) (P : ℂ) (f : A→ZMod m) (b h : ZMod m) :
    centeredCharProduct D P f b h=
      ∑ V∈D.powerset,coinWeight D V P*stdAddChar (h*(residueSum f V-b)) := by
  unfold centeredCharProduct coinWeight
  rw [Finset.prod_add,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro V hV
  rw [Finset.prod_mul_distrib,char_prod_sum]
  have harg : h*(residueSum f V-b)=h*residueSum f V+(-(h*b)) := by ring
  rw [harg,AddChar.map_add_eq_mul]
  ring
theorem stdChar_orthog (b : ZMod m) :
    (∑ h : ZMod m,stdAddChar (h*b))=if b=0 then (m:ℂ) else 0 := by
  simpa using AddChar.sum_mulShift b (isPrimitive_stdAddChar m)
theorem finite_fourier_inversion (D : Finset A) (P : ℂ) (f : A→ZMod m) (b : ZMod m) :
    (∑ h : ZMod m,centeredCharProduct D P f b h)=
      (m:ℂ)*∑ V∈D.powerset.filter (fun V=>residueSum f V=b),coinWeight D V P := by
  classical
  simp_rw [centeredCharProduct_expand]
  rw [Finset.sum_comm]
  simp_rw [←Finset.mul_sum,stdChar_orthog,sub_eq_zero]
  rw [Finset.mul_sum,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro V hV
  by_cases he : residueSum f V=b <;> simp [he,mul_comm]
end Erdos318

#print axioms Erdos318.coinWeight
#print axioms Erdos318.residueSum
#print axioms Erdos318.centeredCharProduct
#print axioms Erdos318.char_prod_sum
#print axioms Erdos318.centeredCharProduct_expand
#print axioms Erdos318.stdChar_orthog
#print axioms Erdos318.finite_fourier_inversion
