import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace HProjected
variable {J:Type*} [Fintype J] [DecidableEq J]

def literalSet (f:J→Bool):Finset (J×Bool):=
  Finset.univ.image (fun j=>(j,f j))

theorem literal_mem (f:J→Bool) (j:J) (b:Bool) : (j,b)∈literalSet f ↔ b=f j := by
  simp [literalSet,Prod.mk.injEq,eq_comm]

theorem literal_card (f:J→Bool): (literalSet f).card=Fintype.card J := by
  unfold literalSet
  rw [Finset.card_image_of_injective _ (fun x y h=>congrArg Prod.fst h),Finset.card_univ]

theorem literal_injective : Function.Injective (literalSet (J:=J)) := by
  intro f g he
  funext j
  have H: (j,f j)∈literalSet f:=(literal_mem f j (f j)).2 rfl
  rw [he] at H
  exact (literal_mem g j (f j)).1 H

theorem exact_size_literal (T:Finset (J×Bool)) (f:J→Bool)
    (hcard:T.card=Fintype.card J) (hfeas:∀j b,(j,b)∈T→f j=b) :
    T=literalSet f := by
  have hsub:T⊆literalSet f := by
    rintro ⟨j,b⟩ h
    exact (literal_mem f j b).2 (hfeas j b h).symm
  exact Finset.eq_of_subset_of_card_le hsub (by rw [literal_card,hcard])

def feasible (P:(J→Bool)→Prop) (T:Finset (J×Bool)) : Prop :=
  ∃f,P f ∧ ∀j b,(j,b)∈T→f j=b

noncomputable def projectedEquiv (P:(J→Bool)→Prop) :
    {f:J→Bool // P f} ≃ {T:Finset (J×Bool) // T.card=Fintype.card J ∧ feasible P T} where
  toFun f:=⟨literalSet f.1,literal_card f.1,⟨f.1,f.2,fun j b h=>(literal_mem f.1 j b).1 h |>.symm⟩⟩
  invFun T:=⟨Classical.choose T.2.2,(Classical.choose_spec T.2.2).1⟩
  left_inv f:=by
    apply Subtype.ext
    apply literal_injective
    exact (exact_size_literal (literalSet f.1) (Classical.choose (show feasible P (literalSet f.1) from
      ⟨f.1,f.2,fun j b h=>(literal_mem f.1 j b).1 h |>.symm⟩)) (literal_card f.1)
      (Classical.choose_spec (show feasible P (literalSet f.1) from
        ⟨f.1,f.2,fun j b h=>(literal_mem f.1 j b).1 h |>.symm⟩)).2).symm
  right_inv T:=by
    apply Subtype.ext
    exact (exact_size_literal T.1 (Classical.choose T.2.2) T.2.1 (Classical.choose_spec T.2.2).2).symm

theorem exact_projected_count (P:(J→Bool)→Prop) :
    Nat.card {f:J→Bool // P f}=Nat.card {T:Finset (J×Bool) // T.card=Fintype.card J ∧ feasible P T} :=
  Nat.card_congr (projectedEquiv P)

end HProjected

#print axioms HProjected.literal_mem
#print axioms HProjected.literal_card
#print axioms HProjected.literal_injective
#print axioms HProjected.exact_size_literal
#print axioms HProjected.exact_projected_count
