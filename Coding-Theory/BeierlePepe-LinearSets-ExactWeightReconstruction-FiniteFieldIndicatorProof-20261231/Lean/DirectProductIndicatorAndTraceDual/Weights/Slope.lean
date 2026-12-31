import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
open scoped BigOperators Polynomial
open Polynomial
namespace Weights
noncomputable section
universe u
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]

def nonzero : Finset K := Finset.univ.erase 0

def slope (L : K→+K) (x : K) : K := L x/x

def slopeSet (L : K→+K) : Finset K := (nonzero K).image (slope K L)

def indicator (L : K→+K) : K[X] := ∏ x∈nonzero K,(X-C (slope K L x))

theorem indicator_nonzero (L : K→+K) : indicator K L≠0 := Finset.prod_ne_zero_iff.mpr (fun _ _=>X_sub_C_ne_zero _)

theorem indicator_degree (L : K→+K) : (indicator K L).natDegree=Fintype.card K-1 := by
  unfold indicator
  rw [natDegree_prod _ _ (fun _ _=>X_sub_C_ne_zero _)]
  simp [nonzero]

omit [Fintype K] [DecidableEq K] in
theorem slope_iff (L : K→+K) (x a : K) (hx : x≠0) :
    slope K L x=a ↔ a*x-L x=0 := by
  unfold slope
  rw [div_eq_iff hx,sub_eq_zero,eq_comm]

def difference (L : K→+K) (a : K) : K→+K :=
  (AddMonoidHom.mk' (fun x=>a*x) (by intro x y;ring))-L

theorem difference_injective (L : K→+K) (a : K) (ha : a∉slopeSet K L) :
    Function.Injective (difference K L a) := by
  intro x y hxy
  have h : difference K L a (x-y)=0 := by rw [map_sub,hxy,sub_self]
  by_contra hn
  apply ha
  have hz : x-y≠0 := sub_ne_zero.mpr hn
  exact Finset.mem_image.mpr ⟨x-y,by simp [nonzero,hz],(slope_iff K L _ a hz).mpr h⟩

theorem indicator_eval_zero (L : K→+K) (a : K) (ha : a∈slopeSet K L) : (indicator K L).eval a=0 := by
  obtain ⟨x,hx,he⟩ := Finset.mem_image.mp ha
  unfold indicator
  rw [eval_prod]
  exact Finset.prod_eq_zero hx (by simp [he])

theorem difference_maps_nonzero (L : K→+K) (a : K) (ha : a∉slopeSet K L) :
    ∀ x∈nonzero K,difference K L a x∈nonzero K := by
  intro x hx
  have h := difference_injective K L a ha
  have hx' : x≠0 := Finset.ne_of_mem_erase hx
  simp [nonzero]
  intro he
  apply hx'
  apply h
  rw [he,map_zero]

theorem difference_prod (L : K→+K) (a : K) (ha : a∉slopeSet K L) :
    ∏ x∈nonzero K,difference K L a x = ∏ x∈nonzero K,x := by
  let d := difference K L a
  have hinj := difference_injective K L a ha
  have hsurj := Finite.surjective_of_injective hinj
  apply Finset.prod_bij (fun x _=>d x)
  · exact difference_maps_nonzero K L a ha
  · intro x _ y _ he; exact hinj he
  · intro y hy
    obtain ⟨x,hx⟩ := hsurj y
    have hx' : x≠0 := by
      intro hz
      rw [hz,map_zero] at hx
      exact Finset.ne_of_mem_erase hy hx.symm
    exact ⟨x,by simp [nonzero,hx'],hx⟩
  · intro x _; rfl

theorem indicator_eval_one (L : K→+K) (a : K) (ha : a∉slopeSet K L) : (indicator K L).eval a=1 := by
  unfold indicator
  rw [eval_prod]
  have he : (∏ x∈nonzero K,(X-C (slope K L x)).eval a) =
      (∏ x∈nonzero K,difference K L a x)/(∏ x∈nonzero K,x) := by
    rw [←Finset.prod_div_distrib]
    apply Finset.prod_congr rfl
    intro x hx
    have hx0 := Finset.ne_of_mem_erase hx
    simp only [eval_sub,eval_X,eval_C,slope]
    change a-L x/x=(a*x-L x)/x
    field_simp [hx0]
  rw [he,difference_prod K L a ha]
  exact div_self (Finset.prod_ne_zero_iff.mpr (fun x hx=>Finset.ne_of_mem_erase hx))

theorem indicator_eval (L : K→+K) (a : K) : (indicator K L).eval a=if a∈slopeSet K L then 0 else 1 := by
  by_cases ha : a∈slopeSet K L
  · rw [if_pos ha,indicator_eval_zero K L a ha]
  · rw [if_neg ha,indicator_eval_one K L a ha]

theorem indicator_equal (L M : K→+K) (h : slopeSet K L=slopeSet K M) : indicator K L=indicator K M := by
  apply eq_of_natDegree_lt_card_of_eval_eq (indicator K L) (indicator K M) Function.injective_id
  · intro a; simp [indicator_eval,h]
  · rw [indicator_degree,indicator_degree,max_self]
    have hq : 0<Fintype.card K := Fintype.card_pos
    omega

theorem indicator_roots (L : K→+K) : (indicator K L).roots=(nonzero K).val.map (slope K L) := by
  unfold indicator
  rw [roots_prod _ _ (Finset.prod_ne_zero_iff.mpr (fun _ _=>X_sub_C_ne_zero _))]
  simp_rw [roots_X_sub_C]
  simp

def slopeWeight (L : K→+K) (a : K) : ℕ := ((nonzero K).filter (fun x=>slope K L x=a)).card

theorem root_weight (L : K→+K) (a : K) : (indicator K L).roots.count a=slopeWeight K L a := by
  rw [indicator_roots]
  unfold slopeWeight
  rw [Multiset.count_map]
  simp [←Finset.filter_val,eq_comm]

theorem slope_weights_equal (L M : K→+K) (h : slopeSet K L=slopeSet K M) :
    ∀ a : K,slopeWeight K L a=slopeWeight K M a := by
  intro a
  rw [←root_weight K L a,←root_weight K M a,indicator_equal K L M h]

end
end Weights

#print axioms Weights.nonzero
#print axioms Weights.slope
#print axioms Weights.slopeSet
#print axioms Weights.indicator
#print axioms Weights.indicator_nonzero
#print axioms Weights.indicator_degree
#print axioms Weights.slope_iff
#print axioms Weights.difference
#print axioms Weights.difference_injective
#print axioms Weights.indicator_eval_zero
#print axioms Weights.difference_maps_nonzero
#print axioms Weights.difference_prod
#print axioms Weights.indicator_eval_one
#print axioms Weights.indicator_eval
#print axioms Weights.indicator_equal
#print axioms Weights.indicator_roots
#print axioms Weights.slopeWeight
#print axioms Weights.root_weight
#print axioms Weights.slope_weights_equal
