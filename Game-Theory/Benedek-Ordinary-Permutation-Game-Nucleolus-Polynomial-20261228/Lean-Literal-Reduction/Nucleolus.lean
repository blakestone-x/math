import GameValue
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Finset.Max

open scoped BigOperators
namespace FiniteGame
variable {I : Type*} [Fintype I] [DecidableEq I]
variable (v : Finset I → ℚ)

def efficient (y : I → ℚ) : Prop := (∑ i,y i) = v Finset.univ
def slack (y : I → ℚ) (S : Finset I) : ℚ := (∑ i ∈ S,y i)-v S

def proper : Finset (Finset I) :=
  Finset.univ.filter (fun S => S ≠ ∅ ∧ S ≠ Finset.univ)

theorem mem_proper (S : Finset I) : S ∈ proper ↔ S ≠ ∅ ∧ S ≠ Finset.univ := by
  simp [proper]

theorem singleton_proper (hI : 2 ≤ Fintype.card I) (i : I) : ({i} : Finset I) ∈ proper := by
  apply (mem_proper _).mpr
  refine ⟨by simp,?_⟩
  intro h
  have hc := congrArg Finset.card h
  simp at hc
  omega

theorem proper_nonempty (hI : 2≤Fintype.card I) : (@proper I _ _).Nonempty := by
  have hn : Nonempty I := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨i⟩ := hn
  exact ⟨{i},singleton_proper hI i⟩

def slackValues (y : I → ℚ) : Finset ℚ := proper.image (slack v y)

theorem slackValues_nonempty (hI : 2≤Fintype.card I) (y : I → ℚ) : (slackValues v y).Nonempty :=
  (proper_nonempty hI).image _

def minSlack (hI : 2≤Fintype.card I) (y : I → ℚ) : ℚ :=
  (slackValues v y).min' (slackValues_nonempty v hI y)

theorem minSlack_le (hI : 2≤Fintype.card I) (y : I → ℚ) (S : Finset I)
    (hS : S ∈ proper) : minSlack v hI y ≤ slack v y S :=
  Finset.min'_le _ _ (Finset.mem_image.mpr ⟨S,hS,rfl⟩)

theorem minSlack_lower (hI : 2≤Fintype.card I) (y : I → ℚ) (c : ℚ)
    (h : ∀ S ∈ proper, c ≤ slack v y S) : c ≤ minSlack v hI y := by
  have hmin := Finset.min'_mem (slackValues v y) (slackValues_nonempty v hI y)
  obtain ⟨S,hS,he⟩ := Finset.mem_image.mp hmin
  unfold minSlack
  rw [← he]
  exact h S hS

noncomputable def orderedSlack (y : I → ℚ) : List ℚ :=
  (proper.toList.map (slack v y)).mergeSort (fun a b => decide (a≤b))

theorem orderedSlack_mem (y : I → ℚ) (c : ℚ) :
    c ∈ orderedSlack v y ↔ ∃ S ∈ proper, slack v y S=c := by
  rw [orderedSlack,(List.mergeSort_perm _ _).mem_iff]
  simp

theorem orderedSlack_pairwise (y : I → ℚ) : (orderedSlack v y).Pairwise (·≤·) := by
  unfold orderedSlack
  exact List.pairwise_mergeSort' _ _

theorem orderedSlack_head (hI : 2≤Fintype.card I) (y : I → ℚ) :
    ∃ tail, orderedSlack v y = minSlack v hI y :: tail := by
  cases he : orderedSlack v y with
  | nil =>
    obtain ⟨S,hS⟩ := proper_nonempty hI
    have hm := (orderedSlack_mem v y (slack v y S)).mpr ⟨S,hS,rfl⟩
    rw [he] at hm
    simp at hm
  | cons x l =>
    have hmem : x ∈ orderedSlack v y := by simp [he]
    obtain ⟨S,hS,hx⟩ := (orderedSlack_mem v y x).mp hmem
    have hmin : minSlack v hI y ≤ x := by rw [← hx]; exact minSlack_le v hI y S hS
    have hpair := orderedSlack_pairwise v y
    rw [he,List.pairwise_cons] at hpair
    have hlow : x ≤ minSlack v hI y := by
      apply minSlack_lower v hI y
      intro T hT
      have hm := (orderedSlack_mem v y (slack v y T)).mpr ⟨T,hT,rfl⟩
      rw [he,List.mem_cons] at hm
      rcases hm with hm | hm
      · rw [hm]
      · exact hpair.1 _ hm
    exact ⟨l,by rw [le_antisymm hlow hmin]⟩

