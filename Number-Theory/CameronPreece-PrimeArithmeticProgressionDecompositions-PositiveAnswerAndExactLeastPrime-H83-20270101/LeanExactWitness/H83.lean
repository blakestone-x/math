import Mathlib.FieldTheory.Finite.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.RingTheory.ZMod.UnitsCyclic
import Mathlib.Tactic
namespace CameronPreeceH83
def p:ℕ:=118819
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem p_prime:p.Prime:=by norm_num [p]
instance primeFact:Fact p.Prime:=⟨p_prime⟩
abbrev F:=ZMod p
abbrev U:=Fˣ
def g1:U:=Units.mk0 17314 (by decide)
def g2:U:=Units.mk0 55926 (by decide)
def g3:U:=Units.mk0 94538 (by decide)
def g4:U:=Units.mk0 14331 (by decide)
theorem arithmetic_progression :
    ((g2:U):F)-((g1:U):F)=38612 ∧
    ((g3:U):F)-((g2:U):F)=38612 ∧
    ((g4:U):F)-((g3:U):F)=38612 := by decide
theorem nonidentity : g1≠1∧g2≠1∧g3≠1∧g4≠1:=by decide
theorem exact_order {G:Type*} [Group G] [Finite G] (g:G) (m:ℕ)
    (hm:0<m) (hpow:g^m=1) (hproper:∀ k:Fin m,0<k.val→g^k.val≠1):orderOf g=m := by
  have hle:=orderOf_le_of_pow_eq_one hm hpow
  by_contra hn
  have hlt:orderOf g<m:=lt_of_le_of_ne hle hn
  exact hproper ⟨orderOf g,hlt⟩ (orderOf_pos g) (pow_orderOf_eq_one g)
set_option maxHeartbeats 0 in
theorem order1:orderOf g1=41:=exact_order g1 41 (by decide) (by decide) (by decide)
set_option maxHeartbeats 0 in
theorem order2:orderOf g2=7:=exact_order g2 7 (by decide) (by decide) (by decide)
set_option maxHeartbeats 0 in
theorem order3:orderOf g3=9:=exact_order g3 9 (by decide) (by decide) (by decide)
set_option maxHeartbeats 0 in
theorem order4:orderOf g4=46:=exact_order g4 46 (by decide) (by decide) (by decide)
abbrev Factors:=Subgroup.zpowers g1×Subgroup.zpowers g2×Subgroup.zpowers g3×Subgroup.zpowers g4
def productMap:Factors→*U where
  toFun x:=x.1.val*x.2.1.val*x.2.2.1.val*x.2.2.2.val
  map_one':=by simp
  map_mul':=by intro x y;simp;ac_rfl
theorem product_order (x:Factors) :
    orderOf (productMap x)=orderOf x.1.val*orderOf x.2.1.val*orderOf x.2.2.1.val*orderOf x.2.2.2.val := by
  have h1:orderOf x.1.val∣41:=order1 ▸ orderOf_dvd_of_mem_zpowers x.1.property
  have h2:orderOf x.2.1.val∣7:=order2 ▸ orderOf_dvd_of_mem_zpowers x.2.1.property
  have h3:orderOf x.2.2.1.val∣9:=order3 ▸ orderOf_dvd_of_mem_zpowers x.2.2.1.property
  have h4:orderOf x.2.2.2.val∣46:=order4 ▸ orderOf_dvd_of_mem_zpowers x.2.2.2.property
  have h12:Nat.Coprime (orderOf x.1.val) (orderOf x.2.1.val):=
    ((show Nat.Coprime 41 7 by decide).of_dvd_left h1).of_dvd_right h2
  have H12:=Commute.orderOf_mul_eq_mul_orderOf_of_coprime (Commute.all x.1.val x.2.1.val) h12
  have h123:Nat.Coprime (orderOf (x.1.val*x.2.1.val)) (orderOf x.2.2.1.val):=by
    rw [H12]
    exact ((show Nat.Coprime (41*7) 9 by decide).of_dvd_left (Nat.mul_dvd_mul h1 h2)).of_dvd_right h3
  have H123:=Commute.orderOf_mul_eq_mul_orderOf_of_coprime (Commute.all (x.1.val*x.2.1.val) x.2.2.1.val) h123
  have h1234:Nat.Coprime (orderOf (x.1.val*x.2.1.val*x.2.2.1.val)) (orderOf x.2.2.2.val):=by
    rw [H123,H12]
    exact ((show Nat.Coprime (41*7*9) 46 by decide).of_dvd_left (Nat.mul_dvd_mul (Nat.mul_dvd_mul h1 h2) h3)).of_dvd_right h4
  change orderOf (x.1.val*x.2.1.val*x.2.2.1.val*x.2.2.2.val)=_
  rw [Commute.orderOf_mul_eq_mul_orderOf_of_coprime (Commute.all _ _) h1234,H123,H12]
