import GrayInc.Budget
namespace GrayInc
open Finset
open scoped BigOperators
variable {α ι : Type*} [Fintype α] [DecidableEq α] [DecidableEq ι]
noncomputable section

def cost (g k l c : ℕ) : ℕ := max k (max l (g+c-1))

theorem groupBound_pos (r : ℕ) : 0<groupBound r := by
  by_cases h : r=2 <;> simp [groupBound,h]

theorem class_deficient_cost {g k l c : ℕ} (hg : 0<g) (hl : 0<l) (hc : c≤l)
    (h : k<cost g k l c) : cost g k l c≤g*l := by
  have hl' : l≤g*l := by simpa using Nat.mul_le_mul_right l (show 1≤g by omega)
  have hsum : g+c-1≤g*l := by
    have he : g*l=g*(l-1)+g := by
      calc
        _=g*((l-1)+1) := by rw [Nat.sub_add_cancel (show 1≤l by omega)]
        _=_ := by rw [Nat.mul_add,Nat.mul_one]
    have hy := Nat.mul_le_mul_right (l-1) (show 1≤g by omega)
    simp only [one_mul] at hy
    omega
  unfold cost at *
  omega

omit [DecidableEq ι] in
theorem class_budget_regular_range (I : Finset ι) (K : ι→Finset (Finset (Finset α))) (Y : ι→Finset (Finset α)) (c : ι→ℕ)
    (r : ℕ) (hr : 2≤r) (hn : r<Fintype.card α) (hex : r≠3∨2≤Fintype.card α-r)
    (hK : ∀ i∈I,K i⊆allPartitions r)
    (hY : ∀ i∈I,∀ y∈Y i,y.card=r)
    (hdK : (I : Set ι).PairwiseDisjoint K) (hdY : (I : Set ι).PairwiseDisjoint Y)
    (hl : ∀ i∈I,0<(Y i).card) (hc : ∀ i∈I,c i≤(Y i).card)
    (hcross : ∀ i∈I,∀ j∈I,i≠j→∀ y∈Y i,∀ p∈K j,¬transversal p y) :
    (∑ i∈I,cost (groupBound r) (K i).card (Y i).card (c i))≤(allPartitions (α:=α) r).card := by
  let d i := cost (groupBound r) (K i).card (Y i).card (c i)
  let D := I.filter fun i=>(K i).card<d i
  let E := I.filter fun i=>¬(K i).card<d i
  let U := D.biUnion Y
  let C := E.biUnion K
  have hD : D⊆I := filter_subset _ _
  have hE : E⊆I := filter_subset _ _
  have hU : ∀ y∈U,y.card=r := by
    intro y hy
    obtain ⟨i,hi,hiy⟩ := mem_biUnion.mp hy
    exact hY i (hD hi) y hiy
  have hC : C⊆allPartitions r := by
    intro p hp
    obtain ⟨i,hi,hip⟩ := mem_biUnion.mp hp
    exact hK i (hE hi) hip
  have hdisj : ∀ p∈C,∀ y∈U,¬transversal p y := by
    intro p hp y hy
    obtain ⟨j,hj,hjp⟩ := mem_biUnion.mp hp
    obtain ⟨i,hi,hiy⟩ := mem_biUnion.mp hy
    have hne : i≠j := by
      rintro rfl
      exact (mem_filter.mp hj).2 (mem_filter.mp hi).2
    exact hcross i (hD hi) j (hE hj) hne y hiy p hjp
  have hb := budget_group_cost hU hr hn hex C hC hdisj
  have hu : U.card=∑ i∈D,(Y i).card := card_biUnion (fun i hi j hj hne=>hdY (hD hi) (hD hj) hne)
  have hcc : C.card=∑ i∈E,(K i).card := card_biUnion (fun i hi j hj hne=>hdK (hE hi) (hE hj) hne)
  have hd : ∑ i∈D,d i≤U.card*groupBound r := by
    rw [hu,Finset.sum_mul]
    apply sum_le_sum
    intro i hi
    rw [Nat.mul_comm]
    exact class_deficient_cost (groupBound_pos _) (hl i (hD hi)) (hc i (hD hi)) (mem_filter.mp hi).2
  have he : ∑ i∈E,d i≤C.card := by
    rw [hcc]
    exact sum_le_sum fun i hi=>Nat.le_of_not_gt (mem_filter.mp hi).2
  have hde : (∑ i∈D,d i)+(∑ i∈E,d i)=∑ i∈I,d i := sum_filter_add_sum_filter_not I (fun i=>(K i).card<d i) d
  change (∑ i∈I,d i)≤_
  rw [←hde]
  exact (Nat.add_le_add hd he).trans hb

end
end GrayInc

#print axioms GrayInc.cost
#print axioms GrayInc.groupBound_pos
#print axioms GrayInc.class_deficient_cost
#print axioms GrayInc.class_budget_regular_range
