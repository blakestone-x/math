import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Tactic

open Finset
namespace PrescribedParity

variable {V : Type*} [DecidableEq V]

/-- A perfect matching covering exactly the indicated vertex set, by disjoint edges. -/
inductive Perfect (G : SimpleGraph V) : Finset V → Prop
  | empty : Perfect G ∅
  | add {s : Finset V} {a b : V} :
      a ∉ s → b ∉ s → G.Adj a b → Perfect G s →
      Perfect G (insert a (insert b s))

theorem perfect_even {G : SimpleGraph V} {s : Finset V} (h : Perfect G s) :
    s.card % 2 = 0 := by
  induction h with
  | empty => simp
  | @add s a b ha hb hab h ih =>
    rw [card_insert_of_notMem (by simp [ha, hab.ne]), card_insert_of_notMem hb]
    omega

theorem perfect_pair_iff (G : SimpleGraph V) {a b : V} (hab : a ≠ b) :
    Perfect G {a,b} ↔ G.Adj a b := by
  constructor
  · intro h
    generalize he : ({a,b} : Finset V) = s at h
    cases h with
    | empty => simp at he
    | @add t x y hx hy hxy ht =>
      have hcard : (insert x (insert y t)).card = 2 := by
        rw [← he]; simp [hab]
      have hx' : x ∉ insert y t := by simp [hx, hxy.ne]
      rw [card_insert_of_notMem hx', card_insert_of_notMem hy] at hcard
      have ht0 : t = ∅ := card_eq_zero.mp (by omega)
      subst t
      have hxa : x = a ∨ x = b := by
        have : x ∈ ({a,b} : Finset V) := by rw [he]; simp
        simpa using this
      have hya : y = a ∨ y = b := by
        have : y ∈ ({a,b} : Finset V) := by rw [he]; simp
        simpa using this
      rcases hxa with rfl|rfl <;> rcases hya with rfl|rfl
      · exact False.elim (hxy.ne rfl)
      · exact hxy
      · exact hxy.symm
      · exact False.elim (hxy.ne rfl)
  · intro h
    exact Perfect.add (by simp) (by simp) h Perfect.empty

/-- At most one missing neighbor per vertex. -/
def MissingMatching (G : SimpleGraph V) : Prop :=
  ∀ a b c, a ≠ b → a ≠ c → ¬ G.Adj a b → ¬ G.Adj a c → b = c

omit [DecidableEq V] in
theorem cross_of_missing {G : SimpleGraph V} (h : MissingMatching G)
    {a b c : V} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hn : ¬ G.Adj a b) : G.Adj a c := by
  by_contra hnc
  exact hbc (h a b c hab hac hn hnc)

theorem perfect_four_swap {G : SimpleGraph V} (h : MissingMatching G)
    {t : Finset V} {a b x y : V}
    (hat : a ∉ t) (hbt : b ∉ t) (hxt : x ∉ t) (hyt : y ∉ t)
    (hab : a ≠ b) (hxy : x ≠ y) (hax : a ≠ x) (hay : a ≠ y)
    (hbx : b ≠ x) (hby : b ≠ y)
    (hn : ¬ G.Adj a b ∨ ¬ G.Adj x y) (ht : Perfect G t) :
    Perfect G (insert a (insert b (insert x (insert y t)))) := by
  have h₁ : G.Adj a x := by
    rcases hn with hno|hno
    · exact cross_of_missing h hab hax hbx hno
    · exact (cross_of_missing h hxy hax.symm hay.symm hno).symm
  have h₂ : G.Adj b y := by
    rcases hn with hno|hno
    · exact cross_of_missing h hab.symm hby hay (fun e => hno e.symm)
    · exact (cross_of_missing h hxy.symm hby.symm hbx.symm (fun e => hno e.symm)).symm
  have hpm := Perfect.add (G := G) (s := insert b (insert y t)) (a := a) (b := x)
    (by simp [hab, hay, hat]) (by simp [hbx.symm, hxy, hxt]) h₁
    (Perfect.add hbt hyt h₂ ht)
  convert hpm using 1
  ext z
  simp
  tauto

