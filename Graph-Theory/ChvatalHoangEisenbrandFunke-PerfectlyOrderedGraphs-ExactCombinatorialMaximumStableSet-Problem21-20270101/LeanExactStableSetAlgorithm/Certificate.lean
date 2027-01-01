import IntegerWeights
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
omit [Fintype V] in theorem clique_stable_inter_card (G:SimpleGraph V) (A S:Finset V)
    (hA:clique G A) (hS:stable G S) : (A∩S).card≤1 := by
  rw [Finset.card_le_one]
  intro x hx y hy
  by_contra h
  exact hS x (mem_inter.mp hx).2 y (mem_inter.mp hy).2 h
    (hA x (mem_inter.mp hx).1 y (mem_inter.mp hy).1 h)
omit [Fintype V] in theorem hits_sum (C:ℕ→Finset V) (T:ℕ) (S:Finset V) :
    ∑ v∈S,hits C T v=∑ t∈range T,(C t∩S).card := by
  simp_rw [hits,card_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro t _
  rw [←card_filter]
  congr 1
  ext v
  simp [and_comm]
omit [Fintype V] in theorem certificate_upper (G:SimpleGraph V) (C:ℕ→Finset V) (T h:ℕ)
    (hC:∀ t<T,clique G (C t)) (hh:∀ v,h≤hits C T v) (S:Finset V) (hS:stable G S) :
    S.card*h≤T := by
  calc
    S.card*h=∑ _∈S,h := by simp
    _≤∑ v∈S,hits C T v := sum_le_sum fun v _=>hh v
    _=∑ t∈range T,(C t∩S).card := hits_sum C T S
    _≤∑ _∈range T,1 := sum_le_sum fun t ht=>clique_stable_inter_card G _ S (hC t (mem_range.mp ht)) hS
    _=T := by simp
omit [Fintype V] in theorem certificate_optimal (G:SimpleGraph V) (C:ℕ→Finset V) (T h:ℕ)
    (hC:∀ t<T,clique G (C t)) (hh:∀ v,h≤hits C T v) (hpos:0<h)
    (S:Finset V) (hS:stable G S) (hupper:T<(S.card+1)*h) :
    (∀ A:Finset V,stable G A→A.card≤S.card) ∧ T/h=S.card := by
  have hle:=certificate_upper G C T h hC hh S hS
  have hquot : T/h=S.card := by
    apply Nat.div_eq_of_lt_le <;> omega
  refine ⟨?_,hquot⟩
  intro A hA
  have hhA:=certificate_upper G C T h hC hh A hA
  have hdiv : A.card≤T/h := (Nat.le_div_iff_mul_le hpos).mpr hhA
  exact hdiv.trans_eq hquot
end PerfectOrder

#print axioms PerfectOrder.clique_stable_inter_card
#print axioms PerfectOrder.hits_sum
#print axioms PerfectOrder.certificate_upper
#print axioms PerfectOrder.certificate_optimal
