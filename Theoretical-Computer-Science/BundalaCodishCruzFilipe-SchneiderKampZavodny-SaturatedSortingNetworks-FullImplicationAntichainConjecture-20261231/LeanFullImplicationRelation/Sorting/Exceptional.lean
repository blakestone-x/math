import Sorting.Ordinary
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

def isolated (F S : Layer I) (i : I) : Prop := F.mate i=i ∧ S.mate i=i
def twoStick (F S : Layer I) (a b : I) : Prop :=
  F.edge a b ∧ S.mate a=a ∧ S.mate b=b

structure NoDiamondSaturated (F S : Layer I) : Prop where
  noRepeat : noRepeat F S
  noAligned : noAligned F S
  maximalFirst : F.free.card≤1
  isolatedCase : (∃ i,isolated F S i) → F.free.card=1 ∧ S.free.card=1
  twoStickCase : (∃ a b,twoStick F S a b) → F.free.card=0 ∧ S.free.card=2
  ordinaryEnds : (¬∃ i,isolated F S i) → (¬∃ a b,twoStick F S a b) → uniformEnds F S

omit [Fintype I] in
theorem isolated_no_strict (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (i : I) (hi : isolated F S i) (j : I) :
    ¬strict F S i j ∧ ¬strict F S j i := by
  have hb : S.block i={i} := by ext a; simp [Layer.mem_block,hi.2]
  constructor
  · intro h
    rcases (strict_ordinary_iff F S hn ha i j).1 h with he|⟨a,b,he,ha',_⟩
    · exact he.2.1 (hi.2.symm.trans he.1)
    · have hm := S.lowOut_mem a
      have he' := S.block_same hm
      rw [ha',hb] at he'
      have hm' : a∈S.block a := (S.mem_block a a).2 (Or.inl rfl)
      rw [←he',Set.mem_singleton_iff] at hm'
      subst a
      exact he.2.1 (hi.1.symm.trans he.1)
  · intro h
    rcases (strict_ordinary_iff F S hn ha j i).1 h with he|⟨a,b,he,_,hb'⟩
    · exact he.2.1 ((S.edge_mate j i he).symm.trans hi.2)
    · have hm := S.highOut_mem b
      have he' := S.block_same hm
      rw [hb',hb] at he'
      have hm' : b∈S.block b := (S.mem_block b b).2 (Or.inl rfl)
      rw [←he',Set.mem_singleton_iff] at hm'
      subst b
      exact he.2.1 ((F.edge_mate a i he).symm.trans hi.1)

omit [Fintype I] in
theorem nonisolated_incident (F S : Layer I) (hn : noRepeat F S) (i : I)
    (h : ¬isolated F S i) : ∃ j,strict F S i j∨strict F S j i := by
  by_cases hf : S.mate i=i
  · have hm : F.mate i≠i := fun he => h ⟨he,hf⟩
    by_cases hl : F.low i=true
    · have he : F.edge i (F.mate i) := ⟨rfl,Ne.symm hm,hl⟩
      have hh := first_projection_imp F S hn he
      have hp : S.lowOut i=i := by simp [Layer.lowOut,Layer.lowLike,hf]
      rw [hp] at hh
      exact ⟨_,Or.inl hh⟩
    · have hl' := Bool.eq_false_of_not_eq_true hl
      have he : F.edge (F.mate i) i := ⟨F.inv i,hm,by rw [F.opposite i hm,hl'];rfl⟩
      have hh := first_projection_imp F S hn he
      have hp : S.highOut i=i := by simp [Layer.highOut,Layer.highLike,hf]
      rw [hp] at hh
      exact ⟨_,Or.inr hh⟩
  · by_cases hl : S.low i=true
    · have he : S.edge i (S.mate i) := ⟨rfl,Ne.symm hf,hl⟩
      exact ⟨_,Or.inl ⟨he.2.1,fun b => S.run_admissible (F.run b) i _ he⟩⟩
    · have hl' := Bool.eq_false_of_not_eq_true hl
      have he : S.edge (S.mate i) i := ⟨S.inv i,hf,by rw [S.opposite i hf,hl'];rfl⟩
      exact ⟨_,Or.inr ⟨he.2.1,fun b => S.run_admissible (F.run b) _ i he⟩⟩

theorem isolated_in_subset (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) {i : I} (hi : isolated F S i) :
    isolated G T i := by
  by_contra h
  obtain ⟨j,hj⟩ := nonisolated_incident G T hD.noRepeat i h
  have hh := isolated_no_strict F S hC.noRepeat hC.noAligned i hi j
  rcases hj with he|he
  · exact hh.1 (hincl i j he)
  · exact hh.2 (hincl j i he)

theorem eq_from_count (F S G T : Layer I) (hincl : ∀ i j,strict G T i j→strict F S i j)
    (hcount : (strictSet F S).card≤(strictSet G T).card) :
    ∀ i j,strict F S i j↔strict G T i j := by
  have hsub : strictSet G T⊆strictSet F S := by
    rintro ⟨i,j⟩ h
    simp only [strictSet,Finset.mem_filter,Finset.mem_univ,true_and] at h ⊢
    exact hincl i j h
  have he := Finset.eq_of_subset_of_card_le hsub hcount
  intro i j
  have hh := congrArg (fun s : Finset (I×I) => (i,j)∈s) he.symm
  simpa [strictSet] using Iff.of_eq hh

theorem isolated_case_equality (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) (hi : ∃ i,isolated G T i) :
    ∀ i j,strict F S i j↔strict G T i j := by
  apply eq_from_count F S G T hincl
  rw [strictSet_card F S hC.noRepeat hC.noAligned, strictSet_card G T hD.noRepeat hD.noAligned]
  have h := hD.isolatedCase hi
  have hf := F.edge_card_formula
  have hs := S.edge_card_formula
  have hg := G.edge_card_formula
  have ht := T.edge_card_formula
  omega

omit [Fintype I] [DecidableEq I] in
theorem no_isolated_of_not (F S : Layer I) (h : ¬∃ i,isolated F S i) : noIsolated F S := by
  intro i hi he
  exact h ⟨i,he,hi⟩

theorem types_eq_no_isolated (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (_hiC : noIsolated F S) (hiD : noIsolated G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    srcSet F S=srcSet G T ∧ snkSet F S=snkSet G T := by
  have hsrc : ∀ i,src G T i→src F S i := by
    intro i hi
    obtain ⟨j,hj⟩ := src_exists G T hD.noRepeat hiD i hi
    exact (strict_types F S hC.noRepeat hC.noAligned (hincl i j hj)).1
  have hsnk : ∀ i,snk G T i→snk F S i := by
    intro i hi
    obtain ⟨j,hj⟩ := snk_exists G T hD.noRepeat hiD i hi
    exact (strict_types F S hC.noRepeat hC.noAligned (hincl j i hj)).2
  constructor
  · ext i
    rw [mem_srcSet,mem_srcSet]
    refine ⟨?_,hsrc i⟩
    intro hi
    rcases src_or_snk G T i with hs|hs
    · exact hs
    · exact ((src_not_snk F S i).1 hi (hsnk i hs)).elim
  · ext i
    rw [mem_snkSet,mem_snkSet]
    refine ⟨?_,hsnk i⟩
    intro hi
    rcases src_or_snk G T i with hs|hs
    · exact ((src_not_snk F S i).1 (hsrc i hs) hi).elim
    · exact hs
end Sorting

#print axioms Sorting.isolated
#print axioms Sorting.twoStick
#print axioms Sorting.NoDiamondSaturated
#print axioms Sorting.isolated_no_strict
#print axioms Sorting.nonisolated_incident
#print axioms Sorting.isolated_in_subset
#print axioms Sorting.eq_from_count
#print axioms Sorting.isolated_case_equality
#print axioms Sorting.no_isolated_of_not
#print axioms Sorting.types_eq_no_isolated
