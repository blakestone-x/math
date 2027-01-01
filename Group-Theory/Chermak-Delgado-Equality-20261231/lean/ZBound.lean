import PrimeFourth
import Mathlib.GroupTheory.SpecificGroups.ZGroup
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G]

theorem z_split (G : Type) [Group G] [Finite G] [IsZGroup G] :
    ∃ U V : Subgroup G, U.Normal ∧ IsCyclic U ∧ IsCyclic V ∧ IsComplement' U V ∧
      (Nat.card U).Coprime (Nat.card V) := by
  have cp := IsZGroup.coprime_commutator_index G
  obtain ⟨V,h⟩ := exists_right_complement'_of_coprime cp
  have e : Abelianization G ≃* V := h.symm.QuotientMulEquiv
  exact ⟨_root_.commutator G,V,inferInstance,IsZGroup.isCyclic_commutator G,
    isCyclic_of_surjective e e.surjective,h,h.symm.index_eq_card ▸ cp⟩

theorem cyclic_suborder [IsCyclic G] (d : ℕ) :
    ∃ U : Subgroup G, Nat.card U = d.gcd (Nat.card G) ∧ U.Characteristic := by
  obtain ⟨U,hu⟩ := sizes_surj (G := G) ⟨d.gcd (Nat.card G), Nat.mem_divisors.mpr
    ⟨Nat.gcd_dvd_right _ _,Nat.card_pos.ne'⟩⟩
  refine ⟨U,congrArg Subtype.val hu,characteristic_iff_map_eq.mpr ?_⟩
  intro e
  apply sizes_inj
  apply Subtype.ext
  exact card_map_of_injective e.injective

omit [Finite G] in
theorem normal_product_order {X Y : Subgroup G} [X.Normal] (dis : Disjoint X Y) :
    Nat.card ↥(X ⊔ Y) = Nat.card X * Nat.card Y := by
  have he := rel_card (show X ≤ X ⊔ Y from le_sup_left)
  rw [relindex_sup_left,← inf_relindex_left,disjoint_iff.mp dis.symm,relindex_bot_left] at he
  exact he.symm

/-- The converse Lagrange property for all groups with cyclic Sylow subgroups. -/
theorem z_sizes [IsZGroup G] : Function.Surjective (sizes G) := by
  intro d
  obtain ⟨U,V,nu,cu,cv,h,cp⟩ := z_split G
  obtain ⟨X,hx,nx⟩ := cyclic_suborder (G := U) d.val
  obtain ⟨Y,hy,_⟩ := cyclic_suborder (G := V) d.val
  have nd := (Nat.mem_divisors.mp d.property).1
  have nd2 := nd.trans h.card_mul.symm.dvd
  have ds := h.disjoint.mono (map_subtype_le X) (map_subtype_le Y)
  refine ⟨X.map U.subtype ⊔ Y.map V.subtype, Subtype.ext ?_⟩
  change Nat.card ↥(X.map U.subtype ⊔ Y.map V.subtype) = d.val
  rw [normal_product_order ds,card_map_of_injective U.subtype_injective,
    card_map_of_injective V.subtype_injective,hx,hy]
  exact (Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime cp).mpr nd2

/-- The two centralizers have equal index. That index divides both coprime factor orders. -/
theorem coprime_abelian_self {U V : Subgroup G} [IsMulCommutative U] [IsMulCommutative V]
    (h : IsComplement' U V) (cp : (Nat.card U).Coprime (Nat.card V))
    (self : Maximal (⊤ : Subgroup G)) : IsMulCommutative G := by
  have cover : Covers U V := by
    intro g
    obtain ⟨⟨x,y⟩,eq,_⟩ := h.existsUnique g
    exact ⟨x,y,eq⟩
  have eq := central_sizes cover self
  have ind : (C U).index = (C V).index := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := C U))
    rw [(C U).card_mul_index,eq,(C V).card_mul_index]
  have a : (C U).index ∣ Nat.card U := by
    rw [ind,← h.index_eq_card]
    exact index_dvd_of_le V.le_centralizer
  have b : (C U).index ∣ Nat.card V := by
    rw [← h.symm.index_eq_card]
    exact index_dvd_of_le U.le_centralizer
  have one := Nat.eq_one_of_dvd_coprimes cp a b
  have cu := index_eq_one.mp one
  have cv := index_eq_one.mp (ind ▸ one : (C V).index = 1)
  have z := cover.centers
  rw [cu,cv,inf_top_eq] at z
  exact ⟨⟨fun x y => mem_center_iff.mp (z ▸ mem_top y : y ∈ center G) x⟩⟩

theorem z_max_abelian [IsZGroup G] {K : Subgroup G} (mk : Maximal K) : IsMulCommutative K := by
  obtain ⟨U,V,_,cu,cv,h,cp⟩ := z_split K
  haveI : IsMulCommutative U := ⟨IsCyclic.commutative⟩
  haveI : IsMulCommutative V := ⟨IsCyclic.commutative⟩
  exact coprime_abelian_self h cp (max_self mk)

theorem z_good (G : Type) [Group G] [Finite G] [IsZGroup G] : good G = 1 := by
  have unique {U V : Subgroup G} (hu : Maximal U) (hv : Maximal V) (le : U ≤ V) : U = V := by
    haveI := z_max_abelian hu
    haveI := z_max_abelian (max_dual hu).1
    haveI := z_max_abelian hv
    have back : C U ≤ U := (show C U ≤ C (C U) from (C U).le_centralizer).trans
      (max_dual hu).2.le
    exact le_antisymm le (V.le_centralizer.trans ((centralizer_le le).trans back))
  apply le_antisymm _ (good_pos G)
  haveI : Subsingleton {U : Subgroup G // Maximal U} := by
    constructor
    rintro ⟨U,hu⟩ ⟨V,hv⟩
    have h := (max_lattice hu hv).2
    exact Subtype.ext ((unique hu h le_sup_left).trans (unique hv h le_sup_right).symm)
  haveI : Nonempty {U : Subgroup G // Maximal U} := (Nat.card_pos_iff.mp (good_pos G)).1
  exact Nat.card_unique.le

theorem z_bound (G : Type) [Group G] [Finite G] [IsZGroup G] : Bound G := by
  have eq := partition G
  rw [z_good] at eq
  unfold Bound
  rw [eq,← sizes_card]
  exact Nat.card_le_card_of_surjective (sizes G) z_sizes

theorem squarefree_bound (G : Type) [Group G] [Finite G] (sq : Squarefree (Nat.card G)) :
    Bound G := by
  haveI := IsZGroup.of_squarefree sq
  exact z_bound G
end
end CD
