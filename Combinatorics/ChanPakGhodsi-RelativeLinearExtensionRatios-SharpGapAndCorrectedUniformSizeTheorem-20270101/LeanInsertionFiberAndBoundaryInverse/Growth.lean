import Mathlib.Data.Sym.Card
import Mathlib.Algebra.BigOperators.Sym
import Mathlib.Tactic
namespace ChanPakGap
open scoped BigOperators
open Sym
variable {α:Type*} [Fintype α] [DecidableEq α]

def growEquiv (m:ℕ) : Sym α m × α ≃ Σ v:Sym α (m+1), {j:α // j∈v} where
  toFun u:=⟨u.2 ::ₛ u.1, u.2, Sym.mem_cons_self _ _⟩
  invFun v:=(v.1.erase v.2.val v.2.property,v.2.val)
  left_inv u:=by rcases u with ⟨x,j⟩; simp
  right_inv v:=by
    obtain ⟨v,j,hj⟩:=v
    apply Sigma.ext (Sym.cons_erase hj)
    exact (Subtype.heq_iff_coe_eq (fun x=>by change x∈j ::ₛ v.erase j hj↔x∈v; rw [Sym.cons_erase hj])).2 rfl

def mult (u:Sym α m) (j:α):ℕ := (u:Multiset α).count j

omit [Fintype α] in
theorem mult_cons_self (u:Sym α m) (j:α):
    mult (j ::ₛ u) j=mult u j+1 := by rw [mult,mult,Sym.coe_cons,Multiset.count_cons_self]

theorem mult_sum (u:Sym α m):(∑j:α,mult u j)=m := by
  unfold mult
  rw [Multiset.sum_count_eq_card (fun _ _=>Finset.mem_univ _)]
  exact u.property

theorem growth_weight_identity (m:ℕ) (D:Multiset α→Prop) [DecidablePred D]:
    (∑u:Sym α m,∑j:α,if D (j ::ₘ (u:Multiset α)) then mult u j+1 else 0)=
      (m+1)*∑v:Sym α (m+1),if D (v:Multiset α) then 1 else 0 := by
  classical
  let e:=growEquiv (α:=α) m
  let f:(Σ v:Sym α (m+1), {j:α // j∈v})→ℕ:=
    fun v=>if D (v.1:Multiset α) then mult v.1 v.2.val else 0
  have hE:=Equiv.sum_comp e f
  change (∑u : Sym α m × α,f (e u))=(∑v,f v) at hE
  rw [Fintype.sum_prod_type,Fintype.sum_sigma] at hE
  have hL : (∑u:Sym α m,∑j:α,f (e (u,j))) =
      ∑u:Sym α m,∑j:α,if D (j ::ₘ (u:Multiset α)) then mult u j+1 else 0 := by
    apply Finset.sum_congr rfl
    intro u _
    apply Finset.sum_congr rfl
    intro j _
    change (if D (j ::ₘ (u:Multiset α)) then mult (j ::ₛ u) j else 0)=_
    rw [mult_cons_self]
  rw [hL] at hE
  rw [hE,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v _
  change (∑j:{j:α // j∈v},if D (v:Multiset α) then mult v j.val else 0)=_
  split_ifs with hv
  · simp only [mul_one]
    have h: (∑j:{j:α // j∈v},mult v j.val)=∑j:α,mult v j := by
      rw [←Finset.sum_subtype (Finset.univ.filter (fun j=>j∈v)) (by simp) (mult v)]
      apply Finset.sum_subset (Finset.filter_subset _ _)
      intro j _ hj
      have hj':j∉v:=by simpa using hj
      exact Multiset.count_eq_zero_of_notMem hj'
    rw [h,mult_sum]
  · simp

theorem layer_count_monotone (m:ℕ) (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u):
    (m+1)*(∑v:Sym α (m+1),if D (v:Multiset α) then 1 else 0) ≤
      (m+Fintype.card α)*(∑u:Sym α m,if D (u:Multiset α) then 1 else 0) := by
  classical
  rw [←growth_weight_identity m D,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro u _
  by_cases hu:D (u:Multiset α)
  · simp only [hu,if_true,mul_one]
    calc
      _ ≤ ∑j:α,(mult u j+1) := by
        apply Finset.sum_le_sum
        intro j _
        split_ifs <;> omega
      _ = _ := by rw [Finset.sum_add_distrib,mult_sum]; simp
  · simp only [hu,if_false,mul_zero]
    apply le_of_eq
    apply Finset.sum_eq_zero
    intro j _
    have H:¬D (j ::ₘ (u:Multiset α)):=fun h=>hu (hD _ _ (Multiset.le_cons_self _ _) h)
    simp [H]

theorem all_layers_weight (m:ℕ):
    (m+1)*Fintype.card (Sym α (m+1))=(m+Fintype.card α)*Fintype.card (Sym α m) := by
  classical
  have H:=growth_weight_identity (α:=α) m (fun _=>True)
  simp only [if_true,Finset.sum_add_distrib,mult_sum,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at H
  linear_combination H.symm

end ChanPakGap
#print axioms ChanPakGap.mult_cons_self
#print axioms ChanPakGap.mult_sum
#print axioms ChanPakGap.growth_weight_identity
#print axioms ChanPakGap.layer_count_monotone
#print axioms ChanPakGap.all_layers_weight
