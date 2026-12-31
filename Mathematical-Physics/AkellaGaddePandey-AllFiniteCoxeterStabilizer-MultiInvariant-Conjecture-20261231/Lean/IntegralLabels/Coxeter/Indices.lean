import Coxeter.Labels
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Powerset

open scoped BigOperators
namespace CoxeterLabels.Data
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {W I : Type*} [Group W] [Fintype W] [Fintype I] [DecidableEq I]
variable (C : Data W I)

-- Classical unique maximal-length representative / parabolic descent theorem.
def MaxRepresentatives : Prop :=
  ∀ (T : Finset I) (x : W), ∃! w : W,
    x⁻¹*w ∈ C.parabolic T ∧ T ⊆ C.desc w

theorem max_rep_equiv (h : C.MaxRepresentatives) (T : Finset I) :
    Nonempty ({w : W // T ⊆ C.desc w} ≃ (W ⧸ C.parabolic T)) := by
  classical
  let f : {w : W // T ⊆ C.desc w} → (W ⧸ C.parabolic T) := fun w => Quotient.mk _ w.val
  have hinj : Function.Injective f := by
    intro a b hab
    have H : a.val⁻¹*b.val ∈ C.parabolic T :=
      (QuotientGroup.leftRel_apply).1 (Quotient.exact hab)
    obtain ⟨w,hw,hu⟩ := h T a.val
    have ha : a.val = w := hu _ ⟨by simp,a.property⟩
    have hb : b.val = w := hu _ ⟨H,b.property⟩
    exact Subtype.ext (ha.trans hb.symm)
  have hsurj : Function.Surjective f := by
    intro a
    refine Quotient.inductionOn a ?_
    intro x
    obtain ⟨w,hw,_⟩ := h T x
    refine ⟨⟨w,hw.2⟩,?_⟩
    exact Quotient.sound ((QuotientGroup.leftRel_apply).2 (by
      have hh := (C.parabolic T).inv_mem hw.1
      simpa using hh))
  exact ⟨Equiv.ofBijective f ⟨hinj,hsurj⟩⟩

theorem descent_index (h : C.MaxRepresentatives) (T : Finset I) :
    Nat.card {w : W // T ⊆ C.desc w} = (C.parabolic T).index := by
  rw [Subgroup.index_eq_card]
  exact Nat.card_congr (Classical.choice (C.max_rep_equiv h T))

theorem descent_filter_index (h : C.MaxRepresentatives) (T : Finset I) :
    (Finset.univ.filter fun w : W => T ⊆ C.desc w).card = (C.parabolic T).index := by
  rw [← C.descent_index h T]
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_ofFinset (Finset.univ.filter fun w : W => T ⊆ C.desc w) (by intro x; simp only [Finset.mem_filter,Finset.mem_univ,true_and]; rfl)).symm

theorem product_by_indices {M : Type*} [CommMonoid M]
    (h : C.MaxRepresentatives) (f k : Finset I → M)
    (hfactor : ∀ D, f D = ∏ T ∈ D.powerset, k T) :
    ∏ w : W, f (C.desc w) =
      ∏ T ∈ (Finset.univ : Finset I).powerset, k T ^ (C.parabolic T).index := by
  classical
  calc
    _ = ∏ w : W, ∏ T ∈ (Finset.univ : Finset I).powerset,
        if T ⊆ C.desc w then k T else 1 := by
      apply Finset.prod_congr rfl
      intro w _
      rw [hfactor,← Finset.prod_filter]
      congr 1
      ext T
      simp
    _ = ∏ T ∈ (Finset.univ : Finset I).powerset,
        ∏ w : W, if T ⊆ C.desc w then k T else 1 := Finset.prod_comm
    _ = _ := by
      apply Finset.prod_congr rfl
      intro T _
      rw [← Finset.prod_filter,Finset.prod_const,C.descent_filter_index h T]

end
end CoxeterLabels.Data

#print axioms CoxeterLabels.Data.max_rep_equiv
#print axioms CoxeterLabels.Data.descent_index
#print axioms CoxeterLabels.Data.descent_filter_index
#print axioms CoxeterLabels.Data.product_by_indices
