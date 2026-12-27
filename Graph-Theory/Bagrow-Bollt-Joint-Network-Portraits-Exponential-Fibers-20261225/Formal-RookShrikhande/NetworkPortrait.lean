import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

namespace NetworkPortrait
abbrev V := Fin 16

def row (v : V) : Nat := v.val / 4
def col (v : V) : Nat := v.val % 4

def rookAdj (v w : V) : Prop :=
  v ≠ w ∧ (row v = row w ∨ col v = col w)

def conn (a b : Nat) : Prop :=
  (a = 1 ∧ b = 0) ∨ (a = 3 ∧ b = 0) ∨
  (a = 0 ∧ b = 1) ∨ (a = 0 ∧ b = 3) ∨
  (a = 1 ∧ b = 1) ∨ (a = 3 ∧ b = 3)

def shrAdj (v w : V) : Prop :=
  conn ((row v + 4 - row w) % 4) ((col v + 4 - col w) % 4)

instance : DecidableRel rookAdj := fun v w => by unfold rookAdj; infer_instance
instance : DecidableRel shrAdj := fun v w => by unfold shrAdj conn; infer_instance

def R : SimpleGraph V where
  Adj := rookAdj
  symm := by intro v w; unfold rookAdj; tauto
  loopless := ⟨fun v h => h.1 rfl⟩

def S : SimpleGraph V where
  Adj := shrAdj
  symm := by
    have h : ∀ v w : V, shrAdj v w → shrAdj w v := by decide
    exact h
  loopless := by
    have h : ∀ v : V, ¬shrAdj v v := by decide
    exact ⟨h⟩

instance : DecidableRel R.Adj := inferInstanceAs (DecidableRel rookAdj)
instance : DecidableRel S.Adj := inferInstanceAs (DecidableRel shrAdj)

def d2 (G : SimpleGraph V) [DecidableRel G.Adj] (v w : V) : Nat :=
  if v = w then 0 else if G.Adj v w then 1 else 2

theorem rook_two_step : ∀ v w : V, v ≠ w → ¬R.Adj v w →
    ∃ u : V, R.Adj v u ∧ R.Adj w u := by decide

theorem shr_two_step : ∀ v w : V, v ≠ w → ¬S.Adj v w →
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
    vertexShell R v 0 = 1 ∧ vertexShell R v 1 = 6 ∧ vertexShell R v 2 = 9 ∧
    vertexShell S v 0 = 1 ∧ vertexShell S v 1 = 6 ∧ vertexShell S v 2 = 9 := by decide

theorem edges_cert : ∀ v : V,
    edgeShell R v 0 = 0 ∧ edgeShell R v 1 = 6 ∧ edgeShell R v 2 = 6 ∧
    edgeShell R v 3 = 18 ∧ edgeShell R v 4 = 18 ∧
    edgeShell S v 0 = 0 ∧ edgeShell S v 1 = 6 ∧ edgeShell S v 2 = 6 ∧
    edgeShell S v 3 = 18 ∧ edgeShell S v 4 = 18 := by decide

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

def shift (v w : V) : V :=
  ⟨((row w + 4 - row v) % 4)*4 + (col w + 4 - col v)%4, by omega⟩

theorem shift_origin : ∀ v : V, shift v v = 0 := by decide

set_option maxHeartbeats 0 in
theorem shift_preserves : ∀ v w u : V, S.Adj w u → S.Adj (shift v w) (shift v u) := by decide

set_option maxHeartbeats 0 in
theorem origin_triangle_free : ∀ a b c : V,
    S.Adj 0 a → S.Adj 0 b → S.Adj 0 c →
    S.Adj a b → S.Adj a c → S.Adj b c → False := by decide

theorem shr_no_four_clique (v a b c : V) :
    S.Adj v a → S.Adj v b → S.Adj v c →
    S.Adj a b → S.Adj a c → S.Adj b c → False := by
  intro h₁ h₂ h₃ h₄ h₅ h₆
  apply origin_triangle_free (shift v a) (shift v b) (shift v c)
  · simpa only [shift_origin v] using shift_preserves v v a h₁
  · simpa only [shift_origin v] using shift_preserves v v b h₂
  · simpa only [shift_origin v] using shift_preserves v v c h₃
  · exact shift_preserves v a b h₄
  · exact shift_preserves v a c h₅
  · exact shift_preserves v b c h₆

theorem rook_has_four_clique :
    R.Adj 0 1 ∧ R.Adj 0 2 ∧ R.Adj 0 3 ∧
    R.Adj 1 2 ∧ R.Adj 1 3 ∧ R.Adj 2 3 := by decide

theorem no_iso : ¬Nonempty (R ≃g S) := by
  rintro ⟨f⟩
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩ := rook_has_four_clique
  exact shr_no_four_clique (f 0) (f 1) (f 2) (f 3)
    (f.map_rel_iff.mpr h₁) (f.map_rel_iff.mpr h₂) (f.map_rel_iff.mpr h₃)
    (f.map_rel_iff.mpr h₄) (f.map_rel_iff.mpr h₅) (f.map_rel_iff.mpr h₆)

theorem exact_portrait_collision :
    (∀ v w, R.edist v w = (d2 R v w : ℕ∞) ∧ S.edist v w = (d2 S v w : ℕ∞)) ∧
    (∀ i k, vertexPortrait R i k = vertexPortrait S i k ∧
      edgePortrait R i k = edgePortrait S i k) ∧ ¬Nonempty (R ≃g S) :=
  ⟨fun v w => ⟨d2_edist R rook_two_step v w, d2_edist S shr_two_step v w⟩,
    same_portraits, no_iso⟩

end NetworkPortrait


#print axioms NetworkPortrait.rook_two_step
#print axioms NetworkPortrait.shr_two_step
#print axioms NetworkPortrait.d2_edist
#print axioms NetworkPortrait.d2_dist
#print axioms NetworkPortrait.graph_reachable
#print axioms NetworkPortrait.vertexShell_actual
#print axioms NetworkPortrait.edgeShell_actual
#print axioms NetworkPortrait.vertices_cert
#print axioms NetworkPortrait.edges_cert
#print axioms NetworkPortrait.d2_le
#print axioms NetworkPortrait.vertexShell_eq
#print axioms NetworkPortrait.edgeShell_eq
#print axioms NetworkPortrait.same_portraits
#print axioms NetworkPortrait.shift_origin
#print axioms NetworkPortrait.shift_preserves
#print axioms NetworkPortrait.origin_triangle_free
#print axioms NetworkPortrait.shr_no_four_clique
#print axioms NetworkPortrait.rook_has_four_clique
#print axioms NetworkPortrait.no_iso
#print axioms NetworkPortrait.exact_portrait_collision
