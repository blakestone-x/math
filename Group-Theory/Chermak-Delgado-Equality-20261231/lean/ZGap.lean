import ZBound
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ}

/-- Charge a family of subgroups at the number of distinct orders it uses. -/
theorem z_repeats [IsZGroup G] (S : Finset (Subgroup G)) :
    target G + S.card ≤ delta G + 1 + (S.image (sizes G)).card := by
  letI := Fintype.ofFinite (Subgroup G)
  choose rep spec using (z_sizes (G := G))
  have inj : Function.Injective rep := Function.LeftInverse.injective spec
  let T := Finset.univ.image rep
  have ht : T.card = target G := by
    rw [← sizes_card,Nat.card_eq_fintype_card]
    exact (Finset.card_image_of_injective _ inj).trans Finset.card_univ
  have hi : (T ∩ S).card ≤ (S.image (sizes G)).card := by
    have sub : T ∩ S ⊆ (S.image (sizes G)).image rep := by
      intro K hk
      obtain ⟨t,s⟩ := Finset.mem_inter.mp hk
      obtain ⟨d,_,rfl⟩ := Finset.mem_image.mp t
      exact Finset.mem_image.mpr ⟨d,Finset.mem_image.mpr ⟨rep d,s,spec d⟩,rfl⟩
    exact (Finset.card_le_card sub).trans Finset.card_image_le
  have ht' : (T ∪ S).card ≤ delta G + 1 := by
    have h := partition G
    rw [z_good] at h
    rw [h,total,Nat.card_eq_fintype_card]
    exact Finset.card_le_univ _
  rw [← ht,← Finset.card_union_add_card_inter]
  exact Nat.add_le_add ht' hi

