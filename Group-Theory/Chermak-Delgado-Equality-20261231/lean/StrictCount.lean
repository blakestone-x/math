import HallBound
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G Q : Type} [Group G] [Group Q] [Finite G] [Finite Q] {N : Subgroup G}

theorem tau_strict {n : ℕ} (hn : 3 ≤ n) : tau n < n := by
  have sub : n.divisors ⊂ Ico 1 (n+1) := by
    refine ⟨by simp only [Nat.divisors, filter_subset],fun le => ?_⟩
    have mem := le (show n-1 ∈ Ico 1 (n+1) from mem_Ico.mpr ⟨by omega,by omega⟩)
    have dv := (Nat.mem_divisors.mp mem).1
    have one : n-1 ∣ n-(n-1) := Nat.dvd_sub dv dvd_rfl
    rw [show n-(n-1)=1 by omega] at one
    have := Nat.dvd_one.mp one
    omega
  have lt := card_lt_card sub
  rwa [Nat.card_Ico,Nat.add_sub_cancel] at lt

theorem selected_formula (G : Type) [Group G] [Finite G] (u : ℕ) :
    cycDiv G (clean (Nat.card G) u) = selected G u := by
  ext U
  have dv := (clean_spec (Nat.card_pos (α := G)) u).1
  have nz := (Nat.pos_of_dvd_of_pos dv Nat.card_pos).ne'
  rw [mem_cycDiv,← and_iff_left nz (a := Nat.card U ∣ clean (Nat.card G) u),
    ← Nat.mem_divisors,clean_mem Nat.card_pos,and_iff_right U.card_subgroup_dvd_card]
  simp [selected]

theorem hall_strict_weight {t : ℕ} (ht : 0 < t) (h : HallCount Q)
    (strict : target Q < (cyclics (⊤ : Subgroup Q)).card) :
    tau (t * Nat.card Q) < totalWeight Q t := by
  rw [rearrange_weights ht]
  apply lt_of_le_of_lt (coprime_divisor_cover ht Nat.card_pos)
  simp only [selected_formula]
  apply sum_lt_sum (fun u _ => h u)
  refine ⟨1,Nat.mem_divisors.mpr ⟨one_dvd _,ht.ne'⟩,?_⟩
  rw [clean_one Nat.card_pos,selected_one]
  exact strict

theorem lifts_total (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] :
    totalWeight (G ⧸ N) (Nat.card N) ≤ (cyclics (⊤ : Subgroup G)).card := by
  have h := lifts_sum N 1
  rw [selected_one,selected_one,clean_one Nat.card_pos] at h
  exact h

theorem abelian_term (G : Type) [Group G] [IsSolvable G] [Nontrivial G] :
    ∃ N : Subgroup G, N.Normal ∧ N ≤ C N ∧ N ≠ ⊥ := by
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
  exact ⟨N,derivedSeries_normal _ _,commutator_eq_bot_iff_le_centralizer.mp eq,nc⟩

