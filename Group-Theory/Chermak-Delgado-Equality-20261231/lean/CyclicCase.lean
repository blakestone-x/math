import Deficit
open Subgroup
namespace CD
noncomputable section
universe u v
variable {G : Type u} {B : Type v} [Group G] [Group B] [Finite G] [Finite B]

theorem abelian_good (G : Type*) [Group G] [Finite G] [IsMulCommutative G] :
    good G = 1 := by
  have ce (H : Subgroup G) : centralizer (H : Set G) = ⊤ := by
    apply top_unique
    intro x _
    exact mem_centralizer_iff.mpr fun y _ => IsMulCommutative.is_comm.comm y x
  have ht : Maximal (⊤ : Subgroup G) := by
    intro H
    simp only [m,ce,card_top]
    exact Nat.mul_le_mul_right _ H.card_le_card_group
  have eq (H : Subgroup G) (hm : Maximal H) : H = ⊤ := by
    have h := hm ⊤
    simp only [m,ce,card_top] at h
    exact H.card_eq_iff_eq_top.mp (le_antisymm H.card_le_card_group
      (le_of_mul_le_mul_right h Nat.card_pos))
  apply Nat.card_eq_one_iff_unique.mpr
  exact ⟨⟨fun a b => Subtype.ext ((eq a.1 a.2).trans (eq b.1 b.2).symm)⟩,⟨⟨⊤,ht⟩⟩⟩

def sizes (G : Type*) [Group G] [Finite G] (H : Subgroup G) :
    ↥(Nat.card G).divisors :=
  ⟨Nat.card H, Nat.mem_divisors.mpr ⟨H.card_subgroup_dvd_card, Nat.card_pos.ne'⟩⟩

theorem sizes_card (G : Type*) [Finite G] : Nat.card ↥(Nat.card G).divisors = target G := by
  rw [Nat.card_eq_fintype_card, Fintype.card_coe]; rfl

theorem sizes_surj [IsCyclic G] : Function.Surjective (sizes G) := by
  intro d
  obtain ⟨hd,hn⟩ := Nat.mem_divisors.mp d.property
  obtain ⟨x,hx⟩ := isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic G)
  refine ⟨zpowers (x ^ (Nat.card G / d.val)), Subtype.ext ?_⟩
  change Nat.card (zpowers _) = d.val
  rw [Nat.card_zpowers, orderOf_pow, hx,Nat.gcd_eq_right (Nat.div_dvd_of_dvd hd),
      Nat.div_div_self hd hn]

theorem sizes_inj [IsCyclic G] : Function.Injective (sizes G) := by
  classical
  letI := Fintype.ofFinite G
  intro H K h
  have hk : Nat.card H = Nat.card K := congrArg Subtype.val h
  let S := {x : G // x ^ Nat.card H = 1}
  have hs : Nat.card S ≤ Nat.card H := by
    dsimp [S]
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
    exact IsCyclic.card_pow_eq_one_le Nat.card_pos
  have pow_mem (L : Subgroup G) (x : L) : (x : G) ^ Nat.card L = 1 := by
    exact congrArg (fun z : L => (z : G)) (pow_card_eq_one' (x := x))
  let f : H → S := fun x => ⟨x, pow_mem H x⟩
  have hf : Function.Injective f := fun x y hxy => Subtype.ext (congrArg (fun z : S => z.val) hxy)
  have hb := (Nat.bijective_iff_injective_and_card f).mpr
    ⟨hf, le_antisymm (Nat.card_le_card_of_injective f hf) hs⟩
  refine (Subgroup.eq_of_le_of_card_ge (H := K) (K := H) ?_ hk.le).symm
  intro x hx
  have hx' : x ^ Nat.card H = 1 := by rw [hk]; exact pow_mem K ⟨x,hx⟩
  obtain ⟨a,ha⟩ := hb.2 ⟨x,hx'⟩
  have he : a.val = x := congrArg Subtype.val ha
  exact he ▸ a.property

theorem cyclic_count (G : Type*) [Group G] [Finite G] [IsCyclic G] :
    delta G + 1 = target G := by
  letI : IsMulCommutative G := ⟨IsCyclic.commutative⟩
  have h := partition G
  rw [abelian_good] at h
  exact h.trans ((Nat.card_congr
    (Equiv.ofBijective (sizes G) ⟨sizes_inj, sizes_surj⟩)).trans (sizes_card G))

theorem cyclic_prod (hc : (Nat.card G).Coprime (Nat.card B)) [IsCyclic G] [IsCyclic B] :
    IsCyclic (G × B) := by
  obtain ⟨x,hx⟩ := isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic G)
  obtain ⟨y,hy⟩ := isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic B)
  apply isCyclic_iff_exists_orderOf_eq_natCard.mpr
  exact ⟨(x,y), by simp [Prod.orderOf,hx,hy,hc.lcm_eq_mul,Nat.card_prod]⟩