theorem perfect_large {G : SimpleGraph V} (h : MissingMatching G)
    (s : Finset V) (heven : s.card % 2 = 0) (hlarge : 4 ≤ s.card) :
    Perfect G s := by
  revert heven hlarge
  refine Finset.strongInductionOn s ?_
  intro s ih heven hlarge
  ·
    obtain ⟨a, ha⟩ := card_pos.mp (by omega : 0 < s.card)
    have ha_card := card_erase_add_one ha
    obtain ⟨b, hb, c, hc, hbc⟩ := one_lt_card.mp (by omega : 1 < (s.erase a).card)
    have hba := (mem_erase.mp hb).1
    have hca := (mem_erase.mp hc).1
    have hadj : ∃ w ∈ s.erase a, G.Adj a w := by
      by_cases hab : G.Adj a b
      · exact ⟨b,hb,hab⟩
      · exact ⟨c,hc,cross_of_missing h hba.symm hca.symm hbc hab⟩
    obtain ⟨w, hw, haw⟩ := hadj
    let t := (s.erase a).erase w
    have htcard : t.card + 2 = s.card := by
      have hwcard := card_erase_add_one hw
      dsimp [t]
      omega
    have hat : a ∉ t := by simp [t]
    have hwt : w ∉ t := by simp [t]
    have hs : s = insert a (insert w t) := by
      dsimp [t]
      rw [insert_erase hw, insert_erase ha]
    have hts : t ⊂ s := by
      apply Finset.ssubset_of_subset_of_ssubset
      · exact erase_subset _ _
      · exact erase_ssubset ha
    by_cases hsmall : t.card = 2
    · obtain ⟨x,y,hxy,ht⟩ := card_eq_two.mp hsmall
      have hx : x ∈ t := by simp [ht]
      have hy : y ∈ t := by simp [ht]
      have hax : a ≠ x := fun e => hat (e.symm ▸ hx)
      have hay : a ≠ y := fun e => hat (e.symm ▸ hy)
      have hwx : w ≠ x := fun e => hwt (e.symm ▸ hx)
      have hwy : w ≠ y := fun e => hwt (e.symm ▸ hy)
      by_cases hadjxy : G.Adj x y
      · rw [hs]
        exact Perfect.add hat hwt haw (by rw [ht]; exact (perfect_pair_iff G hxy).2 hadjxy)
      · rw [hs, ht]
        have hp := perfect_four_swap h (t := ∅) (a := a) (b := w) (x := x) (y := y)
          (by simp) (by simp) (by simp) (by simp) haw.ne hxy hax hay hwx hwy (Or.inr hadjxy) Perfect.empty
        simpa using hp
    · have hpt : Perfect G t := ih t hts (by omega) (by omega)
      rw [hs]
      exact Perfect.add hat hwt haw hpt

theorem missingMatching_complement {H : SimpleGraph V} [Fintype V] [DecidableRel H.Adj]
    (hH : ∀ v, H.degree v ≤ 1) : MissingMatching Hᶜ := by
  intro a b c hab hac hb hc
  have h₁ : H.Adj a b := by
    by_contra hn
    exact hb ((H.compl_adj a b).2 ⟨hab,hn⟩)
  have h₂ : H.Adj a c := by
    by_contra hn
    exact hc ((H.compl_adj a c).2 ⟨hac,hn⟩)
  have hb' : b ∈ H.neighborFinset a := (H.mem_neighborFinset a b).mpr h₁
  have hc' : c ∈ H.neighborFinset a := (H.mem_neighborFinset a c).mpr h₂
  by_contra hne
  have := (one_lt_card.mpr ⟨b,hb',c,hc',hne⟩)
  rw [H.card_neighborFinset_eq_degree] at this
  exact (not_lt_of_ge (hH a)) this

