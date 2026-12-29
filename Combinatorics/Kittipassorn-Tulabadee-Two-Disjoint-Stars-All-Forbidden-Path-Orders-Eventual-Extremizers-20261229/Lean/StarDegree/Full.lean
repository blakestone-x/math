import Mathlib.Tactic
import Mathlib.Data.Finset.Sigma
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace StarDegreeFormal
open Finset

theorem scalar_moment (x : ℝ) (p : ℕ) (hp : 2 ≤ p) (hx : 0 ≤ x) (h1 : x ≤ 1) :
    x^p * (1-x^p) ≤ 2*(x-x^p) := by
  have hpow : x^p ≤ x^2 := pow_le_pow_of_le_one hx h1 hp
  have hpow0 : 0 ≤ x^p := pow_nonneg hx _
  have hx2 : x^2 ≤ 1 := by nlinarith
  have hmon : 0 ≤ (x^2-x^p)*(3-x^2-x^p) :=
    mul_nonneg (sub_nonneg.mpr hpow) (by linarith)
  have hpoly : 0 ≤ x*(x-1)^2*(x+2) := by positivity
  nlinarith

theorem pow_eq_self (x : ℝ) (p : ℕ) (hp : 2 ≤ p) (hx : 0 ≤ x) (h1 : x ≤ 1) :
    x^p = x ↔ x=0 ∨ x=1 := by
  constructor
  · intro he
    have hpow : x^p ≤ x^2 := pow_le_pow_of_le_one hx h1 hp
    by_contra! h
    have h0 : 0 < x := lt_of_le_of_ne hx (Ne.symm h.1)
    have hlt : x < 1 := lt_of_le_of_ne h1 h.2
    have hmul : 0 < x*(1-x) := mul_pos h0 (by linarith)
    nlinarith
  · rintro (rfl|rfl)
    · exact zero_pow (by omega)
    · simp

variable {ι : Type*} (s : Finset ι)

def moment (d : ι → ℝ) (p : ℕ) : ℝ := ∑ i ∈ s, d i ^ p

def orderedPairs (d : ι → ℝ) (p : ℕ) : ℝ :=
    (moment s d p)^2 - ∑ i ∈ s, (d i ^ p)^2

theorem moments_le_sum (d : ι → ℝ) (p : ℕ) (hp : 2 ≤ p)
    (h0 : ∀ i ∈ s, 0 ≤ d i) (h1 : ∀ i ∈ s, d i ≤ 1) :
    moment s d p ≤ ∑ i ∈ s, d i := by
  unfold moment
  apply Finset.sum_le_sum
  intro i hi
  simpa using pow_le_pow_of_le_one (h0 i hi) (h1 i hi) (show 1 ≤ p by omega)

