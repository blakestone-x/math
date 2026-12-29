import Mathlib.Tactic
import Mathlib.Data.Finset.Powerset
namespace ZhangTrade
set_option maxHeartbeats 1000000
def z : Fin 6 := 0
def first : Finset (Fin 6) := {1,2,3}
def second : Finset (Fin 6) := {0,4,5}
def orig : Finset (Finset (Fin 6)) :=
  (Finset.univ.powersetCard 3).filter (fun s => z ∉ s)
def modified : Finset (Finset (Fin 6)) := insert second (orig.erase first)
def degree (F : Finset (Finset (Fin 6))) (v : Fin 6) : ℕ :=
  (F.filter (fun s => v ∈ s)).card
theorem orig_card : orig.card = 10 := by decide
theorem modified_card : modified.card = 10 := by decide
theorem orig_degrees : List.ofFn (degree orig) = [0,6,6,6,6,6] := by decide
theorem modified_degrees : List.ofFn (degree modified) = [1,5,5,5,7,7] := by decide
def accepted : Finset (Finset (Fin 6)) :=
  Finset.univ.powerset.filter (fun s => 4 ≤ s.card ∨ (s.card = 3 ∧ s ∉ modified))
def omitted : Finset (Finset (Fin 6)) :=
  Finset.univ.powerset.filter (fun s => s ∉ accepted)
def omittedAt (j : ℕ) : ℕ := (omitted.filter (fun s => s.card = j)).card
theorem triple_complement_exact : ∀ a : Finset (Fin 6), a.card = 3 →
    ((a ∈ modified) ↔ (Finset.univ \ a ∉ modified)) := by decide
theorem accepted_intersecting (a b : Finset (Fin 6)) (ha : a ∈ accepted) (hb : b ∈ accepted) : ¬ Disjoint a b := by
  have ha' : 4 ≤ a.card ∨ (a.card = 3 ∧ a ∉ modified) := (Finset.mem_filter.mp ha).2
  have hb' : 4 ≤ b.card ∨ (b.card = 3 ∧ b ∉ modified) := (Finset.mem_filter.mp hb).2
  intro hd
  have h := Finset.card_union_of_disjoint hd
  have h' : (a ∪ b).card ≤ 6 := by simpa using Finset.card_le_univ (a ∪ b)
  have ha3 : a.card = 3 := by omega
  have hb3 : b.card = 3 := by omega
  have han : a ∉ modified := by rcases ha' with h|h; omega; exact h.2
  have hbn : b ∉ modified := by rcases hb' with h|h; omega; exact h.2
  have hs : b ⊆ Finset.univ \ a := by
    intro x hx
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ x, fun hxa => Finset.disjoint_left.mp hd hxa hx⟩
  have he : b = Finset.univ \ a := Finset.eq_of_subset_of_card_le hs (by rw [Finset.card_sdiff_of_subset (Finset.subset_univ a)]; simp; omega)
  exact han ((triple_complement_exact a ha3).mpr (he ▸ hbn))
theorem modified_middle : ∀ a ∈ modified, a.card = 3 := by decide
theorem omitted_profile : List.ofFn (fun j : Fin 7 => omittedAt j.val) = [1,6,15,10,0,0,0] := by decide
theorem omitted_top_exact : omitted.filter (fun s => s.card = 3) = modified := by decide
theorem omitted_degree_two : ∀ v : Fin 6, degree (omitted.filter (fun s => s.card = 2)) v = 5 := by decide
def fiveOmitted : Finset (Finset (Fin 5)) := Finset.univ.powerset.filter (fun s => s.card ≤ 2)
theorem five_profile : List.ofFn (fun j : Fin 6 => (fiveOmitted.filter (fun s=>s.card=j.val)).card) = [1,5,10,0,0,0] := by decide
theorem five_top_deg : ∀ v : Fin 5, (fiveOmitted.filter (fun s => s.card = 2 ∧ v ∈ s)).card = 4 := by decide
theorem five_low_deg : ∀ v : Fin 5, (fiveOmitted.filter (fun s => s.card = 1 ∧ v ∈ s)).card = 1 := by decide
theorem five_accepted_intersecting (a b : Finset (Fin 5)) (ha : 3 ≤ a.card) (hb : 3 ≤ b.card) : ¬ Disjoint a b := by
  intro hd
  have h := Finset.card_union_of_disjoint hd
  have h' : (a ∪ b).card ≤ 5 := by simpa using Finset.card_le_univ (a ∪ b)
  omega
abbrev Trace := Finset (Fin 5) × Finset (Fin 5) × Finset (Fin 5) × Finset (Fin 5) × Finset (Fin 6)
def admissible (t : Trace) : Prop :=
  t.1 ∈ fiveOmitted ∧ t.2.1 ∈ fiveOmitted ∧ t.2.2.1 ∈ fiveOmitted ∧
  t.2.2.2.1 ∈ fiveOmitted ∧ t.2.2.2.2 ∈ omitted ∧
  t.1.card + t.2.1.card + t.2.2.1.card + t.2.2.2.1.card + t.2.2.2.2.card = 10
