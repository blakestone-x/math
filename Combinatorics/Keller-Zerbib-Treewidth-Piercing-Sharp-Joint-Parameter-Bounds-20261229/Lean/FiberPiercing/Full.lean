import Mathlib.Tactic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset

namespace FiberPiercingFormal
variable {V U : Type*} [Fintype V] [Fintype U] [DecidableEq V] [DecidableEq U]

def Heavy (c : ℕ) (T : V → Finset U) : Finset V :=
  Finset.univ.filter (fun v => c < (T v).card)

def Variant (s : ℕ) (F : Finset V) (P : V → Finset U) : Prop :=
  ∀ v ∈ F, (P v).card = s

def Hits (F : Finset V) (T P : V → Finset U) : Prop :=
  ∃ v ∈ F, ∃ u, u ∈ T v ∧ u ∈ P v

theorem complement_size (T : Finset U) :
    (Finset.univ \ T).card = Fintype.card U - T.card := by
  simp [Finset.card_sdiff]

theorem any_choice_hits (c : ℕ) (hc : c ≤ Fintype.card U) (T P : Finset U)
    (ht : c < T.card) (hp : P.card = Fintype.card U-c) :
    ∃ u, u ∈ T ∧ u ∈ P := by
  classical
  by_contra! h
  have hs : P ⊆ Finset.univ \ T := by
    intro u hu
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun ht => h u ht hu⟩
  have hh := Finset.card_le_card hs
  rw [complement_size,hp] at hh
  have hT : T.card ≤ Fintype.card U := Finset.card_le_univ _
  omega

theorem avoiding_choice (c : ℕ) (T : Finset U) (ht : T.card ≤ c) :
    ∃ P : Finset U, P.card = Fintype.card U-c ∧ Disjoint T P := by
  classical
  have h : Fintype.card U-c ≤ (Finset.univ \ T).card := by
    rw [complement_size]; omega
  obtain ⟨P,hsub,hcard⟩ := Finset.exists_subset_card_eq h
  refine ⟨P,hcard,Finset.disjoint_left.mpr ?_⟩
  intro u hu hp
  exact (Finset.mem_sdiff.mp (hsub hp)).2 hu

theorem heavy_iff (c : ℕ) (hc : c ≤ Fintype.card U) (F : Finset V)
    (T : V → Finset U) :
    (∀ P, Variant (Fintype.card U-c) F P → Hits F T P) ↔
      ∃ v ∈ F, v ∈ Heavy c T := by
  classical
  constructor
  · intro h
    by_contra! hh
    have ht : ∀ v ∈ F, (T v).card ≤ c := by
      intro v hv
      have h1 := hh v hv
      simp [Heavy] at h1
      exact h1
    have he : ∀ v : V, v ∈ F → ∃ P : Finset U,
        P.card = Fintype.card U-c ∧ Disjoint (T v) P := by
      intro v hv
      exact avoiding_choice c (T v) (ht v hv)
    let P : V → Finset U := fun v => if hv : v ∈ F then Classical.choose (he v hv) else ∅
    have hP : Variant (Fintype.card U-c) F P := by
      intro v hv
      simp only [P, dif_pos hv]
      exact (Classical.choose_spec (he v hv)).1
    obtain ⟨v,hv,u,hu,hu'⟩ := h P hP
    have hdis := (Classical.choose_spec (he v hv)).2
    simp only [P,dif_pos hv] at hu'
    exact Finset.disjoint_left.mp hdis hu hu'
  · rintro ⟨v,hv,ht⟩ P hp
    simp [Heavy] at ht
    obtain ⟨u,hu,hu'⟩ := any_choice_hits c hc (T v) (P v) ht (hp v hv)
    exact ⟨v,hv,u,hu,hu'⟩

omit [Fintype U] [DecidableEq V] [DecidableEq U] in
theorem heavy_cost (c : ℕ) (T : V → Finset U) :
    (c+1)*(Heavy c T).card ≤ ∑ v, (T v).card := by
  classical
  have h : ∑ v ∈ Heavy c T, (c+1) ≤ ∑ v ∈ Heavy c T, (T v).card := by
    apply Finset.sum_le_sum
    intro v hv
    simp [Heavy] at hv
    omega
  have hh : ∑ v ∈ Heavy c T, (T v).card ≤ ∑ v, (T v).card :=
    Finset.sum_le_sum_of_subset (Finset.subset_univ _)
  simp at h
  rw [Nat.mul_comm] at h
  exact h.trans hh

