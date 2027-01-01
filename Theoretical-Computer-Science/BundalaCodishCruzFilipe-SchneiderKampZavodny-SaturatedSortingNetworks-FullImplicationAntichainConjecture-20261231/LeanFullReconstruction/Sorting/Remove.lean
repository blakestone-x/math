import Sorting.Cancel
namespace Sorting
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [DecidableEq I]

def diamondVertices (F S : Layer I) : Set I := {x | ∃ i j,aligned F S i j ∧ x∈diamond S i j}

theorem diamondVertices_closed_first (F S : Layer I) : closed F (diamondVertices F S) := by
  rintro x ⟨i,j,ha,hx⟩
  exact ⟨i,j,ha,diamond_closed_first F S ha x hx⟩
theorem diamondVertices_closed_second (F S : Layer I) : closed S (diamondVertices F S) := by
  rintro x ⟨i,j,ha,hx⟩
  exact ⟨i,j,ha,diamond_closed_second S i j x hx⟩

theorem diamondVertices_paired (F S : Layer I) {x : I} (hx : x∈diamondVertices F S) :
    F.mate x≠x ∧ S.mate x≠x := by
  obtain ⟨i,j,ha,hx⟩ := hx
  exact diamond_fully_paired F S ha hx

theorem strict_without_diamond (F S : Layer I) (hn : noRepeat F S) {i j : I}
    (h : strict F S i j) (hnot : i∉diamondVertices F S ∨ j∉diamondVertices F S) :
    S.edge i j ∨ ∃ a b,F.edge a b ∧ S.lowOut a=i ∧ S.highOut b=j := by
  rcases (complete_local_rule F S hn i j h.1).1 h.2 with hs|⟨hd,⟨hl,hh,har⟩|⟨hal,_⟩⟩
  · exact Or.inl hs
  · obtain ⟨a,ha,b,hb,he⟩ := har
    exact Or.inr ⟨a,b,he,(S.lowOut_block ha).trans (S.lowOut_eq_self i hl),
      (S.highOut_block hb).trans (S.highOut_eq_self j hh)⟩
  · rcases hnot with hi|hj
    · exact (hi ⟨i,j,hal,Or.inl ((S.mem_block i i).2 (Or.inl rfl))⟩).elim
    · exact (hj ⟨i,j,hal,Or.inr ((S.mem_block j j).2 (Or.inl rfl))⟩).elim

theorem strict_without_diamond_types (F S : Layer I) (hn : noRepeat F S) {i j : I}
    (h : strict F S i j) (hnot : i∉diamondVertices F S ∨ j∉diamondVertices F S) :
    src F S i∧snk F S j := by
  rcases strict_without_diamond F S hn h hnot with he|⟨a,b,he,ha,hb⟩
  · have hm : S.mate i≠i := by rw [he.1];exact he.2.1.symm
    have hm' : S.mate j≠j := by rw [S.edge_mate i j he];exact he.2.1
    exact ⟨by simp [src,hm,he.2.2],by simp [snk,hm',S.edge_high i j he]⟩
  · rw [←ha,←hb]
    exact ⟨first_src F S he,first_snk F S he⟩

theorem chain_in_diamond (F S : Layer I) (hn : noRepeat F S) {a b c : I}
    (h₁ : strict F S a b) (h₂ : strict F S b c) : b∈diamondVertices F S := by
  by_contra h
  have hs := (strict_without_diamond_types F S hn h₁ (Or.inr h)).2
  have hh := (strict_without_diamond_types F S hn h₂ (Or.inl h)).1
  exact (src_not_snk F S b).1 hh hs

theorem D_diamonds_subset (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    diamondVertices G T⊆diamondVertices F S := by
  rintro x ⟨i,j,hal,hx⟩
  let U := diamondVertices F S
  have hF := diamondVertices_closed_first F S
  have hS := diamondVertices_closed_second F S
  have hli : T.lowOut i∈diamond T i j := Or.inl (T.lowOut_mem i)
  have hhi : T.highOut i∈diamond T i j := Or.inl (T.highOut_mem i)
  have hlj : T.lowOut j∈diamond T i j := Or.inr (T.lowOut_mem j)
  have hhj : T.highOut j∈diamond T i j := Or.inr (T.highOut_mem j)
  have hd₁ : strict G T (T.lowOut i) (T.highOut i) := (diamond_five_exact G T hD.noRepeat hal hli hhi).2 (Or.inl ⟨rfl,rfl⟩)
  have hd₂ : strict G T (T.highOut i) (T.highOut j) := (diamond_five_exact G T hD.noRepeat hal hhi hhj).2 (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,rfl⟩))))
  have hd₃ : strict G T (T.lowOut i) (T.lowOut j) := (diamond_five_exact G T hD.noRepeat hal hli hlj).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩))))
  have hh := chain_in_diamond F S hC.noRepeat (hincl _ _ hd₁) (hincl _ _ hd₂)
  have hl := (strict_closed F S hC.noRepeat U hF hS (hincl _ _ hd₁)).2 hh
  have hp := (strict_closed F S hC.noRepeat U hF hS (hincl _ _ hd₂)).1 hh
  have hq := (strict_closed F S hC.noRepeat U hF hS (hincl _ _ hd₃)).1 hl
  rcases hx with hx|hx
  · rcases (T.block_reps i x).1 hx with rfl|rfl
    · exact hl
    · exact hh
  · rcases (T.block_reps j x).1 hx with rfl|rfl
    · exact hq
    · exact hp

