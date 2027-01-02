import GoodPaths
namespace GelLower
variable {V : Type*}

theorem four_cycle_alternates (G : V→V→Prop) (l : V→V→ℝ) (hg : Good G l)
    (hG : ∀ a b,G a b↔G b a) (hl : ∀ a b,l a b=l b a)
    (a b c d : V) (hab:a≠b) (hac:a≠c) (had:a≠d) (hbc:b≠c) (hbd:b≠d) (hcd:c≠d)
    (eab:G a b) (ebc:G b c) (ecd:G c d) (eda:G d a) :
    (l a b<l b c ∧ l b c>l c d ∧ l c d<l d a ∧ l d a>l a b) ∨
    (l a b>l b c ∧ l b c<l c d ∧ l c d>l d a ∧ l d a<l a b) := by
  have h1:=two_path_directions G l hg hG hl a b c d hab hac had hbc hbd hcd
    eab ebc ((hG _ _).mp eda) ((hG _ _).mp ecd)
  rw [hl a d,hl d c] at h1
  have h2:=two_path_directions G l hg hG hl b c d a hbc hbd hab.symm hcd hac.symm had.symm
    ebc ecd ((hG _ _).mp eab) ((hG _ _).mp eda)
  rw [hl b a,hl a d] at h2
  rcases h1 with ⟨h11,h12⟩|⟨h11,h12⟩ <;> rcases h2 with ⟨h21,h22⟩|⟨h21,h22⟩
  · exfalso; linarith
  · exact Or.inl ⟨h11,h21,h12,h22⟩
  · exact Or.inr ⟨h11,h21,h12,h22⟩
  · exfalso; linarith

theorem return_blocks_other (G : V→V→Prop) (l : V→V→ℝ) (hg : Good G l)
    (hG : ∀ a b,G a b↔G b a) (hl : ∀ a b,l a b=l b a)
    (u x v y : V) (hux:u≠x) (huv:u≠v) (huy:u≠y) (hxv:x≠v) (hxy:x≠y) (hvy:v≠y)
    (eux:G u x) (exv:G x v) (euy:G u y) (eyv:G y v)
    (p : List V) (hpx:p≠[x]) (hpy:p≠[y]) :
    ¬monotonePath G l (u::p++[v]) := by
  have hh:=two_path_directions G l hg hG hl u x v y hux huv huy hxv hxy hvy eux exv euy eyv
  intro hp
  rcases hh with ⟨h1,h2⟩|⟨h1,h2⟩
  · exact hpx (hg u v huv p [x] hp (by simp [monotonePath,labels,hux,huv,hxv,eux,exv,h1.le]))
  · exact hpy (hg u v huv p [y] hp (by simp [monotonePath,labels,huy,huv,hvy.symm,euy,eyv,h2.le]))

/-- Arithmetic form of the local J2 gadget: four-cycle alternation and the two
    core path obstructions in both directions force the three port labels. -/
theorem port_monotonic_arithmetic (A1 A2 P1 P2 B1 B2 Q : ℝ)
    (h1 : (A1<P1 ∧ P1>Q ∧ Q<A2 ∧ A2>A1) ∨ (A1>P1 ∧ P1<Q ∧ Q>A2 ∧ A2<A1))
    (h2 : (B1<Q ∧ Q>P2 ∧ P2<B2 ∧ B2>B1) ∨ (B1>Q ∧ Q<P2 ∧ P2>B2 ∧ B2<B1))
    (h3 : ¬(B1≤Q ∧ Q≤A2)) (h4 : ¬(A2≤Q ∧ Q≤B1))
    (h5 : ¬(B2≤P2 ∧ P2≤A2)) (h6 : ¬(A2≤P2 ∧ P2≤B2)) :
    (A1<A2 ∧ A2<P2) ∨ (A1>A2 ∧ A2>P2) := by
  rcases h1 with ⟨h11,h12,h13,h14⟩|⟨h11,h12,h13,h14⟩ <;>
    rcases h2 with ⟨h21,h22,h23,h24⟩|⟨h21,h22,h23,h24⟩
  · exact False.elim (h3 ⟨h21.le,h13.le⟩)
  · exact Or.inl ⟨h14,lt_of_not_ge (fun h=>h5 ⟨h23.le,h⟩)⟩
  · exact Or.inr ⟨h14,lt_of_not_ge (fun h=>h6 ⟨h,h23.le⟩)⟩
  · exact False.elim (h4 ⟨h13.le,h21.le⟩)

end GelLower

#print axioms GelLower.four_cycle_alternates
#print axioms GelLower.return_blocks_other
#print axioms GelLower.port_monotonic_arithmetic
