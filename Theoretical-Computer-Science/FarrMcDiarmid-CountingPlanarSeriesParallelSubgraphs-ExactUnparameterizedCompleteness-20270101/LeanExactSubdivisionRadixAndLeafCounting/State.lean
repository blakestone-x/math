import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic
namespace FarrCounting
open scoped BigOperators
variable {E:Type*} [Fintype E] [DecidableEq E]

def fullSet {t:E→ℕ} (state:∀e:E,Finset (Fin (t e))) : Finset E :=
  Finset.univ.filter (fun e=>state e=Finset.univ)

omit [DecidableEq E] in
theorem fullSet_mem {t:E→ℕ} (state:∀e:E,Finset (Fin (t e))) (e:E) :
    e∈fullSet state↔state e=Finset.univ := by simp [fullSet]

def stateMap (t:E→ℕ) (P:Finset E→Prop)
    (S:{state:∀e:E,Finset (Fin (t e)) // P (fullSet state)}) : {A:Finset E // P A} :=
  ⟨fullSet S.val,S.property⟩

def fiberEquiv (t:E→ℕ) (P:Finset E→Prop) (A:{A:Finset E // P A}) :
    {S:{state:∀e:E,Finset (Fin (t e)) // P (fullSet state)} // stateMap t P S=A} ≃
      (∀e:E,{T:Finset (Fin (t e)) // T=Finset.univ↔e∈A.val}) where
  toFun S:=fun e=>⟨S.val.val e,by
    have H:fullSet S.val.val=A.val:=congrArg Subtype.val S.property
    rw [←H,fullSet_mem]⟩
  invFun S:=by
    have H:fullSet (fun e=>(S e).val)=A.val:=by
      ext e; rw [fullSet_mem]; exact (S e).property
    exact ⟨⟨fun e=>(S e).val,by rw [H]; exact A.property⟩,Subtype.ext H⟩
  left_inv S:=Subtype.ext (Subtype.ext rfl)
  right_inv S:=funext (fun e=>Subtype.ext rfl)

def stateEquiv (t:E→ℕ) (P:Finset E→Prop) :
    {state:∀e:E,Finset (Fin (t e)) // P (fullSet state)} ≃
      Σ A:{A:Finset E // P A}, (∀e:E,{T:Finset (Fin (t e)) // T=Finset.univ↔e∈A.val}) :=
  (Equiv.sigmaFiberEquiv (stateMap t P)).symm.trans (Equiv.sigmaCongrRight (fiberEquiv t P))

omit [Fintype E] in
theorem local_card (t:ℕ) (A:Finset E) (e:E) :
    Fintype.card {T:Finset (Fin t) // T=Finset.univ ↔ e∈A} =
      if e∈A then 1 else 2^t-1 := by
  classical
  by_cases h:e∈A
  · rw [if_pos h]
    have e' : {T:Finset (Fin t) // T=Finset.univ ↔ e∈A} ≃ {T:Finset (Fin t) // T=Finset.univ} :=
      Equiv.subtypeEquivRight fun T=>by simp [h]
    rw [Fintype.card_congr e',Fintype.card_subtype_eq]
  · rw [if_neg h]
    have e' : {T:Finset (Fin t) // T=Finset.univ ↔ e∈A} ≃ {T:Finset (Fin t) // ¬T=Finset.univ} :=
      Equiv.subtypeEquivRight fun T=>by simp [h]
    rw [Fintype.card_congr e',Fintype.card_subtype_compl,Fintype.card_subtype_eq,Fintype.card_finset,Fintype.card_fin]

theorem exact_state_count (t:E→ℕ) (P:Finset E→Prop) [DecidablePred P] :
    Fintype.card {state:∀e:E,Finset (Fin (t e)) // P (fullSet state)} =
      ∑A:{A:Finset E // P A},∏e∈Finset.univ\A.val, (2^(t e)-1) := by
  classical
  rw [Fintype.card_congr (stateEquiv t P),Fintype.card_sigma]
  apply Finset.sum_congr rfl
  intro A _
  rw [Fintype.card_pi]
  simp_rw [local_card]
  rw [Finset.prod_ite,Finset.prod_const_one,one_mul]
  have H: (Finset.univ.filter (fun e=>¬e∈A.val))=Finset.univ\A.val := by ext e; simp
  rw [H]

end FarrCounting

#print axioms FarrCounting.fullSet_mem
#print axioms FarrCounting.local_card
#print axioms FarrCounting.exact_state_count
