import Mathlib.Tactic
open Finset
namespace PairedPalette
theorem private_free_large {c : ℕ} (hc : 1≤c)
    (core : Fin (2*c) → ℕ) (hcore : Function.Injective core)
    (P : Finset ℕ) (hP : P⊆univ.image core)
    (hW : ∀ W : Finset (Fin (2*c)), W.card=c-1 → ∃ a∈P, ∀ u∈W, core u≠a) :
    c≤P.card := by
  by_contra! h
  let S : Finset (Fin (2*c)) := univ.filter (fun u => core u∈P)
  have hSim : S.image core⊆P := by
    intro a ha
    obtain ⟨u,hu,rfl⟩ := mem_image.mp ha
    exact (mem_filter.mp hu).2
  have hcard := card_le_card hSim
  rw [card_image_of_injective _ hcore] at hcard
  obtain ⟨W,hSW,hWcard⟩ := exists_superset_card_eq (show S.card≤c-1 by omega)
      (show c-1≤Fintype.card (Fin (2*c)) by simp; omega)
  obtain ⟨a,ha,hn⟩ := hW W hWcard
  obtain ⟨u,_,heu⟩ := mem_image.mp (hP ha)
  have hu : u∈S := mem_filter.mpr ⟨mem_univ _,by rwa [heu]⟩
  exact hn u (hSW hu) heu
theorem palette_lower {c : ℕ} (hc : 4≤c)
    (core : Fin (2*c) → ℕ) (hcore : Function.Injective core)
    (P : Fin c → Finset ℕ)
    (hpair : ∀ i j, i≠j → Disjoint (P i) (P j))
    (hW : ∀ (i : Fin c) (W : Finset (Fin (2*c))), W.card=c-1 →
      ∃ a∈P i, ∀ u∈W,core u≠a) :
    3*c-2≤(univ.image core ∪ (univ.biUnion P)).card := by
  classical
  let C : Finset ℕ := univ.image core
  let T := univ.filter (fun i : Fin c => P i⊆C)
  let U : Finset (Fin c) := univ \ T
  have hC : C.card=2*c := by simp [C,card_image_of_injective _ hcore]
  have hPbig : ∀ i∈T,c≤(P i).card := by
    intro i hi
    exact private_free_large (by omega) core hcore (P i) (mem_filter.mp hi).2 (hW i)
  have hsub : T.biUnion P⊆C := by
    intro a ha
    obtain ⟨i,hi,hai⟩ := mem_biUnion.mp ha
    exact (mem_filter.mp hi).2 hai
  have hdis : (↑T : Set (Fin c)).PairwiseDisjoint P := by
    intro i _ j _ hij
    exact hpair i j hij
  have hcard := card_le_card hsub
  rw [card_biUnion hdis,hC] at hcard
  have hs := sum_le_sum (fun i hi => hPbig i hi)
  simp only [sum_const,nsmul_eq_mul] at hs
  change T.card*c≤∑ i∈T,(P i).card at hs
  have hT : T.card≤2 := by
    by_contra! h
    have hh := Nat.mul_le_mul_right c (show 3≤T.card by omega)
    omega
  have hU : U.card=c-T.card := by simp [U,card_sdiff]
  let Q := fun i : Fin c => P i \ C
  have hQ : ∀ i∈U,1≤(Q i).card := by
    intro i hi
    have hn : ¬P i⊆C := by
      intro h
      exact (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨mem_univ _,h⟩)
    exact card_pos.mpr (sdiff_nonempty.mpr hn)
  have hdisQ : (↑U : Set (Fin c)).PairwiseDisjoint Q := by
    intro i _ j _ hij
    exact (hpair i j hij).mono sdiff_subset sdiff_subset
  have hsQ := sum_le_sum (fun i hi => hQ i hi)
  simp only [sum_const,nsmul_one] at hsQ
  rw [← card_biUnion hdisQ] at hsQ
  change U.card≤(U.biUnion Q).card at hsQ
  have hdisC : Disjoint C (U.biUnion Q) := by
    apply disjoint_left.mpr
    intro a ha hb
    obtain ⟨i,hi,hai⟩ := mem_biUnion.mp hb
    exact (mem_sdiff.mp hai).2 ha
  have hin : C ∪ U.biUnion Q⊆C ∪ univ.biUnion P := by
    intro a ha
    rcases mem_union.mp ha with ha|ha
    · exact mem_union_left _ ha
    · obtain ⟨i,hi,hai⟩ := mem_biUnion.mp ha
      exact mem_union_right _ (mem_biUnion.mpr ⟨i,mem_univ _,(mem_sdiff.mp hai).1⟩)
  have hb := card_le_card hin
  rw [card_union_of_disjoint hdisC,hC] at hb
  change 3*c-2≤(C ∪ univ.biUnion P).card
  omega
