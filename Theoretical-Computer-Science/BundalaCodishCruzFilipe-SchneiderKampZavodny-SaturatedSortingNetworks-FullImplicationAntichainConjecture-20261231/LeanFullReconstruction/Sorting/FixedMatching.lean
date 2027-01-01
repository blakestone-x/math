import Sorting.Reconstruct
namespace Sorting
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem same_mate_same_low (F S G T : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G T)
    (hm : S.mate=T.mate) (h : ∀ i j,strict F S i j↔strict G T i j)
    (i : I) (hi : S.mate i≠i) : S.low i=T.low i := by
  have hmi : T.mate i=S.mate i := congrFun hm.symm i
  have ht : T.mate i≠i := hmi.symm ▸ hi
  by_cases hl : S.low i=true
  · have he : S.edge i (S.mate i) := ⟨rfl,Ne.symm hi,hl⟩
    have hb : T.mate i∈T.block i := (T.mem_block i _).2 (Or.inr rfl)
    have hh := (h i (S.mate i)).1 ⟨he.2.1,fun b => S.run_admissible (F.run b) _ _ he⟩
    rw [hmi] at hb
    have he' := (same_block G T hnG _ _ (Ne.symm hi) hb).1 hh.2
    exact hl.trans he'.2.2.symm
  · have hl' := Bool.eq_false_of_not_eq_true hl
    by_contra hn
    have ht' : T.low i=true := Bool.eq_true_of_not_eq_false (fun he => hn (hl'.trans he.symm))
    have he : T.edge i (S.mate i) := ⟨hmi,Ne.symm hi,ht'⟩
    have hh := (h i (S.mate i)).2 ⟨he.2.1,fun b => T.run_admissible (G.run b) _ _ he⟩
    have he' := (same_block F S hnF _ _ (Ne.symm hi) ((S.mem_block i _).2 (Or.inr rfl))).1 hh.2
    exact hl he'.2.2

theorem same_mate_run (S T : Layer I) (hm : S.mate=T.mate)
    (hl : ∀ i,S.mate i≠i→S.low i=T.low i) (b : I→Bool) : S.run b=T.run b := by
  funext i
  have he := congrFun hm i
  unfold Layer.run
  rw [←he]
  by_cases h : S.mate i=i
  · simp [h]
  · rw [if_neg h,if_neg h,hl i h]

theorem same_mate_noRepeat (F S T : Layer I) (hm : S.mate=T.mate) :
    noRepeat F S ↔ noRepeat F T := by unfold noRepeat; rw [hm]
theorem same_mate_noAligned (F S T : Layer I) (hm : S.mate=T.mate) :
    noAligned F S ↔ noAligned F T := by unfold noAligned aligned Layer.block; simp [hm]

theorem reconstruct_same_matching (F S G T : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G T)
    (haF : noAligned F S) (haG : noAligned G T) (hfF : F.free.card≤1) (hfG : G.free.card≤1)
    (hm : S.mate=T.mate) (h : ∀ i j,strict F S i j↔strict G T i j) :
    NetworkEquiv F S G T := by
  have hl := same_mate_same_low F S G T hnF hnG hm h
  have hrun (b : I→Bool) : output G S b=output G T b := same_mate_run S T hm hl _
  have he (i j : I) : strict G S i j ↔ strict G T i j := by simp only [strict, implies,hrun]
  have h' (i j : I) : strict F S i j↔strict G S i j := (h i j).trans (he i j).symm
  obtain ⟨e,heF,heS,hel⟩ := reconstruct_fixed_second F S G
    hnF ((same_mate_noRepeat G S T hm).2 hnG) haF ((same_mate_noAligned G S T hm).2 haG) hfF hfG h'
  exact ⟨e,heF,fun i => (heS i).trans (congrFun hm (e i)),hel⟩
end Sorting

#print axioms Sorting.same_mate_same_low
#print axioms Sorting.same_mate_run
#print axioms Sorting.same_mate_noRepeat
#print axioms Sorting.same_mate_noAligned
#print axioms Sorting.reconstruct_same_matching