theorem omitted_card_le : ∀ a ∈ omitted, a.card ≤ 3 := by decide
theorem admissible_deficits (t : Trace) (ht : admissible t) :
  (t.1.card = 1 ∧ t.2.1.card = 2 ∧ t.2.2.1.card = 2 ∧ t.2.2.2.1.card = 2 ∧ t.2.2.2.2.card = 3) ∨
  (t.1.card = 2 ∧ t.2.1.card = 1 ∧ t.2.2.1.card = 2 ∧ t.2.2.2.1.card = 2 ∧ t.2.2.2.2.card = 3) ∨
  (t.1.card = 2 ∧ t.2.1.card = 2 ∧ t.2.2.1.card = 1 ∧ t.2.2.2.1.card = 2 ∧ t.2.2.2.2.card = 3) ∨
  (t.1.card = 2 ∧ t.2.1.card = 2 ∧ t.2.2.1.card = 2 ∧ t.2.2.2.1.card = 1 ∧ t.2.2.2.2.card = 3) ∨
  (t.1.card = 2 ∧ t.2.1.card = 2 ∧ t.2.2.1.card = 2 ∧ t.2.2.2.1.card = 2 ∧ t.2.2.2.2.card = 2) := by
  rcases ht with ⟨h1,h2,h3,h4,h5,hs⟩
  have h1' := (Finset.mem_filter.mp h1).2
  have h2' := (Finset.mem_filter.mp h2).2
  have h3' := (Finset.mem_filter.mp h3).2
  have h4' := (Finset.mem_filter.mp h4).2
  have h5' := omitted_card_le _ h5
  omega
def fiveAt (j : ℕ) := fiveOmitted.filter (fun s => s.card = j)
def sixAt (j : ℕ) := omitted.filter (fun s => s.card = j)
def deficitClass (a b c d e : ℕ) : Finset Trace :=
  (fiveAt a).product ((fiveAt b).product ((fiveAt c).product ((fiveAt d).product (sixAt e))))
theorem fiveCounts : (fiveAt 1).card = 5 ∧ (fiveAt 2).card = 10 := by decide
theorem sixCounts : (sixAt 2).card = 15 ∧ (sixAt 3).card = 10 := by decide
theorem deficits_card :
  (deficitClass 1 2 2 2 3).card = 50000 ∧
  (deficitClass 2 1 2 2 3).card = 50000 ∧
  (deficitClass 2 2 1 2 3).card = 50000 ∧
  (deficitClass 2 2 2 1 3).card = 50000 ∧
  (deficitClass 2 2 2 2 2).card = 150000 := by
  simp [deficitClass, Finset.card_product, fiveCounts.1, fiveCounts.2, sixCounts.1, sixCounts.2]
def omittedTuples : Finset Trace :=
  deficitClass 1 2 2 2 3 ∪ deficitClass 2 1 2 2 3 ∪ deficitClass 2 2 1 2 3 ∪
  deficitClass 2 2 2 1 3 ∪ deficitClass 2 2 2 2 2
theorem mem_deficitClass (t : Trace) (a b c d e : ℕ) :
  t ∈ deficitClass a b c d e ↔
   (t.1 ∈ fiveOmitted ∧ t.1.card = a) ∧ (t.2.1 ∈ fiveOmitted ∧ t.2.1.card = b) ∧
   (t.2.2.1 ∈ fiveOmitted ∧ t.2.2.1.card = c) ∧ (t.2.2.2.1 ∈ fiveOmitted ∧ t.2.2.2.1.card = d) ∧
   (t.2.2.2.2 ∈ omitted ∧ t.2.2.2.2.card = e) := by simp [deficitClass,fiveAt,sixAt]
theorem mem_omittedTuples (t : Trace) : t ∈ omittedTuples ↔ admissible t := by
  constructor
  · intro h
    simp only [omittedTuples, Finset.mem_union, mem_deficitClass] at h
    rcases h with (((h|h)|h)|h)|h <;>
      rcases h with ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩ <;>
      exact ⟨h1,h2,h3,h4,h5,by omega⟩
  · intro h
    have hs := admissible_deficits t h
    rcases h with ⟨h1,h2,h3,h4,h5,_⟩
    simp only [omittedTuples, Finset.mem_union, mem_deficitClass]
    rcases hs with h|h|h|h|h
    · rcases h with ⟨a,b,c,d,e⟩
      exact Or.inl (Or.inl (Or.inl (Or.inl ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩)))
    · rcases h with ⟨a,b,c,d,e⟩
      exact Or.inl (Or.inl (Or.inl (Or.inr ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩)))
    · rcases h with ⟨a,b,c,d,e⟩
      exact Or.inl (Or.inl (Or.inr ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩))
    · rcases h with ⟨a,b,c,d,e⟩
      exact Or.inl (Or.inr ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩)
    · rcases h with ⟨a,b,c,d,e⟩
      exact Or.inr ⟨⟨h1,a⟩,⟨h2,b⟩,⟨h3,c⟩,⟨h4,d⟩,⟨h5,e⟩⟩
