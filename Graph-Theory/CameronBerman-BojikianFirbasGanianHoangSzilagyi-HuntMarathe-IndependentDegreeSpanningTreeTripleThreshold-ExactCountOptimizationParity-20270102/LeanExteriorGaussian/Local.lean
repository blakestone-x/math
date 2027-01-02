import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basis
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
open scoped BigOperators
namespace DegreeParity
noncomputable section
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
abbrev E (M : Type*) [AddCommGroup M] [Module (ZMod 2) M] := ExteriorAlgebra (ZMod 2) M
abbrev wedge (v : M) : E M := ExteriorAlgebra.ι (ZMod 2) v

theorem two_zero : (2:E M)=0 := by
  have hh : (2:ZMod 2)=0 := by decide
  exact_mod_cast congrArg (algebraMap (ZMod 2) (E M)) hh

theorem add_self_zero (x : E M) : x+x=0 := by
  rw [←two_mul,two_zero,zero_mul]
theorem neg_self (x : E M) : -x=x := neg_eq_iff_add_eq_zero.mpr (add_self_zero x)
theorem wedge_commute (v w : M) : Commute (wedge v) (wedge w) := by
  change wedge v*wedge w=wedge w*wedge v
  have hh := ExteriorAlgebra.ι_add_mul_swap (R:=ZMod 2) v w
  have he : wedge v*wedge w=-(wedge w*wedge v) := eq_neg_of_add_eq_zero_left hh
  rw [neg_self] at he
  exact he

theorem wedge_commute_all (v : M) (x : E M) : Commute (wedge v) x := by
  induction x using ExteriorAlgebra.induction with
  | algebraMap r => exact (Algebra.commutes r _).symm
  | ι w => exact wedge_commute v w
  | mul x y hx hy => exact hx.mul_right hy
  | add x y hx hy => exact hx.add_right hy

theorem all_commute (x y : E M) : Commute x y := by
  induction x using ExteriorAlgebra.induction with
  | algebraMap r => exact Algebra.commutes r _
  | ι v => exact wedge_commute_all v y
  | mul x z hx hz => exact hx.mul_left hz
  | add x z hx hz => exact hx.add_left hz

local instance extCommRing : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y=>(all_commute x y).eq

@[simp] theorem wedge_sq (v : M) : wedge v*wedge v=0 := ExteriorAlgebra.ι_sq_zero (R:=ZMod 2) v

theorem anchor_two (u v : M) : wedge (u+v)=wedge u+wedge v := by simp [wedge]

theorem anchor_three (u v w : M) :
    wedge (u+w)*wedge (v+w)=wedge u*wedge v+wedge u*wedge w+wedge v*wedge w := by
  rw [anchor_two,anchor_two]
  simp only [mul_add,add_mul,wedge_sq,add_zero]
  ring

theorem anchor_four (u v w t : M) :
    wedge (u+t)*wedge (v+t)*wedge (w+t) =
      wedge u*wedge v*wedge w+wedge u*wedge v*wedge t+wedge u*wedge w*wedge t+wedge v*wedge w*wedge t := by
  rw [anchor_two,anchor_two,anchor_two]
  simp only [mul_add,add_mul,wedge_sq,add_zero]
  have h1 : wedge u*wedge t*wedge t=0 := by rw [mul_assoc,wedge_sq,mul_zero]
  have h2 : wedge t*wedge v*wedge t=0 := by rw [mul_comm (wedge t) (wedge v),mul_assoc,wedge_sq,mul_zero]
  rw [h1,h2]
  ring

theorem four_linear (u v w t : M) :
    wedge (u+t)+wedge (v+t)+wedge (w+t)=wedge u+wedge v+wedge w+wedge t := by
  rw [anchor_two,anchor_two,anchor_two]
  linear_combination add_self_zero (wedge t)

theorem four_triple (u v w : M) :
    (wedge u+wedge v+wedge w)*wedge u*wedge v=wedge u*wedge v*wedge w := by
  simp only [add_mul,wedge_sq,zero_mul]
  have hh : wedge v*wedge u*wedge v=0 := by rw [mul_comm (wedge v) (wedge u),mul_assoc,wedge_sq,mul_zero]
  rw [hh]
  ring

