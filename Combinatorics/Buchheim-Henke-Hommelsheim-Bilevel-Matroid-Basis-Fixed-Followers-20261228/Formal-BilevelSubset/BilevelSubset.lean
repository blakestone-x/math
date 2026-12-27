import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic

namespace BilevelSubset
open scoped BigOperators
abbrev Coord (n : ℕ) := Fin n ⊕ Unit
abbrev Vec (n : ℕ) := Coord n → ℚ

def column {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool)
    (i : Fin n) : Vec n := fun j =>
  match j with
  | .inl k => if k = i then 1 else 0
  | .inr _ => if s i then w i else 0

def first {n : ℕ} (B : ℚ) : Vec n := fun j =>
  match j with | .inl _ => 1 | .inr _ => B

def second (n : ℕ) : Vec n := fun j =>
  match j with | .inl _ => 0 | .inr _ => 1

def chosenSum {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) :=
  ∑ i, if s i then w i else 0

theorem slot_sum {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool)
    (a : Fin n → ℚ) (j : Fin n) :
    (∑ i, a i • column w s i) (.inl j) = a j := by
  simp [column]

theorem last_sum {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool)
    (a : Fin n → ℚ) :
    (∑ i, a i • column w s i) (.inr ()) =
      ∑ i, a i * (if s i then w i else 0) := by
  simp [column]

theorem selected_independent {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) :
    LinearIndependent ℚ (column w s) := by
  rw [Fintype.linearIndependent_iff]
  intro a ha i
  have h := congrFun ha (.inl i)
  simpa [column] using h

