import Tensor.Formula
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
theorem localLess_trans {x y z : Label b} (hxy : localLess x y) (hyz : localLess y z) :
    localLess x z := by
  rcases hxy with hxy | ⟨he,hxy⟩
  · rcases hyz with hyz | ⟨he',_⟩
    · exact Or.inl (lt_trans hxy hyz)
    · exact Or.inl (he' ▸ hxy)
  · rcases hyz with hyz | ⟨he',hyz⟩
    · exact Or.inl (he ▸ hyz)
    · refine Or.inr ⟨he.trans he',?_⟩
      rcases hxy with hxy | ⟨ha,hxy⟩ <;> rcases hyz with hyz | ⟨ha',hyz⟩
      · exact Or.inl (lt_trans hxy hyz)
      · exact Or.inl (ha' ▸ hxy)
      · exact Or.inl (ha ▸ hyz)
      · exact Or.inr ⟨ha.trans ha',lt_trans hxy hyz⟩
theorem earlier_trans {x y z : VertexLabel b} (hxy : earlier x y) (hyz : earlier y z) : earlier x z := by
  rcases hxy with hxy | ⟨he,hxy⟩ <;> rcases hyz with hyz | ⟨he',hyz⟩
  · exact Or.inl (List.lex_trans localLess_trans hxy hyz)
  · exact Or.inl (he' ▸ hxy)
  · exact Or.inl (he ▸ hyz)
  · exact Or.inr ⟨he.trans he',lt_trans hxy hyz⟩
instance : IsTrans (Ambient b d k) ambientEarlier where
  trans _ _ _ h1 h2 := earlier_trans h1 h2
instance : Std.Irrefl (ambientEarlier (b:=b) (d:=d) (k:=k)) where
  irrefl _ h := earlier_asymm h h
theorem ambient_wf (b d k : ℕ) : WellFounded (ambientEarlier (b:=b) (d:=d) (k:=k)) :=
  Finite.wellFounded_of_trans_of_irrefl _
def greedySelection {X : Type*} (lt edge : X→X→Prop) (hwf : WellFounded lt) : X→Prop :=
  hwf.fix (fun x prev => ¬∃ (y : X) (h : lt y x), (edge x y ∨ edge y x) ∧ prev y h)
theorem greedySelection_spec {X : Type*} (lt edge : X→X→Prop) (hwf : WellFounded lt) :
    Greedy lt edge (greedySelection lt edge hwf) := by
  intro x
  unfold greedySelection
  rw [WellFounded.fix_eq]
  constructor
  · intro hn; rintro ⟨y,hy,he,hs⟩
    exact hn ⟨y,hy,he,hs⟩
  · intro hn; rintro ⟨y,hy,he,hs⟩
    exact hn ⟨y,hy,he,hs⟩
theorem actual_factored_greedy_simulation (hb : 2≤b) (hd : 0<d)
    (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState) :
    ∃ sel : Ambient b d k→Prop, ∃ orig : Cand (GridPos b d) (Fin k)→Prop,
      Greedy ambientEarlier (formulaEdge hd J dummy fullFormula) sel ∧
      Greedy candEarlier (logicalEdge gridPred J) orig ∧
      (∀ c, sel (embed (.cand c)) ↔ orig c) ∧
      leafCount d fullFormula=140*(2*d+1) := by
  let sel := greedySelection ambientEarlier (formulaEdge hd J dummy fullFormula) (ambient_wf b d k)
  let orig : Cand (GridPos b d) (Fin k)→Prop := greedySelection candEarlier (logicalEdge gridPred J) (cand_wellFounded (by omega : 0<b) k)
  have hs : Greedy ambientEarlier (formulaEdge hd J dummy fullFormula) sel := greedySelection_spec _ _ _
  have ho : Greedy candEarlier (logicalEdge gridPred J) orig := greedySelection_spec _ _ _
  have hs' : Greedy ambientEarlier (ambientEdge hd J dummy) sel := by
    intro v
    simpa only [fullFormula_exact] using hs v
  exact ⟨sel,orig,hs,ho,ambient_grid_simulation hb hd J dummy sel hs' orig ho,fullFormula_count d⟩
end Tensor
end Sharp

#print axioms Sharp.Tensor.localLess_trans
#print axioms Sharp.Tensor.earlier_trans
#print axioms Sharp.Tensor.ambient_wf
#print axioms Sharp.Tensor.greedySelection
#print axioms Sharp.Tensor.greedySelection_spec
#print axioms Sharp.Tensor.actual_factored_greedy_simulation
