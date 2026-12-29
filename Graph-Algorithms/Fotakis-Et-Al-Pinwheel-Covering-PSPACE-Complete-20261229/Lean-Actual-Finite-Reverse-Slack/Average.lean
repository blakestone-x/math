import Mathlib.Algebra.Group.Fin.Basic
import FullDays
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Data.Finset.Card
open scoped BigOperators
namespace Pinwheel

-- Finite integer periodic averaging; length may exceed the period, counting repetitions.
variable {P : ℕ} [NeZero P]
def stepSlot (s : Fin P) (k : ℕ) : Fin P := s+(⟨k%P,Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne P))⟩ : Fin P)

def windowDev (d : Fin P→ℕ) (W : ℕ) (s : Fin P) : ℕ := ∑ k∈Finset.range W,d (stepSlot s k)

theorem stepSlot_perm (k : ℕ) : Function.Bijective (fun s : Fin P=>stepSlot s k) := by
  unfold stepSlot
  exact (Equiv.addRight (⟨k%P,Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne P))⟩ : Fin P)).bijective

theorem window_average (d : Fin P→ℕ) (W : ℕ) : ∑ s,windowDev d W s = W*∑ s,d s := by
  unfold windowDev
  rw [Finset.sum_comm]
  have h : ∀ k,∑ s,d (stepSlot s k)=∑ s,d s := by
    intro k
    exact Fintype.sum_equiv (Equiv.ofBijective _ (stepSlot_perm k)) _ _ (fun _=>rfl)
  simp_rw [h]
  simp

def deviationBad (d : Fin P→ℕ) (W E : ℕ) : Finset (Fin P) := Finset.univ.filter (fun s=>E<windowDev d W s)

theorem bad_deviation_bound (d : Fin P→ℕ) (W E : ℕ) : (E+1)*(deviationBad d W E).card≤W*∑ s,d s := by
  rw [←window_average]
  have hh : ∑ s∈deviationBad d W E,(E+1)≤∑ s∈deviationBad d W E,windowDev d W s := by
    apply Finset.sum_le_sum
    intro s hs; exact Nat.succ_le_of_lt (Finset.mem_filter.mp hs).2
  have hs := Finset.sum_le_sum_of_subset (f:=windowDev d W) (Finset.subset_univ (deviationBad d W E))
  simpa [Nat.mul_comm] using hh.trans hs

def endpointBad (B : Finset (Fin P)) (k : ℕ) : Finset (Fin P) := Finset.univ.filter (fun s=>stepSlot s k∈B)

theorem endpoint_bad_card (B : Finset (Fin P)) (k : ℕ) : (endpointBad B k).card=B.card := by
  have he : (endpointBad B k).image (fun s=>stepSlot s k)=B := by
    ext t
    constructor
    · intro ht
      obtain ⟨s,hs,rfl⟩ := Finset.mem_image.mp ht
      exact (Finset.mem_filter.mp hs).2
    · intro ht
      obtain ⟨s,rfl⟩ := (stepSlot_perm k).2 t
      exact Finset.mem_image.mpr ⟨s,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ht⟩,rfl⟩
  calc
    _ = ((endpointBad B k).image (fun s=>stepSlot s k)).card := (Finset.card_image_of_injective _ (stepSlot_perm k).1).symm
    _ = _ := congrArg Finset.card he

-- One start meets the total-deviation budget and both endpoint coverage requirements.
theorem good_window_exists (d : Fin P→ℕ) (B : Finset (Fin P)) (W E k : ℕ)
    (h : W*(∑ s,d s)/(E+1)+2*B.card<P) : ∃ s : Fin P,windowDev d W s≤E ∧ s∉B ∧ stepSlot s k∉B := by
  let D := deviationBad d W E
  have hd : D.card≤W*(∑ s,d s)/(E+1) := (Nat.le_div_iff_mul_le (by omega)).mpr (by rw [Nat.mul_comm]; exact bad_deviation_bound d W E)
  have hb := endpoint_bad_card B k
  have hcard : (D∪B∪endpointBad B k).card<P := by
    have h1 := Finset.card_union_le (D∪B) (endpointBad B k)
    have h2 := Finset.card_union_le D B
    omega
  obtain ⟨s,hs⟩ : ∃ s : Fin P,s∉(D∪B)∪endpointBad B k := by
    by_contra! hh
    have hsub : (Finset.univ : Finset (Fin P))⊆D∪B∪endpointBad B k := fun s _=>hh s
    have hc := Finset.card_le_card hsub
    rw [Finset.card_univ,Fintype.card_fin] at hc; omega
  have hs' : s∉D ∧ s∉B ∧ s∉endpointBad B k := by simpa [Finset.mem_union,not_or, and_assoc] using hs
  have hD : ¬E<windowDev d W s := fun hh=>hs'.1 (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩)
  exact ⟨s,le_of_not_gt hD,hs'.2.1,fun he=>hs'.2.2 (Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩)⟩

-- Every long-gap interval contributes at most twice its absolute deviation.
theorem big_gap_bound (g b : ℕ) (h : 2*b<g) : g≤2*(g-b) := by omega

variable {K : Type*} [Fintype K] [DecidableEq K]
def badGapSlots (start : K→Fin P) (g b : K→ℕ) : Finset (Fin P) :=
  (Finset.univ.filter (fun i=>2*b i<g i)).biUnion (fun i=>(Finset.range (g i)).image (fun k=>stepSlot (start i) k))

omit [DecidableEq K] in
theorem bad_gap_slot_bound (start : K→Fin P) (g b : K→ℕ) :
    (badGapSlots start g b).card≤2*∑ i,((g i-b i)+(b i-g i)) := by
  unfold badGapSlots
  refine Finset.card_biUnion_le.trans ?_
  calc
    _ ≤ ∑ i∈Finset.univ.filter (fun i=>2*b i<g i),g i := by
      apply Finset.sum_le_sum
      intro i _
      exact Finset.card_image_le.trans_eq (Finset.card_range _)
    _ ≤ ∑ i∈Finset.univ.filter (fun i=>2*b i<g i),2*((g i-b i)+(b i-g i)) := by
      apply Finset.sum_le_sum
      intro i hi
      have hh := big_gap_bound (g i) (b i) (Finset.mem_filter.mp hi).2
      omega
    _ ≤ ∑ i,2*((g i-b i)+(b i-g i)) := Finset.sum_le_sum_of_subset (Finset.subset_univ _)
    _ = _ := by rw [Finset.mul_sum]
end Pinwheel

#print axioms Pinwheel.stepSlot
#print axioms Pinwheel.windowDev
#print axioms Pinwheel.stepSlot_perm
#print axioms Pinwheel.window_average
#print axioms Pinwheel.deviationBad
#print axioms Pinwheel.bad_deviation_bound
#print axioms Pinwheel.endpointBad
#print axioms Pinwheel.endpoint_bad_card
#print axioms Pinwheel.good_window_exists
#print axioms Pinwheel.big_gap_bound
#print axioms Pinwheel.badGapSlots
#print axioms Pinwheel.bad_gap_slot_bound
