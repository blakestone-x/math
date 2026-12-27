import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace RTCNFinite

noncomputable section
set_option linter.unusedSectionVars false
local instance (P : Prop) : Decidable P := Classical.propDecidable P

variable {L J R : Type*} [Fintype L] [DecidableEq L]
  [Fintype J] [DecidableEq J] [DecidableEq R]

/-- An actual descendant label set is marked if it meets the selected leaf set. -/
def marked (S D : Finset R) : Prop := ∃ i ∈ S, i ∈ D

theorem marked_union (S A B : Finset R) :
    marked S (A ∪ B) ↔ marked S A ∨ marked S B := by
  unfold marked
  simp only [mem_union]
  constructor
  · rintro ⟨i,hi,hA|hB⟩
    · exact Or.inl ⟨i,hi,hA⟩
    · exact Or.inr ⟨i,hi,hB⟩
  · rintro (⟨i,hi,hA⟩|⟨i,hi,hB⟩)
    · exact ⟨i,hi,Or.inl hA⟩
    · exact ⟨i,hi,Or.inr hB⟩

def bit (P : Prop) [Decidable P] : ℤ := if P then 1 else 0

noncomputable def markCount (S D : Finset R) : ℤ := by
  classical
  exact bit (marked S D)

/-- Actual label-set transfer under a binary coalescence. -/
def coalDelta (S A B : Finset R) : ℤ :=
  markCount S (A ∪ B) - markCount S A - markCount S B

/-- Actual label-set transfer under a reticulation, with H the hybrid child.
Its labels go to both parents, by union with the other child labels. -/
def retDelta (S H A B : Finset R) : ℤ :=
  markCount S (H ∪ A) + markCount S (H ∪ B)
    - markCount S H - markCount S A - markCount S B

theorem coal_delta_classification (S A B : Finset R) :
    coalDelta S A B = (if marked S A ∧ marked S B then -1 else 0) := by
  classical
  by_cases hA : marked S A <;> by_cases hB : marked S B <;>
    simp [coalDelta,markCount,bit,marked_union,hA,hB]

theorem ret_delta_classification (S H A B : Finset R) :
    retDelta S H A B =
      (if marked S H ∧ ¬marked S A ∧ ¬marked S B then 1
        else if marked S H ∧ marked S A ∧ marked S B then -1 else 0) := by
  classical
  by_cases hH : marked S H <;> by_cases hA : marked S A <;> by_cases hB : marked S B <;>
    simp [retDelta,markCount,bit,marked_union,hH,hA,hB]

/-- Ordered pairs of distinct elements; each unordered event has two orderings. -/
def orderedPairs (s : Finset L) : Finset (L × L) :=
  (s ×ˢ s).filter fun p => p.1 ≠ p.2

theorem orderedPairs_card (s : Finset L) : (orderedPairs s).card = s.card*(s.card-1) := by
  classical
  have heq : orderedPairs s = s.biUnion (fun x => ({x} : Finset L) ×ˢ s.erase x) := by
    ext p
    simp only [orderedPairs,mem_filter,mem_product,mem_biUnion,mem_singleton,mem_erase]
    constructor
    · rintro ⟨⟨h1,h2⟩,hn⟩
      exact ⟨p.1,h1,rfl,Ne.symm hn,h2⟩
    · rintro ⟨x,hx,hpx,hn,hpy⟩
      subst x
      exact ⟨⟨hx,hpy⟩,Ne.symm hn⟩
  rw [heq,card_biUnion]
  · simp only [card_product,card_singleton,one_mul]
    rw [Finset.sum_congr rfl (fun x hx => card_erase_of_mem hx)]
    simp
  · intro a ha b hb hab
    apply disjoint_left.mpr
    intro p hp hq
    simp only [mem_product,mem_singleton] at hp hq
    exact hab (hp.1.symm.trans hq.1)

/-- Actual ordered reticulation events: hybrid child and ordered other children. -/
def orderedRet (s : Finset L) : Finset (L × (L × L)) :=
  s.biUnion fun h => ({h} : Finset L) ×ˢ orderedPairs (s.erase h)

theorem orderedRet_card (s : Finset L) :
    (orderedRet s).card = s.card*(s.card-1)*(s.card-2) := by
  classical
  unfold orderedRet
  rw [card_biUnion]
  · simp only [card_product,card_singleton,one_mul,orderedPairs_card]
    have heq : ∀ x ∈ s, (s.erase x).card*((s.erase x).card-1) =
        (s.card-1)*(s.card-2) := by
      intro x hx
      rw [card_erase_of_mem hx]
      rw [Nat.sub_sub]
    rw [Finset.sum_congr rfl heq]
    simp [Nat.mul_assoc]
  · intro a ha b hb hab
    apply disjoint_left.mpr
    intro p hp hq
    simp only [mem_product,mem_singleton] at hp hq
    exact hab (hp.1.symm.trans hq.1)

