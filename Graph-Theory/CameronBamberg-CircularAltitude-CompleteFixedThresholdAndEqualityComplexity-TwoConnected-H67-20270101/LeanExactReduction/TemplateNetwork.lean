import OrderCore
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
def removedEdge (L : SimpleGraph W) (x y : W) : SimpleGraph W where
  Adj a b := L.Adj a b ∧ ¬(a=x ∧ b=y ∨ a=y ∧ b=x)
  symm := by intro a b h; exact ⟨h.1.symm,fun H=>h.2 (by tauto)⟩
  loopless := ⟨by intro a h; exact h.1.ne rfl⟩

theorem removedEdge_le (L : SimpleGraph W) (x y : W) : removedEdge L x y ≤ L :=
  fun _ _ h=>h.1
theorem forced_equal {L : SimpleGraph W} {x y : W} {k : ℕ} (hL : ¬L.Colorable k)
    (C : (removedEdge L x y).Coloring (Fin k)) : C x=C y := by
  by_contra hn
  apply hL
  refine ⟨Coloring.mk C ?_⟩
  intro a b hab heq
  by_cases H:a=x ∧ b=y ∨ a=y ∧ b=x
  · rcases H with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact hn heq
    · exact hn heq.symm
  · exact C.valid ⟨hab,H⟩ heq