-- Standard lexicographic minimization of excesses, equivalently maximization
-- of increasing slack vectors; fixed grand and empty coalitions are omitted.
def IsNucleolus (y : I → ℚ) : Prop :=
  efficient v y ∧ ∀ z, efficient v z → ¬ List.Lex (·<·) (orderedSlack v y) (orderedSlack v z)

def IsLeastCore (hI : 2≤Fintype.card I) (y : I → ℚ) : Prop :=
  efficient v y ∧ ∀ z, efficient v z → minSlack v hI z ≤ minSlack v hI y

theorem min_strict_lex (hI : 2≤Fintype.card I) (y z : I → ℚ)
    (h : minSlack v hI y < minSlack v hI z) :
    List.Lex (·<·) (orderedSlack v y) (orderedSlack v z) := by
  obtain ⟨ly,hy⟩ := orderedSlack_head v hI y
  obtain ⟨lz,hz⟩ := orderedSlack_head v hI z
  rw [hy,hz]
  exact List.Lex.rel h

theorem nucleolus_leastCore (hI : 2≤Fintype.card I) (y : I → ℚ)
    (hy : IsNucleolus v y) : IsLeastCore v hI y := by
  refine ⟨hy.1,?_⟩
  intro z hz
  by_contra h
  exact hy.2 z hz (min_strict_lex v hI y z (by linarith))

theorem lex_irreflexive (l : List ℚ) : ¬List.Lex (·<·) l l := by
  induction l with
  | nil => intro h; cases h
  | cons a l ih =>
    intro h
    cases h with
    | rel h => exact (lt_irrefl _) h
    | cons h => exact ih h

theorem lex_reverse_head {a b : ℚ} {l k : List ℚ} (h : a<b) :
    ¬ List.Lex (·<·) (b::l) (a::k) := by
  intro hlex
  cases hlex with
  | rel h' => linarith
  | cons _ => exact (lt_irrefl _) h

theorem min_strict_not_reverse_lex (hI : 2≤Fintype.card I) (y z : I → ℚ)
    (h : minSlack v hI y < minSlack v hI z) :
    ¬List.Lex (·<·) (orderedSlack v z) (orderedSlack v y) := by
  obtain ⟨ly,hy⟩ := orderedSlack_head v hI y
  obtain ⟨lz,hz⟩ := orderedSlack_head v hI z
  rw [hy,hz]
  exact lex_reverse_head h


theorem unique_first_level_nucleolus (hI : 2≤Fintype.card I) (y : I → ℚ)
    (he : efficient v y)
    (hstrict : ∀ z, efficient v z → z ≠ y → minSlack v hI z < minSlack v hI y) :
    IsNucleolus v y ∧ ∀ z, IsNucleolus v z → z=y := by
  constructor
  · refine ⟨he,?_⟩
    intro z hz
    by_cases h : z=y
    · subst z
      exact lex_irreflexive _
    · exact min_strict_not_reverse_lex v hI z y (hstrict z hz h)
  · intro z hz
    by_contra h
    have hc := (nucleolus_leastCore v hI z hz).2 y he
    linarith [hstrict z hz.1 h]

end FiniteGame

#print axioms FiniteGame.efficient
#print axioms FiniteGame.slack
#print axioms FiniteGame.proper
#print axioms FiniteGame.mem_proper
#print axioms FiniteGame.singleton_proper
#print axioms FiniteGame.proper_nonempty
#print axioms FiniteGame.slackValues
#print axioms FiniteGame.slackValues_nonempty
#print axioms FiniteGame.minSlack
#print axioms FiniteGame.minSlack_le
#print axioms FiniteGame.minSlack_lower
#print axioms FiniteGame.orderedSlack
#print axioms FiniteGame.orderedSlack_mem
#print axioms FiniteGame.orderedSlack_pairwise
#print axioms FiniteGame.orderedSlack_head
#print axioms FiniteGame.IsNucleolus
#print axioms FiniteGame.IsLeastCore
#print axioms FiniteGame.min_strict_lex
#print axioms FiniteGame.nucleolus_leastCore
#print axioms FiniteGame.lex_irreflexive
#print axioms FiniteGame.lex_reverse_head
#print axioms FiniteGame.min_strict_not_reverse_lex
#print axioms FiniteGame.unique_first_level_nucleolus