section Finite
variable [Fintype V] (H : SimpleGraph V) [DecidableRel H.Adj]

def oddSet : Finset V := univ.filter (fun x => H.degree x % 2 = 1)

def mismatches (B : Finset V) : Finset V :=
  univ.filter (fun x => (x ∈ B) ≠ (x ∈ oddSet H))

omit [DecidableEq V] in
theorem oddSet_even : (oddSet H).card % 2 = 0 := by
  have h := H.even_card_odd_degree_vertices
  have he : oddSet H = univ.filter (fun x => Odd (H.degree x)) := by
    ext x
    simp [oddSet, Nat.odd_iff]
  rw [he]
  rcases h with ⟨k,hk⟩
  omega

omit [DecidableEq V] in
theorem oddSet_card_eq_twice_edges (hH : ∀ v, H.degree v ≤ 1) :
    (oddSet H).card = 2 * H.edgeFinset.card := by
  rw [← H.sum_degrees_eq_twice_card_edges]
  classical
  calc
    (oddSet H).card = ∑ x ∈ oddSet H, (1 : ℕ) := by simp
    _ = ∑ x : V, if H.degree x % 2 = 1 then 1 else 0 := by
      rw [oddSet, Finset.sum_filter]
    _ = ∑ x : V, H.degree x := by
      apply Finset.sum_congr rfl
      intro x _
      have hx := hH x
      split <;> omega

omit [DecidableEq V] in
theorem adj_mem_oddSet (hH : ∀ v, H.degree v ≤ 1) {a b : V}
    (hab : H.Adj a b) : b ∈ oddSet H := by
  have hp : 0 < H.degree b := by
    rw [← H.card_neighborFinset_eq_degree]
    exact card_pos.mpr ⟨a,(H.mem_neighborFinset b a).mpr hab.symm⟩
  have hb := hH b
  simp [oddSet]
  omega

theorem oddSet_pair_obstruction (hH : ∀ v, H.degree v ≤ 1)
    [DecidableRel Hᶜ.Adj] (hcard : (oddSet H).card = 2) :
    ¬ Perfect Hᶜ (oddSet H) := by
  obtain ⟨a,b,hab,he⟩ := card_eq_two.mp hcard
  have ha : a ∈ oddSet H := by simp [he]
  have ha' : H.degree a % 2 = 1 := by simpa [oddSet] using ha
  have hao : H.degree a = 1 := by have := hH a; omega
  obtain ⟨w, haw, _⟩ := ((SimpleGraph.degree_eq_one_iff_existsUnique_adj (G := H) (v := a)).mp hao)
  have hw := adj_mem_oddSet H hH haw
  rw [he] at hw
  have hwb : w = b := by
    simp only [mem_insert, mem_singleton] at hw
    exact hw.resolve_left haw.ne.symm
  subst w
  rw [he, perfect_pair_iff Hᶜ hab, H.compl_adj a b]
  exact fun h => h.2 haw

theorem exact_complete_prescription_obstruction (hH : ∀ v, H.degree v ≤ 1)
    [DecidableRel Hᶜ.Adj] :
    ¬ Perfect Hᶜ (oddSet H) ↔ H.edgeFinset.card = 1 := by
  have hcard := oddSet_card_eq_twice_edges H hH
  constructor
  · intro h
    by_contra hn
    by_cases hzero : H.edgeFinset.card = 0
    · have he : oddSet H = ∅ := card_eq_zero.mp (by omega)
      exact h (by rw [he]; exact Perfect.empty)
    · exact h (perfect_large (missingMatching_complement hH) _ (by omega) (by omega))
  · intro he
    exact oddSet_pair_obstruction H hH (by omega)

theorem mismatch_empty {B : Finset V} (hB : B = ∅) : mismatches H B = oddSet H := by
  subst B
  ext x
  simp [mismatches]

