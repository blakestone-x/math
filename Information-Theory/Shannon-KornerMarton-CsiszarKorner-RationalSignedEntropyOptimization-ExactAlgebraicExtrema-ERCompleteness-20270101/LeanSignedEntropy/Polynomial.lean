import Extremum
namespace SignedEntropy
open scoped BigOperators

theorem split_integer_power (z:ℝ) (_hz:0<z) (k:ℤ) :
    z^k=z^k.toNat/z^(-k).toNat := by
  by_cases hp:0≤k
  · have H1:(k.toNat:ℤ)=k:=Int.toNat_of_nonneg hp
    have H2:(-k).toNat=0:=Int.toNat_of_nonpos (by omega)
    rw [H2,pow_zero,div_one,←zpow_natCast,H1]
  · have H1:k.toNat=0:=Int.toNat_of_nonpos (by omega)
    have H2:((-k).toNat:ℤ)= -k:=Int.toNat_of_nonneg (by omega)
    rw [H1,pow_zero,←zpow_natCast,H2,zpow_neg,one_div,inv_inv]

theorem clear_negative_product {I:Type*} (S:Finset I) (z:I→ℝ) (e:I→ℤ)
    (hp:∀i∈S,0<z i) :
    (∏i∈S,z i^e i)=(∏i∈S,z i^(e i).toNat)/(∏i∈S,z i^(-e i).toNat) := by
  rw [←Finset.prod_div_distrib]
  exact Finset.prod_congr rfl (fun i hi=>split_integer_power (z i) (hp i hi) (e i))

variable {J I L:Type*} [Fintype J] [Fintype L]

noncomputable def positiveProduct (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) :ℝ :=
  (∏j,∏i∈S j,z j i^(e j i).toNat)*(∏l,α l^(f l).toNat)

noncomputable def negativeProduct (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) :ℝ :=
  (∏j,∏i∈S j,z j i^(-e j i).toNat)*(∏l,α l^(-f l).toNat)

theorem negative_product_pos (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l) :
    0<negativeProduct S z α e f := by
  unfold negativeProduct
  exact mul_pos (Finset.prod_pos (fun j _=>Finset.prod_pos (fun i hi=>pow_pos (hp j i hi) _)))
    (Finset.prod_pos (fun l _=>pow_pos (hα l) _))

theorem clear_family_monomial (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l) :
    (∏j,∏i∈S j,z j i^e j i)*(∏l,α l^f l)=
      positiveProduct S z α e f/negativeProduct S z α e f := by
  have H (j:J):=(clear_negative_product (S j) (z j) (e j) (hp j))
  rw [clear_negative_product Finset.univ α f (fun l _=>hα l)]
  simp_rw [H,Finset.prod_div_distrib]
  unfold positiveProduct negativeProduct
  rw [div_mul_div_comm]

theorem polynomial_monomial_iff (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l) :
    (∏j,∏i∈S j,z j i^e j i)*(∏l,α l^f l)=1 ↔
      positiveProduct S z α e f=negativeProduct S z α e f := by
  rw [clear_family_monomial S z α e f hp hα,
      div_eq_iff (negative_product_pos S z α e f hp hα).ne',one_mul]

theorem polynomial_value_iff (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (e:J→I→ℤ) (f:L→ℤ) (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l) (u:ℝ) (D:ℕ) :
    u^D=(∏j,∏i∈S j,z j i^e j i)*(∏l,α l^f l) ↔
      u^D*negativeProduct S z α e f=positiveProduct S z α e f := by
  rw [clear_family_monomial S z α e f hp hα,
      eq_div_iff (negative_product_pos S z α e f hp hα).ne']

end SignedEntropy

#print axioms SignedEntropy.split_integer_power
#print axioms SignedEntropy.clear_negative_product
#print axioms SignedEntropy.negative_product_pos
#print axioms SignedEntropy.clear_family_monomial
#print axioms SignedEntropy.polynomial_monomial_iff
#print axioms SignedEntropy.polynomial_value_iff
