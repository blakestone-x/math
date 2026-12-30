import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Logic.Equiv.Set
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

namespace MMFGSoft
open Finset
open scoped BigOperators
noncomputable section

def count {E : Type*} [Fintype E] (M : E→Bool) : ℕ := ∑ e:E,if M e then 1 else 0
def fail (b : Bool) : ℕ := if b then 0 else 1
def success (b : Bool) : ℕ := if b then 1 else 0

theorem success_fail (b : Bool) : success b+fail b=1 := by cases b <;> decide

abbrev Partitioned (μ u : ℕ) := (Fin μ × Bool) ⊕ Fin u

def softEval {μ u : ℕ} (M : Partitioned μ u→Bool) : Fin μ ⊕ Fin u→Bool
  | .inl i => M (.inl (i,false)) || M (.inl (i,true))
  | .inr j => M (.inr j)

theorem bool_pair_count (a b : Bool) (h : ¬(a=true ∧ b=true)) :
    success a+success b=success (a||b) := by
  cases a <;> cases b <;> simp_all [success]

theorem soft_count_exact {μ u : ℕ} (M : Partitioned μ u→Bool)
    (h : ∀ i,¬(M (.inl (i,false))=true ∧ M (.inl (i,true))=true)) :
    count M=count (softEval M) := by
  unfold count
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_prod_type]
  congr 1
  apply sum_congr rfl
  intro i hi
  rw [Fintype.sum_bool]
  simpa [success,softEval,add_comm] using bool_pair_count _ _ (h i)

theorem soft_fail_exact {μ u : ℕ} (M : Partitioned μ u→Bool)
    (h : ∀ i,¬(M (.inl (i,false))=true ∧ M (.inl (i,true))=true)) :
    ∑ c : Fin μ ⊕ Fin u,fail (softEval M c)=μ+u-count M := by
  have h1 : count (softEval M)+(∑ c : Fin μ ⊕ Fin u,fail (softEval M c))=μ+u := by
    unfold count
    rw [←sum_add_distrib]
    change (∑ c : Fin μ ⊕ Fin u,(success (softEval M c)+fail (softEval M c)))=μ+u
    simp [success_fail]
  have h2 := soft_count_exact M h
  omega

theorem partitioned_card (μ u : ℕ) : Fintype.card (Partitioned μ u)=2*μ+u := by
  simp [Partitioned,Nat.mul_comm]

theorem count_transport {E A : Type*} [Fintype E] [Fintype A]
    (e : E≃A) (M : E→Bool) : count M=count (fun a=>M (e.symm a)) := by
  unfold count
  exact Fintype.sum_equiv e _ _ (fun x=>by simp)

theorem general_soft_count {E : Type*} [Fintype E] (μ u : ℕ)
    (e : E≃Partitioned μ u) (M : E→Bool)
    (h : ∀ i,¬(M (e.symm (.inl (i,false)))=true ∧ M (e.symm (.inl (i,true)))=true)) :
    (∑ c : Fin μ ⊕ Fin u,fail (softEval (fun a=>M (e.symm a)) c))=
      Fintype.card E-μ-count M := by
  have hcard := Fintype.card_congr e
  rw [partitioned_card] at hcard
  have hct := count_transport e M
  have hfail := soft_fail_exact (fun a=>M (e.symm a)) h
  omega

theorem selected_count_card {E : Type*} [Fintype E] [DecidableEq E] (M : E→Bool) :
    count M=((univ : Finset E).filter (fun e=>M e=true)).card := by
  unfold count
  rw [←sum_filter]
  simp

theorem forcing_matching_lower {E : Type*} [Fintype E] [DecidableEq E] (ν : ℕ)
    (p : Fin ν × Bool ↪ E) (M : E→Bool)
    (h : ∀ i,M (p (i,false))=true ∨ M (p (i,true))=true) : ν≤count M := by
  let choose : Fin ν→E := fun i=>if M (p (i,false)) then p (i,false) else p (i,true)
  have hM (i : Fin ν) : M (choose i)=true := by
    dsimp [choose]
    split
    · assumption
    · rename_i hh
      exact (h i).resolve_left hh
  have hi : Function.Injective choose := by
    intro i j he
    dsimp [choose] at he
    split at he <;> split at he <;>
      exact congrArg Prod.fst (p.injective he)
  have hsub : (univ : Finset (Fin ν)).image choose⊆univ.filter (fun e=>M e=true) := by
    intro e he
    obtain ⟨i,_,rfl⟩ := mem_image.mp he
    exact mem_filter.mpr ⟨mem_univ _,hM i⟩
  have hh := card_le_card hsub
  rw [card_image_of_injective _ hi,card_univ,Fintype.card_fin,←selected_count_card M] at hh
  exact hh

def clauseGadget (a b z : Bool) : ℕ := fail (a||z)+fail ((!z)||b)

theorem gadget_lower (a b z : Bool) : fail (a||b)≤clauseGadget a b z := by
  cases a <;> cases b <;> cases z <;> decide

theorem gadget_exact (a b : Bool) : clauseGadget a b (!a)=fail (a||b) := by
  cases a <;> cases b <;> decide

variable {H S : Type*} [Fintype H] [Fintype S]

def hardCost (a b : H→Bool) (k : ℕ) (z : H→Fin (k+1)→Bool) :=
  ∑ h:H,∑ j:Fin (k+1),clauseGadget (a h) (b h) (z h j)

def softCost (a b : S→Bool) (z : S→Bool) := ∑ s:S,clauseGadget (a s) (b s) (z s)
def softFalse (a b : S→Bool) := ∑ s:S,fail (a s||b s)

