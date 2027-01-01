import CyclicIndex
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p : ℕ}

/-- A maximizing group of order p^3 cannot have maximum measure p^5.
    Its dual would be abelian of order p^2 and equal to its center. -/
theorem no_cube_at_five (hp : p.Prime) {K : Subgroup G}
    (ck : Nat.card K = p^3) (mk : m K = p^5) (maxK : Maximal K) : False := by
  haveI := Fact.mk hp
  have cc : Nat.card (C K) = p^2 := by
    change Nat.card K * Nat.card (C K) = _ at mk
    rw [ck, show p^5 = p^3 * p^2 by ring] at mk
    exact Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) mk
  haveI : IsMulCommutative (C K) := ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq cc⟩⟩
  have sub : C K ≤ K := (show C K ≤ C (C K) from (C K).le_centralizer).trans
    (max_dual maxK).2.le
  have cz : Nat.card (center K) = p^2 := by
    rw [← card_map_of_injective K.subtype_injective,lift_center,inf_eq_right.mpr sub,cc]
  haveI := large_center_comm hp ck cz.ge
  have h := sub_exp_le hp ck cc K.le_centralizer
  omega

/-- Two crossing prime-square maximizers force a contradiction at the fourth power. -/
theorem no_two_squares (hp : p.Prime) (size : Nat.card G = p^4)
    {X Y : Subgroup G} (mx : Maximal X) (my : Maximal Y)
    (cx : Nat.card X = p^2) (cy : Nat.card Y = p^2) (out : ¬Y ≤ X) : False := by
  haveI := Fact.mk hp
  have pg := IsPGroup.of_card size
  obtain ⟨z,hz,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by decide)
  have le : center G ≤ X ⊓ Y := le_inf (contains_center mx) (contains_center my)
  obtain ⟨i,ci⟩ := (pg.to_subgroup (X ⊓ Y)).exists_card_eq
  have lo := sub_exp_le hp cz ci le
  have up := exp_strict hp ci cy (lt_of_le_of_ne inf_le_right
    (fun eq => out (eq.ge.trans inf_le_left)))
  rw [show i = 1 by omega,pow_one] at ci
  rw [show z = 1 by omega,pow_one] at cz
  have ce := eq_of_le_of_card_ge le (by rw [ci,cz])
  have ck : Nat.card ↥(X ⊔ Y) = p^3 := by
    have prod := maximizing_product mx my
    rw [cx,cy,ci] at prod
    exact Nat.eq_of_mul_eq_mul_left hp.pos (prod.symm.trans (by ring))
  have htop : Maximal (⊤ : Subgroup G) := by
    have h := (max_lattice mx my).1
    rw [← ce] at h
    have e : C (center G) = ⊤ := top_unique
      (fun x _ => mem_centralizer_iff.mpr (fun y hy => (mem_center_iff.mp hy x).symm))
    exact e ▸ (max_dual h).1
  have mk := (max_lattice mx my).2
  apply no_cube_at_five hp ck _ mk
  calc
    m (X ⊔ Y) = m (⊤ : Subgroup G) := le_antisymm (htop _) (mk _)
    _ = p^5 := by rw [m,coe_top,centralizer_univ,card_top,size,cz,pow_succ _ 4]

theorem prime_fourth (hp : p.Prime) (size : Nat.card G = p^4) : Bound G := by
  by_contra bad
  haveI := Fact.mk hp
  obtain ⟨X,A,J,H,hx,xa,_,_,aj,_,_,_,_,_,_,_,cross,y,yh,yj,my,small⟩ :=
    obstruction_of_failure hp size bad
  have xj := xa.trans aj
  have pg := IsPGroup.of_card size
  haveI := hx.1
  obtain ⟨e,ce⟩ := (pg.to_subgroup X).exists_card_eq
  obtain ⟨d,cd⟩ := (pg.to_subgroup (zpowers y)).exists_card_eq
  obtain ⟨z,hz,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by decide)
  have out : ¬zpowers y ≤ X := fun he => yj (zpowers_le.mp (he.trans xj))
  have lt := exp_strict hp cz cd (lt_of_le_of_ne (cross y yh yj)
    (fun he => out (he.ge.trans (contains_center hx.2.1))))
  have de := (Nat.pow_le_pow_iff_right hp.one_lt).mp (cd.ge.trans (small.trans ce.le))
  have eu := exp_strict hp ce (card_top.trans size)
    (lt_of_le_of_ne le_top (fun h => out (le_top.trans h.ge)))
  by_cases he : e = 3
  · rw [he] at ce
    exact bad (cyclic_index_prime (a := 2) hp size le_rfl ce)
  rw [show e = 2 by omega] at ce
  rw [show d = 2 by omega] at cd
  exact no_two_squares hp size hx.2.1 my ce cd out
end
end CD
