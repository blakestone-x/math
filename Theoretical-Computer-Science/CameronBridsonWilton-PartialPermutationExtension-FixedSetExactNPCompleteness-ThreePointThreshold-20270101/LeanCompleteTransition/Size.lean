import Actual
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
variable {n:ℕ} {E:Type*} [Fintype E] [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
abbrev UEnum (_G:EdgeSystem n E) := Unit ⊕ (Unit ⊕ (Fin n ⊕ E))
def enumU : G.UEnum→G.ULabel
  | .inl _=>⟨.one,Or.inl rfl⟩
  | .inr (.inl _)=>⟨G.cCode,Or.inr (Or.inl rfl)⟩
  | .inr (.inr (.inl i))=>⟨.star (liftV i),Or.inr (Or.inr (Or.inl ⟨i,rfl⟩))⟩
  | .inr (.inr (.inr e))=>⟨G.zCode e,Or.inr (Or.inr (Or.inr ⟨e,rfl⟩))⟩
theorem enumU_injective : Function.Injective G.enumU := by
  intro a b h
  have H:=congrArg Subtype.val h
  rcases a with u|u|i|e <;> rcases b with v|v|j|f
  all_goals try cases u
  all_goals try cases v
  all_goals try rfl
  all_goals simp [enumU,cCode,zCode] at H
  all_goals first
    | exact (liftV_ne_P _ H.1.symm).elim
    | exact (liftV_ne_P _ H.1).elim
    | rw [liftV_injective n H]
    | have he:e=f:=G.injective (Prod.ext (liftV_injective n H.1) (liftV_injective n H.2)); rw [he]
theorem enumU_surjective : Function.Surjective G.enumU := by
  intro u
  rcases u.property with h|h|⟨i,h⟩|⟨e,h⟩
  · exact ⟨.inl (),Subtype.ext h.symm⟩
  · exact ⟨.inr (.inl ()),Subtype.ext h.symm⟩
  · exact ⟨.inr (.inr (.inl i)),Subtype.ext h.symm⟩
  · exact ⟨.inr (.inr (.inr e)),Subtype.ext h.symm⟩
noncomputable def labelEnumerate : (G.UEnum ⊕ (E×Bool)) ≃ G.Label :=
    Equiv.sumCongr (Equiv.ofBijective G.enumU ⟨G.enumU_injective,G.enumU_surjective⟩) (Equiv.refl _)
theorem label_card : Nat.card G.Label=n+3*Fintype.card E+2 := by
  rw [Nat.card_congr G.labelEnumerate.symm]
  simp [UEnum,Nat.card_eq_fintype_card]
  omega
theorem base_card : Nat.card G.BaseSpace=n+3*Fintype.card E+6 := by
  simp [BaseSpace,MarkSpace,Nat.card_eq_fintype_card,Fintype.card_sigma]
  omega
end EdgeSystem
end Cameron

#print axioms Cameron.EdgeSystem.UEnum
#print axioms Cameron.EdgeSystem.enumU
#print axioms Cameron.EdgeSystem.enumU_injective
#print axioms Cameron.EdgeSystem.enumU_surjective
#print axioms Cameron.EdgeSystem.labelEnumerate
#print axioms Cameron.EdgeSystem.label_card
#print axioms Cameron.EdgeSystem.base_card
