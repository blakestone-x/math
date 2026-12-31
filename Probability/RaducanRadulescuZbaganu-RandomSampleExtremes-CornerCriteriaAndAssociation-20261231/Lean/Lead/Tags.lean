import Lead.Core
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

def oneTag (i : I) (A C : Set Ω) : Set (I → Ω) := Set.univ.pi (fun k => if k = i then A else C)

def twoTags (i j : I) (A B C : Set Ω) : Set (I → Ω) := Set.univ.pi (fun k => if k = i then A else if k = j then B else C)

theorem oneTag_measure (μ : Measure Ω) [IsProbabilityMeasure μ] (i : I) (A C : Set Ω) :
    iid μ (oneTag i A C) = μ A * μ C ^ (Fintype.card I-1) := by
  rw [oneTag,iid,Measure.pi_pi,← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
  simp only [if_pos rfl]
  congr 1
  calc
    _ = ∏ _k ∈ (Finset.univ : Finset I).erase i, μ C := by
      apply Finset.prod_congr rfl
      intro k hk; simp [Finset.ne_of_mem_erase hk]
    _ = _ := by simp [Finset.card_erase_of_mem]

theorem oneTag_disjoint (A C : Set Ω) (hac : Disjoint A C) : Pairwise (fun i j : I => Disjoint (oneTag i A C) (oneTag j A C)) := by
  intro i j hij
  rw [Set.disjoint_left]
  intro x hi hj
  have hA : x i ∈ A := by simpa [oneTag] using hi i (by simp)
  have hC : x i ∈ C := by simpa [oneTag,hij] using hj i (by simp)
  exact Set.disjoint_left.mp hac hA hC

theorem oneTag_leader (z : Ω → J → ℝ) (u : J → ℝ) (A C : Set Ω) (ha : A ⊆ upper z u) (hc : C ⊆ lower z u) (i : I) :
    oneTag i A C ⊆ leader z := by
  intro x hx
  have hA : x i ∈ A := by simpa [oneTag] using hx i (by simp)
  refine ⟨i,fun k j => ?_⟩
  by_cases h : k = i
  · subst k; rfl
  · have hC : x k ∈ C := by simpa [oneTag,h] using hx k (by simp)
    exact le_trans (hc hC j) (ha hA j)

theorem tagged_lower_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ)
    (A C : Set Ω) (hA : MeasurableSet A) (hC : MeasurableSet C) (hd : Disjoint A C)
    (ha : A ⊆ upper z u) (hc : C ⊆ lower z u) :
    (Fintype.card I : ℝ≥0∞)*μ A*μ C^(Fintype.card I-1) ≤ iid (I:=I) μ (leader z) := by
  calc
    _ = iid μ (⋃ i : I, oneTag i A C) := by
      rw [measure_iUnion (oneTag_disjoint A C hd) (fun i => MeasurableSet.pi (Set.to_countable _) (fun k _ => by split <;> assumption)),tsum_fintype]
      simp [oneTag_measure,nsmul_eq_mul,mul_assoc]
    _ ≤ _ := measure_mono (iUnion_subset (oneTag_leader z u A C ha hc))

theorem twoTag_measure (μ : Measure Ω) [IsProbabilityMeasure μ] (i j : I) (hij : i ≠ j) (A B C : Set Ω) :
    iid μ (twoTags i j A B C) = μ A * μ B * μ C ^ (Fintype.card I-2) := by
  rw [twoTags,iid,Measure.pi_pi,← Finset.mul_prod_erase _ _ (Finset.mem_univ i),← Finset.mul_prod_erase _ _ (by simp [Ne.symm hij] : j ∈ (Finset.univ : Finset I).erase i)]
  simp only [if_pos rfl,if_neg (Ne.symm hij)]
  rw [mul_assoc]
  congr 2
  calc
    _ = ∏ _k ∈ ((Finset.univ : Finset I).erase i).erase j, μ C := by
      apply Finset.prod_congr rfl
      intro k hk; simp [Finset.ne_of_mem_erase hk,Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hk)]
    _ = _ := by simp [Finset.card_erase_of_mem,Ne.symm hij,Nat.sub_sub]