theorem first_in_span_iff {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) (B : ℚ) :
    first (n := n) B ∈ Submodule.span ℚ (Set.range (column w s)) ↔
      chosenSum w s = B := by
  rw [Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨a, ha⟩
    have h₁ : ∀ i, a i = 1 := by
      intro i
      have h := congrFun ha (.inl i)
      simpa [column, first] using h
    have h := congrFun ha (.inr ())
    simpa [last_sum, h₁, first, chosenSum] using h
  · intro h
    refine ⟨fun _ => 1, ?_⟩
    funext j
    cases j with
    | inl i => simp [column, first]
    | inr u => cases u; simpa [last_sum, first, chosenSum] using h

theorem second_not_in_span {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) :
    second n ∉ Submodule.span ℚ (Set.range (column w s)) := by
  rw [Submodule.mem_span_range_iff_exists_fun]
  rintro ⟨a, ha⟩
  have h₁ : ∀ i, a i = 0 := by
    intro i
    have h := congrFun ha (.inl i)
    simpa [column, second] using h
  have h := congrFun ha (.inr ())
  simp [h₁, second] at h

/-- The chosen n data columns and the second follower column span the
actual (n+1)-dimensional rational coordinate space. -/
theorem selected_second_span {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) :
    Submodule.span ℚ (insert (second n) (Set.range (column w s))) = ⊤ := by
  apply top_unique
  intro v hv
  let a : Fin n → ℚ := fun i => v (.inl i)
  let u : Vec n := ∑ i, a i • column w s i
  let b : ℚ := v (.inr ()) - u (.inr ())
  have hu : u ∈ Submodule.span ℚ (insert (second n) (Set.range (column w s))) := by
    apply Submodule.sum_mem
    intro i hi
    apply Submodule.smul_mem
    apply Submodule.subset_span
    exact Set.mem_insert_of_mem _ (Set.mem_range_self i)
  have hs : second n ∈ Submodule.span ℚ (insert (second n) (Set.range (column w s))) :=
    Submodule.subset_span (Set.mem_insert _ _)
  have he : v = u + b • second n := by
    funext j
    cases j with
    | inl i => simp [u, a, column, second]
    | inr t => cases t; simp [b, second]
  rw [he]
  exact Submodule.add_mem _ hu (Submodule.smul_mem _ b hs)

theorem first_decomposition {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) (B : ℚ) :
    first (n := n) B = (∑ i, column w s i) + (B - chosenSum w s) • second n := by
  funext j
  cases j with
  | inl i => simp [first, column, second]
  | inr t => cases t; simp [first, column, second, chosenSum]

theorem selected_first_span_of_ne {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool)
    (B : ℚ) (hne : chosenSum w s ≠ B) :
    Submodule.span ℚ (insert (first (n := n) B) (Set.range (column w s))) = ⊤ := by
  let M := Submodule.span ℚ (insert (first (n := n) B) (Set.range (column w s)))
  have hu : (∑ i, column w s i) ∈ M := by
    apply Submodule.sum_mem
    intro i hi
    exact Submodule.subset_span (Set.mem_insert_of_mem _ (Set.mem_range_self i))
  have hf : first (n := n) B ∈ M :=
    Submodule.subset_span (Set.mem_insert _ _)
  have hsub := M.sub_mem hf hu
  rw [first_decomposition w s B, add_sub_cancel_left] at hsub
  have hd : B - chosenSum w s ≠ 0 := sub_ne_zero.mpr hne.symm
  have hsecond : second n ∈ M := by
    have hh := M.smul_mem (B - chosenSum w s)⁻¹ hsub
    rwa [smul_smul, inv_mul_cancel₀ hd, one_smul] at hh
  have hle : Submodule.span ℚ (insert (second n) (Set.range (column w s))) ≤ M := by
    apply Submodule.span_le.mpr
    intro v hv
    rcases hv with h | h
    · rw [h]; exact hsecond
    · exact Submodule.subset_span (Set.mem_insert_of_mem _ h)
  rw [selected_second_span] at hle
  exact top_unique hle

/-- Actual finite follower choice: reject first column iff dependent, then accept second.
The data columns here are one per slot; their linear independence is checked above. -/
def follower {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) (B : ℚ) : Bool :=
  decide (chosenSum w s = B)

theorem follower_second_iff {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) (B : ℚ) :
    follower w s B = true ↔
      first (n := n) B ∈ Submodule.span ℚ (Set.range (column w s)) ∧
      second n ∉ Submodule.span ℚ (Set.range (column w s)) := by
  simp [follower, first_in_span_iff, second_not_in_span]

/-- Finite exact optimum in the source one-column-per-slot subproblem. -/
def objective {n : ℕ} (w : Fin n → ℚ) (s : Fin n → Bool) (B : ℚ) : ℕ :=
  n + if follower w s B then 0 else 2

theorem objective_le_iff {n : ℕ} (w : Fin n → ℚ) (B : ℚ) :
    (∃ s, objective w s B ≤ n) ↔ ∃ s, chosenSum w s = B := by
  simp [objective, follower]

/-- Uniform rank-r oracle versus deleting a single r-basis. -/
def uniformRank {E : Type*} [DecidableEq E] (r : ℕ) (X : Finset E) :=
  min r X.card

def hiddenRank {E : Type*} [DecidableEq E] (r : ℕ) (H X : Finset E) :=
  if X = H then r-1 else uniformRank r X

theorem hiddenRank_ne_iff {E : Type*} [DecidableEq E] (r : ℕ)
    (H X : Finset E) (hr : 0 < r) (hH : H.card = r) :
    hiddenRank r H X ≠ uniformRank r X ↔ X = H := by
  by_cases h : X = H
  · subst X
    simp [hiddenRank, uniformRank, hH]
    omega
  · simp [hiddenRank, h]

theorem transcript_detect {E : Type*} [DecidableEq E] (r : ℕ)
    (H : Finset E) (hr : 0 < r) (hH : H.card = r)
    (queries : List (Finset E)) :
    queries.map (hiddenRank r H) ≠ queries.map (uniformRank r) ↔ H ∈ queries := by
  induction queries with
  | nil => simp
  | cons X qs ih =>
    simp only [List.map_cons, List.mem_cons]
    constructor
    · intro h
      by_cases e : X = H
      · exact Or.inl e.symm
      · right
        apply ih.mp
        intro he
        apply h
        rw [he]
        simp [hiddenRank, e]
    · intro h he
      have hhead := (List.cons.inj he).1
      have htail := (List.cons.inj he).2
      rcases h with e | hm
      · exact (hiddenRank_ne_iff r H X hr hH).2 e.symm hhead
      · exact (ih.mpr hm) htail

def hiddenBasis {E : Type*} [DecidableEq E] (r : ℕ) (H B : Finset E) : Prop :=
  B.card = r ∧ B ≠ H

theorem hidden_basis_exchange {E : Type*} [DecidableEq E] (r : ℕ)
    (H B C : Finset E) (hB : hiddenBasis r H B) (hC : hiddenBasis r H C)
    (e : E) (he : e ∈ B) (heC : e ∉ C) :
    ∃ f ∈ C, f ∉ B ∧ hiddenBasis r H (insert f (B.erase e)) := by
  classical
  obtain ⟨hBc, hBH⟩ := hB
  obtain ⟨hCc, hCH⟩ := hC
  have hex : ∃ f ∈ C, f ∉ B := by
    by_contra hn
    push Not at hn
    have hsub : C ⊆ B := hn
    have heq : C = B := Finset.eq_of_subset_of_card_le hsub (by omega)
    exact heC (heq ▸ he)
  obtain ⟨f, hfC, hfB⟩ := hex
  have hcand (g : E) (hgB : g ∉ B) :
      (insert g (B.erase e)).card = r := by
    rw [Finset.card_insert_of_notMem (by simpa using fun h => hgB (Finset.mem_of_mem_erase h)), Finset.card_erase_of_mem he, hBc]
    have := Finset.card_pos.mpr ⟨e, he⟩
    omega
  by_cases hbad : insert f (B.erase e) = H
  · have hother : ∃ g ∈ C, g ∉ B ∧ g ≠ f := by
      by_contra hn
      push Not at hn
      have hsub : C ⊆ insert f (B.erase e) := by
        intro g hg
        by_cases hgb : g ∈ B
        · exact Finset.mem_insert_of_mem (Finset.mem_erase.mpr ⟨fun h => heC (h ▸ hg), hgb⟩)
        · exact Finset.mem_insert.mpr (Or.inl (hn g hg hgb))
      have heq : C = insert f (B.erase e) :=
        Finset.eq_of_subset_of_card_le hsub (by rw [hcand f hfB, hCc])
      exact hCH (heq.trans hbad)
    obtain ⟨g, hgC, hgB, hgf⟩ := hother
    refine ⟨g, hgC, hgB, hcand g hgB, ?_⟩
    intro h'
    have hg : g ∈ insert f (B.erase e) := by rw [hbad, ← h']; simp
    rcases Finset.mem_insert.mp hg with h | h
    · exact hgf h
    · exact hgB (Finset.mem_of_mem_erase h)
  · exact ⟨f, hfC, hfB, hcand f hfB, hbad⟩

/-- Every hidden query must occur in a transcript that distinguishes all
relaxations from the uniform rank oracle. -/
theorem distinguishing_query_count {E : Type*} [DecidableEq E] (r : ℕ)
    (L : Finset E) (f : E) (hf : f ∉ L) (hr : 0 < r)
    (queries : List (Finset E))
    (h : ∀ A ∈ L.powersetCard (r-1),
      queries.map (hiddenRank r (insert f A)) ≠ queries.map (uniformRank r)) :
    Nat.choose L.card (r-1) ≤ queries.length := by
  let S := L.powersetCard (r-1)
  have hfA : ∀ A ∈ S, f ∉ A := by
    intro A hA hmem
    exact hf ((Finset.mem_powersetCard.mp hA).1 hmem)
  let T := S.image (insert f)
  have hcard : T.card = S.card := by
    apply Finset.card_image_iff.mpr
    intro A hA C hC he
    have := congrArg (fun X : Finset E => X.erase f) he
    simpa [Finset.erase_insert, hfA A hA, hfA C hC] using this
  have hsub : T ⊆ queries.toFinset := by
    intro X hX
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hX
    rw [List.mem_toFinset]
    apply (transcript_detect r (insert f A) hr ?_ queries).mp (h A hA)
    rw [Finset.card_insert_of_notMem (hfA A hA), (Finset.mem_powersetCard.mp hA).2]
    omega
  calc
    Nat.choose L.card (r-1) = S.card := (Finset.card_powersetCard _ _).symm
    _ = T.card := hcard.symm
    _ ≤ queries.toFinset.card := Finset.card_le_card hsub
    _ ≤ queries.length := List.toFinset_card_le queries

/-- Scalar dual coordinates for the actual binary amplification gadget.
The first two arrays have J+1 entries, the third J entries. -/
def BinaryAnnihilator (J : ℕ) (p n : Fin (J+1) → ℚ) (q : Fin J → ℚ) : Prop :=
  (∀ i, p i + n i = 0) ∧
  (∀ i : Fin J, q i + n i.castSucc = 0) ∧
  (∀ i : Fin J, p i.castSucc + q i + n i.succ = 0)

theorem binary_annihilator_iff {J : ℕ} (p n : Fin (J+1) → ℚ) (q : Fin J → ℚ) :
    BinaryAnnihilator J p n q ↔
      ∃ a : ℚ, (∀ i, p i = 2 ^ i.val * a) ∧
        (∀ i, n i = -(2 ^ i.val * a)) ∧
        (∀ i, q i = 2 ^ i.val * a) := by
  constructor
  · rintro ⟨hp, hq, hs⟩
    have hstep (i : Fin J) : p i.succ = 2 * p i.castSucc := by
      have h1 := hp i.castSucc
      have h2 := hp i.succ
      have h3 := hq i
      have h4 := hs i
      linarith
    have hP (i : Fin (J+1)) : p i = 2 ^ i.val * p 0 := by
      induction i using Fin.induction with
      | zero => simp
      | succ i ih =>
        rw [hstep i, ih]
        simp [pow_succ]
        ring
    refine ⟨p 0, hP, ?_, ?_⟩
    · intro i
      rw [← hP i]
      linarith [hp i]
    · intro i
      change q i = 2 ^ i.castSucc.val * p 0
      rw [← hP i.castSucc]
      linarith [hp i.castSucc, hq i]
  · rintro ⟨a, hp, hn, hq⟩
    refine ⟨?_, ?_, ?_⟩
    · intro i; rw [hp, hn]; ring
    · intro i; rw [hq, hn]; simp
    · intro i
      rw [hp, hq, hn]
      simp [pow_succ]
      ring

/-- The exact binary digit-vector evaluation, for any finite set of one-positions. -/
theorem binary_digit_evaluation {J : ℕ} (p n : Fin (J+1) → ℚ) (q : Fin J → ℚ)
    (h : BinaryAnnihilator J p n q) (S : Finset (Fin (J+1))) :
    ∑ i ∈ S, p i = (∑ i ∈ S, (2 : ℚ)^i.val) * p 0 := by
  obtain ⟨a, hp, _, _⟩ := (binary_annihilator_iff p n q).mp h
  have ha := hp 0
  simp at ha
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [hp i, ha]

end BilevelSubset

#print axioms BilevelSubset.Coord
#print axioms BilevelSubset.Vec
#print axioms BilevelSubset.column
#print axioms BilevelSubset.first
#print axioms BilevelSubset.second
#print axioms BilevelSubset.chosenSum
#print axioms BilevelSubset.slot_sum
#print axioms BilevelSubset.last_sum
#print axioms BilevelSubset.selected_independent
#print axioms BilevelSubset.first_in_span_iff
#print axioms BilevelSubset.second_not_in_span
#print axioms BilevelSubset.selected_second_span
#print axioms BilevelSubset.first_decomposition
#print axioms BilevelSubset.selected_first_span_of_ne
#print axioms BilevelSubset.follower
#print axioms BilevelSubset.follower_second_iff
#print axioms BilevelSubset.objective
#print axioms BilevelSubset.objective_le_iff
#print axioms BilevelSubset.uniformRank
#print axioms BilevelSubset.hiddenRank
#print axioms BilevelSubset.hiddenRank_ne_iff
#print axioms BilevelSubset.transcript_detect
#print axioms BilevelSubset.hiddenBasis
#print axioms BilevelSubset.hidden_basis_exchange
#print axioms BilevelSubset.distinguishing_query_count
#print axioms BilevelSubset.BinaryAnnihilator
#print axioms BilevelSubset.binary_annihilator_iff
#print axioms BilevelSubset.binary_digit_evaluation
