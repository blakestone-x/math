import Mathlib.Probability.Independence.Basic
import Mathlib.Data.Finset.Powerset
open Finset MeasureTheory ProbabilityTheory
namespace ErdosHall
noncomputable section
def EqualTriple (E F G : Finset ℕ) : Prop :=
  E≠F ∧ E≠G ∧ F≠G ∧ (∑ j ∈ E,j) = (∑ j ∈ F,j) ∧ (∑ j ∈ E,j) = (∑ j ∈ G,j)
def blockSuccess {Ω : Type*} (Z : ℕ → Set Ω) (B : Finset ℕ) : Set Ω :=
  {ω | ∃ E F G : Finset ℕ, E⊆B ∧ F⊆B ∧ G⊆B ∧ EqualTriple E F G ∧
    ∀ j ∈ E ∪ F ∪ G, ω ∈ Z j}
def blockFailure {Ω : Type*} (Z : ℕ → Set Ω) (B : Finset ℕ) : Set Ω :=
  (blockSuccess Z B)ᶜ
theorem blockFailure_measurable {Ω : Type*} [MeasurableSpace Ω] (Z : ℕ → Set Ω) (B : Finset ℕ)
    (hZ : ∀ i ∈ B, MeasurableSet (Z i)) : MeasurableSet (blockFailure Z B) := by
  classical
  have he : blockSuccess Z B =
      ⋃ E : Finset ℕ, ⋃ F : Finset ℕ, ⋃ G : Finset ℕ,
        if E⊆B ∧ F⊆B ∧ G⊆B ∧ EqualTriple E F G then ⋂ j ∈ E ∪ F ∪ G, Z j else ∅ := by
    ext ω
    simp only [blockSuccess, Set.mem_setOf_eq, Set.mem_iUnion]
    constructor
    · rintro ⟨E,F,G,hE,hF,hG,ht,h⟩
      exact ⟨E,F,G,by simpa [hE,hF,hG,ht] using h⟩
    · rintro ⟨E,F,G,h⟩
      split at h
      · rename_i hv
        exact ⟨E,F,G,hv.1,hv.2.1,hv.2.2.1,hv.2.2.2,by simpa using h⟩
      · contradiction
  unfold blockFailure
  rw [he]
  apply MeasurableSet.compl
  apply MeasurableSet.iUnion; intro E
  apply MeasurableSet.iUnion; intro F
  apply MeasurableSet.iUnion; intro G
  split
  · rename_i hv
    apply Finset.measurableSet_biInter
    intro j hj
    apply hZ j
    simp only [Finset.mem_union] at hj
    rcases hj with (h|h)|h
    · exact hv.1 h
    · exact hv.2.1 h
    · exact hv.2.2.1 h
  · exact MeasurableSet.empty
theorem blockFailure_antitone {Ω : Type*} (Z : ℕ → Set Ω) {B C : Finset ℕ} (h : B⊆C) :
    blockFailure Z C ⊆ blockFailure Z B := by
  intro ω hω hs
  apply hω
  rcases hs with ⟨E,F,G,hE,hF,hG,ht,hz⟩
  exact ⟨E,F,G,hE.trans h,hF.trans h,hG.trans h,ht,hz⟩
theorem block_failures_product {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (Z : ℕ → Set Ω) (B : ℕ → Finset ℕ)
    (hZ : ∀ i, MeasurableSet (Z i)) (hind : iIndepSet Z μ)
    (s : Finset ℕ) (hp : (s : Set ℕ).Pairwise (fun i j => Disjoint (B i) (B j))) :
    μ (⋂ i ∈ s, blockFailure Z (B i)) = ∏ i ∈ s, μ (blockFailure Z (B i)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s has ih =>
    have hp' : (s : Set ℕ).Pairwise (fun i j => Disjoint (B i) (B j)) := hp.mono (by simp)
    let U : Set ℕ := ⋃ i ∈ s, (B i : Set ℕ)
    have hdis : Disjoint (B a : Set ℕ) U := by
      rw [Set.disjoint_left]
      intro j hj hU
      simp only [U,Set.mem_iUnion,Finset.mem_coe] at hU
      obtain ⟨i,hi,hji⟩ := hU
      have hD := hp (by simp) (by simp [hi]) (ne_of_mem_of_not_mem hi has).symm
      exact Finset.disjoint_left.mp hD hj hji
    have hI := hind.indep_generateFrom_of_disjoint hZ (B a : Set ℕ) U hdis
    have hA : @MeasurableSet Ω (MeasurableSpace.generateFrom {t | ∃ n ∈ (B a : Set ℕ), Z n=t})
        (blockFailure Z (B a)) := by
      apply @blockFailure_measurable Ω (MeasurableSpace.generateFrom {t | ∃ n ∈ (B a : Set ℕ), Z n=t}) Z (B a)
      intro j hj
      exact MeasurableSpace.measurableSet_generateFrom ⟨j,hj,rfl⟩
    have hS : @MeasurableSet Ω (MeasurableSpace.generateFrom {t | ∃ n ∈ U, Z n=t})
        (⋂ i ∈ s, blockFailure Z (B i)) := by
      apply Finset.measurableSet_biInter
      intro i hi
      apply @blockFailure_measurable Ω (MeasurableSpace.generateFrom {t | ∃ n ∈ U, Z n=t}) Z (B i)
      intro j hj
      exact MeasurableSpace.measurableSet_generateFrom ⟨j,by simpa [U] using (show ∃ k∈s,j∈B k from ⟨i,hi,hj⟩),rfl⟩
    have he := (hI.indepSet_of_measurableSet hA hS).measure_inter_eq_mul
    rw [Finset.set_biInter_insert, Finset.prod_insert has,he,ih hp']
theorem block_amplification {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (Z : ℕ → Set Ω) (B : ℕ → Finset ℕ) (C s : Finset ℕ)
    (hZ : ∀ i, MeasurableSet (Z i)) (hind : iIndepSet Z μ)
    (hp : (s : Set ℕ).Pairwise (fun i j => Disjoint (B i) (B j)))
    (hB : ∀ i ∈ s, B i⊆C) (δ : ENNReal)
    (hδ : ∀ i ∈ s, μ (blockFailure Z (B i)) ≤ δ) :
    μ (blockFailure Z C) ≤ δ ^ s.card := by
  calc
    μ (blockFailure Z C) ≤ μ (⋂ i ∈ s, blockFailure Z (B i)) := by
      apply measure_mono
      intro ω hω
      simp only [Set.mem_iInter]
      exact fun i hi => blockFailure_antitone Z (hB i hi) hω
    _ = ∏ i ∈ s, μ (blockFailure Z (B i)) := block_failures_product μ Z B hZ hind s hp
    _ ≤ δ ^ s.card := by
      rw [←Finset.prod_const]
      exact Finset.prod_le_prod' hδ
end
end ErdosHall

#print axioms ErdosHall.EqualTriple
#print axioms ErdosHall.blockSuccess
#print axioms ErdosHall.blockFailure
#print axioms ErdosHall.blockFailure_measurable
#print axioms ErdosHall.blockFailure_antitone
#print axioms ErdosHall.block_failures_product
#print axioms ErdosHall.block_amplification
