import Cycle
open scoped BigOperators
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [Fintype V] [DecidableEq V] in theorem sub_le (p q : Flow V) : p-q≤p := fun _ _ => Nat.sub_le _ _
theorem acyclic_minimize (G : SimpleGraph V) (C D : Stock V) (p : Flow V) (H : Feasible G C D p) :
  ∃ q : Flow V, q≤p ∧ Feasible G C D q ∧ Acyclic q := by
  classical
  by_cases hac : Acyclic p
  · exact ⟨p,le_rfl,H,hac⟩
  obtain ⟨r,hr,hpos,hbal⟩ := cancel_subflow_of_nonacyclic p hac
  let q := p-r
  have hqp : q≤p := sub_le _ _
  have heq : r+q=p := sub_add_of_le hr
  have Hq : Feasible G C D q := by
    refine ⟨supported_mono hqp H.1,?_⟩
    intro v
    have H1 := H.2 v
    rw [← heq,incoming_add,outgoing_add] at H1
    have H2 := hbal v
    omega
  have hlt : total q<total p := by
    rw [← heq,total_add]
    omega
  obtain ⟨z,hz,Hz,ha⟩ := acyclic_minimize G C D q Hq
  exact ⟨z,hz.trans hqp,Hz,ha⟩
termination_by total p
theorem source_arc (p : Flow V) (ha : Acyclic p) (hpos : 0<total p) :
  ∃ u v : V, incoming p u=0 ∧ 0<p u v := by
  classical
  let S := Finset.univ.filter (fun u => 0<outgoing p u)
  have hS : S.Nonempty := by
    obtain ⟨u,hu,hp⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt hpos)
    exact ⟨u,by simp [S,Nat.pos_of_ne_zero hp]⟩
  obtain ⟨u,hu,hin⟩ := ha S hS
  have hout : 0<outgoing p u := (Finset.mem_filter.mp hu).2
  have hi : incoming p u=0 := by
    apply Finset.sum_eq_zero
    intro v hv
    by_cases h : v∈S
    · exact hin v h
    · have houtv : outgoing p v=0 := by
        have H : ¬0<outgoing p v := fun h' => h (by simp [S,h'])
        omega
      have hp : p v u≤outgoing p v :=
        Finset.single_le_sum (fun w _ => Nat.zero_le _) (Finset.mem_univ u)
      omega
  obtain ⟨v,hv,hp⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt hout)
  exact ⟨u,v,hi,Nat.pos_of_ne_zero hp⟩
theorem step_and_remainder (G : SimpleGraph V) (C D : Stock V) (p : Flow V)
  (H : Feasible G C D p) (u v : V) (hpos : 0<p u v) (hin : incoming p u=0) :
  G.Adj u v ∧ 2≤C u ∧ Feasible G (stockStep C u v) D (p-arc u v) := by
  have hadj := H.1 u v hpos
  have hh : p u v≤outgoing p u := Finset.single_le_sum (fun w _ => Nat.zero_le _) (Finset.mem_univ v)
  have hc : 2≤C u := by have H1:=H.2 u; omega
  let q := p-arc u v
  have heq : arc u v+q=p := sub_add_of_le (arc_le_of_positive hpos)
  refine ⟨hadj,hc,supported_mono (sub_le _ _) H.1,?_⟩
  intro w
  have H1 := H.2 w
  rw [← heq,incoming_add,outgoing_add,incoming_arc,outgoing_arc] at H1
  have H2 := step_balance C u v w hadj.ne hc
  change D w+2*outgoing q w≤stockStep C u v w+incoming q w
  omega
theorem execute_acyclic (G : SimpleGraph V) (C D : Stock V) (p : Flow V)
  (H : Feasible G C D p) (ha : Acyclic p) :
  ∃ T : Stock V, Run G C T p ∧ D≤T := by
  classical
  by_cases hz : total p=0
  · have hzero := (total_eq_zero_iff p).mp hz
    subst p
    refine ⟨C,.nil C,?_⟩
    intro v
    simpa [incoming_zero,outgoing_zero] using H.2 v
  have hpos : 0<total p := Nat.pos_of_ne_zero hz
  obtain ⟨u,v,hin,hp⟩ := source_arc p ha hpos
  obtain ⟨hadj,hc,Hq⟩ := step_and_remainder G C D p H u v hp hin
  let q := p-arc u v
  have hqp : q≤p := sub_le _ _
  have heq : arc u v+q=p := sub_add_of_le (arc_le_of_positive hp)
  have hlt : total q<total p := by rw [← heq,total_add,total_arc]; omega
  obtain ⟨T,hT,hD⟩ := execute_acyclic G (stockStep C u v) D q Hq (acyclic_mono hqp ha)
  exact ⟨T,heq ▸ Run.cons C T u v q hadj hc hT,hD⟩
termination_by total p
theorem feasible_reachable (G : SimpleGraph V) (C D : Stock V) (p : Flow V) (H : Feasible G C D p) :
  Reachable G C D := by
  obtain ⟨q,hqp,Hq,hac⟩ := acyclic_minimize G C D p H
  obtain ⟨T,hT,hD⟩ := execute_acyclic G C D q Hq hac
  exact ⟨T,q,hT,hD⟩
theorem balance_criterion (G : SimpleGraph V) (C D : Stock V) :
  Reachable G C D↔∃ p : Flow V, Feasible G C D p :=
  ⟨reachable_flow G C D,fun ⟨p,hp⟩ => feasible_reachable G C D p hp⟩
end PebbleBound
#print axioms PebbleBound.sub_le
#print axioms PebbleBound.acyclic_minimize
#print axioms PebbleBound.source_arc
#print axioms PebbleBound.step_and_remainder
#print axioms PebbleBound.execute_acyclic
#print axioms PebbleBound.feasible_reachable
#print axioms PebbleBound.balance_criterion
