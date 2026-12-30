import DenseZeroCycle
import ATSPForest

namespace ATSPCompletion
open Finset
noncomputable section
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem zero_rejoin (e : Fin (Fintype.card V)≃V) (S : Finset V) (w : V→V→ℤ)
    (hsize : 2*S.card<Fintype.card V) (r : ℕ)
    (hB : r+2≤Fintype.card V-(ATSPForest.keptArcs (ATSPForest.tourSucc e) S).card)
    (h3 : 3*r<Fintype.card V-(ATSPForest.keptArcs (ATSPForest.tourSucc e) S).card)
    (hin : ∀ x,x∉S→(DenseZeroCycle.MissingIn (fun u v=>w u v=0) x).card≤r)
    (hout : ∀ x,x∉S→(DenseZeroCycle.MissingOut (fun u v=>w u v=0) x).card≤r) :
    ∃ σ : V≃V,
      (∀ A : Set V,A.Nonempty→(∀ v∈A,σ v∈A)→A=Set.univ) ∧
      (∀ v∈ATSPForest.kept (ATSPForest.tourSucc e) S,σ v=ATSPForest.tourSucc e v) ∧
      ATSPForest.cost σ w=ATSPForest.partialCost (ATSPForest.tourSucc e) S w := by
  have hcard := ATSPForest.exact_block_count e S
  obtain ⟨order,horder⟩ := DenseZeroCycle.dense_block_completion (fun u v=>w u v=0)
    (ATSPForest.head e S) (ATSPForest.tail e S hsize)
    (ATSPForest.head_injective e S) (ATSPForest.tail_injective e S hsize)
    (ATSPForest.cross_head_tail e S hsize) r
    (by rw [hcard]; exact hB) (by rw [hcard]; exact h3)
    (fun b=>hin _ (ATSPForest.head_outside e S b))
    (fun b=>hout _ (ATSPForest.tail_outside e S hsize b))
  have hz (b : ATSPForest.Block e S) :
      w (ATSPForest.tail e S hsize b) (ATSPForest.head e S (ATSPForest.tourSucc order b))=0 := by
    have hh := horder (order.symm b)
    change w (ATSPForest.tail e S hsize (order (order.symm b)))
      (ATSPForest.head e S (order (ATSPForest.next (order.symm b))))=0 at hh
    rw [←ATSPForest.tourSucc_apply order,order.apply_symm_apply] at hh
    exact hh
  exact ATSPForest.completion_from_block_order e S hsize order w hz

theorem zero_rejoin_no_heavier (e : Fin (Fintype.card V)≃V) (S : Finset V) (w : V→V→ℤ)
    (hsize : 2*S.card<Fintype.card V) (r : ℕ)
    (hB : r+2≤Fintype.card V-(ATSPForest.keptArcs (ATSPForest.tourSucc e) S).card)
    (h3 : 3*r<Fintype.card V-(ATSPForest.keptArcs (ATSPForest.tourSucc e) S).card)
    (hin : ∀ x,x∉S→(DenseZeroCycle.MissingIn (fun u v=>w u v=0) x).card≤r)
    (hout : ∀ x,x∉S→(DenseZeroCycle.MissingOut (fun u v=>w u v=0) x).card≤r)
    (hnonneg : ∀ u v,u∉S→v∉S→0≤w u v) :
    ∃ σ : V≃V,
      (∀ A : Set V,A.Nonempty→(∀ v∈A,σ v∈A)→A=Set.univ) ∧
      (∀ v∈ATSPForest.kept (ATSPForest.tourSucc e) S,σ v=ATSPForest.tourSucc e v) ∧
      ATSPForest.cost σ w≤ATSPForest.cost (ATSPForest.tourSucc e) w := by
  obtain ⟨σ,hσ,hret,hcost⟩ := zero_rejoin e S w hsize r hB h3 hin hout
  exact ⟨σ,hσ,hret,hcost ▸ ATSPForest.partialCost_le _ _ _ hnonneg⟩

end
end ATSPCompletion
#print axioms ATSPCompletion.zero_rejoin
#print axioms ATSPCompletion.zero_rejoin_no_heavier
