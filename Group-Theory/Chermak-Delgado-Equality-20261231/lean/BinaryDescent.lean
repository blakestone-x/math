import TransferStep
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {x y : G} {k : ℕ}

theorem half_subgroup {D U : Subgroup G} (ud : U ≤ D) {i n : ℕ}
    (du : Nat.card U = 2^i) (dd : Nat.card D = 2^(n+1)) (le : i ≤ n) :
    ∃ M : Subgroup G, U ≤ M ∧ Nat.card M = 2^n ∧ ∀ g ∈ D, g^2 ∈ M := by
  haveI := Fact.mk Nat.prime_two
  obtain ⟨M,cm,um⟩ := Sylow.exists_subgroup_card_pow_prime_le 2
    (show 2^n ∣ Nat.card D by rw [dd]; exact pow_dvd_pow _ (by omega))
    (U.subgroupOf D) ((Nat.card_congr (subgroupOfEquivOfLe ud).toEquiv).trans du) le
  have ix : M.index = 2 := by
    have c := M.card_mul_index
    rw [cm,dd,pow_succ] at c
    exact Nat.eq_of_mul_eq_mul_left (by positivity) c
  refine ⟨M.map D.subtype,?_,(card_map_of_injective D.subtype_injective).trans cm,?_⟩
  · exact fun z hz => ⟨⟨z,ud hz⟩,um (show (⟨z,ud hz⟩ : D) ∈ U.subgroupOf D from hz),rfl⟩
  exact fun g hg => ⟨_,sq_mem_of_index_two ix (⟨g,hg⟩ : D),rfl⟩

theorem pair_lower {X Y D : Subgroup G} (xd : X ≤ D) (yd : Y ≤ D)
    (cx : Nat.card X = 2^(k+2)) (cy : Nat.card Y = 2^(k+2))
    (small : Nat.card ↥(X ⊓ Y) ≤ 2) : 2^(2*k+3) ≤ Nat.card D := by
  have h := (subgroup_ineq X Y).trans (Nat.mul_le_mul small (card_le_of_le (sup_le xd yd)))
  rw [cx,cy,← pow_add,show k+2+(k+2) = 1+(2*k+3) by omega,pow_add,pow_one] at h
  exact Nat.le_of_mul_le_mul_left h (by decide)

theorem power_drop (ox : orderOf x = 2^(k+2)) (oy : orderOf y = 2^(k+2))
    (small : Nat.card ↥(zpowers x ⊓ zpowers y) ≤ 2)
    {D : Subgroup G} (cd : Nat.card D = 2^(2*k+3)) (xd : x ∈ D) (yd : y ∈ D) :
    ∃ E : Subgroup G, Nat.card E = 8 ∧ ∀ z ∈ D, z^(2^k) ∈ E := by
  haveI := Fact.mk Nat.prime_two
  induction k generalizing x y D with
  | zero => exact ⟨D,cd,by simp⟩
  | succ k ih =>
    let X := zpowers x
    let Y := zpowers y
    have cx : Nat.card X = 2^(k+1+2) := (Nat.card_zpowers _).trans ox
    have cy : Nat.card Y = 2^(k+1+2) := (Nat.card_zpowers _).trans oy
    have dd : Nat.card D = 2^(2*k+4+1) := cd.trans (by congr 1)
    obtain ⟨M,xm,cm,sm⟩ := half_subgroup (zpowers_le.mpr xd) cx dd (by omega)
    obtain ⟨N,yn,cn,sn⟩ := half_subgroup (zpowers_le.mpr yd) cy dd (by omega)
    have lt : M ⊓ N < M := lt_of_le_of_ne inf_le_left (by
      intro e
      have xn := xm.trans (inf_eq_left.mp e)
      have high := pair_lower xn yn cx cy small
      rw [cn] at high
      have := (Nat.pow_le_pow_iff_right Nat.prime_two.one_lt).mp high
      omega)
    obtain ⟨a,_,ca⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp
      ((card_dvd_of_le lt.le).trans cm.dvd)
    have la := exp_strict Nat.prime_two ca cm lt
    have ox' : orderOf (x^2) = 2^(k+2) := by
      rw [orderOf_pow,ox,show k+1+2=k+2+1 by omega,pow_succ,
        Nat.gcd_eq_right (dvd_mul_left _ _),Nat.mul_div_cancel _ (by decide)]
    have oy' : orderOf (y^2) = 2^(k+2) := by
      rw [orderOf_pow,oy,show k+1+2=k+2+1 by omega,pow_succ,
        Nat.gcd_eq_right (dvd_mul_left _ _),Nat.mul_div_cancel _ (by decide)]
    have sub : zpowers (x^2) ⊓ zpowers (y^2) ≤ X ⊓ Y := inf_le_inf
      (zpowers_le.mpr (X.pow_mem (mem_zpowers _) _)) (zpowers_le.mpr (Y.pow_mem (mem_zpowers _) _))
    have sm' := (card_le_of_le sub).trans small
    have ex : x^2 ∈ M ⊓ N := ⟨sm _ xd,sn _ xd⟩
    have ey : y^2 ∈ M ⊓ N := ⟨sm _ yd,sn _ yd⟩
    have lb := pair_lower (zpowers_le.mpr ex) (zpowers_le.mpr ey) ((Nat.card_zpowers _).trans ox')
      ((Nat.card_zpowers _).trans oy') sm'
    rw [ca] at lb
    have := (Nat.pow_le_pow_iff_right Nat.prime_two.one_lt).mp lb
    obtain ⟨E,ce,inc⟩ := ih ox' oy' sm' (ca.trans (by congr 1; omega)) ex ey
    refine ⟨E,ce,fun z hz => ?_⟩
    rw [pow_succ',pow_mul]
    exact inc _ ⟨sm _ hz,sn _ hz⟩

/-- The last layer containing powers of order four has size eight.
    Construct its normal subgroup directly from all powers. -/
theorem last_layer (ox : orderOf x = 2^(k+2)) (oy : orderOf y = 2^(k+2))
    (small : Nat.card ↥(zpowers x ⊓ zpowers y) ≤ 2)
    (size : Nat.card G = 2^(2*k+3)) :
    ∃ D : Subgroup G, D.Normal ∧ Nat.card D ≤ 8 ∧ ∀ z : G, z^(2^k) ∈ D := by
  obtain ⟨E,ce,inc⟩ := power_drop ox oy small (card_top.trans size) (mem_top _) (mem_top _)
  let S := Set.range (fun g : G => g^(2^k))
  let D := closure S
  have gen (g : G) : g^(2^k) ∈ D := subset_closure (show g^(2^k) ∈ S from ⟨g,rfl⟩)
  have le : D ≤ E := by
    apply (closure_le _).mpr
    rintro _ ⟨g,rfl⟩
    exact inc g (mem_top _)
  refine ⟨D,?_,(card_le_of_le le).trans ce.le,gen⟩
  constructor
  intro u hu g
  have sub : D ≤ D.comap (MulAut.conj g).toMonoidHom := by
    apply (closure_le _).mpr
    rintro _ ⟨a,rfl⟩
    change (MulAut.conj g) (a ^ (2^k)) ∈ D
    rw [map_pow]
    exact gen _
  exact sub hu
end
end CD