theorem disjoint_classes (a b c d e a' b' c' d' e' : ℕ)
    (h : a ≠ a' ∨ b ≠ b' ∨ c ≠ c' ∨ d ≠ d' ∨ e ≠ e') :
    Disjoint (deficitClass a b c d e) (deficitClass a' b' c' d' e') := by
  apply Finset.disjoint_left.mpr
  intro t ht ht'
  rw [mem_deficitClass] at ht ht'
  rcases ht with ⟨⟨_,h1⟩,⟨_,h2⟩,⟨_,h3⟩,⟨_,h4⟩,⟨_,h5⟩⟩
  rcases ht' with ⟨⟨_,h1'⟩,⟨_,h2'⟩,⟨_,h3'⟩,⟨_,h4'⟩,⟨_,h5'⟩⟩
  omega
theorem omittedTuples_card : omittedTuples.card = 350000 := by
  unfold omittedTuples
  have h (a b c d e a' b' c' d' e' : ℕ)
      (hd : a ≠ a' ∨ b ≠ b' ∨ c ≠ c' ∨ d ≠ d' ∨ e ≠ e') :=
    disjoint_classes a b c d e a' b' c' d' e' hd
  have d1 : Disjoint (deficitClass 1 2 2 2 3) (deficitClass 2 1 2 2 3) := h _ _ _ _ _ _ _ _ _ _ (by omega)
  have d2 : Disjoint (deficitClass 1 2 2 2 3 ∪ deficitClass 2 1 2 2 3) (deficitClass 2 2 1 2 3) := by
    simp only [Finset.disjoint_union_left]
    exact ⟨h _ _ _ _ _ _ _ _ _ _ (by omega), h _ _ _ _ _ _ _ _ _ _ (by omega)⟩
  have d3 : Disjoint (deficitClass 1 2 2 2 3 ∪ deficitClass 2 1 2 2 3 ∪ deficitClass 2 2 1 2 3) (deficitClass 2 2 2 1 3) := by
    simp only [Finset.disjoint_union_left]
    exact ⟨⟨h _ _ _ _ _ _ _ _ _ _ (by omega), h _ _ _ _ _ _ _ _ _ _ (by omega)⟩, h _ _ _ _ _ _ _ _ _ _ (by omega)⟩
  have d4 : Disjoint (deficitClass 1 2 2 2 3 ∪ deficitClass 2 1 2 2 3 ∪ deficitClass 2 2 1 2 3 ∪ deficitClass 2 2 2 1 3) (deficitClass 2 2 2 2 2) := by
    simp only [Finset.disjoint_union_left]
    exact ⟨⟨⟨h _ _ _ _ _ _ _ _ _ _ (by omega), h _ _ _ _ _ _ _ _ _ _ (by omega)⟩, h _ _ _ _ _ _ _ _ _ _ (by omega)⟩, h _ _ _ _ _ _ _ _ _ _ (by omega)⟩
  rw [Finset.card_union_of_disjoint d4, Finset.card_union_of_disjoint d3, Finset.card_union_of_disjoint d2, Finset.card_union_of_disjoint d1]
  rcases deficits_card with ⟨h1,h2,h3,h4,h5⟩
  rw [h1,h2,h3,h4,h5]
end ZhangTrade

#print axioms ZhangTrade.orig_card
#print axioms ZhangTrade.modified_card
#print axioms ZhangTrade.orig_degrees
#print axioms ZhangTrade.modified_degrees
#print axioms ZhangTrade.triple_complement_exact
#print axioms ZhangTrade.accepted_intersecting
#print axioms ZhangTrade.modified_middle
#print axioms ZhangTrade.omitted_profile
#print axioms ZhangTrade.omitted_top_exact
#print axioms ZhangTrade.omitted_degree_two
#print axioms ZhangTrade.five_profile
#print axioms ZhangTrade.five_top_deg
#print axioms ZhangTrade.five_low_deg
#print axioms ZhangTrade.five_accepted_intersecting
#print axioms ZhangTrade.omitted_card_le
#print axioms ZhangTrade.admissible_deficits
#print axioms ZhangTrade.fiveCounts
#print axioms ZhangTrade.sixCounts
#print axioms ZhangTrade.deficits_card
#print axioms ZhangTrade.mem_deficitClass
#print axioms ZhangTrade.mem_omittedTuples
#print axioms ZhangTrade.disjoint_classes
#print axioms ZhangTrade.omittedTuples_card
