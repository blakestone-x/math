import Unordered
namespace ApexLift
variable {C : Type*} [Fintype C] [DecidableEq C] {d k : ℕ}

-- Actual source three-part graph connectivity is the only external
-- combinatorial hypothesis in addition to the given immovable core.
theorem free_apex_disconnected_without_immovable (p : C→Fin d→ℝ) (hp : Function.Injective p)
    (hk : 4≤k) (C0 : C→Fin k) (h0 : CoreLegal p C0) (hBig : BigFibers C0)
    (hIso : ∀ b,¬(coreGraph p k).Adj (partClass _ ⟨C0,h0⟩) b)
    (hConnected3 : ∀ a b,(coreGraph p 3).Reachable a b) :
    let G:=liftedGraph p (Fin (k-3)) k
    (∃ a b,¬G.Reachable a b) ∧ ∀ a,∃ b,G.Adj a b := by
  dsimp only
  have hcard : k≤Fintype.card C := by
    have he:=Fintype.card_le_of_surjective _ h0.1
    simpa using he
  obtain ⟨L,hL⟩:=separating_linear_exists p hp
  obtain ⟨E,hE⟩:=ordered_rank_exists (L∘p) hL
  let C1:=hook (k:=k) (by omega) E
  have h1 : CoreLegal p C1 := hook_legal p L (by omega) hcard E hE
  have hDifferent : ¬Rename C0 C1 := by
    intro he
    exact hook_not_big (by omega) hcard E (bigFibers_rename hBig he)
  have hIso' := graph_core_isolated_to_core p C0 h0 hIso
  have h3 := graph_three_connected_to_core p hConnected3
  have ht3 := core3_two_from_linear p L hL (by omega)
  have h:=lifted_disconnected_no_isolated (I:=Fin (k-3)) p hp hk (by simp) C0 C1
    h0 h1 hBig hIso' hDifferent h3 ht3
  exact graph_lift_result p h.1 h.2

end ApexLift
#print axioms ApexLift.free_apex_disconnected_without_immovable
