import Mathlib.Combinatorics.SimpleGraph.Coloring.VertexColoring
import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Data.List.Pairwise
import Mathlib.Data.List.Cycle
import Mathlib.Data.List.Sort
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace H67
open SimpleGraph
noncomputable section
variable {V : Type*}
def ClosedChain (G : SimpleGraph V) (xs : List V) : Prop :=
  xs.IsChain G.Adj ∧ ∃ a b, xs.head?=some a ∧ xs.getLast?=some b ∧ G.Adj a b
def SimpleCycle (G : SimpleGraph V) (xs : List V) : Prop :=
  3≤xs.length ∧ xs.Nodup ∧ ClosedChain G xs
def MonotoneCycle (G : SimpleGraph V) (rank : V ↪ ℕ) (xs : List V) : Prop :=
  xs.Pairwise (fun a b => rank a < rank b) ∧ ClosedChain G xs
def AltLE (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ rank : V ↪ ℕ,∀ xs, MonotoneCycle G rank xs → xs.length≤k
def HighGirth (G : SimpleGraph V) (g : ℕ) : Prop :=
  ∀ xs,SimpleCycle G xs → g≤xs.length
theorem monotone_nodup {G : SimpleGraph V} {r : V↪ℕ} {xs : List V}
    (h : MonotoneCycle G r xs) : xs.Nodup :=
by
  show xs.Pairwise (· ≠ ·)
  apply h.1.imp
  intro a b hab he
  subst b
  exact (lt_irrefl _) hab
theorem monotone_simple {G : SimpleGraph V} {r : V↪ℕ} {xs : List V}
    (h : MonotoneCycle G r xs) (hlen : 3≤xs.length) : SimpleCycle G xs :=
  ⟨hlen,monotone_nodup h,h.2⟩
theorem alt_edge_lower {G : SimpleGraph V} {k : ℕ} {u v : V}
    (he : G.Adj u v) (h : AltLE G k) : 2≤k := by
  obtain ⟨r,hr⟩ := h
  have hn : r u≠r v := fun h => he.ne (r.injective h)
  rcases lt_or_gt_of_ne hn with hlt|hgt
  · exact hr [u,v] ⟨by simpa using hlt,by simp [ClosedChain,he]⟩
  · exact hr [v,u] ⟨by simpa using hgt,by simp [ClosedChain,he.symm]⟩
theorem color_rank_lt {n : ℕ} [Fintype V] (c : V → Fin n) (e : V ↪ Fin (Fintype.card V)) {u v : V} :
    (c u).val * Fintype.card V + (e u).val < (c v).val * Fintype.card V + (e v).val →
    (c u).val≤(c v).val := by
  intro h
  by_contra hn
  have hh:(c v).val+1≤(c u).val := by omega
  have H := Nat.mul_le_mul_right (Fintype.card V) hh
  simp only [Nat.add_mul,one_mul] at H
  omega
def colorRank [Fintype V] {n : ℕ} (c : V → Fin n) : V ↪ ℕ := by
  let e := (Fintype.equivFin V).toEmbedding
  refine ⟨fun v => (c v).val*Fintype.card V+(e v).val,?_⟩
  intro u v h
  change (c u).val*Fintype.card V+(e u).val=(c v).val*Fintype.card V+(e v).val at h
  have h1 : (c u).val=(c v).val := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt|hgt
    · have H := Nat.mul_le_mul_right (Fintype.card V) (show (c u).val+1≤(c v).val by omega)
      simp only [Nat.add_mul,one_mul] at H
      have := (e u).isLt
      omega
    · have H := Nat.mul_le_mul_right (Fintype.card V) (show (c v).val+1≤(c u).val by omega)
      simp only [Nat.add_mul,one_mul] at H
      have := (e v).isLt
      omega
  apply e.injective
  apply Fin.ext
  rw [h1] at h
  omega
theorem colorRank_lt_color [Fintype V] {n : ℕ} {G : SimpleGraph V} (c : G.Coloring (Fin n))
    {u v : V} (he : G.Adj u v) (hr : colorRank c u < colorRank c v) : (c u).val<(c v).val := by
  change (c u).val*Fintype.card V+((Fintype.equivFin V) u).val < (c v).val*Fintype.card V+((Fintype.equivFin V) v).val at hr
  have H : (c u).val≤(c v).val := color_rank_lt c (Fintype.equivFin V).toEmbedding hr
  exact lt_of_le_of_ne H (fun eq => c.valid he (Fin.ext eq))
theorem colorable_altLE [Fintype V] {G : SimpleGraph V} {k : ℕ}
    (h : G.Colorable k) : AltLE G k := by
  obtain ⟨c⟩ := h
  refine ⟨colorRank c,?_⟩
  intro xs hs
  have hc : xs.IsChain (fun a b => (c a).val<(c b).val) := by
    have hchain := hs.1.isChain
    rw [List.isChain_iff_getElem] at hchain ⊢
    have ha := hs.2.1
    rw [List.isChain_iff_getElem] at ha
    intro i hi
    exact colorRank_lt_color c (ha i hi) (hchain i hi)
  have hp : xs.Pairwise (fun a b => (c a).val < (c b).val) := hc.pairwise
  have hn : (xs.map c).Nodup := by
    show (xs.map c).Pairwise (· ≠ ·)
    rw [List.pairwise_map]
    exact hp.imp (fun h eq => (ne_of_lt h) (congrArg Fin.val eq))
  simpa using hn.length_le_card
theorem highgirth_alt_two [Fintype V] {G : SimpleGraph V} {k g : ℕ}
    (hc : G.Colorable k) (hg : HighGirth G g) (hkg : k<g) : AltLE G 2 := by
  obtain ⟨r,hr⟩ := colorable_altLE hc
  refine ⟨r,?_⟩
  intro xs hxs
  by_contra hn
  exact (Nat.not_lt_of_ge (hg xs (monotone_simple hxs (by omega)))) (lt_of_le_of_lt (hr xs hxs) hkg)
end
end H67

#print axioms H67.ClosedChain
#print axioms H67.SimpleCycle
#print axioms H67.MonotoneCycle
#print axioms H67.AltLE
#print axioms H67.HighGirth
#print axioms H67.monotone_nodup
#print axioms H67.monotone_simple
#print axioms H67.alt_edge_lower
#print axioms H67.color_rank_lt
#print axioms H67.colorRank
#print axioms H67.colorRank_lt_color
#print axioms H67.colorable_altLE
#print axioms H67.highgirth_alt_two