theorem twoTag_disjoint (A B C : Set Ω) (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C) :
    (↑((Finset.univ : Finset I).offDiag) : Set (I×I)).PairwiseDisjoint (fun p => twoTags p.1 p.2 A B C) := by
  intro p hp q hq hpq
  change Disjoint (twoTags p.1 p.2 A B C) (twoTags q.1 q.2 A B C)
  rw [Set.disjoint_left]
  intro x hxp hxq
  have hp' : p.1 ≠ p.2 := (Finset.mem_offDiag.mp hp).2.2
  have hq' : q.1 ≠ q.2 := (Finset.mem_offDiag.mp hq).2.2
  have hA : x p.1 ∈ A := by simpa [twoTags] using hxp p.1 (by simp)
  have hB : x p.2 ∈ B := by simpa [twoTags,Ne.symm hp'] using hxp p.2 (by simp)
  by_cases h1 : p.1 = q.1
  · have h2 : p.2 ≠ q.2 := fun h => hpq (Prod.ext h1 h)
    have h21 : p.2 ≠ q.1 := by rw [← h1]; exact Ne.symm hp'
    have hC : x p.2 ∈ C := by simpa [twoTags,h21,h2] using hxq p.2 (by simp)
    exact Set.disjoint_left.mp hbc hB hC
  · by_cases h2 : p.1 = q.2
    · have hB' : x p.1 ∈ B := by simpa [twoTags,h1,h2,Ne.symm hq'] using hxq p.1 (by simp)
      exact Set.disjoint_left.mp hab hA hB'
    · have hC : x p.1 ∈ C := by simpa [twoTags,h1,h2,Ne.symm hq'] using hxq p.1 (by simp)
      exact Set.disjoint_left.mp hac hA hC

theorem twoTag_extremes (z : Ω → J → ℝ) (l u : J → ℝ) (A B C : Set Ω)
    (hlu : ∀ j, l j ≤ u j) (ha : A ⊆ upper z u) (hb : B ⊆ lower z l)
    (hc1 : C ⊆ upper z l) (hc2 : C ⊆ lower z u) (i j : I) (hij : i ≠ j) :
    twoTags i j A B C ⊆ extremes z := by
  intro x hx
  have hA : x i ∈ A := by simpa [twoTags] using hx i (by simp)
  have hB : x j ∈ B := by simpa [twoTags,Ne.symm hij] using hx j (by simp)
  constructor
  · refine ⟨i,fun k r => ?_⟩
    by_cases hi : k = i
    · subst k; rfl
    by_cases hj : k = j
    · subst k; exact le_trans (hb hB r) (le_trans (hlu r) (ha hA r))
    · have hC : x k ∈ C := by simpa [twoTags,hi,hj] using hx k (by simp)
      exact le_trans (hc2 hC r) (ha hA r)
  · refine ⟨j,fun k r => ?_⟩
    by_cases hj : k = j
    · subst k; rfl
    by_cases hi : k = i
    · subst k; exact le_trans (hb hB r) (le_trans (hlu r) (ha hA r))
    · have hC : x k ∈ C := by simpa [twoTags,hi,hj] using hx k (by simp)
      exact le_trans (hb hB r) (hc1 hC r)

theorem tagged_extremes_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (l u : J → ℝ)
    (A B C : Set Ω) (hA : MeasurableSet A) (hB : MeasurableSet B) (hC : MeasurableSet C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    (hlu : ∀ j, l j ≤ u j) (ha : A ⊆ upper z u) (hb : B ⊆ lower z l)
    (hc1 : C ⊆ upper z l) (hc2 : C ⊆ lower z u) :
    (((Fintype.card I)*(Fintype.card I-1) : ℕ) : ℝ≥0∞)*μ A*μ B*μ C^(Fintype.card I-2) ≤ iid (I:=I) μ (extremes z) := by
  let S := (Finset.univ : Finset I).offDiag
  calc
    _ = iid μ (⋃ p ∈ S, twoTags p.1 p.2 A B C) := by
      rw [measure_biUnion_finset (twoTag_disjoint A B C hab hac hbc) (fun p _ => MeasurableSet.pi (Set.to_countable _) (fun k _ => by split <;> first | exact hA | (split <;> assumption)))]
      have hcard : S.card = Fintype.card I*(Fintype.card I-1) := by simp [S,Finset.offDiag_card,Nat.mul_sub_left_distrib]
      calc
        _ = ∑ _p ∈ S, μ A*μ B*μ C^(Fintype.card I-2) := by simp [Finset.sum_const,nsmul_eq_mul,hcard,mul_assoc]
        _ = _ := by
          apply Finset.sum_congr rfl
          intro p hp
          rw [twoTag_measure μ p.1 p.2 (Finset.mem_offDiag.mp hp).2.2]
    _ ≤ _ := measure_mono (by
      intro x hx
      obtain ⟨p,hp,hx⟩ := mem_iUnion₂.mp hx
      exact twoTag_extremes z l u A B C hlu ha hb hc1 hc2 p.1 p.2 (Finset.mem_offDiag.mp hp).2.2 hx)

end Lead

#print axioms Lead.oneTag
#print axioms Lead.twoTags
#print axioms Lead.oneTag_measure
#print axioms Lead.oneTag_disjoint
#print axioms Lead.oneTag_leader
#print axioms Lead.tagged_lower_bound
#print axioms Lead.twoTag_measure
#print axioms Lead.twoTag_disjoint
#print axioms Lead.twoTag_extremes
#print axioms Lead.tagged_extremes_bound
