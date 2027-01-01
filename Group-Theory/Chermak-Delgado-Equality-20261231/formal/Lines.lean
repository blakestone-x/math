import Fibres
open Subgroup CD Finset
namespace Spectrum
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ} {Z A : Subgroup G} {y : G}

theorem proper_line (hp : p.Prime) (hy : y ∉ center G) (py : y^p = 1) :
    Nat.card (zpowers y) = p ∧ Disjoint (zpowers y) (center G) := by
  have t := orderOf_dvd_of_pow_eq_one py
  have c : Nat.card (zpowers y) = p := (Nat.card_zpowers _).trans
    (((Nat.dvd_prime hp).mp t).resolve_left fun h => hy ((orderOf_eq_one_iff.mp h).symm ▸ one_mem _))
  refine ⟨c,disjoint_iff.mpr (Subgroup.card_eq_one.mp ?_)⟩
  have l : zpowers y ⊓ center G ≤ zpowers y := inf_le_left
  exact ((Nat.dvd_prime hp).mp ((card_dvd_of_le l).trans c.dvd)).resolve_right
    fun h => hy (zpowers_le.mp ((eq_of_le_of_card_ge l (c.trans h.symm).le).ge.trans inf_le_right))

theorem lines (hp : p.Prime) (cz : Nat.card Z = p) (cent : Z ≤ center G)
    (hy : y ∉ center G) (py : y^p = 1) :
    ∃ S : Finset (Subgroup G), S.card = p ∧ S ⊆ misses ⊤ ∧
      ∀ U ∈ S, Nat.card U = p ∧ ¬U ≤ center G ∧
        ∃ z ∈ Z, U = zpowers (y*z) := by
  letI := Fintype.ofFinite Z
  let f := fun z : Z => zpowers (y*(z:G))
  have spec (z : Z) : Nat.card (f z) = p ∧ Disjoint (f z) (center G) := by
    apply proper_line hp
    · exact fun h => hy (((center G).mul_mem_cancel_right (cent z.property)).mp h)
    rw [(show Commute y (z:G) from mem_center_iff.mp (cent z.property) y).mul_pow,py,one_mul,← cz]
    exact congrArg (fun x : Z => (x : G)) (pow_card_eq_one' (x := z))
  have inj : Function.Injective f := by
    intro u v h
    have m : y*(v:G) ∈ f u := h.symm ▸ mem_zpowers _
    have n : (u:G)⁻¹*v ∈ f u := by
      simpa only [mul_inv_rev,mul_assoc,inv_mul_cancel_left] using
        (f u).mul_mem ((f u).inv_mem (mem_zpowers _)) m
    have e := disjoint_def.mp (spec u).2 n
      ((center G).mul_mem ((center G).inv_mem (cent u.property)) (cent v.property))
    exact Subtype.ext (inv_mul_eq_one.mp e)
  refine ⟨univ.image f,by rw [card_image_of_injective _ inj,card_univ,← Nat.card_eq_fintype_card,cz],?_,?_⟩
  · intro U hu
    obtain ⟨z,_,rfl⟩ := mem_image.mp hu
    refine mem_misses.mpr ⟨le_top,fun mx => ?_⟩
    have d : Z ≤ ⊥ := by
      rw [← disjoint_iff.mp (spec z).2]
      exact le_inf (cent.trans (contains_center mx)) cent
    exact hp.ne_one (cz.symm.trans (Subgroup.card_eq_one.mpr (bot_unique d)))
  intro U hu
  obtain ⟨z,_,rfl⟩ := mem_image.mp hu
  refine ⟨(spec z).1,fun le => ?_,z,z.property,rfl⟩
  exact hp.ne_one ((spec z).1.symm.trans (Subgroup.card_eq_one.mpr
    ((inf_eq_left.mpr le).symm.trans (disjoint_iff.mp (spec z).2))))

theorem with_identity (hp : p.Prime) (cz : Nat.card Z = p) (cent : Z ≤ center G)
    (S : Finset (Subgroup G)) (hs : S ⊆ misses ⊤) (non : ∀ U ∈ S, U ≠ ⊥) :
    S.card + 1 ≤ delta G := by
  have mb : (⊥ : Subgroup G) ∈ misses ⊤ := mem_misses.mpr ⟨le_top,fun mx =>
    hp.ne_one (cz.symm.trans (Subgroup.card_eq_one.mpr (bot_unique (cent.trans (contains_center mx)))))⟩
  have le := Finset.card_le_card (insert_subset mb hs)
  rw [card_insert_of_not_mem (show ⊥ ∉ S from fun h => non _ h rfl),misses_top] at le
  exact le

theorem cube_square (size : Nat.card G = 2^3) (na : ¬IsMulCommutative G)
    (cz : Nat.card (center G) = 2) {x : G} (h : x^2 ≠ 1) :
    zpowers (x^2) = center G := by
  have nc : zpowers x ≠ ⊤ := by
    intro t
    haveI : IsCyclic G := isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,t⟩
    exact na ⟨IsCyclic.commutative⟩
  obtain ⟨i,ci⟩ := ((IsPGroup.of_card size).to_subgroup (zpowers x)).exists_card_eq
  have hi := exp_strict Nat.prime_two ci (card_top.trans size) (lt_top_iff_ne_top.mpr nc)
  have ox : orderOf x = 2^2 := by
    rw [Nat.card_zpowers] at ci
    interval_cases i
    · exact (h (orderOf_dvd_iff_pow_eq_one.mp (ci ▸ (by decide : (2:ℕ)^0 ∣ 2)))).elim
    · exact (h (orderOf_dvd_iff_pow_eq_one.mp (ci ▸ (by decide : (2:ℕ)^1 ∣ 2)))).elim
    exact ci
  have le : center G ≤ zpowers x := by
    haveI : IsCyclic (zpowers x) := (zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
    haveI : IsMulCommutative (zpowers x) := ⟨IsCyclic.commutative⟩
    have ll := (zpowers x).le_centralizer
    have ce : C (zpowers x) ≠ ⊤ := by
      intro e
      have zx : x ∈ center G := mem_center_iff.mpr fun g =>
        (mem_centralizer_iff.mp (show g ∈ C (zpowers x) from e.symm ▸ mem_top _) _ (mem_zpowers x)).symm
      have := card_le_of_le (zpowers_le.mpr zx)
      rw [Nat.card_zpowers,ox,cz] at this
      omega
    obtain ⟨j,cj⟩ := ((IsPGroup.of_card size).to_subgroup (C (zpowers x))).exists_card_eq
    have := exp_strict Nat.prime_two cj (card_top.trans size) (lt_top_iff_ne_top.mpr ce)
    have eq := eq_of_le_of_card_ge ll (by rw [cj,Nat.card_zpowers,ox]; exact Nat.pow_le_pow_right (by decide) (by omega))
    exact (center_le_centralizer _).trans eq.ge
  exact (factor_power_subgroup Nat.prime_two ox size cz le).2

theorem second (size : Nat.card G = 2^3) (na : ¬IsMulCommutative G)
    (cz : Nat.card (center G) = 2) (hy : y ∉ center G) (py : y^2 = 1) :
    ∃ x : G, x*y ≠ y*x ∧ x^2 = 1 := by
  have h := mt mem_center_iff.mpr hy
  push_neg at h
  obtain ⟨x,hx⟩ := h
  by_cases a : x^2 = 1
  · exact ⟨x,hx,a⟩
  have b : (x*y)^2 = 1 := by
    by_contra d
    have z := cube_square size na cz a
    have w := cube_square size na cz d
    have eq : x^2 = (x*y)^2 := by
      let u : center G := ⟨x^2,z ▸ mem_zpowers _⟩
      let v : center G := ⟨(x*y)^2,w ▸ mem_zpowers _⟩
      haveI := Fintype.ofFinite (center G)
      have c : Fintype.card (center G) = 2 := (Nat.card_eq_fintype_card).symm.trans cz
      have hv := Finset.card_le_univ ({1,u,v} : Finset (center G))
      by_contra ne
      have au : (1 : center G) ≠ u := fun e => a (congrArg Subtype.val e.symm)
      have av : (1 : center G) ≠ v := fun e => d (congrArg Subtype.val e.symm)
      have uv : u ≠ v := fun e => ne (congrArg Subtype.val e)
      simp [au,av,uv,c] at hv
    rw [sq,sq,mul_assoc x y] at eq
    have he := mul_left_cancel eq
    rw [sq] at py
    exact hx ((congrArg (fun t => t*y) he).trans (by simp [mul_assoc,py]))
  exact ⟨x*y,fun e => hx (mul_right_cancel (e.trans (mul_assoc _ _ _).symm)),b⟩
end
end Spectrum
