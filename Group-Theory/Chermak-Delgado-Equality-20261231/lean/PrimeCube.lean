import SetProduct
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p : ℕ}

theorem exp_strict (hp : p.Prime) {U V : Subgroup G} {a b : ℕ}
    (ha : Nat.card U = p^a) (hb : Nat.card V = p^b) (lt : U < V) : a < b := by
  apply (Nat.pow_lt_pow_iff_right hp.one_lt).mp
  rw [← ha,← hb]
  exact lt_of_not_ge fun h => lt.ne (eq_of_le_of_card_ge lt.le h)

theorem cube_obstruction (hp : p.Prime) (size : Nat.card G = p^3)
    (bad : ¬Bound G) : p = 2 ∧ Quaternion G := by
  haveI := Fact.mk hp
  obtain ⟨X,A,J,H,hx,xa,_,_,aj,jh,_,_,_,_,_,_,cross,y,yh,yj,my,small⟩ :=
    obstruction_of_failure hp size bad
  have xj := xa.trans aj
  have cj := (contains_center hx.2.1).trans xj
  have pg := IsPGroup.of_card size
  have nc : ¬IsCyclic G := fun _ => bad (cyclic_count G).ge
  obtain ⟨z,zp,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by decide)
  have cyorder (t : G) (th : t ∈ H) (tj : t ∉ J) : orderOf t = p^2 := by
    have c : center G < zpowers t := lt_of_le_of_ne (cross t th tj) (fun h =>
      tj (zpowers_le.mp (h ▸ cj)))
    obtain ⟨b,cb⟩ := (pg.to_subgroup (zpowers t)).exists_card_eq
    have lb := exp_strict hp cz cb c
    have ne : zpowers t ≠ ⊤ := fun eq =>
      nc (isCyclic_iff_exists_zpowers_eq_top.mpr ⟨t,eq⟩)
    have ub := exp_strict hp cb (card_top.trans size) (lt_of_le_of_ne le_top ne)
    rw [← Nat.card_zpowers,cb,show b = 2 by omega]
  have oy := cyorder y yh yj
  rw [Nat.card_zpowers,oy] at small
  obtain ⟨a,ca⟩ := (pg.to_subgroup X).exists_card_eq
  obtain ⟨b,cb⟩ := (pg.to_subgroup J).exists_card_eq
  obtain ⟨c,cc⟩ := (pg.to_subgroup H).exists_card_eq
  have hs := (Nat.pow_le_pow_iff_right hp.one_lt).mp (small.trans ca.le)
  have ab := (Nat.pow_le_pow_iff_right hp.one_lt).mp
    (ca.ge.trans ((card_le_of_le xj).trans cb.le))
  have bc := exp_strict hp cb cc jh
  have high := (Nat.pow_le_pow_iff_right hp.one_lt).mp
    (cc.ge.trans (H.card_le_card_group.trans size.le))
  have a2 : a = 2 := by omega
  have jx := eq_of_le_of_card_ge xj (by rw [ca,cb,show b = a by omega])
  have join : X ⊔ zpowers y = ⊤ := by
    obtain ⟨d,cd⟩ := (pg.to_subgroup (X ⊔ zpowers y)).exists_card_eq
    have xlt : X < X ⊔ zpowers y := lt_of_le_of_ne le_sup_left (fun he =>
      yj (zpowers_le.mp ((show zpowers y ≤ X ⊔ zpowers y from le_sup_right).trans
        (he.ge.trans xj))))
    have dl := exp_strict hp ca cd xlt
    have du := (Nat.pow_le_pow_iff_right hp.one_lt).mp
      (cd.ge.trans ((X ⊔ zpowers y).card_le_card_group.trans size.le))
    exact (X ⊔ zpowers y).card_eq_iff_eq_top.mp (cd.trans (by rw [size,show d = 3 by omega]))
  have common : X ⊓ zpowers y ≠ ⊥ := by
    intro eq
    have c := le_inf (contains_center hx.2.1) (contains_center my)
    rw [eq] at c
    have he := Subgroup.card_eq_one.mpr (bot_unique c)
    rw [cz] at he
    exact (ne_of_gt (one_lt_pow₀ hp.one_lt zp.ne')) he
  obtain ⟨x,xe⟩ := X.isCyclic_iff_exists_zpowers_eq_top.mp hx.1
  have ox : orderOf x = p^2 := by rw [← Nat.card_zpowers,xe,ca,a2]
  have ne : X ≠ zpowers y := fun he => yj (zpowers_le.mp (he ▸ xj))
  have cov := max_covers hx.2.1 my join
  rw [← xe] at cov common ne
  apply small_factors hp cov ox oy ne common
  intro j jp jl
  have cp := (hp.coprime_iff_not_dvd.mpr (fun d =>
    (not_le.mpr jl) (Nat.le_of_dvd jp d))).pow_left 2
  have he : zpowers (y^j) = zpowers y := eq_of_le_of_card_ge
    (zpowers_le.mpr ((zpowers y).pow_mem (mem_zpowers y) j)) (by
      rw [Nat.card_zpowers,Nat.card_zpowers,orderOf_pow,oy,cp.gcd_eq_one,Nat.div_one])
  have xmem : x ∈ J := xj (xe ▸ mem_zpowers x)
  exact cyorder _ (H.mul_mem (jh.le xmem) (H.pow_mem yh j)) (fun hh =>
    yj (zpowers_le.mp (he ▸ (zpowers_le.mpr ((J.mul_mem_cancel_left xmem).mp hh)))))

theorem prime_cube (hp : p.Prime) (size : Nat.card G = p^3) (nq : ¬Quaternion G) : Bound G := by
  by_contra h
  exact nq (cube_obstruction hp size h).2
end
end CD
