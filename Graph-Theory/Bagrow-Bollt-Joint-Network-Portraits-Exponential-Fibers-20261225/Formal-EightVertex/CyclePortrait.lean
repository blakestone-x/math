import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

namespace CyclePortrait

abbrev V := Fin 8

def cycle8 (v w : V) : Prop :=
  (v.val + 1) % 8 = w.val ∨ (w.val + 1) % 8 = v.val

def twoCycles (v w : V) : Prop :=
  v.val / 4 = w.val / 4 ∧
    ((v.val + 1) % 4 = w.val % 4 ∨ (w.val + 1) % 4 = v.val % 4)

instance : DecidableRel cycle8 := fun v w => by unfold cycle8; infer_instance
instance : DecidableRel twoCycles := fun v w => by unfold twoCycles; infer_instance

def hR : SimpleGraph V where
  Adj := cycle8
  symm := by intro v w; unfold cycle8; tauto
  loopless := ⟨by decide⟩

def hS : SimpleGraph V where
  Adj := twoCycles
  symm := by intro v w; unfold twoCycles; aesop
  loopless := ⟨by decide⟩

instance : DecidableRel hR.Adj := fun v w => by unfold hR cycle8; infer_instance
instance : DecidableRel hS.Adj := fun v w => by unfold hS twoCycles; infer_instance

def R : SimpleGraph V := hRᶜ
def S : SimpleGraph V := hSᶜ

instance : DecidableRel R.Adj := fun v w => by unfold R; infer_instance
instance : DecidableRel S.Adj := fun v w => by unfold S; infer_instance

def d2 (G : SimpleGraph V) [DecidableRel G.Adj] (v w : V) : Nat :=
  if v = w then 0 else if G.Adj v w then 1 else 2

theorem cycle_complement_two_step : ∀ v w : V, v ≠ w → ¬R.Adj v w →
    ∃ u : V, R.Adj v u ∧ R.Adj w u := by decide

theorem two_cycles_complement_two_step : ∀ v w : V, v ≠ w → ¬S.Adj v w →
    ∃ u : V, S.Adj v u ∧ S.Adj w u := by decide

theorem d2_edist (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v w : V, v ≠ w → ¬G.Adj v w →
      ∃ u : V, G.Adj v u ∧ G.Adj w u) (v w : V) :
    G.edist v w = (d2 G v w : ℕ∞) := by
  by_cases hv : v = w
  · subst w; simp [d2]
  by_cases ha : G.Adj v w
  · simp [d2, hv, ha, G.edist_eq_one_iff_adj.mpr ha]
  · rw [show d2 G v w = 2 by simp [d2, hv, ha]]
    norm_cast
    exact G.edist_eq_two_iff.mpr ⟨hv, ha, h v w hv ha⟩

theorem d2_dist (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v w : V, v ≠ w → ¬G.Adj v w →
      ∃ u : V, G.Adj v u ∧ G.Adj w u) (v w : V) :
    G.dist v w = d2 G v w := by
  unfold SimpleGraph.dist
  rw [d2_edist G h]
  simp

theorem graph_reachable (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v w : V, v ≠ w → ¬G.Adj v w →
      ∃ u : V, G.Adj v u ∧ G.Adj w u) (v w : V) :
    G.Reachable v w := by
  apply G.reachable_of_edist_ne_top
  rw [d2_edist G h]
  simp

def vertexShell (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) (k : Nat) : Nat :=
  (Finset.univ.filter fun w => d2 G v w = k).card

def edgeShell (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) (k : Nat) : Nat :=
  ((Finset.univ : Finset (V × V)).filter
    fun e => e.1 < e.2 ∧ G.Adj e.1 e.2 ∧ d2 G v e.1 + d2 G v e.2 = k).card

theorem vertexShell_actual (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v w : V, v ≠ w → ¬G.Adj v w →
      ∃ u : V, G.Adj v u ∧ G.Adj w u) (v : V) (k : Nat) :
    vertexShell G v k = (Finset.univ.filter fun w => G.dist v w = k).card := by
  simp [vertexShell, d2_dist G h]

theorem edgeShell_actual (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v w : V, v ≠ w → ¬G.Adj v w →
      ∃ u : V, G.Adj v u ∧ G.Adj w u) (v : V) (k : Nat) :
    edgeShell G v k = ((Finset.univ : Finset (V × V)).filter fun e =>
      e.1 < e.2 ∧ G.Adj e.1 e.2 ∧ G.dist v e.1 + G.dist v e.2 = k).card := by
  simp [edgeShell, d2_dist G h]

theorem vertices_cert : ∀ v : V,
    vertexShell R v 0 = 1 ∧ vertexShell R v 1 = 5 ∧ vertexShell R v 2 = 2 ∧
    vertexShell S v 0 = 1 ∧ vertexShell S v 1 = 5 ∧ vertexShell S v 2 = 2 := by decide

theorem edges_cert : ∀ v : V,
    edgeShell R v 0 = 0 ∧ edgeShell R v 1 = 5 ∧ edgeShell R v 2 = 6 ∧
    edgeShell R v 3 = 8 ∧ edgeShell R v 4 = 1 ∧
    edgeShell S v 0 = 0 ∧ edgeShell S v 1 = 5 ∧ edgeShell S v 2 = 6 ∧
    edgeShell S v 3 = 8 ∧ edgeShell S v 4 = 1 := by decide

