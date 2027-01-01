import ZGap
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G]

theorem proper_two_in_fixed [IsZGroup G] (P R : Sylow 2 G) (idx : P.1.index = 3)
    {U : Subgroup G} (lt : U < R.1) : U ≤ P.1 := by
  by_contra bad
  haveI : IsCyclic R := inferInstance
  have pg : IsPGroup 2 R := R.isPGroup'
  have sub : R.1 ⊓ P.1 < U := by
    haveI : IsCyclic (R.1 : Subgroup G) := inferInstance
    have ne : ¬ U ≤ R.1 ⊓ P.1 := fun h => bad (h.trans inf_le_right)
    have hpg : IsPGroup 2 (R.1 : Subgroup G) := pg
    let A := U.subgroupOf R.1
    let B := (R.1 ⊓ P.1).subgroupOf R.1
    haveI : IsCyclic (⊤ : Subgroup R) := Subgroup.isCyclic_of_le
      (show (⊤ : Subgroup R) ≤ ⊤ from le_rfl)
    rcases nested Nat.prime_two hpg (show A ≤ ⊤ from le_top) (show B ≤ ⊤ from le_top) with h|h
    · exact (ne (fun x hx => h (show (⟨x,lt.le hx⟩ : R) ∈ A from hx))).elim
    exact ⟨(fun x hx => h (show (⟨x,hx.1⟩ : R) ∈ B from hx)), ne⟩
  have lower {D E : Subgroup G} (h : D < E) : 2 ≤ D.relindex E := by
    have pos := Nat.card_pos (α := E)
    have rel := rel_card h.le
    have h1 : D.relindex E ≠ 1 := fun eq => h.2 (relindex_eq_one.mp eq)
    have h0 : D.relindex E ≠ 0 := by
      intro eq
      rw [eq,mul_zero] at rel
      omega
    omega
  have high := Nat.mul_le_mul (lower sub) (lower lt)
  rw [relindex_mul_relindex _ _ _ sub.le lt.le,inf_relindex_left] at high
  have low := relindex_le_of_le_right (H := P.1) (show R.1 ≤ ⊤ from le_top)
    (by rw [relindex_top_right,idx]; decide)
  rw [relindex_top_right,idx] at low
  omega

