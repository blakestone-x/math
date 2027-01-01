import Universal
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {N U V : Subgroup G}

/-- Duality reverses the relative index of comparable maximizers. -/
theorem dual_index (mu : Maximal U) (mv : Maximal V) (uv : U ≤ V) :
    U.relindex V = (C V).relindex (C U) := by
  apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := U))
  apply Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := C V))
  rw [rel_card uv,mul_assoc,mul_comm ((C V).relindex (C U)),rel_card (centralizer_le uv)]
  exact le_antisymm (mu V) (mv U)

/-- For any ambient maximizer U the part lost from Z(N) has index dividing
    the index of N. Normality and nilpotence are not needed here. -/
theorem missed_center_index (mx : Maximal N) (mu : Maximal U) :
    (U ⊓ (N ⊓ C N) : Subgroup G).relindex (N ⊓ C N) ∣ N.index := by
  have zm := (max_lattice mx (max_dual mx).1).1
  have nz : N ≤ C (N ⊓ C N) :=
    (le_double N).trans (centralizer_le (show (N ⊓ C N : Subgroup G) ≤ C N from inf_le_right))
  have sub := centralizer_le (show (U ⊓ (N ⊓ C N) : Subgroup G) ≤ N ⊓ C N from inf_le_right)
  rw [dual_index (max_lattice mu zm).1 zm inf_le_right]
  exact dvd_trans ⟨_, (relindex_mul_index sub).symm⟩ (index_dvd_of_le nz)

theorem center_retained (mx : Maximal N) (mu : Maximal U)
    (cp : (Nat.card (center N)).Coprime N.index) : N ⊓ C N ≤ U := by
  have cz : Nat.card (center N) = Nat.card ↥(N ⊓ C N) := by
    rw [← lift_center,card_map_of_injective N.subtype_injective]
  rw [cz] at cp
  let Z := N ⊓ C N
  have le : (U ⊓ Z : Subgroup G) ≤ Z := inf_le_right
  have dv : (U ⊓ Z : Subgroup G).relindex Z ∣ Nat.card Z :=
    ⟨_,(rel_card le).symm.trans (mul_comm _ _)⟩
  have one := Nat.eq_one_of_dvd_coprimes cp dv (missed_center_index mx mu)
  have eq := eq_of_le_of_card_ge le (by rw [← rel_card le,one,mul_one])
  exact eq.ge.trans inf_le_left

theorem restriction_count (mx : Maximal N)
    (keep : ∀ U : Subgroup G, U ≤ N → Maximal U → N ⊓ C N ≤ U) :
    delta N ≤ (misses N).card := by
  rw [← misses_top]
  apply card_le_card_of_injOn (Subgroup.map N.subtype)
  · intro K hk
    refine mem_misses.mpr ⟨map_subtype_le K,fun mu => (mem_misses.mp hk).2 ?_⟩
    apply (restriction mx K).mpr
    refine ⟨mu,?_⟩
    intro x hx
    have hi : (x : G) ∈ (center N).map N.subtype := ⟨x,hx,rfl⟩
    rw [lift_center] at hi
    obtain ⟨y,hy,h⟩ := keep _ (map_subtype_le K) mu hi
    exact (show y = x from Subtype.ext h) ▸ hy
  exact fun _ _ _ _ h => Subgroup.map_injective N.subtype_injective h

theorem center_transfer [N.Normal] [Group.IsNilpotent N] (mx : Maximal N)
    (capt : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N)
    (cp : (Nat.card (center N)).Coprime N.index) (bn : Bound N) :
    Bound G ∧ (¬Group.IsNilpotent G → target G ≤ delta G) := by
  have i := restriction_count mx (fun _ _ mu => center_retained mx mu cp)
  have k := crossing_omissions capt
  obtain ⟨h,s⟩ := universal_crossings N
  unfold Bound at bn ⊢
  refine ⟨by omega,fun nn => ?_⟩
  have j := s (Or.inr nn)
  omega

theorem hall_unrestricted [N.Normal] [Group.IsNilpotent N]
    (mx : Maximal N) (sc : C N ≤ N) (cp : (Nat.card N).Coprime N.index) (bn : Bound N) :
    Bound G ∧ (¬Group.IsNilpotent G → target G ≤ delta G) :=
  center_transfer mx (fun _ _ mu => hall_max_contains mx sc cp mu)
    (cp.of_dvd_left (center N).card_subgroup_dvd_card) bn

def UniversalResidual (G : Type) [Group G] [Finite G] : Prop :=
  OrbitResidual G ∧ 3 ≤ (cyclicMax G).card ∧ (¬Group.IsNilpotent G →
    ∀ (N : Subgroup G) [N.Normal] [Group.IsNilpotent N],
      (∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N) →
      (misses N).card + 2 < target N ∧
      (Maximal N → Bound N → ∃ U : Subgroup G, U ≤ N ∧ Maximal U ∧ ¬ N ⊓ C N ≤ U ∧
        ¬ (Nat.card (center N)).Coprime N.index))

theorem universal_residual_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], UniversalResidual G → Bound G) := by
  rw [orbit_residual_question_one]
  constructor
  · exact fun h G _ _ hr => h G hr.1
  intro h G _ _ hr
  by_contra bad
  apply bad
  apply h
  refine ⟨hr, Nat.lt_of_not_ge (fun le => bad (two_cyclic_max G le)),?_⟩
  intro nn N _ _ capt
  have low := lt_of_not_ge (fun k => bad (general_step nn capt k))
  refine ⟨low,fun mx bn => ?_⟩
  have cp : ¬(Nat.card (center N)).Coprime N.index :=
    fun co => bad (center_transfer mx capt co bn).1
  by_contra! no
  have up := restriction_count mx (fun U un mu => by
    by_contra miss
    exact cp (no U un mu miss))
  unfold Bound at bn
  omega

end
end CD
