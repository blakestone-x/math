import TemplateNetwork
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
def capColor {G : SimpleGraph V} {L : SimpleGraph W} {x : W} {k : ℕ}
    (d : L.Coloring (Fin k)) : NetworkVertex G x → Fin k
  | Sum.inl _ => d x
  | Sum.inr (_,w) => d w
theorem capColor_copy {G : SimpleGraph V} {L : SimpleGraph W} {x : W} {k : ℕ}
    (d : L.Coloring (Fin k)) (e : DirectedEdge G) (w : W) :
    capColor d (copyVertex G x e w)=d w := by
  by_cases hw:w=x
  · subst w; simp [copyVertex_x,capColor]
  · simp [copyVertex_ne G x e w hw,capColor]
theorem network_color_cap {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : L.Adj x y) {k : ℕ}
    (hL:L.Colorable k) : (terminalGraph G L x y hxy.ne).Colorable k := by
  obtain ⟨d⟩ := hL
  refine ⟨Coloring.mk (capColor d) ?_⟩
  intro u v hu
  rcases hu with ⟨e,a,b,hab,rfl,rfl⟩|⟨e,he⟩
  · rw [capColor_copy,capColor_copy]
    exact d.valid hab.1
  · rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · rw [capColor_copy]; exact (d.valid hxy).symm
    · rw [capColor_copy]; exact d.valid hxy

theorem template_color_cap {L : SimpleGraph W} {x y : W} {k : ℕ}
    (_hxy : L.Adj x y) (hD:(removedEdge L x y).Colorable k) : L.Colorable (k+1) := by
  obtain ⟨d⟩ := hD
  let c : W→Fin (k+1) := fun w=>if w=x then ⟨k,by omega⟩ else (d w).castSucc
  refine ⟨Coloring.mk c ?_⟩
  intro u v huv
  by_cases hu:u=x <;> by_cases hv:v=x
  · exact False.elim (huv.ne (hu.trans hv.symm))
  · intro h
    have H := congrArg Fin.val h
    simp [c,hu,hv] at H
    omega
  · intro h
    have H := congrArg Fin.val h
    simp [c,hu,hv] at H
    omega
  · intro h
    have Hd : (removedEdge L x y).Adj u v := ⟨huv,by tauto⟩
    exact d.valid Hd (by simpa [c,hu,hv] using h)
theorem network_color_exact_and_cap {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : L.Adj x y) {k : ℕ}
    (hL:¬L.Colorable k) (hD:(removedEdge L x y).Colorable k) :
    ((terminalGraph G L x y hxy.ne).Colorable k ↔ G.Colorable k) ∧
    (terminalGraph G L x y hxy.ne).Colorable (k+1) :=
  ⟨network_color_iff hxy.ne hL hD,network_color_cap hxy (template_color_cap hxy hD)⟩
end
end H67

#print axioms H67.capColor
#print axioms H67.capColor_copy
#print axioms H67.network_color_cap
#print axioms H67.template_color_cap
#print axioms H67.network_color_exact_and_cap
