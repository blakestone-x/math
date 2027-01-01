import Lifts
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G Q : Type} [Group G] [Group Q] [Finite G] [Finite Q] {j t : ℕ}

def HallCount (Q : Type) [Group Q] [Finite Q] : Prop :=
  ∀ j : ℕ, tau (clean (Nat.card Q) j) ≤ (selected Q j).card

theorem selected_bound (hc : HallCount Q) (ht : 0 < t) (j : ℕ) :
    tau (t * clean (Nat.card Q) j) ≤ ∑ U ∈ selected Q j, weight t U := by
  have hh := Nat.pos_of_dvd_of_pos (clean_spec (Nat.card_pos (α := Q)) j).1 Nat.card_pos
  have eq (U : Subgroup Q) : (clean t (Nat.card U)).divisors =
      t.divisors.filter fun u => (Nat.card U).Coprime u := by
    ext u
    rw [clean_mem ht,mem_filter,Nat.mem_divisors,and_iff_left ht.ne',Nat.coprime_comm]
  apply (coprime_divisor_cover ht hh).trans
  have c (U : Subgroup Q) :
      weight t U = ∑ u ∈ t.divisors, if (Nat.card U).Coprime u then 1 else 0 := by
    rw [weight,tau,eq,card_filter]
  simp only [c]
  rw [sum_comm]
  apply sum_le_sum
  intro u _
  rw [clean_twice Nat.card_pos,← card_filter]
  have both : selected Q (j*u) = (selected Q j).filter (fun U : Subgroup Q =>
      (Nat.card U).Coprime u) := by
    ext U
    simp only [selected,mem_filter,Nat.coprime_mul_iff_right,and_assoc]
  rw [← both]
  exact hc _

theorem lifts_sum (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] (j : ℕ) :
    (∑ U ∈ selected (G ⧸ N) j, weight (clean (Nat.card N) j) U) ≤ (selected G j).card := by
  apply le_trans (b := ∑ U ∈ selected (G ⧸ N) j, (liftSet j (QuotientGroup.mk' N) U).card)
  · apply sum_le_sum
    intro U hu
    obtain ⟨h,c⟩ := mem_filter.mp hu
    exact selected_lifts N U ((mem_cyclics _ _).mp h).1 c
  unfold liftSet
  exact (sum_card_fiberwise_eq_card_filter (selected G j) (selected (G ⧸ N) j)
    (Subgroup.map (QuotientGroup.mk' N))).le.trans (card_filter_le _ _)

theorem hall_step (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    (hc : HallCount (G ⧸ N)) : HallCount G := by
  intro j
  have pos := Nat.pos_of_dvd_of_pos (clean_spec (Nat.card_pos (α := N)) j).1 Nat.card_pos
  have ord : Nat.card G = Nat.card N * Nat.card (G ⧸ N) := by
    rw [← index_eq_card,N.card_mul_index]
  rw [ord,clean_product Nat.card_pos Nat.card_pos]
  exact (selected_bound hc pos j).trans (lifts_sum N j)

theorem last_derived (G : Type) [Group G] [IsSolvable G] [Nontrivial G] :
    ∃ N : Subgroup G, N.Normal ∧ Group.IsNilpotent N ∧ N ≠ ⊥ := by
  have h := IsSolvable.solvable (G := G)
  have done := Nat.find_spec h
  have pos : 0 < Nat.find h := by
    by_contra! z
    rw [Nat.eq_zero_of_le_zero z,derivedSeries_zero] at done
    exact top_ne_bot done
  let k := Nat.find h - 1
  let N := derivedSeries G k
  have nc : N ≠ ⊥ := Nat.find_min h (show k < Nat.find h by unfold k; omega)
  have eq : derivedSeries G (k+1) = ⊥ := by
    rwa [show k+1 = Nat.find h by unfold k; omega]
  rw [derivedSeries_succ] at eq
  have le : N ≤ C N := commutator_eq_bot_iff_le_centralizer.mp eq
  refine ⟨N,derivedSeries_normal _ _,?_,nc⟩
  letI : CommGroup N := { (inferInstance : Group N) with
    mul_comm := fun x y => Subtype.ext (mem_centralizer_iff.mp (le y.2) x x.2) }
  infer_instance

theorem soluble_count (G : Type) [Group G] [Finite G] [IsSolvable G] : HallCount G := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    by_cases one : Nat.card G = 1
    · haveI := (Nat.card_eq_one_iff_unique.mp one).1
      intro j
      have dv := (clean_spec (Nat.card_pos (α := G)) j).1
      rw [Nat.dvd_one.mp (dv.trans one.dvd)]
      have eq : tau 1 = 1 := by simp [tau]
      rw [eq]
      exact card_pos.mpr ⟨⊥,by simp [selected]; infer_instance⟩
    haveI : Nontrivial G := Finite.one_lt_card_iff_nontrivial.mp
      (lt_of_le_of_ne Nat.card_pos (Ne.symm one))
    obtain ⟨N,nn,nil,ne⟩ := last_derived G
    have small : Nat.card (G ⧸ N) < Nat.card G := by
      have gt : 1 < Nat.card N := lt_of_le_of_ne Nat.card_pos
        (fun h => ne (Subgroup.card_eq_one.mp h.symm))
      have eq := N.card_mul_index
      rw [index_eq_card] at eq
      exact lt_of_lt_of_eq (lt_mul_of_one_lt_left Nat.card_pos gt) eq
    exact hall_step N (ih _ (small.trans_eq hn) (G ⧸ N) rfl)

theorem soluble_total (G : Type) [Group G] [Finite G] [IsSolvable G] :
    target G ≤ (cyclics (⊤ : Subgroup G)).card := by
  have h := soluble_count G 1
  have c := clean_spec (Nat.card_pos (α := G)) 1
  rwa [Nat.dvd_antisymm c.1 (c.2.2 _ dvd_rfl (Nat.coprime_one_right _)),selected_one] at h

theorem scarce_soluble (G : Type) [Group G] [Finite G] [IsSolvable G]
    (hs : Scarce G) : Bound G := by
  have cnt := soluble_total G
  let S := cyclics (⊤ : Subgroup G)
  have one : (S.filter Maximal).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro H h K k
    rw [Finset.mem_filter,mem_cyclics] at h k
    exact hs H K h.1.1 k.1.1 h.2 k.2
  have om : (S.filter fun H => ¬Maximal H).card ≤ delta G := by
    letI := Fintype.ofFinite (Subgroup G)
    unfold delta
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
    exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ _))
  have split : S.card ≤ (S.filter Maximal).card + (S.filter fun H => ¬Maximal H).card := by
    apply le_trans _ (Finset.card_union_le _ _)
    apply Finset.card_le_card
    intro H h
    by_cases hm : Maximal H <;> simp [h,hm]
  change target G ≤ S.card at cnt
  unfold Bound
  omega
end
end CD
