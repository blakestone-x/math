import Sparse
import Bijection
namespace Frasser
open Finset
open scoped BigOperators

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert_base : ∀ a : Fin 5, ∀ v : Vertex, cert a 0 v = if v=source a then 1 else 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert_steps : ∀ a : Fin 5, ∀ k : Fin 7, ∀ v : Vertex,
    cert a (k.val+1) v=((neighbors v).map (cert a k.val)).sum := by
  intro a
  fin_cases a <;> decide

theorem cert_correct (a : Fin 5) {n : ℕ} (hn : n≤7) (v : Vertex) :
    cert a n v=Fintype.card (Walks win n v (source a)) := by
  induction n generalizing v with
  | zero =>
    rw [cert_base,walks_card_zero]
  | succ n ih =>
    have hn' : n<7 := by omega
    have hh := cert_steps a ⟨n,hn'⟩ v
    change cert a (n+1) v=((neighbors v).map (cert a n)).sum at hh
    rw [hh,neighbors_sum,walks_card_succ]
    apply sum_congr rfl
    intro w _
    change (if Adj v w then cert a n w else 0) =
      if Adj v w then Fintype.card (Walks win n w (source a)) else 0
    rw [ih (by omega) w]

end Frasser

#print axioms Frasser.cert_base
#print axioms Frasser.cert_steps
#print axioms Frasser.cert_correct