omit [Finite G] in
theorem fix_trivial [N.Normal] (ab : N ≤ C N) (triv : center G = ⊥)
    {v z : G} (gen : zpowers (QuotientGroup.mk' N v) = ⊤)
    (hz : z ∈ N) (com : Commute z v) : z = 1 := by
  suffices h : z ∈ center G by rw [triv] at h; exact h
  apply mem_center_iff.mpr
  intro g
  have vin : (QuotientGroup.mk' N) g ∈ zpowers ((QuotientGroup.mk' N) v) := by rw [gen]; trivial
  obtain ⟨a,ha⟩ := mem_zpowers_iff.mp vin
  have m : g*(v^a)⁻¹ ∈ N := by
    rw [← QuotientGroup.ker_mk' N,MonoidHom.mem_ker,map_mul,map_inv,map_zpow,ha,mul_inv_cancel]
  have eq := mem_centralizer_iff.mp (ab hz) _ m
  have h : Commute z (g*(v^a)⁻¹) := eq.symm
  have both := h.mul_right (com.zpow_right a)
  rw [inv_mul_cancel_right] at both
  exact both.symm.eq

omit [Finite G] in
theorem distinct_full [N.Normal] (ab : N ≤ C N) (triv : center G = ⊥)
    {v : G} (gen : zpowers (QuotientGroup.mk' N v) = ⊤) :
    Function.Injective (fun x : N => zpowers ((x : G)*v)) := by
  intro x y he
  change zpowers ((x : G)*v) = zpowers ((y : G)*v) at he
  have a : (x : G)*v ∈ zpowers ((y : G)*v) := by rw [← he]; exact mem_zpowers _
  have h : Commute ((x : G)*v) ((y : G)*v) := by
    obtain ⟨i,hi⟩ := mem_zpowers_iff.mp a
    rw [← hi]
    exact (Commute.refl _).zpow_left _
  have z : (x : G)*(y : G)⁻¹ ∈ N := N.mul_mem x.2 (N.inv_mem y.2)
  have eq : Commute ((x : G)*(y : G)⁻¹) ((y : G)*v) := by
    have l := h.mul_left (Commute.refl ((y : G)*v)).inv_left
    rw [mul_inv_rev,← mul_assoc,mul_inv_cancel_right] at l
    exact l
  have cy : Commute ((x : G)*(y : G)⁻¹) (y : G) := (mem_centralizer_iff.mp (ab z) y y.2).symm
  have cv := cy.inv_right.mul_right eq
  rw [inv_mul_cancel_left] at cv
  exact Subtype.ext (mul_inv_eq_one.mp (fix_trivial ab triv gen z cv))

theorem kernel_three [N.Normal] (ab : N ≤ C N) (triv : center G = ⊥)
    (ne : N ≠ ⊥) {v : G} (gen : zpowers (QuotientGroup.mk' N v) = ⊤) :
    3 ≤ Nat.card N := by
  haveI : Nontrivial N := (Subgroup.nontrivial_iff_ne_bot N).mpr ne
  obtain ⟨x,nx⟩ := exists_ne (1 : N)
  let y : N := ⟨v*x*v⁻¹,(inferInstance : N.Normal).conj_mem _ x.2 v⟩
  have ny : y ≠ 1 := by
    intro h
    have eq : v*x*v⁻¹ = (1 : G) := congrArg N.subtype h
    exact nx (Subtype.ext (mul_left_cancel ((mul_inv_eq_one.mp eq).trans (mul_one v).symm)))
  have diff : y ≠ x := by
    intro h
    have eq : v*x*v⁻¹ = (x : G) := congrArg N.subtype h
    exact nx (Subtype.ext (fix_trivial ab triv gen x.2 (mul_inv_eq_iff_eq_mul.mp eq).symm))
  letI := Fintype.ofFinite N
  have cnt := card_le_univ ({y,x,1} : Finset N)
  rw [Nat.card_eq_fintype_card]
  simpa [diff,nx,ny] using cnt

theorem full_excess [N.Normal] (ab : N ≤ C N) (triv : center G = ⊥)
    (ne : N ≠ ⊥) [IsCyclic (G ⧸ N)] :
    weight (Nat.card N) (⊤ : Subgroup (G ⧸ N)) <
      (liftSet 1 (QuotientGroup.mk' N) ⊤).card := by
  obtain ⟨u,hu⟩ := isCyclic_iff_exists_zpowers_eq_top.mp (inferInstance : IsCyclic (G ⧸ N))
  obtain ⟨v,rfl⟩ := QuotientGroup.mk'_surjective N u
  let f := QuotientGroup.mk' N
  let L := liftSet 1 f ⊤
  have mem (x : N) : zpowers ((x : G)*v) ∈ L := by
    have k : f x = 1 := (QuotientGroup.eq_one_iff _).mpr x.2
    unfold L liftSet
    rw [selected_one]
    refine mem_filter.mpr ⟨(mem_cyclics _ _).mpr
      ⟨(zpowers _).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨_,rfl⟩,le_top⟩,?_⟩
    rw [MonoidHom.map_zpowers,map_mul,k,one_mul]
    exact hu
  have cnt := Nat.card_le_card_of_injective (fun x : N => (⟨_,mem x⟩ : ↥L))
    (fun _ _ h => distinct_full ab triv hu (congrArg Subtype.val h))
  rw [Nat.card_eq_fintype_card (α := ↥L),Fintype.card_coe] at cnt
  have hi := tau_strict (kernel_three ab triv ne hu)
  exact lt_of_le_of_lt (card_le_card (Nat.divisors_subset_of_dvd Nat.card_pos.ne'
    (clean_spec (Nat.card_pos (α := N)) _).1)) (hi.trans_le cnt)

theorem centerless_advance [N.Normal] [Group.IsNilpotent N] [IsCyclic (G ⧸ N)]
    (ab : N ≤ C N) (triv : center G = ⊥) (ne : N ≠ ⊥) :
    target G < (cyclics (⊤ : Subgroup G)).card := by
  let f := QuotientGroup.mk' N
  let S := cyclics (⊤ : Subgroup (G ⧸ N))
  haveI : IsMulCommutative (G ⧸ N) := ⟨IsCyclic.commutative⟩
  haveI : IsSolvable (G ⧸ N) := isSolvable_of_comm IsMulCommutative.is_comm.comm
  apply lt_of_le_of_lt (soluble_quotient_weights N)
  apply lt_of_lt_of_le (b := ∑ U ∈ S, (liftSet 1 f U).card)
  · apply sum_lt_sum (fun U h => weighted_lifts N U ((mem_cyclics _ _).mp h).1)
    refine ⟨⊤,(mem_cyclics _ _).mpr ⟨?_,le_top⟩,full_excess ab triv ne⟩
    exact (cyclic_iso Subgroup.topEquiv).mpr inferInstance
  unfold liftSet
  rw [selected_one]
  exact (sum_card_fiberwise_eq_card_filter _ S (Subgroup.map f)).le.trans (card_filter_le _ _)

theorem soluble_strict (G : Type) [Group G] [Finite G] [IsSolvable G] (nc : ¬IsCyclic G) :
    target G < (cyclics (⊤ : Subgroup G)).card := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    haveI : Nontrivial G := by
      rcases subsingleton_or_nontrivial G with h|h
      · exact (nc inferInstance).elim
      exact h
    have pick : ∃ N : Subgroup G, N.Normal ∧ N ≤ C N ∧ N ≠ ⊥ ∧
        (center G = ⊥ ∨ N = center G) := by
      by_cases hz : center G = ⊥
      · obtain ⟨N,nn,ab,ne⟩ := abelian_term G
        exact ⟨N,nn,ab,ne,Or.inl hz⟩
      exact ⟨center G,inferInstance,center_le_centralizer _,hz,Or.inr rfl⟩
    obtain ⟨N,nn,ab,ne,alt⟩ := pick
    letI : CommGroup N := { (inferInstance : Group N) with
      mul_comm := fun x y => Subtype.ext (mem_centralizer_iff.mp (ab y.2) x x.2) }
    by_cases cy : IsCyclic (G ⧸ N)
    · rcases alt with hz|he
      · exact centerless_advance ab hz ne
      letI : CommGroup G := { (inferInstance : Group G) with
        mul_comm := commutative_of_cyclic_center_quotient (QuotientGroup.mk' N)
          (by rw [QuotientGroup.ker_mk',he]) }
      exact (nilpotent_enough G).2 nc
    have small : Nat.card (G ⧸ N) < Nat.card G := by
      have gt : 1 < Nat.card N := lt_of_le_of_ne Nat.card_pos
        (fun h => ne (Subgroup.card_eq_one.mp h.symm))
      have eq := N.card_mul_index
      rw [index_eq_card] at eq
      exact lt_of_lt_of_eq (lt_mul_of_one_lt_left Nat.card_pos gt) eq
    have lt := ih _ (small.trans_eq hn) (G ⧸ N) cy rfl
    have bound := hall_strict_weight (Nat.card_pos (α := N)) (soluble_count (G ⧸ N)) lt
    rw [← index_eq_card,N.card_mul_index] at bound
    exact bound.trans_le (lifts_total N)

theorem strict_soluble_crossings (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsSolvable (G ⧸ N)] (nc : ¬IsCyclic (G ⧸ N)) :
    target G < target N + (crossings N).card := by
  have bound := hall_strict_weight (Nat.card_pos (α := N)) (soluble_count (G ⧸ N))
    (soluble_strict (G ⧸ N) nc)
  rw [← index_eq_card,N.card_mul_index] at bound
  exact bound.trans_le (crossing_weight N)
end
end CD