theorem product_kernel (x:Factors) (h:productMap x=1):x=1 := by
  have H:=product_order x
  rw [h,orderOf_one] at H
  have H1:orderOf x.1.val=1:=by
    have hd:orderOf x.1.val∣1:=⟨orderOf x.2.1.val*orderOf x.2.2.1.val*orderOf x.2.2.2.val,by rw [H];ring⟩
    exact Nat.dvd_one.mp hd
  have H2:orderOf x.2.1.val=1:=by
    have hd:orderOf x.2.1.val∣1:=⟨orderOf x.1.val*orderOf x.2.2.1.val*orderOf x.2.2.2.val,by rw [H];ring⟩
    exact Nat.dvd_one.mp hd
  have H3:orderOf x.2.2.1.val=1:=by
    have hd:orderOf x.2.2.1.val∣1:=⟨orderOf x.1.val*orderOf x.2.1.val*orderOf x.2.2.2.val,by rw [H];ring⟩
    exact Nat.dvd_one.mp hd
  have H4:orderOf x.2.2.2.val=1:=by
    have hd:orderOf x.2.2.2.val∣1:=⟨orderOf x.1.val*orderOf x.2.1.val*orderOf x.2.2.1.val,by rw [H];ring⟩
    exact Nat.dvd_one.mp hd
  exact Prod.ext (Subtype.ext (orderOf_eq_one_iff.mp H1))
    (Prod.ext (Subtype.ext (orderOf_eq_one_iff.mp H2))
      (Prod.ext (Subtype.ext (orderOf_eq_one_iff.mp H3)) (Subtype.ext (orderOf_eq_one_iff.mp H4))))
theorem product_injective:Function.Injective productMap:= (injective_iff_map_eq_one _).mpr product_kernel
theorem cardinality_factors:Nat.card Factors=118818:=by
  simp only [Factors,Nat.card_eq_fintype_card,Fintype.card_prod,Fintype.card_zpowers,order1,order2,order3,order4]
theorem cardinality_units:Nat.card U=118818:=by
  rw [Nat.card_eq_fintype_card,ZMod.card_units]
  rfl
theorem product_bijective:Function.Bijective productMap:=
  product_injective.bijective_of_nat_card_le (by rw [cardinality_units,cardinality_factors])
noncomputable def actual_direct_product : Factors≃*U:=MulEquiv.ofBijective productMap product_bijective
theorem direct_product_literal (x:Factors) :
    actual_direct_product x=x.1.val*x.2.1.val*x.2.2.1.val*x.2.2.2.val:=rfl
theorem H83_positive_answer :
    p.Prime∧(g1≠1∧g2≠1∧g3≠1∧g4≠1)∧
    (((g2:U):F)-((g1:U):F)=38612 ∧ ((g3:U):F)-((g2:U):F)=38612 ∧ ((g4:U):F)-((g3:U):F)=38612)∧
    Function.Bijective productMap :=
  ⟨p_prime,nonidentity,arithmetic_progression,product_bijective⟩
end CameronPreeceH83

#print axioms CameronPreeceH83.p
#print axioms CameronPreeceH83.p_prime
#print axioms CameronPreeceH83.primeFact
#print axioms CameronPreeceH83.F
#print axioms CameronPreeceH83.U
#print axioms CameronPreeceH83.g1
#print axioms CameronPreeceH83.g2
#print axioms CameronPreeceH83.g3
#print axioms CameronPreeceH83.g4
#print axioms CameronPreeceH83.arithmetic_progression
#print axioms CameronPreeceH83.nonidentity
#print axioms CameronPreeceH83.exact_order
#print axioms CameronPreeceH83.order1
#print axioms CameronPreeceH83.order2
#print axioms CameronPreeceH83.order3
#print axioms CameronPreeceH83.order4
#print axioms CameronPreeceH83.Factors
#print axioms CameronPreeceH83.productMap
#print axioms CameronPreeceH83.product_order
#print axioms CameronPreeceH83.product_kernel
#print axioms CameronPreeceH83.product_injective
#print axioms CameronPreeceH83.cardinality_factors
#print axioms CameronPreeceH83.cardinality_units
#print axioms CameronPreeceH83.product_bijective
#print axioms CameronPreeceH83.actual_direct_product
#print axioms CameronPreeceH83.direct_product_literal
#print axioms CameronPreeceH83.H83_positive_answer