theorem ordered_moment (d : ι → ℝ) (p : ℕ) (hp : 2 ≤ p) (t : ℝ)
    (ht : 2 ≤ t) (h0 : ∀ i ∈ s, 0 ≤ d i) (h1 : ∀ i ∈ s, d i ≤ 1)
    (hs : ∑ i ∈ s, d i ≤ t) :
    orderedPairs s d p ≤ t*(t-1) ∧
    (orderedPairs s d p = t*(t-1) ↔
      (∀ i ∈ s, d i=0 ∨ d i=1) ∧ ∑ i ∈ s, d i = t) := by
  let S := moment s d p
  let Q := ∑ i ∈ s, (d i ^ p)^2
  let D := ∑ i ∈ s, d i
  have hS0 : 0 ≤ S := Finset.sum_nonneg (fun i hi => pow_nonneg (h0 i hi) _)
  have hQ0 : 0 ≤ Q := Finset.sum_nonneg (fun i _ => sq_nonneg _)
  have hSD : S ≤ D := moments_le_sum s d p hp h0 h1
  have hSt : S ≤ t := hSD.trans hs
  have hsum := Finset.sum_le_sum (s := s) (fun i hi => scalar_moment (d i) p hp (h0 i hi) (h1 i hi))
  have hsum' : S-Q ≤ 2*(D-S) := by
    dsimp [S,Q,D,moment]
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib, ← pow_two, ← Finset.mul_sum] at hsum
    linarith
  have hupper : S^2-Q ≤ S^2-S+2*(t-S) := by linarith
  have hstrict : S < t → S^2-Q < t*(t-1) := by
    intro hlt
    by_cases hsmall : S ≤ 1
    · have hsq : S^2 ≤ 1 := by nlinarith
      have ht2 : 2 ≤ t*(t-1) := by nlinarith
      linarith
    · have hprod : 0 < (t-S)*(t+S-3) := mul_pos (by linarith) (by linarith)
      nlinarith
  have heq : S = t → (∀ i ∈ s, d i=0 ∨ d i=1) ∧ D=t := by
    intro he
    have hD : D=t := by linarith
    have hsumzero : ∑ i ∈ s, (d i-d i^p)=0 := by
      rw [Finset.sum_sub_distrib]
      change D-S=0
      linarith
    have hn : ∀ i ∈ s, 0 ≤ d i-d i^p := by
      intro i hi
      have h := pow_le_pow_of_le_one (h0 i hi) (h1 i hi) (show 1 ≤ p by omega)
      rw [pow_one] at h
      linarith
    refine ⟨fun i hi => ?_,hD⟩
    have hi0 := (Finset.sum_eq_zero_iff_of_nonneg hn).mp hsumzero i hi
    exact (pow_eq_self (d i) p hp (h0 i hi) (h1 i hi)).mp (by linarith)
  change S^2-Q ≤ _ ∧ (S^2-Q = _ ↔ _)
  constructor
  · rcases lt_or_eq_of_le hSt with h|h
    · exact (hstrict h).le
    · rw [h] at hupper ⊢
      linarith
  · constructor
    · intro h
      have hE : S=t := by
        rcases lt_or_eq_of_le hSt with hlt|he'
        · linarith [hstrict hlt]
        · exact he'
      exact heq hE
    · rintro ⟨hb,hd⟩
      have hp' : ∀ i ∈ s, d i^p=d i := by
        intro i hi
        exact (pow_eq_self (d i) p hp (h0 i hi) (h1 i hi)).mpr (hb i hi)
      have hS : S=t := by
        dsimp [S,moment]
        rw [← hd]
        exact Finset.sum_congr rfl hp'
      have hQ : Q=t := by
        dsimp [Q]
        rw [← hd]
        apply Finset.sum_congr rfl
        intro i hi
        rw [hp' i hi]
        rcases hb i hi with h|h <;> simp [h]
      rw [hS,hQ]
      ring

theorem ordered_pairs_count [DecidableEq ι] (d : ι → ℝ) (p : ℕ) :
    orderedPairs s d p = ∑ i ∈ s, ∑ j ∈ s.erase i, d i^p * d j^p := by
  unfold orderedPairs moment
  rw [pow_two, Finset.sum_mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← Finset.sum_erase_add s (fun j => d i^p*d j^p) hi]
  ring

theorem ones_count (d : ι → ℝ) (h : ∀ i ∈ s, d i=0 ∨ d i=1) :
    ∑ i ∈ s, d i = ((s.filter (fun i => d i=1)).card : ℝ) := by
  classical
  have h1 : ∀ i ∈ s, d i = if d i=1 then 1 else 0 := by
    intro i hi
    rcases h i hi with he|he <;> simp [he]
  calc
    _ = ∑ i ∈ s, if d i=1 then (1:ℝ) else 0 := Finset.sum_congr rfl h1
    _ = _ := by rw [← Finset.sum_filter]; simp

theorem sharp_ordered_count [DecidableEq ι] (d : ι → ℝ) (p t : ℕ)
    (hp : 2 ≤ p) (ht : 2 ≤ t) (h0 : ∀ i ∈ s, 0 ≤ d i) (h1 : ∀ i ∈ s, d i ≤ 1)
    (hs : ∑ i ∈ s, d i ≤ (t:ℝ)) :
    (∑ i ∈ s, ∑ j ∈ s.erase i, d i^p*d j^p) ≤ (t:ℝ)*(t-1) ∧
    ((∑ i ∈ s, ∑ j ∈ s.erase i, d i^p*d j^p) = (t:ℝ)*(t-1) ↔
      (∀ i ∈ s, d i=0 ∨ d i=1) ∧ (s.filter (fun i => d i=1)).card=t) := by
  classical
  rw [← ordered_pairs_count]
  obtain ⟨hl,he⟩ := ordered_moment s d p hp (t:ℝ) (by exact_mod_cast ht) h0 h1 hs
  refine ⟨hl, he.trans ?_⟩
  constructor
  · rintro ⟨hb,hd⟩
    refine ⟨hb, ?_⟩
    rw [ones_count s d hb] at hd
    exact_mod_cast hd
  · rintro ⟨hb,hd⟩
    refine ⟨hb,?_⟩
    rw [ones_count s d hb,hd]

section Leaves
variable {V : Type*} [DecidableEq V]

-- All ordered choices of disjoint leaf sets, first in A, second in B.
def leaves (A B : Finset V) (p q : ℕ) : Finset (Σ _ : Finset V, Finset V) :=
  (A.powersetCard p).sigma (fun S => (B \ S).powersetCard q)

theorem leaves_spec (A B : Finset V) (p q : ℕ) (S T : Finset V) :
    (⟨S,T⟩ : Σ _ : Finset V, Finset V) ∈ leaves A B p q ↔
    S ⊆ A ∧ S.card = p ∧ T ⊆ B ∧ T.card = q ∧ Disjoint S T := by
  unfold leaves
  simp only [Finset.mem_sigma, Finset.mem_powersetCard]
  constructor
  · rintro ⟨⟨hs,hsp⟩,ht,htq⟩
    refine ⟨hs,hsp,fun v hv => (Finset.mem_sdiff.mp (ht hv)).1,htq,?_⟩
    exact Finset.disjoint_left.mpr (fun v hv hv' => (Finset.mem_sdiff.mp (ht hv')).2 hv)
  · rintro ⟨hs,hsp,ht,htq,hd⟩
    exact ⟨⟨hs,hsp⟩,fun v hv => Finset.mem_sdiff.mpr ⟨ht hv,fun h => Finset.disjoint_left.mp hd h hv⟩,htq⟩