def Pierces (F : Finset (Finset V)) (S : Finset V) : Prop :=
  ∀ f ∈ F, ∃ v ∈ f, v ∈ S

def PiercesVariants (c : ℕ) (F : Finset (Finset V)) (T : V → Finset U) : Prop :=
  ∀ f ∈ F, ∀ P, Variant (Fintype.card U-c) f P → Hits f T P

theorem exact_heavy (c : ℕ) (hc : c ≤ Fintype.card U)
    (F : Finset (Finset V)) (T : V → Finset U) :
    PiercesVariants c F T ↔ Pierces F (Heavy c T) := by
  unfold PiercesVariants Pierces
  constructor
  · intro h f hf; exact (heavy_iff c hc f T).mp (h f hf)
  · intro h f hf; exact (heavy_iff c hc f T).mpr (h f hf)

theorem exact_minimum (c : ℕ) (hc : c < Fintype.card U) (F : Finset (Finset V))
    (S : Finset V) (hS : Pierces F S)
    (hmin : ∀ R, Pierces F R → S.card ≤ R.card) :
    (∀ T : V → Finset U, PiercesVariants c F T →
      (c+1)*S.card ≤ ∑ v, (T v).card) ∧
    (∃ T : V → Finset U, PiercesVariants c F T ∧
       ∑ v, (T v).card = (c+1)*S.card) := by
  classical
  constructor
  · intro T hT
    exact le_trans (Nat.mul_le_mul_left _ (hmin _ ((exact_heavy c hc.le F T).mp hT)))
      (heavy_cost c T)
  · obtain ⟨B,hB,hcard⟩ := Finset.exists_subset_card_eq
      (s := (Finset.univ : Finset U)) (by simpa using Nat.succ_le_of_lt hc)
    let T : V → Finset U := fun v => if v ∈ S then B else ∅
    have hh : Heavy c T = S := by
      ext v
      by_cases hv : v ∈ S <;> simp [Heavy,T,hv,hcard]
    refine ⟨T,(exact_heavy c hc.le F T).mpr (hh ▸ hS),?_⟩
    have ht : ∀ v : V, (T v).card = if v ∈ S then c+1 else 0 := by
      intro v
      by_cases hv : v ∈ S <;> simp [T,hv,hcard]
    simp only [ht]
    rw [← Finset.sum_filter]
    simp [Nat.mul_comm]

omit [Fintype V] [DecidableEq V] in
theorem shared_fiber {I : Type*} [Fintype I] [DecidableEq I]
    (c : ℕ) (hr : Fintype.card I * c < Fintype.card U)
    (A : I → Finset V) (P : I → V → Finset U)
    (hP : ∀ i, Variant (Fintype.card U-c) (A i) (P i))
    (v : V) (hv : ∀ i, v ∈ A i) (hc : c ≤ Fintype.card U) :
    ∃ u : U, ∀ i, u ∈ P i v := by
  classical
  let B : I → Finset U := fun i => Finset.univ \ P i v
  have hb : ∀ i, (B i).card = c := by
    intro i
    dsimp [B]
    rw [complement_size, hP i v (hv i)]
    omega
  let E := Finset.univ.biUnion B
  have hE : E.card < Fintype.card U := by
    have h := Finset.card_biUnion_le (s := Finset.univ) (t := B)
    simp only [hb, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h
    exact lt_of_le_of_lt h hr
  have hn : (Finset.univ \ E).Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro he
    have h := complement_size E
    rw [he, Finset.card_empty] at h
    omega
  obtain ⟨u,hu⟩ := hn
  refine ⟨u,fun i => ?_⟩
  by_contra hu'
  have hmem : u ∈ E := Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ _,Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hu'⟩⟩
  exact (Finset.mem_sdiff.mp hu).2 hmem

end FiberPiercingFormal

#print axioms FiberPiercingFormal.complement_size
#print axioms FiberPiercingFormal.any_choice_hits
#print axioms FiberPiercingFormal.avoiding_choice
#print axioms FiberPiercingFormal.heavy_iff
#print axioms FiberPiercingFormal.heavy_cost
#print axioms FiberPiercingFormal.exact_heavy
#print axioms FiberPiercingFormal.exact_minimum
#print axioms FiberPiercingFormal.shared_fiber