theorem classify_index_three [IsZGroup G] (P : Sylow 2 G) (idx : P.1.index = 3)
    {K : Subgroup G} [K.Normal] (comp : IsComplement' K P.1) (U : Subgroup G) :
    U ≤ P.1 ∨ U = K ⊔ (U ⊓ P.1) ∨ ∃ R : Sylow 2 G, R.1 = U := by
  by_cases h : K ≤ U
  · right
    left
    apply le_antisymm _ (sup_le h inf_le_left)
    intro u hu
    obtain ⟨⟨x,y⟩,eq,_⟩ := comp.existsUnique u
    change (x : G) * y = u at eq
    have hy : (y : G) ∈ U := (U.mul_mem_cancel_left (h x.2)).mp (eq.symm ▸ hu)
    exact eq ▸ (K ⊔ U ⊓ P.1).mul_mem (mem_sup_left x.2) (mem_sup_right ⟨hy,y.2⟩)
  have ck := comp.index_eq_card.symm.trans idx
  have bot : U ⊓ K = ⊥ := by
    have dv := (card_dvd_of_le (show U ⊓ K ≤ K from inf_le_right)).trans ck.dvd
    rcases (Nat.dvd_prime (by decide : Nat.Prime 3)).mp dv with one|three
    · exact Subgroup.card_eq_one.mp one
    exact (h ((eq_of_le_of_card_ge (show U ⊓ K ≤ K from inf_le_right)
      (ck.trans three.symm).le).ge.trans inf_le_left)).elim
  obtain ⟨a,ca⟩ := P.isPGroup'.exists_card_eq
  have dv := relindex_dvd_index_of_normal K U
  rw [← inf_relindex_left,bot,relindex_bot_left,comp.symm.index_eq_card,ca] at dv
  obtain ⟨i,_,ci⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp dv
  obtain ⟨R,ur⟩ := (IsPGroup.of_card ci).exists_le_sylow
  rcases ur.eq_or_lt with e|lt
  · exact .inr (.inr ⟨R,e.symm⟩)
  exact .inl (proper_two_in_fixed P R idx lt)

theorem z_index_three [IsZGroup G] (P : Sylow 2 G) (idx : P.1.index = 3)
    (num : Nat.card (Sylow 2 G) = 3) : delta G = target G + 1 := by
  have cp := P.card_coprime_index
  have lo := (z_sylow_gap Nat.prime_two P).1
  letI := Fintype.ofFinite (Subgroup G)
  letI := Fintype.ofFinite (Subgroup P)
  letI := Fintype.ofFinite (Sylow 2 G)
  have mn : (Nat.card G).minFac = 2 := by
    apply (Nat.minFac_eq_two_iff _).mpr
    exact (sylow_lower Nat.prime_two (G := G) (by omega)).2
  have cy : IsCyclic P := inferInstance
  let K := (MonoidHom.transferSylow P (cy.normalizer_le_centralizer mn)).ker
  have comp : IsComplement' K P.1 := cy.isComplement' mn
  let S := Finset.univ.image (fun A : Subgroup P => A.map P.1.subtype)
  let T := S.image (fun U => K ⊔ U)
  let E := (Finset.univ.erase P).image (fun Q : Sylow 2 G => Q.1)
  have sub : (Finset.univ : Finset (Subgroup G)) ⊆ (S ∪ T) ∪ E := by
    intro U _
    have mem (V : Subgroup G) (le : V ≤ P.1) : V ∈ S :=
      Finset.mem_image.mpr ⟨V.subgroupOf P.1,Finset.mem_univ _,map_subgroupOf_eq_of_le le⟩
    rcases classify_index_three P idx comp U with h|h|⟨R,rfl⟩
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (mem _ h))
    · exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image.mpr
        ⟨U ⊓ P.1,mem _ inf_le_right,h.symm⟩))
    by_cases e : R = P
    · subst R
      exact Finset.mem_union_left _ (Finset.mem_union_left _ (mem _ le_rfl))
    exact Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨R,Finset.mem_erase.mpr ⟨e,Finset.mem_univ _⟩,rfl⟩)
  have tg : target G = target P * 2 := by
    unfold target tau
    rw [← P.1.card_mul_index,cp.card_divisors_mul,idx]
    rfl
  have cs : S.card ≤ target P := by
    have ce : total P = target P :=
      (Nat.card_congr (Equiv.ofBijective (sizes P) ⟨sizes_inj, sizes_surj⟩)).trans (sizes_card P)
    rw [← ce,total,Nat.card_eq_fintype_card,← Finset.card_univ]
    exact Finset.card_image_le
  have ct : T.card ≤ S.card := Finset.card_image_le
  have ce : E.card ≤ 2 := by
    refine Finset.card_image_le.trans ?_
    rw [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
      ← Nat.card_eq_fintype_card,num]
  have all := (Finset.card_le_card sub).trans (Finset.card_union_le _ _)
  have u := Finset.card_union_le S T
  have eq := partition G
  rw [z_good,total,Nat.card_eq_fintype_card,← Finset.card_univ] at eq
  omega

/-- Exact low positive gap for cyclic Sylow groups, including the exclusion of three. -/
theorem z_low_iff [IsZGroup G] (nc : ¬IsCyclic G) :
    delta G ≤ target G + 2 ↔ delta G = target G + 1 ∧
      ∃ a : ℕ, 0 < a ∧ Nat.card G = 2^a * 3 ∧ Nat.card (Sylow 2 G) = 3 := by
  refine ⟨fun h => ?_,fun h => by omega⟩
  have data := z_low_order nc h
  refine ⟨?_,data⟩
  obtain ⟨a,_,ca,num⟩ := data
  let P : Sylow 2 G := default
  have dv : P.1.index ∣ 3 := by
    have c := (Nat.prime_two.coprime_iff_not_dvd.mpr P.not_dvd_index).symm.pow_right a
    exact c.dvd_of_dvd_mul_left (P.1.index_dvd_card.trans ca.dvd)
  have idx : P.1.index = 3 := by
    rcases (Nat.dvd_prime (by decide : Nat.Prime 3)).mp dv with one|three
    · have lo := Nat.le_of_dvd (show 0 < P.1.index by omega) P.card_dvd_index
      omega
    exact three
  exact z_index_three P idx num
end
end CD
