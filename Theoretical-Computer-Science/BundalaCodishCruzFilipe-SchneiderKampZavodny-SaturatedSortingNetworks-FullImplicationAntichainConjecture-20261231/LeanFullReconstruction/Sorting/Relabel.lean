import Sorting.Glue
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false
namespace Layer

def pull (L : Layer I) (e : I≃I) : Layer I where
  mate i := e.symm (L.mate (e i))
  inv i := by simp [L.inv (e i)]
  low i := L.low (e i)
  opposite i h := by
    simp only [e.apply_symm_apply]
    exact L.opposite (e i) (fun he => h (by rw [he,e.symm_apply_apply]))

theorem pull_edge (L : Layer I) (e : I≃I) (a b : I) : (L.pull e).edge a b↔L.edge (e a) (e b) := by
  unfold edge pull
  simp [Equiv.symm_apply_eq]

theorem pull_block (L : Layer I) (e : I≃I) (a b : I) : b∈(L.pull e).block a↔e b∈L.block (e a) := by
  simp [mem_block,pull,Equiv.apply_eq_iff_eq_symm_apply]

theorem pull_run (L : Layer I) (e : I≃I) (b : I→Bool) (a : I) :
    (L.pull e).run (fun i => b (e i)) a=L.run b (e a) := by
  unfold run pull
  simp [Equiv.symm_apply_eq]

theorem pull_free_card (L : Layer I) (e : I≃I) : (L.pull e).free.card=L.free.card := by
  classical
  have he : (L.pull e).free.map e.toEmbedding=L.free := by
    ext i
    rw [Finset.mem_map,L.mem_free]
    constructor
    · rintro ⟨a,ha,rfl⟩
      have h := ((L.pull e).mem_free a).1 ha
      simpa [pull,Equiv.symm_apply_eq] using h
    · intro hi
      refine ⟨e.symm i,((L.pull e).mem_free _).2 ?_,by simp⟩
      simp [pull,hi]
  simpa using congrArg Finset.card he
end Layer

theorem pull_noRepeat (F S : Layer I) (e : I≃I) (h : noRepeat F S) : noRepeat (F.pull e) (S.pull e) := by
  intro i hi
  have hf : F.mate (e i)≠e i := fun he => hi (by simp [Layer.pull,he])
  intro he
  apply h (e i) hf
  simpa [Layer.pull] using congrArg e he

theorem pull_noAligned (F S : Layer I) (e : I≃I) (h : noAligned F S) : noAligned (F.pull e) (S.pull e) := by
  intro i j ha
  apply h (e i) (e j)
  refine ⟨?_,?_,?_⟩
  · intro he;exact ha.1 (by simp [Layer.pull,he])
  · intro he;exact ha.2.1 (by simp [Layer.pull,he])
  · intro a ha'
    have ha'' : e.symm a∈(S.pull e).block i := (S.pull_block e i _).2 (by simpa using ha')
    obtain ⟨b,hb,heb⟩ := ha.2.2 (e.symm a) ha''
    exact ⟨e b,(S.pull_block e j _).1 hb,by simpa using (F.pull_edge e (e.symm a) b).1 heb⟩

theorem pull_output (F S : Layer I) (e : I≃I) (b : I→Bool) (i : I) :
    output (F.pull e) (S.pull e) (fun x=>b (e x)) i=output F S b (e i) := by
  unfold output
  have hh : (F.pull e).run (fun x=>b (e x))=fun x=>F.run b (e x) := funext (F.pull_run e b)
  rw [hh,S.pull_run]

theorem pull_implies (F S : Layer I) (e : I≃I) (i j : I) :
    implies (F.pull e) (S.pull e) i j↔implies F S (e i) (e j) := by
  constructor
  · intro h b
    simpa [pull_output] using h (fun x=>b (e x))
  · intro h b
    have hh := h (fun x=>b (e.symm x))
    rw [←pull_output F S e _ i,←pull_output F S e _ j] at hh
    simpa using hh

theorem pull_strict (F S : Layer I) (e : I≃I) (i j : I) :
    strict (F.pull e) (S.pull e) i j↔strict F S (e i) (e j) := by
  simp [strict,pull_implies,e.injective.ne_iff]

theorem reconstruct_nodiamond (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (he : ∀ a b,strict F S a b↔strict G T a b) :
    NetworkEquiv F S G T := by
  obtain ⟨e,hAuto,hmate⟩ := align_second_matching F S G T hnF haF hnG haG hfF hfG he
  have hm : S.mate=(T.pull e).mate := by funext i; change S.mate i=e.symm (T.mate (e i)); rw [←hmate,e.symm_apply_apply]
  have hh (i j : I) : strict F S i j↔strict (G.pull e) (T.pull e) i j :=
    (hAuto i j).symm.trans ((he (e i) (e j)).trans (pull_strict G T e i j).symm)
  obtain ⟨f,hF,hS,hL⟩ := reconstruct_same_matching F S (G.pull e) (T.pull e)
    hnF (pull_noRepeat G T e hnG) haF (pull_noAligned G T e haG) hfF (by rw [Layer.pull_free_card];exact hfG) hm hh
  refine ⟨f.trans e,?_,?_,?_⟩
  · intro i
    change e (f (F.mate i))=G.mate (e (f i))
    rw [hF]
    simp [Layer.pull]
  · intro i
    change e (f (S.mate i))=T.mate (e (f i))
    rw [hS]
    simp [Layer.pull]
  · intro i hi
    exact hL i hi
end Sorting

#print axioms Sorting.Layer.pull
#print axioms Sorting.Layer.pull_edge
#print axioms Sorting.Layer.pull_block
#print axioms Sorting.Layer.pull_run
#print axioms Sorting.Layer.pull_free_card
#print axioms Sorting.pull_noRepeat
#print axioms Sorting.pull_noAligned
#print axioms Sorting.pull_output
#print axioms Sorting.pull_implies
#print axioms Sorting.pull_strict
#print axioms Sorting.reconstruct_nodiamond
