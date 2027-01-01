import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
namespace Domination
open scoped BigOperators
variable {α β:Type*} [Fintype α] [DecidableEq α]
variable {R:Type*} [CommRing R]

abbrev Selection (α:Type*) := α→Bool

def domAt (G:SimpleGraph α) (s:Selection α) (v:α):Prop:=
  s v=true ∨ ∃u,s u=true ∧ G.Adj v u

def dominating (G:SimpleGraph α) (s:Selection α):Prop:=∀v,domAt G s v

def selected (s:Selection α):Finset α:=Finset.univ.filter fun v=>s v=true

def selectedEquiv : Selection α ≃ Finset α where
  toFun:=selected
  invFun S:=fun v=>decide (v∈S)
  left_inv s:=by
    funext v
    cases h:s v <;> simp [selected,h]
  right_inv S:=by
    ext v
    simp [selected]

def vertexWeight (x:R) (b:Bool):R:=if b=true then x else 1

def weight (x:R) (s:Selection α):R:=∏v,vertexWeight x (s v)

omit [DecidableEq α] in
theorem weight_card (x:R) (s:Selection α):
    weight x s=x^(selected s).card:=by
  unfold weight vertexWeight selected
  rw [Finset.prod_ite,Finset.prod_const,Finset.prod_const,one_pow,mul_one]

noncomputable def D (G:SimpleGraph α) (x:R):R:=by
  classical
  exact ∑s:Selection α,if dominating G s then weight x s else 0

noncomputable def Dset (G:SimpleGraph α) (x:R):R:=by
  classical
  exact ∑S:Finset α,if (∀v,v∈S ∨ ∃u∈S,G.Adj v u) then x^S.card else 0

theorem D_eq_Dset (G:SimpleGraph α) (x:R):D G x=Dset G x:=by
  classical
  unfold D Dset
  rw [←Equiv.sum_comp (selectedEquiv : Selection α≃Finset α)]
  apply Finset.sum_congr rfl
  intro s _
  rw [weight_card]
  have H:dominating G s↔∀v,v∈selected s ∨ ∃u∈selected s,G.Adj v u:=by simp [dominating,domAt,selected]
  rw [H]
  have H2:selectedEquiv s=selected s:=rfl
  rw [H2]
  split_ifs <;> rfl

theorem prod_indicator {ι:Type*} [Fintype ι] (p:ι→Prop) [DecidablePred p] (f:ι→R):
    (∏i,if p i then f i else 0)=if ∀i,p i then ∏i,f i else 0 := by
  classical
  by_cases h:∀i,p i
  · simp [h]
  · push Not at h
    obtain ⟨i,hi⟩:=h
    rw [if_neg (fun h=>hi (h i))]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem independent_sum {ι γ:Type*} [Fintype ι] [DecidableEq ι] [Fintype γ]
    (p:ι→γ→Prop) [∀i,DecidablePred (p i)] (f:ι→γ→R):
    (∑t:ι→γ,if ∀i,p i (t i) then ∏i,f i (t i) else 0)=
      ∏i,∑x:γ,if p i x then f i x else 0:=by
  classical
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro t _
  exact (prod_indicator (fun i=>p i (t i)) (fun i=>f i (t i))).symm

theorem sum_const_prod {ι γ:Type*} [Fintype ι] [DecidableEq ι] [Fintype γ]
    (p:γ→Prop) [DecidablePred p] (f:γ→R):
    (∑t:ι→γ,if ∀i,p (t i) then ∏i,f (t i) else 0)=
      (∑x:γ,if p x then f x else 0)^Fintype.card ι:=by
  rw [independent_sum,Finset.prod_const,Finset.card_univ]

theorem sum_diff_pred {γ:Type*} [Fintype γ] (p q:γ→Prop) [DecidablePred p] [DecidablePred q] (f:γ→R):
    (∑x:γ,if p x ∧ ¬q x then f x else 0) =
      (∑x:γ,if p x then f x else 0)-(∑x:γ,if p x ∧ q x then f x else 0):=by
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro x _
  by_cases hp:p x <;> by_cases hq:q x <;> simp [hp,hq]

end Domination
#print axioms Domination.weight_card
#print axioms Domination.D_eq_Dset
#print axioms Domination.prod_indicator
#print axioms Domination.independent_sum
#print axioms Domination.sum_const_prod
#print axioms Domination.sum_diff_pred
