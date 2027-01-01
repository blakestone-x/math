import Lines
open CD Subgroup Finset
namespace Spectrum
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ}

omit [Finite G] in
theorem cen_quot (hp : p.Prime) {n : ℕ} (size : Nat.card G = p^(n+2))
    (cz : Nat.card (center G) = p^n) : Nat.card (G ⧸ center G) = p^2 := by
  have h := (center G).card_mul_index.trans size
  rw [index_eq_card,cz,pow_add] at h
  exact Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) h

omit [Finite G] in
theorem shifted {x y z w : G} (hz : z ∈ center G) (hw : w ∈ center G)
    (h : x*z*(y*w) = y*w*(x*z)) : x*y = y*x := by
  have aux (u v a b : G) (ha : a ∈ center G) : u*a*(v*b) = u*v*(a*b) := by
    rw [mul_assoc,← mul_assoc a v,← mem_center_iff.mp ha v,mul_assoc v,← mul_assoc]
  rw [aux x y z w hz,aux y x w z hw,mem_center_iff.mp hz w] at h
  exact mul_right_cancel h

omit [Finite G] in
theorem notbot {U : Subgroup G} (h : ¬U ≤ center G) : U ≠ ⊥ :=
  fun e => h (e ▸ bot_le)

theorem two_lines (size : Nat.card G = 2^3) (na : ¬IsMulCommutative G)
    (cz : Nat.card (center G) = 2) {y : G} (hy : y ∉ center G) (py : y^2 = 1) :
    5 ≤ delta G := by
  obtain ⟨x,h,px⟩ := second size na cz hy py
  have hx : x ∉ center G := fun e => h (mem_center_iff.mp e y).symm
  obtain ⟨S,cs,sm,sp⟩ := lines Nat.prime_two cz le_rfl hx px
  obtain ⟨T,ct,tm,tp⟩ := lines Nat.prime_two cz le_rfl hy py
  have dis : Disjoint S T := by
    apply Finset.disjoint_left.mpr
    intro U hu hv
    obtain ⟨_,_,z,hz,rfl⟩ := sp U hu
    obtain ⟨_,_,w,hw,eq⟩ := tp _ hv
    have mem : y*w ∈ zpowers (x*z) := eq.symm ▸ mem_zpowers _
    exact h (shifted hz hw ((zpowers (x*z)).mul_comm_of_mem_isMulCommutative (mem_zpowers _) mem))
  have r := with_identity Nat.prime_two cz le_rfl (S ∪ T) (union_subset sm tm) (by
    intro U hu
    exact (mem_union.mp hu).elim (fun f => notbot (sp U f).2.1) (fun f => notbot (tp U f).2.1))
  rwa [card_union_of_disjoint dis,cs,ct] at r

theorem cube_low (hp : p.Prime) (size : Nat.card G = p^3) (na : ¬IsMulCommutative G)
    (lb : 1 < delta G) (ub : delta G ≤ 4) : delta G = 4 ∧ p = 3 := by
  haveI := Fact.mk hp
  obtain ⟨z,zp,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by decide)
  have zl : z < 2 := by
    by_contra! h
    exact na (large_center_comm hp (a := 2) size ((Nat.pow_le_pow_right hp.pos h).trans cz.ge))
  rw [show z = 1 by omega] at cz
  have cq := cen_quot hp (n := 1) size cz
  rw [pow_one] at cz
  have spec := central_spec hp (QuotientGroup.mk' (center G)) (QuotientGroup.mk'_surjective _)
    (QuotientGroup.ker_mk' _) cq
  have ex : ∃ H ∈ misses (⊤ : Subgroup G), H ≠ ⊥ := by
    by_contra! h
    have b : (misses (⊤ : Subgroup G)).card ≤ 1 :=
      Finset.card_le_one.mpr fun U hu V hv => (h U hu).trans (h V hv).symm
    rw [misses_top] at b
    omega
  obtain ⟨H,hm,hn⟩ := ex
  have no : ¬center G ≤ H := by
    intro le
    exact (mem_misses.mp hm).2 ((spec H).mpr ((QuotientGroup.ker_mk' _).le.trans le))
  haveI : IsCyclic (center G) := isCyclic_of_prime_card cz
  have dis := avoids (n := 1) hp _ _ (cz.trans (pow_one _).symm) cz le_rfl H no
  obtain ⟨a,ca⟩ := ((IsPGroup.of_card size).to_subgroup H).exists_card_eq
  have ha : a ≠ 0 := fun e => hn (Subgroup.card_eq_one.mp (by rw [ca,e,pow_zero]))
  obtain ⟨y,oy⟩ := exists_prime_orderOf_dvd_card' p (show p ∣ Nat.card H by
    rw [ca]; exact dvd_pow_self p ha)
  have py : (y:G)^p = 1 := congrArg Subtype.val (show y^p = 1 by rw [← oy,pow_orderOf_eq_one])
  have hy : (y:G) ∉ center G := fun he => hp.ne_one (oy.symm.trans (orderOf_eq_one_iff.mpr
    (Subtype.ext (disjoint_def.mp dis he y.property))))
  obtain ⟨S,cs,sm,sp⟩ := lines hp cz le_rfl hy py
  have le := with_identity hp cz le_rfl S sm (fun U h => notbot (sp U h).2.1)
  rw [cs] at le
  have := hp.two_le
  by_cases t : p = 2
  · rw [t] at size cz py
    have := two_lines size na cz hy py
    omega
  omega
end
end Spectrum