theorem z_sylow_gap [IsZGroup G] (hp : p.Prime) (P : Sylow p G) :
    target G + Nat.card (Sylow p G) ≤ delta G + 2 ∧
    (P.1 ≠ P.1.normalizer → target G + 2 * Nat.card (Sylow p G) ≤ delta G + 3) := by
  haveI := Fact.mk hp
  letI := Fintype.ofFinite (Sylow p G)
  let S := Finset.univ.image (fun R : Sylow p G => R.1)
  let N := Finset.univ.image (fun R : Sylow p G => R.1.normalizer)
  have sp (R : Sylow p G) : Nat.card R = Nat.card P :=
    R.card_eq_multiplicity.trans P.card_eq_multiplicity.symm
  have np (R : Sylow p G) : Nat.card R.1.normalizer = Nat.card P.1.normalizer := by
    apply Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := Sylow p G))
    rw [R.card_eq_index_normalizer,R.1.normalizer.card_mul_index,
      ← R.card_eq_index_normalizer,P.card_eq_index_normalizer,P.1.normalizer.card_mul_index]
  have cs : S.card = Nat.card (Sylow p G) := by
    unfold S
    rw [Finset.card_image_of_injective _ (fun P Q h => Sylow.ext h),
      Finset.card_univ,Nat.card_eq_fintype_card]
  have cn : N.card = Nat.card (Sylow p G) := by
    have inj : Function.Injective (fun R : Sylow p G => R.1.normalizer) := by
      intro R Q eq
      have sub : R.1 ≤ Q.1.normalizer := le_normalizer.trans eq.le
      have le := inf_eq_left.mp ((R.isPGroup'.inf_normalizer_sylow Q).symm.trans
        (inf_eq_left.mpr sub))
      exact Sylow.ext (eq_of_le_of_card_ge le ((sp Q).trans (sp R).symm).le)
    unfold N
    rw [Finset.card_image_of_injective _ inj,Finset.card_univ,Nat.card_eq_fintype_card]
  have single : (S.image (sizes G)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    obtain ⟨U,hu,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨V,hv,rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨R,_,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨Q,_,rfl⟩ := Finset.mem_image.mp hv
    exact Subtype.ext ((sp R).trans (sp Q).symm)
  constructor
  · have := z_repeats S
    omega
  intro ne
  have ds : Disjoint S N := by
    apply Finset.disjoint_left.mpr
    intro U hu hv
    obtain ⟨R,_,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨Q,_,he⟩ := Finset.mem_image.mp hv
    have eq := congrArg (fun K : Subgroup G => Nat.card K) he
    exact ne (eq_of_le_of_card_ge le_normalizer ((np Q).symm.trans (eq.trans (sp R))).le)
  have one : (N.image (sizes G)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    obtain ⟨U,hu,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨V,hv,rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨R,_,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨Q,_,rfl⟩ := Finset.mem_image.mp hv
    exact Subtype.ext ((np R).trans (np Q).symm)
  have count := z_repeats (S ∪ N)
  rw [Finset.card_union_of_disjoint ds,cs,cn,Finset.image_union] at count
  have := Finset.card_union_le (S.image (sizes G)) (N.image (sizes G))
  omega

theorem z_noncyclic_gap [IsZGroup G] (nc : ¬IsCyclic G) : target G + 1 ≤ delta G := by
  obtain ⟨r,hr,hn⟩ := moving_sylow (G := G) (fun _ => nc inferInstance)
  haveI := Fact.mk hr
  have h := (z_sylow_gap hr (default : Sylow r G)).1
  have low := (sylow_lower hr hn).1
  have := hr.two_le
  omega

/-- A self-normalizing Sylow 3-subgroup of index four is incompatible with cyclic Sylow twos. -/
theorem no_index_four [IsZGroup G] (P : Sylow 3 G) (idx : P.1.index = 4) (self : P.1 = P.1.normalizer) : False := by
  have ev : 2 ∣ Nat.card G := (show 2 ∣ 4 by decide).trans (idx ▸ P.1.index_dvd_card)
  let Q : Sylow 2 G := default
  have cy : IsCyclic Q := inferInstance
  have min2 := (Nat.minFac_eq_two_iff _).mpr ev
  let f := MonoidHom.transferSylow Q (cy.normalizer_le_centralizer min2)
  let K := f.ker
  have comp : IsComplement' K Q.1 := cy.isComplement' min2
  obtain ⟨a,ca⟩ := P.isPGroup'.exists_card_eq
  obtain ⟨b,cb⟩ := Q.isPGroup'.exists_card_eq
  have pk : P.1 ≤ K := by
    apply relindex_eq_one.mp
    have dv := relindex_dvd_index_of_normal K P.1
    rw [comp.symm.index_eq_card] at dv
    have cp : (Nat.card P).Coprime (Nat.card Q) := by
      rw [ca,cb]
      exact Nat.coprime_pow_primes a b (by decide) Nat.prime_two (by decide)
    exact Nat.eq_one_of_dvd_coprimes cp (relindex_dvd_card K P.1) dv
  have odd : ¬2 ∣ Nat.card K := comp.index_eq_card ▸ Q.not_dvd_index
  have co : (Nat.card K).Coprime 4 := (Nat.prime_two.coprime_iff_not_dvd.mpr odd).symm.pow_right 2
  have dvd : Nat.card K ∣ Nat.card P * 4 :=
    K.card_subgroup_dvd_card.trans (by rw [← idx,P.1.card_mul_index])
  have same := eq_of_le_of_card_ge pk (Nat.le_of_dvd Nat.card_pos (co.dvd_of_dvd_mul_right dvd))
  have norm : P.1.Normal := same.symm ▸ (inferInstance : K.Normal)
  have one := index_eq_one.mpr (self.trans (normalizer_eq_top_iff.mpr norm))
  omega

/-- At excess at most three a noncyclic Z-group has order three times a power of two.
    In particular excess three is impossible once the upper count at this order is supplied. -/
theorem z_low_order [IsZGroup G] (nc : ¬IsCyclic G) (small : delta G ≤ target G + 2) :
    ∃ a : ℕ, 0 < a ∧ Nat.card G = 2^a * 3 ∧ Nat.card (Sylow 2 G) = 3 := by
  obtain ⟨r,hr,hn⟩ := moving_sylow (G := G) (fun _ => nc inferInstance)
  haveI := Fact.mk hr
  let P : Sylow r G := default
  obtain ⟨cnt,big⟩ := z_sylow_gap hr P
  obtain ⟨low,dv⟩ := sylow_lower hr hn
  have pr := hr.two_le
  have self : P.1 = P.1.normalizer := by
    by_contra ne
    have := big ne
    omega
  have i : Nat.card (Sylow r G) = P.1.index := P.card_eq_index_normalizer.trans
    (congrArg Subgroup.index self.symm)
  have hd := (Nat.modEq_iff_dvd' hn.le).mp (card_sylow_modEq_one r G).symm
  have three : Nat.card (Sylow r G) = 3 := by
    by_contra hh
    have four : Nat.card (Sylow r G) = 4 := by omega
    rw [four] at hd
    have h3 := (Nat.prime_dvd_prime_iff_eq hr (show Nat.Prime 3 by decide)).mp hd
    subst r
    exact no_index_four P (i.symm.trans four) self
  have hr2 : r = 2 := by omega
  subst r
  obtain ⟨a,ca⟩ := P.isPGroup'.exists_card_eq
  have pd := P.dvd_card_of_dvd_card dv
  rw [ca] at pd
  refine ⟨a,?_,?_,three⟩
  · by_contra! h
    rw [show a = 0 by omega,pow_zero] at pd
    exact (by decide : ¬2 ∣ 1) pd
  rw [← ca,← (i.symm.trans three),P.1.card_mul_index]
end
end CD
