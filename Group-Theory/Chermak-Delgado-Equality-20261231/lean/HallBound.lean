import Soluble
import LongFactors
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {N H K : Subgroup G}

theorem clean_one {n : ℕ} (hn : 0 < n) : clean n 1 = n := by
  have c := clean_spec hn 1
  exact Nat.dvd_antisymm c.1 (c.2.2 _ dvd_rfl (Nat.coprime_one_right _))

theorem soluble_quotient_weights (N : Subgroup G) [N.Normal] [IsSolvable (G ⧸ N)] :
    target G ≤ totalWeight (G ⧸ N) (Nat.card N) := by
  have h := selected_bound (soluble_count (G ⧸ N)) (Nat.card_pos (α := N)) 1
  rw [selected_one,clean_one Nat.card_pos,← index_eq_card,N.card_mul_index] at h
  exact h

def crossings (N : Subgroup G) :=
  (cyclics (⊤ : Subgroup G)).filter fun U : Subgroup G => ¬U ≤ N

/-- Only the cyclic count for the quotient is assumed. The lower bound
    counts subgroups crossing N rather than images or conjugacy classes. -/
theorem crossing_weight (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] :
    totalWeight (G ⧸ N) (Nat.card N) ≤ target N + (crossings N).card := by
  let f := QuotientGroup.mk' N
  let S := cyclics (⊤ : Subgroup (G ⧸ N))
  have hb : (⊥ : Subgroup (G ⧸ N)) ∈ S := by simp [S]; infer_instance
  have bot : weight (Nat.card N) (⊥ : Subgroup (G ⧸ N)) = target N := by
    rw [weight,card_bot,clean_one Nat.card_pos]; rfl
  change (∑ U ∈ S, weight (Nat.card N) U) ≤ _
  rw [← add_sum_erase _ _ hb,bot]
  apply Nat.add_le_add_left
  apply le_trans (b := ∑ U ∈ S.erase ⊥, (liftSet 1 f U).card)
  · apply sum_le_sum
    intro U hu
    exact weighted_lifts N U ((mem_cyclics _ _).mp (mem_of_mem_erase hu)).1
  unfold liftSet
  apply (sum_card_fiberwise_eq_card_filter (selected G 1) (S.erase ⊥)
    (Subgroup.map f)).le.trans
  rw [selected_one]
  apply card_le_card
  intro U hu
  obtain ⟨cy,ms⟩ := mem_filter.mp hu
  refine mem_filter.mpr ⟨cy,fun h => (mem_erase.mp ms).1 ?_⟩
  rw [Subgroup.map_eq_bot_iff,QuotientGroup.ker_mk']
  exact h

theorem soluble_crossings (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsSolvable (G ⧸ N)] : target G ≤ target N + (crossings N).card :=
  (soluble_quotient_weights N).trans (crossing_weight N)

theorem crossing_omissions (inside : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N) :
    (misses N).card + (crossings N).card ≤ delta G := by
  have dis : Disjoint (misses N) (crossings N) := by
    apply disjoint_left.mpr
    exact fun _ h k => (mem_filter.mp k).2 (mem_misses.mp h).1
  rw [← card_union_of_disjoint dis,← misses_top]
  apply card_le_card
  intro U hu
  apply mem_misses.mpr
  refine ⟨le_top,?_⟩
  rcases mem_union.mp hu with l|r
  · exact (mem_misses.mp l).2
  obtain ⟨hc,out⟩ := mem_filter.mp r
  exact fun m => out (inside U ((mem_cyclics _ _).mp hc).1 m)

theorem soluble_step [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)]
    (inside : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N)
    (localCount : target N ≤ (misses N).card + 1) : Bound G := by
  have h := soluble_crossings N
  have k := crossing_omissions inside
  unfold Bound
  omega

/-- A self-centralizing Hall maximizer contains the whole lattice. -/
theorem hall_max_contains (mx : Maximal N) (sc : C N ≤ N)
    (cp : (Nat.card N).Coprime N.index) (mh : Maximal H) : H ≤ N := by
  let B := N ⊔ H
  have mb : Maximal B := (max_lattice mx mh).2
  have nb : N ≤ B := le_sup_left
  have co : C B ≤ C N := centralizer_le nb
  have eq : N.relindex B * Nat.card (C B) = Nat.card (C N) := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := N))
    rw [← mul_assoc,rel_card nb]
    exact le_antisymm (mx B) (mb N)
  have d1 : N.relindex B ∣ Nat.card N :=
    Dvd.dvd.trans ⟨_,eq.symm⟩ (card_dvd_of_le sc)
  have d2 : N.relindex B ∣ N.index := by
    apply (Nat.mul_dvd_mul_iff_left (Nat.card_pos (α := N))).mp
    rw [rel_card nb,N.card_mul_index]
    exact B.card_subgroup_dvd_card
  have one := Nat.eq_one_of_dvd_coprimes cp d1 d2
  have en := eq_of_le_of_card_ge nb (by rw [← rel_card nb,one,mul_one])
  exact le_sup_right.trans en.ge