theorem four_optional (u v w : M) :
    (wedge u+wedge v+wedge w)*(1+wedge u*wedge v)=
      wedge u+wedge v+wedge w+wedge u*wedge v*wedge w := by
  rw [mul_add,←mul_assoc,four_triple]
  simp
end
end DegreeParity
namespace DegreeParity
noncomputable section
open scoped BigOperators
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
local instance extCommRingStars : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y=>(all_commute x y).eq

section Stars
variable {I : Type*} [DecidableEq I]
def elementary (v : I→M) (U : Finset I) (k : ℕ) : E M :=
  ∑ A ∈ U.powersetCard k,∏ i ∈ A,wedge (v i)
def starForm (v : I→M) (Y : Finset I) : E M :=
  ∑ x ∈ Y,∏ i ∈ Y.erase x,wedge (v i)

theorem local_degree_sum (v : I→M) (U : Finset I) (k : ℕ) :
    ∑ Y ∈ U.powersetCard (k+1),starForm v Y =
      (U.card-k) • elementary v U k := by
  unfold starForm elementary
  rw [Finset.sum_sigma']
  let S := (U.powersetCard (k+1)).sigma (fun Y=>Y)
  let T := (U.powersetCard k).sigma (fun A=>U\A)
  have he : ∑ p ∈ S,∏ i ∈ p.1.erase p.2,wedge (v i) =
      ∑ p ∈ T,∏ i ∈ p.1,wedge (v i) := by
    apply Finset.sum_bij (fun p hp=>⟨p.1.erase p.2,p.2⟩)
    · intro p hp
      have hy := Finset.mem_sigma.mp hp
      have hd := Finset.mem_powersetCard.mp hy.1
      apply Finset.mem_sigma.mpr
      refine ⟨Finset.mem_powersetCard.mpr ⟨(Finset.erase_subset _ _).trans hd.1,?_⟩,?_⟩
      · rw [Finset.card_erase_of_mem hy.2,hd.2]; omega
      · exact Finset.mem_sdiff.mpr ⟨hd.1 hy.2,Finset.notMem_erase _ _⟩
    · intro p hp q hq h
      have hy := Finset.mem_sigma.mp hp
      have hz := Finset.mem_sigma.mp hq
      have h₂ : p.2=q.2 := congrArg Sigma.snd h
      have h₁ : p.1.erase p.2=q.1.erase q.2 := congrArg Sigma.fst h
      have hpq : p.1=q.1 := by
        rw [←Finset.insert_erase hy.2,←Finset.insert_erase hz.2,h₁,h₂]
      exact Sigma.ext hpq (by simpa using h₂)
    · intro p hp
      have hy := Finset.mem_sigma.mp hp
      have hd := Finset.mem_powersetCard.mp hy.1
      have hsd := Finset.mem_sdiff.mp hy.2
      refine ⟨⟨insert p.2 p.1,p.2⟩,?_,?_⟩
      · apply Finset.mem_sigma.mpr
        refine ⟨Finset.mem_powersetCard.mpr ⟨Finset.insert_subset_iff.mpr ⟨hsd.1,hd.1⟩,?_⟩,Finset.mem_insert_self _ _⟩
        rw [Finset.card_insert_of_notMem hsd.2,hd.2]
      · simp [Finset.erase_insert hsd.2]
    · intro p hp
      rfl
  change ∑ p ∈ S,∏ i ∈ p.1.erase p.2,wedge (v i)=_
  rw [he]
  unfold T
  rw [Finset.sum_sigma]
  rw [←Finset.sum_nsmul]
  apply Finset.sum_congr rfl
  intro A hA
  change (∑ _s ∈ U \ A,∏ i ∈ A,wedge (v i)) = _
  rw [Finset.sum_const,Finset.card_sdiff_of_subset (Finset.mem_powersetCard.mp hA).1,(Finset.mem_powersetCard.mp hA).2]

theorem nsmul_mod_two (n : ℕ) (x : E M) : n • x=(n%2) • x := by
  have he : n=n%2+2*(n/2) := by omega
  conv_lhs => rw [he,add_nsmul,mul_comm 2,mul_nsmul,two_nsmul,add_self_zero,add_zero]

def localForm (v : I→M) (U : Finset I) (allowed : Finset ℕ) : E M :=
  ∑ k ∈ Finset.range U.card, if k+1∈allowed then ∑ Y ∈ U.powersetCard (k+1),starForm v Y else 0

theorem local_form_parity (v : I→M) (U : Finset I) (allowed : Finset ℕ) :
    localForm v U allowed =
      ∑ k ∈ Finset.range U.card, if k+1∈allowed then ((U.card-k)%2) • elementary v U k else 0 := by
  unfold localForm
  apply Finset.sum_congr rfl
  intro k hk
  split_ifs
  · rw [local_degree_sum,nsmul_mod_two]
  · rfl
end Stars
end
end DegreeParity
namespace DegreeParity
noncomputable section
open scoped BigOperators
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
local instance extCommRingSmall : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y=>(all_commute x y).eq

theorem elementary_zero {I : Type*} [DecidableEq I] (v : I→M) (U : Finset I) :
    elementary v U 0=1 := by simp [elementary,Finset.powersetCard_zero]
theorem elementary_1_fin2 (v : Fin 2→M) :
    elementary v Finset.univ 1=wedge (v 0)+wedge (v 1) := by
  have hh : (Finset.univ : Finset (Fin 2)).powersetCard 1={{0},{1}} := by decide
  rw [elementary,hh]
  simp

theorem elementary_2_fin3 (v : Fin 3→M) :
    elementary v Finset.univ 2=wedge (v 0)*wedge (v 1)+wedge (v 0)*wedge (v 2)+wedge (v 1)*wedge (v 2) := by
  have hh : (Finset.univ : Finset (Fin 3)).powersetCard 2={{0,1},{0,2},{1,2}} := by decide
  rw [elementary,hh]
  simp (discharger:=decide) [Finset.sum_insert,Finset.prod_insert]
  ring

theorem elementary_1_fin4 (v : Fin 4→M) :
    elementary v Finset.univ 1=wedge (v 0)+wedge (v 1)+wedge (v 2)+wedge (v 3) := by
  have hh : (Finset.univ : Finset (Fin 4)).powersetCard 1={{0},{1},{2},{3}} := by decide
  rw [elementary,hh]
  simp (discharger:=decide) [Finset.sum_insert]
  ring

theorem elementary_3_fin4 (v : Fin 4→M) :
    elementary v Finset.univ 3=wedge (v 0)*wedge (v 1)*wedge (v 2)+wedge (v 0)*wedge (v 1)*wedge (v 3)+
      wedge (v 0)*wedge (v 2)*wedge (v 3)+wedge (v 1)*wedge (v 2)*wedge (v 3) := by
  have hh : (Finset.univ : Finset (Fin 4)).powersetCard 3={{0,1,2},{0,1,3},{0,2,3},{1,2,3}} := by decide
  rw [elementary,hh]
  simp (discharger:=decide) [Finset.sum_insert,Finset.prod_insert]
  ring

theorem local_fin1 (v : Fin 1→M) (D : Finset ℕ) :
    localForm v Finset.univ D=if 1∈D then 1 else 0 := by
  rw [local_form_parity]
  simp [elementary_zero]

theorem local_fin2 (v : Fin 2→M) (D : Finset ℕ) :
    localForm v Finset.univ D=if 2∈D then wedge (v 0+v 1) else 0 := by
  rw [local_form_parity]
  simp [Finset.sum_range_succ,elementary_zero,elementary_1_fin2,anchor_two]

theorem local_fin3 (v : Fin 3→M) (D : Finset ℕ) :
    localForm v Finset.univ D=(if 1∈D then 1 else 0)+(if 3∈D then wedge (v 0+v 2)*wedge (v 1+v 2) else 0) := by
  rw [local_form_parity,anchor_three]
  simp [Finset.sum_range_succ,elementary_zero,elementary_2_fin3]

theorem local_fin4 (v : Fin 4→M) (D : Finset ℕ) :
    let a:=v 0+v 3
    let b:=v 1+v 3
    let c:=v 2+v 3
    localForm v Finset.univ D=
      (if 2∈D then wedge a+wedge b+wedge c else 0)+(if 4∈D then (wedge a+wedge b+wedge c)*wedge a*wedge b else 0) := by
  dsimp only
  rw [local_form_parity,four_triple,four_linear,anchor_four]
  simp [Finset.sum_range_succ,elementary_zero,elementary_1_fin4,elementary_3_fin4]

theorem local_fin4_optional (v : Fin 4→M) (D : Finset ℕ) :
    let a:=v 0+v 3
    let b:=v 1+v 3
    let c:=v 2+v 3
    let s:=wedge a+wedge b+wedge c
    localForm v Finset.univ D=
      if 2∈D then (if 4∈D then s*(1+wedge a*wedge b) else s)
      else if 4∈D then s*wedge a*wedge b else 0 := by
  dsimp only
  rw [local_fin4]
  split_ifs <;> ring

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
local instance extCommRingAnchor : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y => (all_commute x y).eq
variable {I : Type*} [DecidableEq I]
theorem star_insert (v : I → M) (S : Finset I) (a : I) (ha : a ∉ S) :
    starForm v (insert a S) = (∏ i ∈ S, wedge (v i)) + wedge (v a) * starForm v S := by
  unfold starForm
  rw [Finset.sum_insert ha,Finset.erase_insert_eq_erase,Finset.erase_eq_of_notMem ha,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  have hn : i ≠ a := fun h => ha (h ▸ hi)
  rw [Finset.erase_insert_of_ne (Ne.symm hn),Finset.prod_insert]
  exact fun h => ha (Finset.mem_of_mem_erase h)

theorem anchor_expand (v : I → M) (S : Finset I) (t : M) :
    (∏ i ∈ S,wedge (v i+t)) = (∏ i ∈ S,wedge (v i)) + wedge t * starForm v S := by
  induction S using Finset.induction_on with
  | empty => simp [starForm]
  | insert a S ha ih =>
    rw [Finset.prod_insert ha,Finset.prod_insert ha,ih,star_insert v S a ha,anchor_two]
    have hz := wedge_sq t
    ring_nf at hz ⊢
    rw [hz]
    ring

theorem anchor_starForm (v : I → M) (Y : Finset I) (a : I) (ha : a ∈ Y) :
    (∏ i ∈ Y.erase a,wedge (v i+v a)) = starForm v Y := by
  rw [anchor_expand]
  conv_rhs => rw [←Finset.insert_erase ha,star_insert v _ a (Finset.notMem_erase _ _)]
end
end DegreeParity

#print axioms DegreeParity.two_zero
#print axioms DegreeParity.add_self_zero
#print axioms DegreeParity.neg_self
#print axioms DegreeParity.wedge_commute
#print axioms DegreeParity.wedge_commute_all
#print axioms DegreeParity.all_commute
#print axioms DegreeParity.anchor_two
#print axioms DegreeParity.anchor_three
#print axioms DegreeParity.anchor_four
#print axioms DegreeParity.four_linear
#print axioms DegreeParity.four_triple
#print axioms DegreeParity.four_optional
#print axioms DegreeParity.local_degree_sum
#print axioms DegreeParity.nsmul_mod_two
#print axioms DegreeParity.local_form_parity
#print axioms DegreeParity.elementary_zero
#print axioms DegreeParity.elementary_1_fin2
#print axioms DegreeParity.elementary_2_fin3
#print axioms DegreeParity.elementary_1_fin4
#print axioms DegreeParity.elementary_3_fin4
#print axioms DegreeParity.local_fin1
#print axioms DegreeParity.local_fin2
#print axioms DegreeParity.local_fin3
#print axioms DegreeParity.local_fin4
#print axioms DegreeParity.local_fin4_optional
#print axioms DegreeParity.star_insert
#print axioms DegreeParity.anchor_expand
#print axioms DegreeParity.anchor_starForm
