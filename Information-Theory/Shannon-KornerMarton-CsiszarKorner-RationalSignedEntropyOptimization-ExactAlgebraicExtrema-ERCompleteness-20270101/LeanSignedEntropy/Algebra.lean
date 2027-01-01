import Reference
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Rat.Cast.Defs
namespace SignedEntropy
open scoped BigOperators

theorem exp_int_log (x:ℝ) (hx:0<x) (n:ℤ) :
    Real.exp ((n:ℝ)*Real.log x)=x^n := by
  rw [←Real.log_zpow]
  exact Real.exp_log (zpow_pos hx n)

theorem exp_integer_logsum {I:Type*} (s:Finset I) (z:I→ℝ) (e:I→ℤ)
    (hp:∀i∈s,0<z i) :
    Real.exp (∑i∈s,(e i:ℝ)*Real.log (z i))=∏i∈s,z i ^ e i := by
  rw [Real.exp_sum]
  exact Finset.prod_congr rfl (fun i hi=>exp_int_log (z i) (hp i hi) (e i))

theorem algebraic_zpow (x:ℝ) (hx:IsAlgebraic ℚ x) (e:ℤ) : IsAlgebraic ℚ (x^e) := by
  cases e with
  | ofNat n=>simpa using hx.pow n
  | negSucc n=>simpa only [zpow_negSucc] using (hx.pow (n+1)).inv

theorem algebraic_prod {I:Type*} (s:Finset I) (z:I→ℝ) (h:∀i∈s,IsAlgebraic ℚ (z i)) :
    IsAlgebraic ℚ (∏i∈s,z i) := by
  classical
  induction s using Finset.induction_on with
  | empty=>simpa using (isAlgebraic_one : IsAlgebraic ℚ (1:ℝ))
  | insert i s hi ih=>
    rw [Finset.prod_insert hi]
    exact (h i (Finset.mem_insert_self _ _)).mul (ih (fun j hj=>h j (Finset.mem_insert_of_mem hj)))

theorem denominator_mul (q:ℚ) : (q.den:ℝ)*(q:ℝ)=(q.num:ℝ) := by
  have H:(q.den:ℚ)*q=(q.num:ℚ) := by
    calc
      _ = (q.den:ℚ)*((q.num:ℚ)/(q.den:ℚ)) := by rw [Rat.num_div_den]
      _ = _ := by field_simp [q.den_ne_zero]
  exact_mod_cast H

theorem algebraic_exp_rat_log (x:ℝ) (hx:0<x) (ha:IsAlgebraic ℚ x) (q:ℚ) :
    IsAlgebraic ℚ (Real.exp ((q:ℝ)*Real.log x)) := by
  apply IsAlgebraic.of_pow (n:=q.den) q.den_pos
  rw [←Real.exp_nat_mul,←mul_assoc,denominator_mul,exp_int_log x hx q.num]
  exact algebraic_zpow x ha q.num

theorem algebraic_exp_rat_logsum {I:Type*} (s:Finset I) (z:I→ℝ) (q:I→ℚ)
    (hp:∀i∈s,0<z i) (ha:∀i∈s,IsAlgebraic ℚ (z i)) :
    IsAlgebraic ℚ (Real.exp (∑i∈s,(q i:ℝ)*Real.log (z i))) := by
  rw [Real.exp_sum]
  exact algebraic_prod s _ (fun i hi=>algebraic_exp_rat_log (z i) (hp i hi) (ha i hi) (q i))

variable {X J I L:Type*} [AddCommGroup X] [Module ℝ X]
variable [Fintype J] [Fintype I] [Fintype L]

omit [Fintype I] in
theorem reference_exp_algebraic (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) (q:J→I→ℚ) (r:L→ℚ)
    (hpos:∀j i,i∈S j→0<value (p j i) x) (hα:∀l,0<α l)
    (hAlg:∀j i,i∈S j→IsAlgebraic ℚ (value (p j i) x))
    (hAlgα:∀l,IsAlgebraic ℚ (α l))
    (hq:∀j i,i∈S j→-a j*value (p j i) x₀=(q j i:ℝ))
    (hr:∀l,value (b l) x₀=(r l:ℝ)) :
    IsAlgebraic ℚ (Real.exp (reference S a p b α x x₀)) := by
  have HJ(j:J): -a j*(∑i∈S j,value (p j i) x₀*Real.log (value (p j i) x))=
      ∑i∈S j,(q j i:ℝ)*Real.log (value (p j i) x) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [←mul_assoc,hq j i hi]
  unfold reference
  simp_rw [HJ,hr,Real.exp_add,Real.exp_sum]
  apply IsAlgebraic.mul
  · exact algebraic_prod _ _ (fun j _=>algebraic_prod _ _ (fun i hi=>
      algebraic_exp_rat_log _ (hpos j i hi) (hAlg j i hi) (q j i)))
  · exact algebraic_prod _ _ (fun l _=>algebraic_exp_rat_log _ (hα l) (hAlgα l) (r l))

theorem critical_exp_algebraic {κ:Type*} (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) (basis:κ→X) (q:J→I→ℚ) (r:L→ℚ)
    (hzero:∀j i,i∉S j→value (p j i) x=0)
    (href:x-x₀∈Submodule.span ℝ (Set.range basis))
    (hcrit:∀k,tangent S a p b α x (basis k)=0)
    (hpos:∀j i,i∈S j→0<value (p j i) x) (hα:∀l,0<α l)
    (hAlg:∀j i,i∈S j→IsAlgebraic ℚ (value (p j i) x)) (hAlgα:∀l,IsAlgebraic ℚ (α l))
    (hq:∀j i,i∈S j→-a j*value (p j i) x₀=(q j i:ℝ))
    (hr:∀l,value (b l) x₀=(r l:ℝ)) :
    IsAlgebraic ℚ (Real.exp (objective a p b α x)) := by
  rw [critical_reference S a p b α x x₀ basis hzero href hcrit]
  exact reference_exp_algebraic S a p b α x x₀ q r hpos hα hAlg hAlgα hq hr

end SignedEntropy

#print axioms SignedEntropy.exp_int_log
#print axioms SignedEntropy.exp_integer_logsum
#print axioms SignedEntropy.algebraic_zpow
#print axioms SignedEntropy.algebraic_prod
#print axioms SignedEntropy.denominator_mul
#print axioms SignedEntropy.algebraic_exp_rat_log
#print axioms SignedEntropy.algebraic_exp_rat_logsum
#print axioms SignedEntropy.reference_exp_algebraic
#print axioms SignedEntropy.critical_exp_algebraic
