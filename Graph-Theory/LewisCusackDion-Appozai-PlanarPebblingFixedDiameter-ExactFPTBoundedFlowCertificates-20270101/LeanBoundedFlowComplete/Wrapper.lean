import Bound
import Mathlib.Combinatorics.SimpleGraph.Diam
open scoped BigOperators
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [DecidableEq V] in theorem diameterAtMost_of_diam (G : SimpleGraph V) [Nonempty V] (hc : G.Connected) {d : ℕ} (hd : G.diam≤d) :
  DiameterAtMost G d := by
  intro u v
  obtain ⟨p,hp⟩ := hc.exists_walk_length_eq_dist u v
  refine ⟨p,?_⟩
  rw [hp]
  exact (SimpleGraph.dist_le_diam (G:=G) ((SimpleGraph.connected_iff_ediam_ne_top (G:=G)).mp hc)).trans hd
theorem bounded_actual_diameter (G : SimpleGraph V) [Nonempty V] (hc : G.Connected) (C D : Stock V) :
  Reachable G C D ↔ ∃ p : Flow V, Feasible G C D p ∧ Bounded (2*demandTotal D*2^G.diam) p ∧ Acyclic p := by
  have H := bounded_acyclic_equiv G G.diam (diameterAtMost_of_diam G hc le_rfl) C D
  simpa [quota,mul_assoc] using H
omit [DecidableEq V] in theorem feasible_stock_mono (G : SimpleGraph V) (C C' D : Stock V) (p : Flow V) (hp : Feasible G C D p)
    (h : C≤C') : Feasible G C' D p := by
  refine ⟨hp.1,fun v => ?_⟩
  exact (hp.2 v).trans (Nat.add_le_add_right (h v) _)
theorem reachable_stock_mono (G : SimpleGraph V) (C C' D : Stock V) (h : C≤C') (H : Reachable G C D) :
  Reachable G C' D := by
  obtain ⟨p,hp⟩ := reachable_flow G C D H
  exact feasible_reachable G C' D p (feasible_stock_mono G C C' D p hp h)
def clip (C : Stock V) (K : ℕ) : Stock V := fun v => min (C v) K
theorem truncation_exact (G : SimpleGraph V) (d : ℕ) (hd : DiameterAtMost G d) (C D : Stock V) :
  Reachable G C D↔Reachable G (clip C (quota D d)) D := by
  constructor
  · intro H
    by_cases h : ∃ v, quota D d≤C v
    · obtain ⟨v,hv⟩ := h
      obtain ⟨p,hp,hb⟩ := high_delivery G d hd (clip C (quota D d)) D v (by simp [clip,hv])
      exact feasible_reachable G _ D p hp
    · have heq : clip C (quota D d)=C := by
        funext v
        exact min_eq_left (le_of_lt (lt_of_not_ge (fun hv => h ⟨v,hv⟩)))
      rwa [heq]
  · exact reachable_stock_mono G _ C D (fun v => min_le_left _ _)
inductive RunN (G : SimpleGraph V) : Stock V→Stock V→ℕ→Prop
  | nil (C : Stock V) : RunN G C C 0
  | cons (C T : Stock V) (u v : V) (n : ℕ) (hadj : G.Adj u v)
    (hstock : 2≤C u) (tail : RunN G (stockStep C u v) T n) : RunN G C T (n+1)
theorem run_exact_length (G : SimpleGraph V) {C T : Stock V} {p : Flow V} (H : Run G C T p) :
  RunN G C T (total p) := by
  induction H with
  | nil C => rw [total_zero]; exact .nil C
  | cons C T u v p hadj hc tail ih =>
    rw [total_add,total_arc,Nat.add_comm]
    exact .cons C T u v _ hadj hc ih
theorem bounded_actual_move_count (G : SimpleGraph V) [Nonempty V] (hc : G.Connected) (C D : Stock V)
    (H : Reachable G C D) :
    ∃ T : Stock V, ∃ n : ℕ, RunN G C T n ∧ D≤T ∧
      n≤(2*demandTotal D*2^G.diam)*Fintype.card V := by
  obtain ⟨T,p,hT,hD,hb⟩ := bounded_execution G G.diam (diameterAtMost_of_diam G hc le_rfl) C D H
  exact ⟨T,total p,run_exact_length G hT,hD,by simpa [quota,mul_assoc] using hb⟩
end PebbleBound
#print axioms PebbleBound.diameterAtMost_of_diam
#print axioms PebbleBound.bounded_actual_diameter
#print axioms PebbleBound.feasible_stock_mono
#print axioms PebbleBound.reachable_stock_mono
#print axioms PebbleBound.clip
#print axioms PebbleBound.truncation_exact
#print axioms PebbleBound.RunN
#print axioms PebbleBound.run_exact_length
#print axioms PebbleBound.bounded_actual_move_count
