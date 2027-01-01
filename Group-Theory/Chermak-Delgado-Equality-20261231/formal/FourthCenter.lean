import SmallCube
open CD Subgroup
namespace Spectrum
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ}

theorem fourth_center (hp : p.Prime) (size : Nat.card G = p^4)
    (na : ¬IsMulCommutative G) (lo : delta G ≤ 4) :
    Nat.card (center G) = p^2 ∧ ∃ x : G, orderOf x = p^3 ∧ center G ≤ zpowers x := by
  haveI := Fact.mk hp
  have pg := IsPGroup.of_card size
  have ns : ¬Scarce G := by
    intro s
    have h := scarce_prime_gap hp size (fun _ => na ⟨IsCyclic.commutative⟩) s
    unfold target at h
    rw [size,tau_prime_pow hp] at h
    omega
  unfold Scarce at ns
  push_neg at ns
  obtain ⟨X,Y,cx,cy,mx,my,ne⟩ := ns
  have neC : ¬IsCyclic G := fun _ => na ⟨IsCyclic.commutative⟩
  obtain ⟨A,B,ca,ma,mb,out⟩ : ∃ A B : Subgroup G, IsCyclic A ∧ Maximal A ∧ Maximal B ∧ ¬A ≤ B := by
    by_cases l : X ≤ Y
    · exact ⟨Y,X,cy,my,mx,fun e => ne (le_antisymm l e)⟩
    exact ⟨X,Y,cx,mx,my,l⟩
  haveI : IsCyclic A := ca
  haveI : IsMulCommutative A := ⟨IsCyclic.commutative⟩
  obtain ⟨x,xe⟩ := A.isCyclic_iff_exists_zpowers_eq_top.mp ca
  have atp : A ≠ ⊤ := fun e => neC (isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,xe.trans e⟩)
  let J := A ⊓ B
  have mj : Maximal J := (max_lattice ma mb).1
  obtain ⟨a,sa⟩ := (pg.to_subgroup A).exists_card_eq
  obtain ⟨j,sj⟩ := (pg.to_subgroup J).exists_card_eq
  obtain ⟨c,sc⟩ := (pg.to_subgroup (C J)).exists_card_eq
  obtain ⟨d,sd⟩ := (pg.to_subgroup (C A)).exists_card_eq
  obtain ⟨z,zp,sz⟩ := IsPGroup.card_center_eq_prime_pow size (by decide)
  have zj := sub_exp_le hp sz sj (contains_center mj)
  have ja := exp_strict hp sj sa (lt_of_le_of_ne inf_le_left (fun e => out (e.ge.trans inf_le_right)))
  have au := exp_strict hp sa (card_top.trans size) (lt_top_iff_ne_top.mpr atp)
  have cu := sub_exp_le hp sc (card_top.trans size) le_top
  have ad := sub_exp_le hp sa sd A.le_centralizer
  have mc : m A = m J := le_antisymm (mj A) (ma J)
  have high : a+d = j+c := by
    apply (Nat.pow_right_injective hp.one_lt)
    simpa only [m,sa,sj,sc,sd,pow_add] using mc
  have al : a = 3 := by
    by_contra ne3
    have aj : a = 2 := by omega
    have jj : j = 1 := by omega
    have eqz := eq_of_le_of_card_ge (contains_center mj) (by rw [sj,sz,show z = j by omega])
    have ht : C J = ⊤ := by
      rw [← eqz]
      exact top_unique (fun u _ => mem_centralizer_iff.mpr fun v hv => (mem_center_iff.mp hv u).symm)
    have c4 := sub_exp_le hp (card_top.trans size) sc ht.ge
    have s3 : Nat.card (C A) = p^3 := by rw [sd,show d = 3 by omega]
    apply no_cube_at_five hp s3 _ (max_dual ma).1
    change Nat.card (C A) * Nat.card (C (C A)) = p^5
    rw [s3,(max_dual ma).2,sa,aj,← pow_add]
  have eqc : C J = ⊤ := (C J).card_eq_iff_eq_top.mp (sc.trans (by rw [size,show c = 4 by omega]))
  have jz := le_double J
  rw [eqc,C,coe_top,centralizer_univ] at jz
  have eqz := le_antisymm (contains_center mj) jz
  exact ⟨by rw [eqz,sj,show j = 2 by omega],x,by rw [← Nat.card_zpowers,xe,sa,al],xe.symm ▸ contains_center ma⟩
end
end Spectrum
