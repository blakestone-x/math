import Aggregate
import Transport
import Execute
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V T : Type*} [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T]
def crossGraph (G : SimpleGraph V) (τ : V→T) : SimpleGraph V where
  Adj u v := G.Adj u v ∧ τ u≠τ v
  symm := by intro u v H; exact ⟨H.1.symm,H.2.symm⟩
  loopless := by constructor; intro u H; exact H.2 rfl
theorem margins (G : SimpleGraph V) (τ : V→T) (C D : Stock V) (z : Flow T)
  (hne : ∀ i, (fiber τ i).Nonempty) (ht : TargetSingleton τ D) (H : AggregateFeasible G τ C D z) :
  ∀ i : T, ∃ A B : Stock V, (∑ v∈fiber τ i,A v)=incoming z i ∧ (∑ v∈fiber τ i,B v)=outgoing z i ∧
    ∀ v∈fiber τ i,D v+2*B v≤C v+A v := by
  intro i
  classical
  by_cases hf : DemandFree τ D i
  · have hCap := (capacity_linear_iff _ _ _ _).mpr ((H.2 i).1 hf)
    obtain ⟨A,B,hSupp,hA,hB,hbal⟩ := capacity_attained (fiber τ i) (hne i) C (incoming z i) (outgoing z i) hCap
    refine ⟨A,B,hA,hB,fun v hv => ?_⟩
    rw [hf v hv,zero_add]
    exact hbal v hv
  · obtain ⟨v,hv⟩ := ht i hf
    refine ⟨fun _=>incoming z i,fun _=>outgoing z i,?_,?_,?_⟩
    · simp [hv]
    · simp [hv]
    · exact (H.2 i).2 hf
theorem lift_transport (τ : V→T) (z : Flow T) (A B : T→Stock V)
  (hA : ∀ i,(∑ v∈fiber τ i,A i v)=incoming z i)
  (hB : ∀ i,(∑ v∈fiber τ i,B i v)=outgoing z i) :
  ∃ p : Flow V, (∀ u, outgoing p u=B (τ u) u) ∧
    (∀ v,incoming p v=A (τ v) v) ∧
    (∀ u v, p u v≤z (τ u) (τ v)) := by
  classical
  have hM (i : T) : ∃ M : V→T→ℕ,
      (∀ u j, u∉fiber τ i ∨ j∉Finset.univ → M u j=0) ∧
      (∀ u∈fiber τ i, (∑ j : T,M u j)=B i u) ∧
      (∀ j∈(Finset.univ:Finset T), (∑ u∈fiber τ i,M u j)=z i j) :=
    transport (fiber τ i) Finset.univ (B i) (z i) (hB i)
  choose M hM0 hMr hMc using hM
  have hN (j : T) : ∃ N : T→V→ℕ,
      (∀ i v, i∉Finset.univ ∨ v∉fiber τ j → N i v=0) ∧
      (∀ i∈(Finset.univ:Finset T), (∑ v∈fiber τ j,N i v)=z i j) ∧
      (∀ v∈fiber τ j, (∑ i : T,N i v)=A j v) :=
    transport Finset.univ (fiber τ j) (fun i=>z i j) (A j) (hA j).symm
  choose N hN0 hNr hNc using hN
  have hP (i j : T) : ∃ P : V→V→ℕ,
      (∀ u v, u∉fiber τ i ∨ v∉fiber τ j → P u v=0) ∧
      (∀ u∈fiber τ i, (∑ v∈fiber τ j,P u v)=M i u j) ∧
      (∀ v∈fiber τ j, (∑ u∈fiber τ i,P u v)=N j i v) :=
    transport (fiber τ i) (fiber τ j) (fun u=>M i u j) (N j i)
      ((hMc i j (Finset.mem_univ j)).trans (hNr j i (Finset.mem_univ i)).symm)
  choose P hP0 hPr hPc using hP
  let p : Flow V := fun u v => P (τ u) (τ v) u v
  refine ⟨p,?_,?_,?_⟩
  · intro u
    unfold outgoing
    rw [←sum_fibers τ (fun v => p u v)]
    have hu := (mem_fiber τ (τ u) u).mpr rfl
    calc
      _ = ∑ j : T,∑ v∈fiber τ j,P (τ u) j u v := by
        apply Finset.sum_congr rfl
        intro j hj
        apply Finset.sum_congr rfl
        intro v hv
        simp [p,(mem_fiber τ j v).mp hv]
      _ = ∑ j : T,M (τ u) u j := Finset.sum_congr rfl (fun j _ => hPr (τ u) j u hu)
      _ = _ := hMr (τ u) u hu
  · intro v
    unfold incoming
    rw [←sum_fibers τ (fun u => p u v)]
    have hv := (mem_fiber τ (τ v) v).mpr rfl
    calc
      _ = ∑ i : T,∑ u∈fiber τ i,P i (τ v) u v := by
        apply Finset.sum_congr rfl
        intro i hi
        apply Finset.sum_congr rfl
        intro u hu
        simp [p,(mem_fiber τ i u).mp hu]
      _ = ∑ i : T,N (τ v) i v := Finset.sum_congr rfl (fun i _ => hPc i (τ v) v hv)
      _ = _ := hNc (τ v) v hv
  · intro u v
    have hu := (mem_fiber τ (τ u) u).mpr rfl
    have hv := (mem_fiber τ (τ v) v).mpr rfl
    calc
      p u v ≤ ∑ w∈fiber τ (τ v),P (τ u) (τ v) u w :=
        show P (τ u) (τ v) u v ≤ ∑ w∈fiber τ (τ v),P (τ u) (τ v) u w from
          Finset.single_le_sum (fun w _ => Nat.zero_le (P (τ u) (τ v) u w)) hv
      _ = M (τ u) u (τ v) := hPr (τ u) (τ v) u hu
      _ ≤ ∑ w∈fiber τ (τ u),M (τ u) w (τ v) :=
        Finset.single_le_sum (fun w _ => Nat.zero_le (M (τ u) w (τ v))) hu
      _ = _ := hMc (τ u) (τ v) (Finset.mem_univ _)