theorem doubled_event_count (s : Finset L) :
    (orderedPairs s).card + (orderedRet s).card = s.card*(s.card-1)^2 := by
  rw [orderedPairs_card,orderedRet_card]
  cases h:s.card with
  | zero => simp
  | succ n =>
    cases n with
    | zero => decide
    | succ n => simp only [Nat.succ_sub_succ_eq_sub,Nat.sub_zero,pow_two]; ring

/-- Actual upward union events: marked hybrid, two distinct unmarked partners.
Both orderings are present, as in doubled event count. -/
def orderedUp (s M : Finset L) : Finset (L × (L × L)) :=
  (s ∩ M) ×ˢ orderedPairs (s \ M)

theorem orderedUp_card (s M : Finset L) (hM : M ⊆ s) :
    (orderedUp s M).card = M.card*(s.card-M.card)*(s.card-M.card-1) := by
  have h : s ∩ M = M := inter_eq_right.mpr hM
  rw [orderedUp,card_product,h,orderedPairs_card,card_sdiff_of_subset hM]
  ring

/-- Actual downward reticulation events use three distinct marked children,
and downward coalescences use two distinct marked children. -/
theorem doubled_down_count (M : Finset L) :
    (orderedPairs M).card + (orderedRet M).card = M.card*(M.card-1)^2 :=
  doubled_event_count M

/-- Singleton-color upward event with no other marked children. -/
def orderedColorUp (s U C : Finset L) : Finset (L × (L × L)) :=
  (s ∩ C) ×ˢ orderedPairs (s \ U)

theorem orderedColorUp_card (s U C : Finset L) (hU : U ⊆ s) (hC : C ⊆ s) :
    (orderedColorUp s U C).card = C.card*(s.card-U.card)*(s.card-U.card-1) := by
  rw [orderedColorUp,card_product,inter_eq_right.mpr hC,orderedPairs_card,card_sdiff_of_subset hU]
  ring

/-- Descendant fractions for actual finite lineage descendant sets. -/
def fraction (D : J → Finset L) (j : J) : ℝ :=
  (D j).card / Fintype.card L

def empiricalMoment (D : J → Finset L) (k : ℕ) : ℝ :=
  (∑ j, fraction D j ^ k) / Fintype.card J

/-- An actual k-tuple of sampled leaves with replacement. -/
def allDesc (D : J → Finset L) {k : ℕ} (f : Fin k → L) (j : J) : Prop :=
  ∀ a, f a ∈ D j

def intersectionFraction (D : J → Finset L) {k : ℕ} (f : Fin k → L) : ℝ :=
  (∑ j, if allDesc D f j then (1:ℝ) else 0) / Fintype.card J

