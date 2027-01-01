import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic
namespace HSubdivision
open scoped BigOperators
variable {E:Type*} [Fintype E] [DecidableEq E]

def fullSet {t:ℕ} (state:E→Finset (Fin t)) : Finset E :=
  Finset.univ.filter (fun e=>state e=Finset.univ)

omit [DecidableEq E] in
theorem fullSet_mem {t:ℕ} (state:E→Finset (Fin t)) (e:E) :
    e∈fullSet state↔state e=Finset.univ := by simp [fullSet]

def stateMap (t:ℕ) (P:Finset E→Prop)
    (S:{state:E→Finset (Fin t) // P (fullSet state)}) : {A:Finset E // P A} :=
  ⟨fullSet S.val,S.property⟩

def fiberEquiv (t:ℕ) (P:Finset E→Prop) (A:{A:Finset E // P A}) :
    {S:{state:E→Finset (Fin t) // P (fullSet state)} // stateMap t P S=A} ≃
      (∀e:E,{T:Finset (Fin t) // T=Finset.univ↔e∈A.val}) where
  toFun S:=fun e=>⟨S.val.val e,by
    have H:fullSet S.val.val=A.val:=congrArg Subtype.val S.property
    rw [←H,fullSet_mem]⟩
  invFun S:=by
    have H:fullSet (fun e=>(S e).val)=A.val:=by
      ext e; rw [fullSet_mem]; exact (S e).property
    exact ⟨⟨fun e=>(S e).val,by rw [H]; exact A.property⟩,Subtype.ext H⟩
  left_inv S:=Subtype.ext (Subtype.ext rfl)
  right_inv S:=funext (fun e=>Subtype.ext rfl)

def stateEquiv (t:ℕ) (P:Finset E→Prop) :
    {state:E→Finset (Fin t) // P (fullSet state)} ≃
      Σ A:{A:Finset E // P A}, (∀e:E,{T:Finset (Fin t) // T=Finset.univ↔e∈A.val}) :=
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

theorem exact_state_count (t:ℕ) (P:Finset E→Prop) [DecidablePred P] :
    Fintype.card {state:E→Finset (Fin t) // P (fullSet state)} =
      ∑A:{A:Finset E // P A},(2^t-1)^(Fintype.card E-A.val.card) := by
  classical
  rw [Fintype.card_congr (stateEquiv t P),Fintype.card_sigma]
  apply Finset.sum_congr rfl
  intro A _
  rw [Fintype.card_pi]
  simp_rw [local_card]
  rw [Finset.prod_ite,Finset.prod_const,Finset.prod_const,one_pow,one_mul]
  have H: (Finset.univ.filter (fun e=>¬e∈A.val))=Finset.univ\A.val := by ext e; simp
  rw [H,Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ]

end HSubdivision

#print axioms HSubdivision.fullSet_mem
#print axioms HSubdivision.local_card
#print axioms HSubdivision.exact_state_count