theorem actual_coloring_lower {c : ℕ} (hc : 4≤c)
    (core : Fin (2*c) → ℕ) (hcore : Function.Injective core)
    (col : Fin c → {W : Finset (Fin (2*c)) // W.card=c-1} → ℕ)
    (hcross : ∀ i j, i≠j → ∀ W Z, col i W≠col j Z)
    (hcoreedge : ∀ i W u, u∈W.val → core u≠col i W) :
    let P := fun i => univ.image (col i)
    3*c-2≤(univ.image core ∪ univ.biUnion P).card := by
  classical
  dsimp
  apply palette_lower hc core hcore
  · intro i j hij
    apply disjoint_left.mpr
    intro a ha hb
    obtain ⟨W,_,hW⟩ := mem_image.mp ha
    obtain ⟨Z,_,hZ⟩ := mem_image.mp hb
    exact hcross i j hij W Z (hW.trans hZ.symm)
  · intro i W hW
    exact ⟨col i ⟨W,hW⟩,mem_image.mpr ⟨⟨W,hW⟩,mem_univ _,rfl⟩,
      fun u hu => hcoreedge i ⟨W,hW⟩ u hu⟩
theorem allowed_palette_available {c : ℕ} (hc : 1≤c)
    (core : Fin (2*c) → ℕ) (hcore : Function.Injective core)
    (W : Finset (Fin (2*c))) (hW : W.card=c-1)
    (P : Finset ℕ) (hP : c≤P.card) :
    ∃ a∈P, ∀ u∈W,core u≠a := by
  have hn : ¬P⊆W.image core := by
    intro h
    have hp := card_le_card h
    rw [card_image_of_injective _ hcore,hW] at hp
    omega
  obtain ⟨a,ha⟩ := (sdiff_nonempty.mpr hn)
  exact ⟨a,(mem_sdiff.mp ha).1,fun u hu he => (mem_sdiff.mp ha).2 (mem_image.mpr ⟨u,hu,he⟩)⟩
def hostList {c : ℕ} (i j : Fin c) : Finset (Fin c) := (univ.erase i).erase j
theorem list_card_lower {c : ℕ} (i j : Fin c) : c-2≤(hostList i j).card := by
  unfold hostList
  by_cases h : j=i
  · subst j
    simp
    omega
  · rw [card_erase_of_mem (mem_erase.mpr ⟨h,mem_univ _⟩),card_erase_of_mem (mem_univ _)]
    simp
    omega
theorem paired_hall_condition {c : ℕ} (hc : 4≤c)
    (W : Finset (Fin (2*c))) (hW : W.card=c-1)
    (d : Fin (2*c) → Fin c) (hd : ∀ j, (univ.filter (fun u => d u=j)).card≤2)
    (i : Fin c) (S : Finset (Fin (2*c))) (hS : S⊆W) :
    S.card≤(S.biUnion (fun u => hostList i (d u))).card := by
  have hSc := card_le_card hS
  rw [hW] at hSc
  by_cases hSmall : S.card≤c-2
  · by_cases hne : S.Nonempty
    · obtain ⟨u,hu⟩ := hne
      have hsub : hostList i (d u)⊆S.biUnion (fun u => hostList i (d u)) :=
        fun j hj => mem_biUnion.mpr ⟨u,hu,hj⟩
      exact le_trans hSmall (le_trans (list_card_lower i (d u)) (card_le_card hsub))
    · simp [not_nonempty_iff_eq_empty.mp hne]
  · have hS' : S.card=c-1 := by omega
    have hSW : S=W := eq_of_subset_of_card_le hS (by omega)
    have hsub : univ.erase i⊆S.biUnion (fun u => hostList i (d u)) := by
      intro j hj
      have hn : ¬S⊆univ.filter (fun u => d u=j) := by
        intro hh
        have hcard := card_le_card hh
        have hcard' := hd j
        omega
      obtain ⟨u,hu⟩ := (sdiff_nonempty.mpr hn)
      have hdu : d u≠j := by
        intro he
        exact (mem_sdiff.mp hu).2 (mem_filter.mpr ⟨mem_univ _,he⟩)
      exact mem_biUnion.mpr ⟨u,(mem_sdiff.mp hu).1,mem_erase.mpr ⟨Ne.symm hdu,hj⟩⟩
    have hh := card_le_card hsub
    rw [card_erase_of_mem (mem_univ _)] at hh
    simp at hh
    omega
end PairedPalette
#print axioms PairedPalette.private_free_large
#print axioms PairedPalette.palette_lower
#print axioms PairedPalette.actual_coloring_lower
#print axioms PairedPalette.allowed_palette_available
#print axioms PairedPalette.list_card_lower
#print axioms PairedPalette.paired_hall_condition