theorem tau_prime_pow {p : ℕ} (h : Nat.Prime p) (a : ℕ) : tau (p ^ a) = a+1 := by
  simp [tau, Nat.divisors_prime_pow h]

theorem abelian_prime_strict [IsMulCommutative G] {p a : ℕ} (hp : p.Prime)
    (hcard : Nat.card G = p^a) (hnc : ¬IsCyclic G) : target G ≤ delta G := by
  classical
  haveI := Fact.mk hp
  have hs : Function.Surjective (sizes G) := by
    rintro ⟨d,hd0⟩
    have hd := (Nat.mem_divisors.mp hd0).1
    rw [hcard] at hd
    obtain ⟨k,_,hk⟩ := (Nat.dvd_prime_pow hp).mp hd
    rw [hk] at hd
    obtain ⟨H,hH⟩ := Sylow.exists_subgroup_card_pow_prime (G := G) p (hd.trans hcard.symm.dvd)
    exact ⟨H,Subtype.ext (hH.trans hk.symm)⟩
  have lt : target G < total G := by
    rw [← sizes_card]
    refine lt_of_le_of_ne (Nat.card_le_card_of_surjective _ hs) ?_
    intro he
    have hi := ((Nat.bijective_iff_surjective_and_card (sizes G)).mpr ⟨hs,he.symm⟩).1
    have ha : a ≠ 0 := by
      intro h
      apply hnc
      apply isCyclic_iff_exists_orderOf_eq_natCard.mpr
      exact ⟨1,by rw [hcard,h,pow_zero,orderOf_one]⟩
    obtain ⟨H,hH⟩ := Sylow.exists_subgroup_card_pow_prime (G := G) p
      (show p^(a-1) ∣ Nat.card G by rw [hcard]; exact pow_dvd_pow _ (by omega))
    have heq : H = ⊤ := by
      apply top_unique
      intro x _
      have hd := (zpowers x).card_subgroup_dvd_card
      rw [hcard] at hd
      obtain ⟨i,hi',hu⟩ := (Nat.dvd_prime_pow hp).mp hd
      have hh : i < a := by
        by_contra! h
        have hia := le_antisymm hi' h
        exact hnc (isCyclic_iff_exists_zpowers_eq_top.mpr
          ⟨x,(zpowers x).card_eq_iff_eq_top.mp (by rw [hu,hia,hcard])⟩)
      obtain ⟨V,hV⟩ := Sylow.exists_subgroup_card_pow_prime (G := H) p
        (show p^i ∣ Nat.card H by rw [hH]; exact pow_dvd_pow _ (by omega))
      have huv : zpowers x = V.map H.subtype := by
        apply hi
        apply Subtype.ext
        exact hu.trans (hV.symm.trans (Nat.card_congr
          (V.equivMapOfInjective H.subtype H.subtype_injective).toEquiv))
      exact (zpowers_le.mp (huv.le.trans (Subgroup.map_subtype_le V)))
    rw [heq,card_top,hcard] at hH
    exact (pow_lt_pow_right₀ hp.one_lt (show a-1 < a by omega)).ne hH.symm
  have h := partition G
  rw [abelian_good] at h
  omega
end
end CD