theorem hall_internal (mx : Maximal N) (sc : C N ≤ N)
    (cp : (Nat.card N).Coprime N.index) : delta N ≤ (misses N).card := by
  rw [← misses_top]
  apply card_le_card_of_injOn (Subgroup.map N.subtype)
  · intro K hk
    refine mem_misses.mpr ⟨map_subtype_le K,fun mu => (mem_misses.mp hk).2 ?_⟩
    apply (restriction mx K).mpr
    refine ⟨mu,?_⟩
    have cn := hall_max_contains mx sc cp (max_dual mu).1
    have zle : C N ≤ K.map N.subtype := by
      have h : C N ≤ C (C (K.map N.subtype)) := centralizer_le cn
      rwa [(max_dual mu).2] at h
    intro x hx
    have hi : (x : G) ∈ (center N).map N.subtype := ⟨x,hx,rfl⟩
    rw [lift_center] at hi
    obtain ⟨y,hy,h⟩ := zle hi.2
    exact (show y = x from Subtype.ext h) ▸ hy
  exact fun _ _ _ _ h => Subgroup.map_injective N.subtype_injective h

theorem hall_transfer [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)]
    (mx : Maximal N) (sc : C N ≤ N) (cp : (Nat.card N).Coprime N.index)
    (bn : Bound N) : Bound G :=
  soluble_step (N := N) (fun _ _ mu => hall_max_contains mx sc cp mu)
    (bn.trans (Nat.succ_le_succ (hall_internal mx sc cp)))

theorem hall_class_two [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)]
    (mx : Maximal N) (sc : C N ≤ N) (cp : (Nat.card N).Coprime N.index)
    (cc : CentralCommutators N) (nq : ¬Quaternion N) : Bound G :=
  hall_transfer mx sc cp (nilpotent_central_commutators N cc nq)

theorem noncyclic_nil_quotient (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [Group.IsNilpotent (G ⧸ N)] (nc : ¬IsCyclic (G ⧸ N)) :
    target G < target N + (crossings N).card :=
  lt_of_lt_of_le ((nilpotent_quotient_weights N).2 nc) (crossing_weight N)

/-- Class at most two, without requesting a nilpotence instance. -/
theorem class_two_bound (G : Type) [Group G] [Finite G] (cc : CentralCommutators G)
    (nq : ¬Quaternion G) : Bound G := by
  haveI : Group.IsNilpotent G := by
    haveI : IsMulCommutative (G ⧸ center G) := by
      constructor
      constructor
      intro a b
      induction a, b using Quotient.inductionOn₂ with
      | _ x u =>
        change (x : G ⧸ center G) * (u : G ⧸ center G) = (u : G ⧸ center G) * (x : G ⧸ center G)
        rw [← QuotientGroup.mk_mul,← QuotientGroup.mk_mul]
        exact QuotientGroup.eq.mpr (cc x u)
    apply of_quotient_center_nilpotent
    letI : CommGroup (G ⧸ center G) := { (inferInstance : Group (G ⧸ center G)) with mul_comm := IsMulCommutative.is_comm.comm }
    infer_instance
  exact nilpotent_central_commutators G cc nq

def LiftResidual (G : Type) [Group G] [Finite G] : Prop :=
  HigherResidual G ∧ (IsSolvable G → ¬Scarce G) ∧
  (∀ (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)],
    (∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N) →
    (misses N).card + 1 < target N) ∧
  (∀ (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] [Group.IsNilpotent (G ⧸ N)],
    ¬IsCyclic (G ⧸ N) → (∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N) →
    (misses N).card + 2 < target N) ∧
  (∀ (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)],
    Maximal N → C N ≤ N → (Nat.card N).Coprime N.index → ¬Bound N)

theorem lift_residual_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], LiftResidual G → Bound G) := by
  rw [higher_residual_question_one]
  constructor
  · exact fun h G _ _ hr => h G hr.1
  intro h G _ _ hr
  by_contra bad
  apply bad
  apply h
  refine ⟨hr,fun _ hs => bad (scarce_soluble G hs),?_,?_,?_⟩
  · intro N _ _ _ inside
    exact lt_of_not_ge (fun h => bad (soluble_step inside h))
  · intro N _ _ _ nc inside
    have low := noncyclic_nil_quotient N nc
    have high := crossing_omissions inside
    unfold Bound at bad
    omega
  intro N _ _ _ mx sc cp bn
  exact bad (hall_transfer mx sc cp bn)
end
end CD
