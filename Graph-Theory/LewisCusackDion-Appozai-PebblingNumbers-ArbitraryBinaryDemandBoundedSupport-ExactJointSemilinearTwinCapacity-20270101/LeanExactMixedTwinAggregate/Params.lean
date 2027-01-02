import Refine
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [Fintype V] in theorem params_realized (S : Finset V) (hs : S.Nonempty) (P O : ℕ) (hO : O≤S.card) :
  ∃ C : Stock V, (∀ v∉S,C v=0) ∧ pairs S C=P ∧ odds S C=O := by
  classical
  obtain ⟨R,hRS,hR⟩ := Finset.exists_subset_card_eq hO
  obtain ⟨u,hu⟩ := hs
  let C : Stock V := fun v => 2*P*unit u v+mark R v
  have hP (v : V) : C v/2=P*unit u v := by
    by_cases he : v=u
    · subst v
      by_cases hm : u∈R <;> simp [C,unit,mark,hm]
      all_goals omega
    · by_cases hm : v∈R <;> simp [C,unit,mark,he,hm]
  have hOdd (v : V) : C v%2=mark R v := by
    by_cases he : v=u
    · subst v
      by_cases hm : u∈R <;> simp [C,unit,mark,hm]
    · by_cases hm : v∈R <;> simp [C,unit,mark,he,hm]
  refine ⟨C,?_,?_,?_⟩
  · intro v hv
    have hne : v≠u := fun he => hv (he ▸ hu)
    have hnR : v∉R := fun h => hv (hRS h)
    simp [C,unit,mark,hne,hnR]
  · unfold pairs
    simp_rw [hP,← Finset.mul_sum,mark_sum,mark,if_pos hu,mul_one]
  · unfold odds
    simp_rw [hOdd,mark]
    rw [←Finset.card_filter]
    have heq : S.filter (fun v => v∈R)=R := by
      ext v
      simp only [Finset.mem_filter]
      exact ⟨fun h=>h.2,fun h=>⟨hRS h,h⟩⟩
    rwa [heq]
variable {T : Type*} [Fintype T] [DecidableEq T]
omit [DecidableEq V] in theorem same_aggregate_iff (G : SimpleGraph V) (τ : V→T) (C C' D : Stock V) (z : Flow T)
  (hfree : ∀ i, DemandFree τ D i→(pairs (fiber τ i) C=pairs (fiber τ i) C' ∧ odds (fiber τ i) C=odds (fiber τ i) C'))
  (ht : ∀ i, ¬DemandFree τ D i→∀ v∈fiber τ i,C v=C' v) :
  AggregateFeasible G τ C D z↔AggregateFeasible G τ C' D z := by
  constructor
  · intro H
    refine ⟨H.1,fun i => ⟨?_,?_⟩⟩
    · intro hf
      have h := (H.2 i).1 hf
      rw [(hfree i hf).1,(hfree i hf).2] at h
      exact h
    · intro hnf v hv
      have h := (H.2 i).2 hnf v hv
      rwa [ht i hnf v hv] at h
  · intro H
    refine ⟨H.1,fun i => ⟨?_,?_⟩⟩
    · intro hf
      have h := (H.2 i).1 hf
      rw [←(hfree i hf).1,←(hfree i hf).2] at h
      exact h
    · intro hnf v hv
      have h := (H.2 i).2 hnf v hv
      rwa [←ht i hnf v hv] at h
theorem exact_sufficient_statistics (G : SimpleGraph V) (τ : V→T) (C C' D : Stock V)
  (hne : ∀ i,(fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ)
  (hfree : ∀ i, DemandFree τ D i→(pairs (fiber τ i) C=pairs (fiber τ i) C' ∧ odds (fiber τ i) C=odds (fiber τ i) C'))
  (hstock : ∀ i, ¬DemandFree τ D i→∀ v∈fiber τ i,C v=C' v) :
  Reachable G C D↔Reachable G C' D := by
  rw [aggregate_exact G τ C D hne ht hc,aggregate_exact G τ C' D hne ht hc]
  exact exists_congr (fun z => same_aggregate_iff G τ C C' D z hfree hstock)
end PebbleTwin
#print axioms PebbleTwin.params_realized
#print axioms PebbleTwin.same_aggregate_iff
#print axioms PebbleTwin.exact_sufficient_statistics