theorem diamonds_equal (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    diamondVertices F S=diamondVertices G T := by
  apply Set.Subset.antisymm _ (D_diamonds_subset F S G T hC hD hincl)
  rintro x ⟨i,j,ha,hx⟩
  obtain ⟨a,b,hal,he⟩ := C_diamond_D_diamond F S G T hC hD hincl ha
  exact ⟨a,b,hal,he.symm ▸ hx⟩

noncomputable def residual (F S : Layer I) : Finset I := by
  classical
  exact Finset.univ.filter (fun x => x∉diamondVertices F S)
theorem residual_iff (F S : Layer I) (x : I) : x∈residual F S ↔ x∉diamondVertices F S := by
  classical
  simp [residual]
theorem residual_set (F S : Layer I) : (↑(residual F S):Set I)=(diamondVertices F S)ᶜ := by
  ext x; exact residual_iff F S x
theorem residual_free (F S : Layer I) (x : I) (h : F.mate x=x ∨ S.mate x=x) : x∈residual F S := by
  rw [residual_iff]
  intro ha
  have hh := diamondVertices_paired F S ha
  exact h.elim hh.1 hh.2

theorem restrict_isolated_iff (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U)
    (a : U) : isolated (F.restrict U hF) (S.restrict U hS) a ↔ isolated F S a.val := by
  unfold isolated
  rw [Layer.restrict_free_iff,Layer.restrict_free_iff]

theorem restrict_stick_iff (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U)
    (a b : U) : twoStick (F.restrict U hF) (S.restrict U hS) a b ↔ twoStick F S a.val b.val := by
  unfold twoStick
  rw [Layer.restrict_edge,Layer.restrict_free_iff,Layer.restrict_free_iff]

theorem restrict_residual_structural (F S : Layer I) (h : Structural F S) (U : Finset I) (hU : U=residual F S)
    (hF : closed F (↑U:Set I)) (hS : closed S (↑U:Set I)) :
    NoDiamondSaturated (F.restrict (↑U:Set I) hF) (S.restrict (↑U:Set I) hS) := by
  classical
  have hFcard := restrict_free_card_eq F U hF (fun i hi => hU.symm ▸ residual_free F S i (Or.inl hi))
  have hScard := restrict_free_card_eq S U hS (fun i hi => hU.symm ▸ residual_free F S i (Or.inr hi))
  refine ⟨restrict_noRepeat F S _ hF hS h.noRepeat,?_,by rw [hFcard];exact h.maximalFirst,?_,?_,?_⟩
  · intro a b hal
    have ha := (restrict_aligned F S _ hF hS a b).1 hal
    have hh : a.val∈diamondVertices F S := ⟨a.val,b.val,ha,Or.inl ((S.mem_block a.val a.val).2 (Or.inl rfl))⟩
    exact (residual_iff F S a.val).1 (hU ▸ a.property) hh
  · rintro ⟨a,ha⟩
    rw [hFcard,hScard]
    exact h.isolatedCase ⟨a.val,(restrict_isolated_iff F S _ hF hS a).1 ha⟩
  · rintro ⟨a,b,ha⟩
    rw [hFcard,hScard]
    exact h.twoStickCase ⟨a.val,b.val,(restrict_stick_iff F S _ hF hS a b).1 ha⟩
  · intro hi hs
    have hi' : ¬∃ i,isolated F S i := by
      rintro ⟨i,he⟩
      have hm : i∈U := hU.symm ▸ residual_free F S i (Or.inl he.1)
      exact hi ⟨⟨i,hm⟩,(restrict_isolated_iff F S _ hF hS _).2 he⟩
    have hs' : ¬∃ a b,twoStick F S a b := by
      rintro ⟨a,b,he⟩
      have ha : a∈U := hU.symm ▸ residual_free F S a (Or.inr he.2.1)
      have hb : b∈U := hU.symm ▸ residual_free F S b (Or.inr he.2.2)
      exact hs ⟨⟨a,ha⟩,⟨b,hb⟩,(restrict_stick_iff F S _ hF hS _ _).2 he⟩
    intro a b ha hb
    exact h.ordinaryEnds hi' hs' a.val b.val ((S.restrict_free_iff _ hS a).1 ha) ((S.restrict_free_iff _ hS b).1 hb)

theorem saturated_implication_relation_antichain (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    ∀ i j,strict F S i j↔strict G T i j := by
  classical
  have he := diamonds_equal F S G T hC hD hincl
  let U := residual F S
  have hU : U=residual G T := by
    ext x; rw [residual_iff,residual_iff,he]
  have hF : closed F (↑U:Set I) := by rw [residual_set];exact closed_compl F _ (diamondVertices_closed_first F S)
  have hS : closed S (↑U:Set I) := by rw [residual_set];exact closed_compl S _ (diamondVertices_closed_second F S)
  have hG : closed G (↑U:Set I) := by rw [hU,residual_set];exact closed_compl G _ (diamondVertices_closed_first G T)
  have hT : closed T (↑U:Set I) := by rw [hU,residual_set];exact closed_compl T _ (diamondVertices_closed_second G T)
  have hC' := restrict_residual_structural F S hC U rfl hF hS
  have hD' := restrict_residual_structural G T hD U hU hG hT
  have hsub : ∀ a b,strict (G.restrict (↑U:Set I) hG) (T.restrict (↑U:Set I) hT) a b→
      strict (F.restrict (↑U:Set I) hF) (S.restrict (↑U:Set I) hS) a b := by
    intro a b hh
    exact (restrict_strict F S _ hF hS a b).2 (hincl _ _ ((restrict_strict G T _ hG hT a b).1 hh))
  have heq := no_diamond_antichain _ _ _ _ hC' hD' hsub
  intro i j
  refine ⟨?_,hincl i j⟩
  intro hs
  by_cases h : i∈diamondVertices F S
  · obtain ⟨a,b,ha,hi⟩ := h
    have hj := (strict_closed F S hC.noRepeat (diamond S a b) (diamond_closed_first F S ha)
      (diamond_closed_second S a b) hs).1 hi
    exact (diamond_cancel F S G T hC hD hincl ha hi hj).1 hs
  · have hi : i∈U := (residual_iff F S i).2 h
    have hj : j∈U := (strict_closed F S hC.noRepeat (↑U:Set I) hF hS hs).1 hi
    exact (restrict_strict G T _ hG hT ⟨i,hi⟩ ⟨j,hj⟩).1
      ((heq ⟨i,hi⟩ ⟨j,hj⟩).1 ((restrict_strict F S _ hF hS ⟨i,hi⟩ ⟨j,hj⟩).2 hs))

theorem saturated_output_inclusion_relation (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (h : outputSet F S⊆outputSet G T) : ∀ i j,implies F S i j↔implies G T i j := by
  intro i j
  by_cases he : i=j
  · subst j;simp [implies]
  · simpa [strict,he] using saturated_implication_relation_antichain F S G T hC hD
      (output_inclusion_implication F S G T h) i j
end Sorting

#print axioms Sorting.diamondVertices
#print axioms Sorting.diamondVertices_closed_first
#print axioms Sorting.diamondVertices_closed_second
#print axioms Sorting.diamondVertices_paired
#print axioms Sorting.strict_without_diamond
#print axioms Sorting.strict_without_diamond_types
#print axioms Sorting.chain_in_diamond
#print axioms Sorting.D_diamonds_subset
#print axioms Sorting.diamonds_equal
#print axioms Sorting.residual
#print axioms Sorting.residual_iff
#print axioms Sorting.residual_set
#print axioms Sorting.residual_free
#print axioms Sorting.restrict_isolated_iff
#print axioms Sorting.restrict_stick_iff
#print axioms Sorting.restrict_residual_structural
#print axioms Sorting.saturated_implication_relation_antichain
#print axioms Sorting.saturated_output_inclusion_relation