theorem hard_violation_cost (a b : H→Bool) (k : ℕ) (z : H→Fin (k+1)→Bool)
    (h : H) (hf : (a h||b h)=false) : k+1≤hardCost a b k z := by
  have h1 : k+1≤∑ j:Fin (k+1),clauseGadget (a h) (b h) (z h j) := by
    calc
      _=∑ _ : Fin (k+1),(1:ℕ) := by simp
      _≤_ := sum_le_sum (fun j _=>by simpa [hf,fail] using gadget_lower (a h) (b h) (z h j))
  exact h1.trans (single_le_sum (f:=fun h:H=>∑ j:Fin (k+1),clauseGadget (a h) (b h) (z h j))
    (fun _ _=>Nat.zero_le _) (mem_univ h))

theorem soft_gadget_lower (a b : S→Bool) (z : S→Bool) : softFalse a b≤softCost a b z :=
  sum_le_sum (fun s _=>gadget_lower (a s) (b s) (z s))

theorem hard_soft_exact (a b : H→Bool) (c d : S→Bool) (k : ℕ) :
    (∃ zh : H→Fin (k+1)→Bool, ∃ zs : S→Bool,hardCost a b k zh+softCost c d zs≤k) ↔
      (∀ h,a h||b h) ∧ softFalse c d≤k := by
  constructor
  · rintro ⟨zh,zs,h⟩
    refine ⟨?_,?_⟩
    · intro i
      by_contra! hi
      have hf : (a i||b i)=false := Bool.eq_false_iff.mpr hi
      have hh := hard_violation_cost a b k zh i hf
      omega
    · have hh := soft_gadget_lower c d zs
      omega
  · rintro ⟨h,hs⟩
    refine ⟨fun i _=>!(a i),fun i=>!(c i),?_⟩
    unfold hardCost softCost
    simp_rw [gadget_exact]
    have ha (i : H) : fail (a i||b i)=0 := by have hh : (a i||b i)=true := h i; simp [hh,fail]
    simp_rw [ha]
    simpa [softFalse] using hs


section ActualPairs
variable {E : Type*} [Fintype E]

abbrev Unpaired {μ : ℕ} (p : Fin μ×Bool ↪ E) := {e:E // e∉Set.range p}

noncomputable instance {μ : ℕ} (p : Fin μ×Bool ↪ E) : Fintype (Unpaired p) := Fintype.ofFinite _

def partitionFromPairs {μ : ℕ} (p : Fin μ×Bool ↪ E) :
    Partitioned μ (Fintype.card (Unpaired p))≃E := by
  classical
  exact (Equiv.sumCongr (Equiv.ofInjective p p.injective) (Fintype.equivFin (Unpaired p)).symm).trans
    (Equiv.sumCompl (fun e:E=>e∈Set.range p))

theorem partitionFromPairs_pair {μ : ℕ} (p : Fin μ×Bool ↪ E) (i : Fin μ) (b : Bool) :
    partitionFromPairs p (.inl (i,b))=p (i,b) := rfl

theorem actual_pairs_soft_count {μ : ℕ} (p : Fin μ×Bool ↪ E) (M : E→Bool)
    (h : ∀ i,¬(M (p (i,false))=true ∧ M (p (i,true))=true)) :
    (∑ c : Fin μ ⊕ Fin (Fintype.card (Unpaired p)),
      fail (softEval (fun x=>M (partitionFromPairs p x)) c))=
      Fintype.card E-μ-count M := by
  apply general_soft_count μ _ (partitionFromPairs p).symm M
  intro i
  simpa [partitionFromPairs_pair] using h i

theorem actual_pairs_upper {μ : ℕ} (p : Fin μ×Bool ↪ E) (M : E→Bool)
    (h : ∀ i,¬(M (p (i,false))=true ∧ M (p (i,true))=true)) :
    count M≤Fintype.card E-μ := by
  have hcard := Fintype.card_congr (partitionFromPairs p)
  rw [partitioned_card] at hcard
  have hct := count_transport (partitionFromPairs p).symm M
  change count M=count (fun a=>M (partitionFromPairs p a)) at hct
  have hsoft := soft_count_exact (fun x=>M (partitionFromPairs p x)) (by
    intro i; simpa [partitionFromPairs_pair] using h i)
  have hbound : count (softEval (fun x=>M (partitionFromPairs p x)))≤μ+Fintype.card (Unpaired p) := by
    unfold count
    calc
      _≤∑ _c : Fin μ ⊕ Fin (Fintype.card (Unpaired p)),(1:ℕ) := sum_le_sum (fun c _=>by split <;> omega)
      _=_ := by simp
  omega

end ActualPairs
end
end MMFGSoft
#print axioms MMFGSoft.success_fail
#print axioms MMFGSoft.bool_pair_count
#print axioms MMFGSoft.soft_count_exact
#print axioms MMFGSoft.soft_fail_exact
#print axioms MMFGSoft.partitioned_card
#print axioms MMFGSoft.count_transport
#print axioms MMFGSoft.general_soft_count
#print axioms MMFGSoft.selected_count_card
#print axioms MMFGSoft.forcing_matching_lower
#print axioms MMFGSoft.gadget_lower
#print axioms MMFGSoft.gadget_exact
#print axioms MMFGSoft.hard_violation_cost
#print axioms MMFGSoft.soft_gadget_lower
#print axioms MMFGSoft.hard_soft_exact
#print axioms MMFGSoft.partitionFromPairs_pair
#print axioms MMFGSoft.actual_pairs_soft_count
#print axioms MMFGSoft.actual_pairs_upper