def sampleEquiv (s : Finset L) (k : ℕ) :
    {f : Fin k → L // ∀ a, f a ∈ s} ≃ (Fin k → s) where
  toFun f a := ⟨f.1 a,f.2 a⟩
  invFun f := ⟨fun a => (f a).1,fun a => (f a).2⟩
  left_inv f := by cases f; rfl
  right_inv f := rfl

theorem sample_count (s : Finset L) (k : ℕ) :
    (Finset.univ.filter (fun f : Fin k → L => ∀ a, f a ∈ s)).card = s.card^k := by
  classical
  have hh := Fintype.card_congr (sampleEquiv s k)
  simpa [Fintype.card_fun,Fintype.card_subtype,Fintype.card_coe] using hh

theorem sum_sample_indicator (D : J → Finset L) (k : ℕ) (j : J) :
    (∑ f : Fin k → L, if allDesc D f j then (1:ℝ) else 0) = (D j).card^k := by
  classical
  rw [←Finset.sum_filter]
  simp only [sum_const,nsmul_eq_mul,mul_one]
  have heq : (Finset.univ.filter (fun f : Fin k → L => allDesc D f j)) =
      (Finset.univ.filter (fun f : Fin k → L => ∀ a,f a ∈ D j)) := by
    ext f
    simp [allDesc]
  rw [heq]
  exact_mod_cast sample_count (D j) k

/-- Exact conditional first-moment identity used in the empirical spectrum:
uniform sampling of all k-tuples equals the actual descendant moment. -/
theorem sample_moment (D : J → Finset L) (k : ℕ)
    (_hL : 0 < Fintype.card L) (_hJ : 0 < Fintype.card J) :
    (∑ f : Fin k → L, intersectionFraction D f) / (Fintype.card L : ℝ)^k =
      empiricalMoment D k := by
  classical
  unfold intersectionFraction empiricalMoment fraction
  rw [←Finset.sum_div,Finset.sum_comm]
  simp_rw [sum_sample_indicator,div_pow,←Finset.sum_div]
  ring

/-- Two independently chosen sample tuples give the square of the empirical
moment exactly, even though both refer to the same descendant sets. -/
theorem two_sample_moment (D : J → Finset L) (k : ℕ)
    (hL : 0 < Fintype.card L) (hJ : 0 < Fintype.card J) :
    (∑ f : Fin k → L, ∑ g : Fin k → L,
      intersectionFraction D f * intersectionFraction D g) / (Fintype.card L : ℝ)^(2*k) =
      empiricalMoment D k ^ 2 := by
  rw [←sample_moment D k hL hJ]
  simp_rw [←Finset.mul_sum,←Finset.sum_mul]
  rw [pow_mul]
  ring

variable [Fintype R]

/-- Cumulative subset mass, finite Boolean lattice zeta transform. -/
def subsetMass (ν : Finset R → ℝ) (S : Finset R) : ℝ :=
  ∑ T ∈ S.powerset, ν T

/-- Finite Boolean zeta transform is injective (constructive Möbius uniqueness). -/
theorem subsetMass_injective {ν μ : Finset R → ℝ}
    (h : ∀ S, subsetMass ν S = subsetMass μ S) : ν = μ := by
  classical
  funext S
  refine Finset.strongInductionOn S ?_
  intro S ih
  have hmem : S ∈ S.powerset := mem_powerset.mpr subset_rfl
  have hsum : (∑ T ∈ S.powerset.erase S, ν T) = ∑ T ∈ S.powerset.erase S, μ T := by
    apply sum_congr rfl
    intro T hT
    have hh := mem_erase.mp hT
    exact ih T (ssubset_of_subset_of_ne (mem_powerset.mp hh.2) hh.1)
  have he := h S
  unfold subsetMass at he
  rw [←sum_erase_add _ ν hmem, ←sum_erase_add _ μ hmem, hsum] at he
  exact add_left_cancel he

def unionMass (ν : Finset R → ℝ) (S : Finset R) : ℝ :=
  ∑ T ∈ (Finset.univ : Finset R).powerset.filter (fun T => marked S T), ν T

theorem total_subset_mass (ν : Finset R → ℝ) (S : Finset R) :
    subsetMass ν S + unionMass ν (Finset.univ \ S) = subsetMass ν Finset.univ := by
  classical
  unfold subsetMass unionMass
  have hfilter : S.powerset =
      (Finset.univ : Finset R).powerset.filter (fun T => ¬marked (Finset.univ \ S) T) := by
    ext T
    simp only [mem_powerset,mem_filter,marked,mem_sdiff,mem_univ,true_and, not_exists,
      not_and, subset_univ]
    constructor
    · intro h i hi hT
      exact hi (h hT)
    · intro h i hi
      by_contra hnot
      exact h i hnot hi
  rw [hfilter,add_comm]
  exact sum_filter_add_sum_filter_not _ _ _

/-- Union/avoidance probabilities and total uniquely determine all membership masses. -/
theorem unionMass_injective {ν μ : Finset R → ℝ}
    (htotal : subsetMass ν Finset.univ = subsetMass μ Finset.univ)
    (h : ∀ S, unionMass ν S = unionMass μ S) : ν=μ := by
  apply subsetMass_injective
  intro S
  have hν := total_subset_mass ν S
  have hμ := total_subset_mass μ S
  linarith [h (Finset.univ \ S)]

/-- Actual empirical subset mass of each lineage using its membership set. -/
def membershipMass (D : J → Finset R) (T : Finset R) : ℝ :=
  (∑ j, if D j = T then (1:ℝ) else 0) / Fintype.card J

/-- The empirical union mass is exactly the fraction of marked lineages. -/
theorem membership_union_mass (D : J → Finset R) (S : Finset R) :
    unionMass (membershipMass D) S =
      (∑ j, if marked S (D j) then (1:ℝ) else 0) / Fintype.card J := by
  classical
  unfold unionMass membershipMass
  rw [←Finset.sum_div,Finset.sum_comm]
  congr 1
  apply sum_congr rfl
  intro j hj
  rw [Finset.sum_ite_eq]
  simp

/-- Actual source transition probabilities, expressed on real extensions
of the integer state variables. -/
def pUp (m x : ℝ) := x*(m-x)*(m-x-1)/(m*(m-1)^2)
def pDown (m x : ℝ) := x*(x-1)^2/(m*(m-1)^2)
def loss (m x : ℝ) := x*(1+(2*m-3)*x)/(m*(m-1)^2)

theorem exact_drift (m x : ℝ) (hm : 1<m) :
    pUp m x - pDown m x = x/(m-1)-loss m x := by
  unfold pUp pDown loss
  have h0 : m ≠ 0 := by linarith
  have h1 : m-1 ≠ 0 := by linarith
  field_simp [h0,h1]
  ring

theorem actual_up_probability (s M : Finset L) (hM : M ⊆ s)
    (hm : 3 ≤ s.card) :
    ((orderedUp s M).card : ℝ) /
        ((orderedPairs s).card + (orderedRet s).card : ℝ) =
      pUp s.card M.card := by
  rw [orderedUp_card s M hM]
  have htotal : ((orderedPairs s).card + (orderedRet s).card : ℝ) =
      s.card*(s.card-1:ℕ)^2 := by
    exact_mod_cast doubled_event_count s
  rw [htotal]
  unfold pUp
  have hx : M.card ≤ s.card := card_le_card hM
  by_cases he : M.card=s.card
  · rw [he]
    simp
  · have hlt : M.card+1 ≤ s.card := by omega
    push_cast [Nat.cast_sub hx,Nat.cast_sub (show 1≤s.card by omega),
      Nat.cast_sub (show 1≤s.card-M.card by omega)]
    ring

theorem actual_down_probability (s M : Finset L) (_hM : M ⊆ s)
    (hm : 3 ≤ s.card) (hM0 : 1 ≤ M.card) :
    ((orderedPairs M).card + (orderedRet M).card : ℝ) /
        ((orderedPairs s).card + (orderedRet s).card : ℝ) =
      pDown s.card M.card := by
  have hx : ((orderedPairs M).card + (orderedRet M).card : ℝ) =
      M.card*(M.card-1:ℕ)^2 := by exact_mod_cast doubled_event_count M
  have hs : ((orderedPairs s).card + (orderedRet s).card : ℝ) =
      s.card*(s.card-1:ℕ)^2 := by exact_mod_cast doubled_event_count s
  rw [hx,hs]
  unfold pDown
  push_cast [Nat.cast_sub hM0,Nat.cast_sub (show 1≤s.card by omega)]
  rfl

theorem loss_nonneg (m x : ℝ) (hm : 3≤m) (hx : 0≤x) : 0≤loss m x := by
  unfold loss
  have hp : 0 ≤ (2*m-3)*x := mul_nonneg (by linarith) hx
  exact div_nonneg (mul_nonneg hx (by linarith)) (mul_nonneg (by linarith) (sq_nonneg _))

/-- Uniform quadratic drift-loss bound before the critical window. -/
theorem loss_upper (m x : ℝ) (hm : 3≤m) (hx : 1≤x) :
    loss m x ≤ 5*x^2/m^2 := by
  have hm0 : 0<m := by linarith
  have hm1 : 0<m-1 := by linarith
  have ha : 1+(2*m-3)*x ≤ 2*m*x := by nlinarith
  have hb : m^2 ≤ (9/4:ℝ)*(m-1)^2 := by
    have hh : m ≤ (3/2:ℝ)*(m-1) := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hh) (show 0≤(3/2:ℝ)*(m-1)+m by linarith)]
  unfold loss
  calc
    _ ≤ (2*m*x^2)/(m*(m-1)^2) := by
      apply div_le_div_of_nonneg_right _ (mul_nonneg hm0.le (sq_nonneg _))
      have hh := mul_le_mul_of_nonneg_left ha (show 0≤x by linarith)
      nlinarith
    _ = 2*x^2/(m-1)^2 := by field_simp
    _ ≤ 5*x^2/m^2 := by
      apply (div_le_div_iff₀ (sq_pos_of_pos hm1) (sq_pos_of_pos hm0)).mpr
      have hh := mul_le_mul_of_nonneg_right hb (sq_nonneg x)
      nlinarith [mul_nonneg (sq_nonneg x) (sq_nonneg (m-1))]

#print axioms marked_union
#print axioms coal_delta_classification
#print axioms ret_delta_classification
#print axioms orderedPairs_card
#print axioms orderedRet_card
#print axioms doubled_event_count
#print axioms orderedUp_card
#print axioms doubled_down_count
#print axioms orderedColorUp_card
#print axioms sample_count
#print axioms sum_sample_indicator
#print axioms sample_moment
#print axioms two_sample_moment
#print axioms subsetMass_injective
#print axioms total_subset_mass
#print axioms unionMass_injective
#print axioms membership_union_mass
#print axioms exact_drift
#print axioms actual_up_probability
#print axioms actual_down_probability
#print axioms loss_nonneg
#print axioms loss_upper

end
end RTCNFinite
