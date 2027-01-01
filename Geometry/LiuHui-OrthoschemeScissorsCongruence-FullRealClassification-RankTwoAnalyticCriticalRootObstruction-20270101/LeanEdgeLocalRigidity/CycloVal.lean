import ValuationCore
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.Analysis.Complex.Trigonometric
noncomputable section
namespace Orthoscheme
open scoped BigOperators
open Polynomial
theorem primitive_power_difference_ge (v : AddValuation ℂ (WithTop ℝ))
    {x : ℂ} (_hx : x≠0) (hv : v x=0) (j : ℕ) :
    v (1-x)≤v (1-x^j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [show 1-x^(j+1)=(1-x^j)+x^j*(1-x) by rw [pow_succ]; ring]
    apply v.map_le_add ih
    rw [v.map_mul,v.map_pow,hv,nsmul_zero,zero_add]
theorem primitive_difference_eq (v : AddValuation ℂ (WithTop ℝ)) {x y : ℂ} {n : ℕ}
    (hn : 0<n) (hx : IsPrimitiveRoot x n) (hy : IsPrimitiveRoot y n) :
    v (1-x)=v (1-y) := by
  letI : NeZero n := ⟨hn.ne'⟩
  have hvx : v x=0 := by
    rw [← val_coe v (hx.ne_zero hn.ne'),val_root_one v ⟨n,hn,hx.pow_eq_one⟩,WithTop.coe_zero]
  have hvy : v y=0 := by
    rw [← val_coe v (hy.ne_zero hn.ne'),val_root_one v ⟨n,hn,hy.pow_eq_one⟩,WithTop.coe_zero]
  obtain ⟨i,hi,hei⟩:=hx.eq_pow_of_pow_eq_one hy.pow_eq_one
  obtain ⟨j,hj,hej⟩:=hy.eq_pow_of_pow_eq_one hx.pow_eq_one
  exact le_antisymm (hei ▸ primitive_power_difference_ge v (hx.ne_zero hn.ne') hvx i)
    (hej ▸ primitive_power_difference_ge v (hy.ne_zero hn.ne') hvy j)
theorem val_product_finite (v : AddValuation ℂ (WithTop ℝ)) {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (f : ι→ℂ) (hn : ∀ x∈s, f x≠0) :
    val v (∏ i∈s,f i)=∑ i∈s,val v (f i) := by
  induction s using Finset.induction_on with
  | empty => simp [val_one]
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi,Finset.sum_insert hi,val_mul v (hn i (Finset.mem_insert_self i s))
      (Finset.prod_ne_zero_iff.mpr fun x hx=> hn x (Finset.mem_insert_of_mem hx))]
    rw [ih (fun x hx=>hn x (Finset.mem_insert_of_mem hx))]
theorem primitive_cyclotomic_valuation (v : AddValuation ℂ (WithTop ℝ)) {x : ℂ} {n : ℕ}
    (hn : 1<n) (hx : IsPrimitiveRoot x n) :
    val v ((cyclotomic n ℂ).eval 1)=(n.totient:ℝ)*val v (1-x) := by
  classical
  have hx0 : 1-x≠0 := by
    intro H
    have he : x=1 := by linear_combination -H
    have hn1 := hx.dvd_of_pow_eq_one 1 (by rw [he,one_pow])
    exact (not_le_of_gt hn) (Nat.le_of_dvd (by norm_num) hn1)
  have hn0 : 0<n := by omega
  have hne : ∀ y∈primitiveRoots n ℂ,1-y≠0 := by
    intro y hy H
    have he : y=1 := by linear_combination -H
    have hy' := (mem_primitiveRoots hn0).mp hy
    have hn1 := hy'.dvd_of_pow_eq_one 1 (by rw [he,one_pow])
    exact (not_le_of_gt hn) (Nat.le_of_dvd (by norm_num) hn1)
  have he : ∀ y∈primitiveRoots n ℂ,val v (1-y)=val v (1-x) := by
    intro y hy
    have H := primitive_difference_eq v hn0 hx ((mem_primitiveRoots hn0).mp hy)
    rw [← val_coe v hx0,← val_coe v (hne y hy)] at H
    exact_mod_cast H.symm
  rw [cyclotomic_eq_prod_X_sub_primitiveRoots hx,eval_prod]
  simp only [eval_sub,eval_X,eval_C]
  rw [val_product_finite v _ _ hne,Finset.sum_congr rfl he,Finset.sum_const,Complex.card_primitiveRoots,nsmul_eq_mul]
end Orthoscheme
#print axioms Orthoscheme.primitive_power_difference_ge
#print axioms Orthoscheme.primitive_difference_eq
#print axioms Orthoscheme.val_product_finite
#print axioms Orthoscheme.primitive_cyclotomic_valuation