theorem aggregate_sufficient_cross (G : SimpleGraph V) (τ : V→T) (C D : Stock V) (z : Flow T)
  (hne : ∀ i, (fiber τ i).Nonempty) (ht : TargetSingleton τ D) (H : AggregateFeasible G τ C D z) :
  Reachable (crossGraph G τ) C D := by
  classical
  choose A B hA hB hbal using margins G τ C D z hne ht H
  obtain ⟨p,hout,hin,hp⟩ := lift_transport τ z A B hA hB
  apply feasible_reachable (crossGraph G τ) C D p
  refine ⟨?_,?_⟩
  · intro u v he
    have h := H.1 (τ u) (τ v) (he.trans_le (hp u v))
    exact ⟨h.2 u ((mem_fiber τ _ _).mpr rfl) v ((mem_fiber τ _ _).mpr rfl),h.1⟩
  · intro v
    rw [hout,hin]
    exact hbal (τ v) v ((mem_fiber τ _ _).mpr rfl)
omit [Fintype T] [DecidableEq T] in theorem cross_reachable (G : SimpleGraph V) (τ : V→T) (C D : Stock V) :
  Reachable (crossGraph G τ) C D → Reachable G C D := by
  intro H
  obtain ⟨p,hp,hbal⟩ := reachable_flow _ C D H
  exact feasible_reachable G C D p ⟨fun u v h => (hp u v h).1,hbal⟩
theorem aggregate_exact (G : SimpleGraph V) (τ : V→T) (C D : Stock V)
  (hne : ∀ i, (fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ) :
  Reachable G C D ↔ ∃ z : Flow T, AggregateFeasible G τ C D z :=
  ⟨aggregate_necessary G τ C D hc ht,fun ⟨z,hz⟩ => cross_reachable G τ C D (aggregate_sufficient_cross G τ C D z hne ht hz)⟩
theorem simultaneous_internal_deletion (G : SimpleGraph V) (τ : V→T) (C D : Stock V)
  (hne : ∀ i, (fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ) :
  Reachable G C D ↔ Reachable (crossGraph G τ) C D := by
  refine ⟨?_,cross_reachable G τ C D⟩
  intro H
  obtain ⟨z,hz⟩ := aggregate_necessary G τ C D hc ht H
  exact aggregate_sufficient_cross G τ C D z hne ht hz
end PebbleTwin
#print axioms PebbleTwin.crossGraph
#print axioms PebbleTwin.margins
#print axioms PebbleTwin.lift_transport
#print axioms PebbleTwin.aggregate_sufficient_cross
#print axioms PebbleTwin.cross_reachable
#print axioms PebbleTwin.aggregate_exact
#print axioms PebbleTwin.simultaneous_internal_deletion