theorem mismatches_of_disjoint {B : Finset V} (hB : Disjoint B (oddSet H)) :
    mismatches H B = B ∪ oddSet H := by
  ext x
  simp only [mismatches, mem_filter, mem_univ, true_and, mem_union]
  have hn : ¬ (x ∈ B ∧ x ∈ oddSet H) := fun ⟨h₁,h₂⟩ =>
    (Finset.disjoint_left.mp hB h₁ h₂)
  tauto

theorem positive_disjoint_prescription_success {B : Finset V}
    (hH : ∀ v, H.degree v ≤ 1) [DecidableRel Hᶜ.Adj]
    (hB : B.card % 2 = 0) (hpositive : 0 < B.card)
    (hdis : Disjoint B (oddSet H)) : Perfect Hᶜ (mismatches H B) := by
  rw [mismatches_of_disjoint H hdis]
  have hcard := card_union_of_disjoint hdis
  have heven := oddSet_even H
  by_cases hl : 4 ≤ (B ∪ oddSet H).card
  · exact perfect_large (missingMatching_complement hH) _ (by omega) hl
  · have hb2 : B.card = 2 := by omega
    have ho0 : oddSet H = ∅ := card_eq_zero.mp (by omega)
    rw [ho0, union_empty]
    obtain ⟨a,b,hab,he⟩ := card_eq_two.mp hb2
    rw [he, perfect_pair_iff Hᶜ hab, H.compl_adj a b]
    refine ⟨hab,?_⟩
    intro hd
    have hh := adj_mem_oddSet H hH hd
    rw [ho0] at hh
    exact notMem_empty _ hh

/-- Complete-graph mismatch vertices and actual graph mismatch vertices. -/
def baseline (φ : V → ℕ) : Finset V :=
  univ.filter (fun x => (Fintype.card V - 1) % 2 ≠ φ x % 2)

def actualMismatch (G : SimpleGraph V) [DecidableRel G.Adj] (φ : V → ℕ) : Finset V :=
  univ.filter (fun x => G.degree x % 2 ≠ φ x % 2)

theorem actual_mismatch_complement [DecidableRel Hᶜ.Adj] (φ : V → ℕ) :
    actualMismatch Hᶜ φ = mismatches H (baseline φ) := by
  ext x
  simp only [actualMismatch, mismatches, baseline, oddSet, mem_filter, mem_univ, true_and]
  rw [H.degree_compl]
  have hx := H.degree_lt_card_verts x
  have hn : Fintype.card V - 1 =
      (Fintype.card V - 1 - H.degree x) + H.degree x := by omega
  have parity_xor (a b c : ℕ) :
      (a % 2 ≠ c % 2) ↔ (((a+b) % 2 ≠ c % 2) ≠ (b % 2 = 1)) := by
    rw [Nat.add_mod a b 2]
    have ha : a % 2 = 0 ∨ a % 2 = 1 := by omega
    have hb : b % 2 = 0 ∨ b % 2 = 1 := by omega
    have hc : c % 2 = 0 ∨ c % 2 = 1 := by omega
    rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> simp [ha,hb,hc]
  have hp := parity_xor (Fintype.card V - 1 - H.degree x) (H.degree x) (φ x)
  rw [← hn] at hp
  exact hp

theorem complete_degree_prescription [DecidableRel Hᶜ.Adj]
    (hH : ∀ v, H.degree v ≤ 1) :
    ¬ Perfect Hᶜ (actualMismatch Hᶜ (fun _ => Fintype.card V - 1)) ↔
    H.edgeFinset.card = 1 := by
  rw [actual_mismatch_complement H]
  have hb : baseline (fun _ : V => Fintype.card V - 1) = ∅ := by
    ext x
    simp [baseline]
  rw [mismatch_empty H hb]
  exact exact_complete_prescription_obstruction H hH