theorem d2_le (G : SimpleGraph V) [DecidableRel G.Adj] (v w : V) :
    d2 G v w ≤ 2 := by unfold d2; split <;> (try split) <;> omega

theorem vertexShell_eq (v : V) (k : Nat) : vertexShell R v k = vertexShell S v k := by
  have h := vertices_cert v
  by_cases hk : k ≤ 2
  · interval_cases k <;> omega
  · have hzero (G : SimpleGraph V) [DecidableRel G.Adj] : vertexShell G v k = 0 := by
      unfold vertexShell
      apply Finset.card_eq_zero.mpr
      apply Finset.filter_eq_empty_iff.mpr
      intro w hw he
      have hh := d2_le G v w
      omega
    rw [hzero R, hzero S]

theorem edgeShell_eq (v : V) (k : Nat) : edgeShell R v k = edgeShell S v k := by
  have h := edges_cert v
  by_cases hk : k ≤ 4
  · interval_cases k <;> omega
  · have hzero (G : SimpleGraph V) [DecidableRel G.Adj] : edgeShell G v k = 0 := by
      unfold edgeShell
      apply Finset.card_eq_zero.mpr
      apply Finset.filter_eq_empty_iff.mpr
      intro e he hcon
      have h₁ := d2_le G v e.1
      have h₂ := d2_le G v e.2
      omega
    rw [hzero R, hzero S]

def vertexPortrait (G : SimpleGraph V) [DecidableRel G.Adj] (i k : Nat) : Nat :=
  (Finset.univ.filter fun v => vertexShell G v i = k).card

def edgePortrait (G : SimpleGraph V) [DecidableRel G.Adj] (i k : Nat) : Nat :=
  (Finset.univ.filter fun v => edgeShell G v i = k).card

theorem same_portraits (i k : Nat) :
    vertexPortrait R i k = vertexPortrait S i k ∧
    edgePortrait R i k = edgePortrait S i k := by
  constructor
  · unfold vertexPortrait
    congr 1
    ext v
    simp [vertexShell_eq]
  · unfold edgePortrait
    congr 1
    ext v
    simp [edgeShell_eq]


set_option maxHeartbeats 0 in
theorem cycle8_no_square : ∀ v w a b : V, v ≠ w → a ≠ b →
    hR.Adj v a → hR.Adj v b → hR.Adj w a → hR.Adj w b → False := by decide

theorem twoCycles_square : hS.Adj 0 1 ∧ hS.Adj 0 3 ∧ hS.Adj 2 1 ∧ hS.Adj 2 3 := by decide

theorem no_iso : ¬Nonempty (R ≃g S) := by
  rintro ⟨f⟩
  have ff : ∀ a b : V, hS.Adj a b → hR.Adj (f.symm a) (f.symm b) := by
    intro a b hab
    have ne : a ≠ b := hab.ne
    have ne' : f.symm a ≠ f.symm b := fun h => ne (f.symm.injective h)
    by_contra h
    have hr : R.Adj (f.symm a) (f.symm b) := ⟨ne', h⟩
    have hs : S.Adj a b := f.symm.map_rel_iff.mp hr
    exact hs.2 hab
  obtain ⟨h₁,h₂,h₃,h₄⟩ := twoCycles_square
  exact cycle8_no_square (f.symm 0) (f.symm 2) (f.symm 1) (f.symm 3)
    (fun h => (by decide : (0 : V) ≠ 2) (f.symm.injective h))
    (fun h => (by decide : (1 : V) ≠ 3) (f.symm.injective h))
    (ff 0 1 h₁) (ff 0 3 h₂) (ff 2 1 h₃) (ff 2 3 h₄)

theorem exact_portrait_collision :
    (∀ v w, R.edist v w = (d2 R v w : ℕ∞) ∧ S.edist v w = (d2 S v w : ℕ∞)) ∧
    (∀ i k, vertexPortrait R i k = vertexPortrait S i k ∧
      edgePortrait R i k = edgePortrait S i k) ∧ ¬Nonempty (R ≃g S) :=
  ⟨fun v w => ⟨d2_edist R cycle_complement_two_step v w, d2_edist S two_cycles_complement_two_step v w⟩,
    same_portraits, no_iso⟩

end CyclePortrait

#print axioms CyclePortrait.cycle_complement_two_step
#print axioms CyclePortrait.two_cycles_complement_two_step
#print axioms CyclePortrait.d2_edist
#print axioms CyclePortrait.d2_dist
#print axioms CyclePortrait.graph_reachable
#print axioms CyclePortrait.vertexShell_actual
#print axioms CyclePortrait.edgeShell_actual
#print axioms CyclePortrait.vertices_cert
#print axioms CyclePortrait.edges_cert
#print axioms CyclePortrait.d2_le
#print axioms CyclePortrait.vertexShell_eq
#print axioms CyclePortrait.edgeShell_eq
#print axioms CyclePortrait.same_portraits
#print axioms CyclePortrait.cycle8_no_square
#print axioms CyclePortrait.twoCycles_square
#print axioms CyclePortrait.no_iso
#print axioms CyclePortrait.exact_portrait_collision
