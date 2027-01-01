import Leaf
import Mathlib.Order.Extension.Linear
import Mathlib.Data.Finset.Sort
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel Equiv
open scoped BigOperators
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

def prefixLeaf {k:ℕ} (τ:Fin k≃Q):Fin (k+1)≃Option Q :=
  (finSuccEquiv k).trans (optionCongr τ)

omit [Fintype Q] in
theorem prefix_valid {k:ℕ} (p:Q) (τ:Fin k≃Q)
    (h:∀i j,τ i<τ j→i<j):
    ∀i j,leafRel p (prefixLeaf τ i) (prefixLeaf τ j)→i<j := by
  intro i
  refine Fin.cases ?_ (fun i' => ?_) i
  · intro j
    refine Fin.cases ?_ (fun j' => ?_) j
    · simp [prefixLeaf,leafRel]
    · intro _; exact Fin.pos_iff_ne_zero.mpr (Fin.succ_ne_zero _)
  · intro j
    refine Fin.cases ?_ (fun j' => ?_) j
    · simp [prefixLeaf,leafRel]
    · intro hr
      apply Fin.succ_lt_succ_iff.mpr
      apply h
      simpa [prefixLeaf,leafRel] using hr

noncomputable def reference (τ:Fin (Fintype.card Q)≃Q):
    Fin ((Fintype.card Q+1)+1)≃Block Q :=
  extendLeaf (prefixLeaf τ)

theorem reference_natural (p₀ p₁:Q) (τ:Fin (Fintype.card Q)≃Q)
    (h:∀i j,τ i<τ j→i<j) :
    orderValid p₀ p₁ (assemble false (reference τ)) := by
  apply assemble_valid
  exact (extend_valid_iff _ _).2 (prefix_valid _ _ h)

theorem all_natural_signed_leaf_difference (p₀ p₁:Q) (τ:Fin (Fintype.card Q)≃Q)
    [LocallyFiniteOrder Q] (h:∀i j,τ i<τ j→i<j)
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    orderValid p₀ p₁ (assemble false (reference τ)) ∧
    (∑π∈validSet (labelRel p₀ p₁ (reference τ)),signInt π)=
      (Fintype.card (LeafOrders p₁ (Fintype.card Q+1)):ℤ)-
        (Fintype.card (LeafOrders p₀ (Fintype.card Q+1)):ℤ) := by
  exact ⟨reference_natural p₀ p₁ τ h,signed_leaf_difference p₀ p₁ _ (by rw [Fintype.card_option]) _ hm₀ hm₁⟩

theorem natural_core_order_exists :
    ∃τ:Fin (Fintype.card Q)≃Q,∀i j,τ i<τ j→i<j := by
  classical
  letI : Fintype (LinearExtension Q) := ‹Fintype Q›
  let e : Fin (Fintype.card Q) ≃o LinearExtension Q :=
    Fintype.orderIsoFinOfCardEq _ rfl
  let τ:Fin (Fintype.card Q)≃Q:=e.toEquiv
  refine ⟨τ,?_⟩
  intro i j h
  have H:toLinearExtension (τ i) ≤ toLinearExtension (τ j) :=
    (toLinearExtension (α:=Q)).monotone h.le
  have Hne:τ i≠τ j:=h.ne
  have HH:e i<e j:=lt_of_le_of_ne H Hne
  exact e.lt_iff_lt.mp HH

omit [Fintype Q] in
theorem connected_to_a (p₀ p₁:Q) (x:Vertex Q):
    Relation.ReflTransGen (comparable p₀ p₁) a x := by
  cases x with
  | a=>exact .refl
  | b=>exact .single (Or.inl trivial)
  | c=>exact .single (Or.inl trivial)
  | d=>exact .single (Or.inl trivial)
  | high q=>exact .single (Or.inl trivial)
  | low q=>exact .tail (.single (Or.inl (show rel p₀ p₁ a (high q) from trivial))) (Or.inr (Or.inl rfl))

theorem full_signed_identity (p₀ p₁:Q) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    ∃σ₀:Fin ((Fintype.card Q+1)+1)≃Block Q,
      orderValid p₀ p₁ (assemble false σ₀) ∧
      (∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π)=
       (Fintype.card (LeafOrders p₁ (Fintype.card Q+1)):ℤ)-
       (Fintype.card (LeafOrders p₀ (Fintype.card Q+1)):ℤ) := by
  obtain ⟨τ,hτ⟩:=natural_core_order_exists (Q:=Q)
  exact ⟨reference τ,all_natural_signed_leaf_difference p₀ p₁ τ hτ hm₀ hm₁⟩

def IsTableau (p₀ p₁:Q) (m:Vertex Q→Vertex Q):Prop :=
  ∃γ:Fin (2*((Fintype.card Q+1)+1))≃Vertex Q,
    orderValid p₀ p₁ γ ∧
    (∀k:Fin ((Fintype.card Q+1)+1),rel p₀ p₁ (γ (left k)) (γ (right k))) ∧
    mateFrom γ=m

theorem tableau_exact (p₀ p₁:Q) (m:Vertex Q→Vertex Q):
    IsTableau p₀ p₁ m↔m=plus∨m=minus := by
  constructor
  · rintro ⟨γ,_,h,hm⟩
    rw [←hm]
    exact matching_classification p₀ p₁ (mateFrom γ) (mate_matching p₀ p₁ γ h)
  · intro hm
    obtain ⟨τ,hτ⟩:=natural_core_order_exists (Q:=Q)
    have H (side:Bool):IsTableau p₀ p₁ (matching side) := by
      refine ⟨assemble side (reference τ),?_,?_,assemble_mate side _⟩
      · exact assemble_valid _ _ _ _ ((extend_valid_iff _ _).2 (prefix_valid _ _ hτ))
      · intro k
        rw [←pairEquiv_false,←pairEquiv_true,assemble_pair,assemble_pair]
        exact code_pair_rel _ _ _ _
    rcases hm with rfl|rfl
    · exact H false
    · exact H true

theorem sign_balance_iff (p₀ p₁:Q) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    ∃σ₀:Fin ((Fintype.card Q+1)+1)≃Block Q,
      orderValid p₀ p₁ (assemble false σ₀) ∧
      ((∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π)=0 ↔
       Fintype.card (LeafOrders p₁ (Fintype.card Q+1))=
       Fintype.card (LeafOrders p₀ (Fintype.card Q+1))) ∧
      (0<(∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π) ↔
       Fintype.card (LeafOrders p₀ (Fintype.card Q+1))<
       Fintype.card (LeafOrders p₁ (Fintype.card Q+1))) := by
  obtain ⟨σ₀,hv,hs⟩:=full_signed_identity p₀ p₁ hm₀ hm₁
  refine ⟨σ₀,hv,?_,?_⟩ <;> rw [hs] <;> omega

end SoukupDiamond
#print axioms SoukupDiamond.prefix_valid
#print axioms SoukupDiamond.reference_natural
#print axioms SoukupDiamond.all_natural_signed_leaf_difference
#print axioms SoukupDiamond.natural_core_order_exists
#print axioms SoukupDiamond.connected_to_a
#print axioms SoukupDiamond.full_signed_identity

#print axioms SoukupDiamond.tableau_exact
#print axioms SoukupDiamond.sign_balance_iff
