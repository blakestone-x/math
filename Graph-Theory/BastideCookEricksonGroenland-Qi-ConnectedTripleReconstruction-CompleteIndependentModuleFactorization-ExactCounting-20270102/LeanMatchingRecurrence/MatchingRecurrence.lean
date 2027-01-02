import MatchingSplit
import Mathlib.Data.Finite.Card
import Mathlib.Logic.Equiv.Option

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

theorem card_erase_one [Finite V] (v : V) :
    Nat.card {x : V // x≠v}+1=Nat.card V := by
  classical
  rw [← Finite.card_option]
  exact Nat.card_congr (Equiv.optionSubtypeNe v)

theorem card_erase_two [Finite V] (v w : V) (hw : w≠v) :
    Nat.card {x : V // x≠v ∧ x≠w}+2=Nat.card V := by
  classical
  let e : {x : V // x≠v ∧ x≠w} ≃ {x : {x : V // x≠v} // x≠⟨w,hw⟩} :=
    { toFun := fun x=>⟨⟨x.val,x.property.1⟩,fun h=>x.property.2 (congrArg Subtype.val h)⟩
      invFun := fun x=>⟨x.val.val,x.val.property,fun h=>x.property (Subtype.ext h)⟩
      left_inv := fun _=>rfl
      right_inv := fun _=>rfl }
  have h1 := card_erase_one v
  have h2 := card_erase_one (⟨w,hw⟩ : {x : V // x≠v})
  have h3 := Nat.card_congr e
  omega

theorem matchingNumber_recurrence (n : ℕ) :
    matchingNumber (n+2) = matchingNumber (n+1)+(n+1)*matchingNumber n := by
  classical
  let v : Fin (n+2) := 0
  letI := Fintype.ofFinite {x : Fin (n+2) // x≠v}
  unfold matchingNumber
  rw [Nat.card_congr (matchingSplitEquiv v),Nat.card_sum,Nat.card_sigma]
  have h1 := card_erase_one v
  rw [Nat.card_fin] at h1
  have hc1 : Nat.card {x : Fin (n+2) // x≠v}=n+1 := by omega
  have hc2 (w : {x : Fin (n+2) // x≠v}) : Nat.card {x : Fin (n+2) // x≠v ∧ x≠w.val}=n := by
    have h2 := card_erase_two v w.val w.property
    rw [Nat.card_fin] at h2
    omega
  rw [matchingGraphs_card,hc1]
  have he (w : {x : Fin (n+2) // x≠v}) :
      Nat.card (MatchingGraphs {x : Fin (n+2) // x≠v ∧ x≠w.val}) = matchingNumber n := by
    rw [matchingGraphs_card,hc2]
  simp_rw [he]
  rw [Finset.sum_const,Finset.card_univ,← Nat.card_eq_fintype_card,hc1]
  rfl

end ConnectedTriple

#print axioms ConnectedTriple.card_erase_one
#print axioms ConnectedTriple.card_erase_two
#print axioms ConnectedTriple.matchingNumber_recurrence
