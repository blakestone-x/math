import Pole.Prefix
namespace Pole
noncomputable section
open Classical Finset
variable {U : Type*} [Fintype U] {n h : ℕ}
/- Every subfamily of a full-size exact cover has full cardinality of its union. -/
omit [Fintype U] in theorem subcover_card (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    {A B : Finset (Fin n)} (hAB : A⊆B) (hB : (cover S B).card=3*B.card) :
    (cover S A).card=3*A.card := by
  have he : A∪(B\A)=B := by ext x; have ha : x∈A→x∈B := fun ha=>hAB ha; simp only [Finset.mem_union,Finset.mem_sdiff]; tauto
  have h1 := cover_card_le S hS A
  have h2 := cover_card_le S hS (B\A)
  have h3 := Finset.card_union_le (cover S A) (cover S (B\A))
  rw [←cover_union,he,hB] at h3
  rw [Finset.card_sdiff_of_subset hAB] at h2
  have hc := Finset.card_le_card hAB
  omega
/- Pairwise disjointness is forced by maximal union size. -/
omit [Fintype U] in theorem exact_disjoint (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    {A : Finset (Fin n)} (hA : (cover S A).card=3*A.card) :
    ∀ i∈A,∀ j∈A,i≠j→Disjoint (S i) (S j) := by
  intro i hi j hj hij
  have hsub : ({i,j}:Finset (Fin n))⊆A := by intro k hk; simp at hk; rcases hk with rfl|rfl <;> assumption
  have h := subcover_card S hS hsub hA
  have hc : cover S ({i,j}:Finset (Fin n))=S i∪S j := by ext x; simp [cover]
  rw [hc,Finset.card_insert_of_notMem (by simpa using hij),Finset.card_singleton] at h
  have hh := Finset.card_union_add_card_inter (S i) (S j)
  rw [h,hS,hS] at hh
  exact Finset.disjoint_iff_inter_eq_empty.mpr (Finset.card_eq_zero.mp (show (S i∩S j).card=0 by omega))
/-- Maximal-pole pref condition is both necessary and sufficient at every positive index. -/
theorem exact_vanish_below (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (hm : Fintype.card U=3*h) (σ : Equiv.Perm (Fin n))
    (hcover : exactCover S (pref σ h) h) {k : ℕ} (hk : k≤h) (hn : h≤n) :
    vanish S σ Finset.univ k := by
  rw [vanish_prefix_iff S hS]
  refine ⟨?_,Finset.subset_univ _⟩
  have hh : (cover S (pref σ h)).card=3*(pref σ h).card := by
    rw [hcover.2,hcover.1,Finset.card_univ,hm]
  have hc := subcover_card S hS (prefix_mono σ hk) hh
  rw [prefix_card,min_eq_right (hk.trans hn)] at hc
  exact hc

def vanIndices (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) : Finset ℕ :=
  (Finset.Icc 1 n).filter (vanish S σ J)
theorem vanIndices_subset (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) : vanIndices S σ J⊆Finset.Icc 1 h := by
  intro k hk
  obtain ⟨hk0,hv⟩ := Finset.mem_filter.mp hk
  rw [Finset.mem_Icc] at hk0 ⊢
  exact ⟨hk0.1,le_of_not_gt (fun hk'=>no_vanish_above S hS hm σ J hk' hv)⟩
theorem vanIndices_card_le (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) : (vanIndices S σ J).card≤h := by
  have hh := Finset.card_le_card (vanIndices_subset S hS hm σ J)
  simpa using hh
theorem vanIndices_top_iff (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hpos : 0<h) (hn : h≤n) (σ : Equiv.Perm (Fin n)) (J : Finset U) :
    (vanIndices S σ J).card=h ↔ J=Finset.univ∧exactCover S (pref σ h) h := by
  constructor
  · intro he
    have hEq : vanIndices S σ J=Finset.Icc 1 h :=
      Finset.eq_of_subset_of_card_le (vanIndices_subset S hS hm σ J) (by simp [he])
    have hh : h∈vanIndices S σ J := by rw [hEq,Finset.mem_Icc]; exact ⟨hpos,le_rfl⟩
    exact (top_vanish_iff S hS hm hn σ J).mp (Finset.mem_filter.mp hh).2
  · rintro ⟨rfl,hcover⟩
    have he : vanIndices S σ Finset.univ=Finset.Icc 1 h := by
      apply Finset.Subset.antisymm (vanIndices_subset S hS hm σ _)
      intro k hk
      rw [Finset.mem_Icc] at hk
      exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hk.1,hk.2.trans hn⟩,exact_vanish_below S hS hm σ hcover hk.2 hn⟩
    simp [he]
end
end Pole

#print axioms Pole.subcover_card
#print axioms Pole.exact_disjoint
#print axioms Pole.exact_vanish_below
#print axioms Pole.vanIndices
#print axioms Pole.vanIndices_subset
#print axioms Pole.vanIndices_card_le
#print axioms Pole.vanIndices_top_iff