theorem leaves_count (A B : Finset V) (hAB : A ⊆ B) (p q : ℕ) :
    (leaves A B p q).card = A.card.choose p * (B.card-p).choose q := by
  unfold leaves
  rw [Finset.card_sigma]
  have h : ∀ S ∈ A.powersetCard p, ((B \ S).powersetCard q).card = (B.card-p).choose q := by
    intro S hs
    obtain ⟨hsA,hsC⟩ := Finset.mem_powersetCard.mp hs
    rw [Finset.card_powersetCard, Finset.card_sdiff_of_subset (hsA.trans hAB), hsC]
  rw [Finset.sum_congr rfl h]
  simp

theorem forced_exception_count (C X : Finset V) (p : ℕ) :
    ((X.sigma (fun _ => leaves C C (p-1) p))).card =
      X.card * C.card.choose (p-1) * (C.card-(p-1)).choose p := by
  rw [Finset.card_sigma]
  simp [leaves_count, mul_assoc]

end Leaves

end StarDegreeFormal

#print axioms StarDegreeFormal.scalar_moment
#print axioms StarDegreeFormal.pow_eq_self
#print axioms StarDegreeFormal.moments_le_sum
#print axioms StarDegreeFormal.ordered_moment
#print axioms StarDegreeFormal.ordered_pairs_count
#print axioms StarDegreeFormal.ones_count
#print axioms StarDegreeFormal.sharp_ordered_count
#print axioms StarDegreeFormal.leaves_spec
#print axioms StarDegreeFormal.leaves_count
#print axioms StarDegreeFormal.forced_exception_count