theorem actual_positive_disjoint_success [DecidableRel Hᶜ.Adj] (φ : V → ℕ)
    (hH : ∀ v, H.degree v ≤ 1)
    (heven : (baseline φ).card % 2 = 0)
    (hpositive : 0 < (baseline φ).card)
    (hdis : Disjoint (baseline φ) (oddSet H)) :
    Perfect Hᶜ (actualMismatch Hᶜ φ) := by
  rw [actual_mismatch_complement H]
  exact positive_disjoint_prescription_success H hH heven hpositive hdis

theorem odd_order_odd_degree_obstruction [DecidableRel Hᶜ.Adj]
    (hH : ∀ v, H.degree v ≤ 1) (hn : Fintype.card V % 2 = 1) :
    ¬ Perfect Hᶜ (oddSet Hᶜ) ↔ H.edgeFinset.card = 1 := by
  have he : oddSet Hᶜ = actualMismatch Hᶜ (fun _ => Fintype.card V - 1) := by
    ext x
    simp only [oddSet, actualMismatch, mem_filter, mem_univ, true_and]
    omega
  rw [he]
  exact complete_degree_prescription H hH

omit [DecidableEq V] in
theorem baseline_even_of_even_targets (φ : V → ℕ)
    (heven : (univ.filter (fun x => φ x % 2 = 1)).card % 2 = 0) :
    (baseline φ).card % 2 = 0 := by
  by_cases hz : (Fintype.card V - 1) % 2 = 0
  · have he : baseline φ = univ.filter (fun x => φ x % 2 = 1) := by
      ext x
      simp only [baseline, mem_filter, mem_univ, true_and, hz]
      omega
    rw [he]
    exact heven
  · have ho : (Fintype.card V - 1) % 2 = 1 := by omega
    have hn : Fintype.card V % 2 = 0 := by omega
    have he : baseline φ = univ.filter (fun x => ¬ φ x % 2 = 1) := by
      ext x
      simp [baseline, ho, ne_comm]
    rw [he]
    have hc := card_filter_add_card_filter_not (s := (univ : Finset V)) (fun x => φ x % 2 = 1)
    rw [card_univ] at hc
    omega

theorem near_complete_positive_prescription [DecidableRel Hᶜ.Adj] (φ : V → ℕ)
    (hH : ∀ v, H.degree v ≤ 1)
    (heven : (univ.filter (fun x => φ x % 2 = 1)).card % 2 = 0)
    (hpositive : 0 < (baseline φ).card)
    (hdis : Disjoint (baseline φ) (oddSet H)) :
    Perfect Hᶜ (actualMismatch Hᶜ φ) :=
  actual_positive_disjoint_success H φ hH (baseline_even_of_even_targets φ heven) hpositive hdis

end Finite
end PrescribedParity

#print axioms PrescribedParity.perfect_even
#print axioms PrescribedParity.perfect_pair_iff
#print axioms PrescribedParity.cross_of_missing
#print axioms PrescribedParity.perfect_four_swap
#print axioms PrescribedParity.perfect_large
#print axioms PrescribedParity.missingMatching_complement
#print axioms PrescribedParity.oddSet_even
#print axioms PrescribedParity.oddSet_card_eq_twice_edges
#print axioms PrescribedParity.adj_mem_oddSet
#print axioms PrescribedParity.oddSet_pair_obstruction
#print axioms PrescribedParity.exact_complete_prescription_obstruction
#print axioms PrescribedParity.mismatch_empty
#print axioms PrescribedParity.mismatches_of_disjoint
#print axioms PrescribedParity.positive_disjoint_prescription_success
#print axioms PrescribedParity.actual_mismatch_complement
#print axioms PrescribedParity.complete_degree_prescription
#print axioms PrescribedParity.actual_positive_disjoint_success
#print axioms PrescribedParity.odd_order_odd_degree_obstruction
#print axioms PrescribedParity.baseline_even_of_even_targets
#print axioms PrescribedParity.near_complete_positive_prescription