def DirectedEdge (G : SimpleGraph V) := {p:V × V // G.Adj p.1 p.2}
def NetworkVertex (G : SimpleGraph V) (x : W) := V ⊕ (DirectedEdge G × {w : W // w≠x})
def copyVertex (G : SimpleGraph V) (x : W) (e : DirectedEdge G) (w : W) : NetworkVertex G x :=
  if hw:w=x then Sum.inl e.val.1 else Sum.inr (e,⟨w,hw⟩)

theorem copyVertex_x (G : SimpleGraph V) (x : W) (e : DirectedEdge G) :
    copyVertex G x e x=Sum.inl e.val.1 := by simp [copyVertex]
theorem copyVertex_ne (G : SimpleGraph V) (x : W) (e : DirectedEdge G) (w : W) (hw : w≠x) :
    copyVertex G x e w=Sum.inr (e,⟨w,hw⟩) := by simp [copyVertex,hw]
theorem copyVertex_injective (G : SimpleGraph V) (x : W) (e : DirectedEdge G) :
    Function.Injective (copyVertex G x e) := by
  intro a b h
  by_cases ha:a=x <;> by_cases hb:b=x
  · exact ha.trans hb.symm
  · simp [copyVertex,ha,hb] at h
  · simp [copyVertex,ha,hb] at h
  · simp [copyVertex,ha,hb] at h
    exact congrArg (fun p : DirectedEdge G × {w : W // w≠x} => p.2.val) (Sum.inr.inj h)

def terminalGraph (G : SimpleGraph V) (L : SimpleGraph W) (x y : W) (hxy : x≠y) : SimpleGraph (NetworkVertex G x) where
  Adj u v :=
    (∃ (e : DirectedEdge G) (a b : W), (removedEdge L x y).Adj a b ∧ u=copyVertex G x e a ∧ v=copyVertex G x e b) ∨
    (∃ e : DirectedEdge G, (u=copyVertex G x e y ∧ v=Sum.inl e.val.2) ∨ (v=copyVertex G x e y ∧ u=Sum.inl e.val.2))
  symm := by
    intro u v h
    rcases h with ⟨e,a,b,hab,hu,hv⟩|⟨e,h⟩
    · exact Or.inl ⟨e,b,a,hab.symm,hv,hu⟩
    · exact Or.inr ⟨e,h.symm⟩
  loopless := ⟨by
    intro u h
    rcases h with ⟨e,a,b,hab,hu,hv⟩|⟨e,h⟩
    · exact hab.ne (copyVertex_injective G x e (hu.symm.trans hv))
    · rcases h with ⟨h1,h2⟩|⟨h1,h2⟩ <;> rw [copyVertex_ne G x e y hxy.symm] at h1 <;> simp [h1] at h2⟩

theorem copy_adj {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy : x≠y}
    (e : DirectedEdge G) {a b : W} (h : (removedEdge L x y).Adj a b) :
    (terminalGraph G L x y hxy).Adj (copyVertex G x e a) (copyVertex G x e b) := Or.inl ⟨e,a,b,h,rfl,rfl⟩
theorem terminal_adj {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy : x≠y}
    (e : DirectedEdge G) :
    (terminalGraph G L x y hxy).Adj (copyVertex G x e y) (Sum.inl e.val.2) := Or.inr ⟨e,Or.inl ⟨rfl,rfl⟩⟩

theorem network_color_restrict {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : x≠y) {k : ℕ}
    (hL:¬L.Colorable k) (h : (terminalGraph G L x y hxy).Colorable k) : G.Colorable k := by
  obtain ⟨c⟩ := h
  refine ⟨Coloring.mk (fun v=>c (Sum.inl v)) ?_⟩
  intro u v huv
  let e : DirectedEdge G := ⟨(u,v),huv⟩
  let d : (removedEdge L x y).Coloring (Fin k) :=
    Coloring.mk (fun w=>c (copyVertex G x e w)) (fun h=>c.valid (copy_adj e h))
  have hx := forced_equal hL d
  change c (copyVertex G x e x)=c (copyVertex G x e y) at hx
  rw [copyVertex_x] at hx
  exact fun heq => c.valid (terminal_adj e) (hx.symm.trans heq)

def extensionColor {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {k : ℕ}
    (c : V→Fin k) (d : (removedEdge L x y).Coloring (Fin k)) : NetworkVertex G x → Fin k
  | Sum.inl v => c v
  | Sum.inr (e,w) => Equiv.swap (d x) (c e.val.1) (d w)

theorem extensionColor_copy {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {k : ℕ}
    (c : V→Fin k) (d : (removedEdge L x y).Coloring (Fin k)) (e : DirectedEdge G) (w : W) :
    extensionColor c d (copyVertex G x e w)=Equiv.swap (d x) (c e.val.1) (d w) := by
  by_cases hw:w=x
  · subst w
    simp [copyVertex_x,extensionColor]
  · simp [copyVertex_ne G x e w hw,extensionColor]

theorem network_color_extend {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : x≠y) {k : ℕ}
    (hL:¬L.Colorable k) (hD:(removedEdge L x y).Colorable k) (h : G.Colorable k) :
    (terminalGraph G L x y hxy).Colorable k := by
  obtain ⟨c⟩ := h
  obtain ⟨d⟩ := hD
  have hsame := forced_equal hL d
  refine ⟨Coloring.mk (extensionColor c d) ?_⟩
  intro u v hu
  rcases hu with ⟨e,a,b,hab,rfl,rfl⟩|⟨e,he⟩
  · rw [extensionColor_copy,extensionColor_copy]
    exact fun heq=>d.valid hab ((Equiv.swap (d x) (c e.val.1)).injective heq)
  · rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · rw [extensionColor_copy,← hsame]
      simpa [extensionColor] using c.valid e.property
    · rw [extensionColor_copy,← hsame]
      simpa [extensionColor] using (c.valid e.property).symm
theorem network_color_iff {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : x≠y) {k : ℕ}
    (hL:¬L.Colorable k) (hD:(removedEdge L x y).Colorable k) :
    (terminalGraph G L x y hxy).Colorable k ↔ G.Colorable k :=
  ⟨network_color_restrict hxy hL,network_color_extend hxy hL hD⟩
end
end H67

#print axioms H67.removedEdge
#print axioms H67.removedEdge_le
#print axioms H67.forced_equal
#print axioms H67.DirectedEdge
#print axioms H67.NetworkVertex
#print axioms H67.copyVertex
#print axioms H67.copyVertex_x
#print axioms H67.copyVertex_ne
#print axioms H67.copyVertex_injective
#print axioms H67.terminalGraph
#print axioms H67.copy_adj
#print axioms H67.terminal_adj
#print axioms H67.network_color_restrict
#print axioms H67.extensionColor
#print axioms H67.extensionColor_copy
#print axioms H67.network_color_extend
#print axioms H67.network_color_iff
