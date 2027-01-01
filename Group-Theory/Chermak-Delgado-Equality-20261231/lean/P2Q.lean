import CubeFree
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p q : ℕ}

/-- At a nonnilpotent order some Sylow number is larger than one. -/
theorem moving_sylow (nn : ¬Group.IsNilpotent G) :
    ∃ r : ℕ, r.Prime ∧ 1 < Nat.card (Sylow r G) := by
  by_contra! h
  apply nn
  apply ((isNilpotent_of_finite_tfae (G := G)).out 0 3).mpr
  intro r hr R
  have he := le_antisymm (h r hr.out) (Nat.card_pos (α := Sylow r G))
  exact normalizer_eq_top_iff.mp (index_eq_one.mp (R.card_eq_index_normalizer.symm.trans he))

theorem sylow_plus (hp : p.Prime) (nonuniq : 1 < Nat.card (Sylow p G))
    (E : Finset (Subgroup G)) (omitE : ∀ U ∈ E, ¬ Maximal U)
    (other : ∀ P : Sylow p G, P.1 ∉ E) : Nat.card (Sylow p G) + E.card ≤ delta G := by
  haveI := Fact.mk hp
  letI := Fintype.ofFinite (Sylow p G)
  let F := (Finset.univ : Finset (Sylow p G)).image (fun R => R.1)
  have dis : Disjoint F E := by
    apply Finset.disjoint_left.mpr
    intro U hu he
    obtain ⟨P,_,rfl⟩ := Finset.mem_image.mp hu
    exact other P he
  have card : F.card = Nat.card (Sylow p G) := by
    unfold F
    rw [Finset.card_image_of_injective _ (fun P Q h => Sylow.ext h),Finset.card_univ,
      Nat.card_eq_fintype_card]
  rw [← card,← Finset.card_union_of_disjoint dis,← misses_top]
  apply Finset.card_le_card
  intro U hu
  refine mem_misses.mpr ⟨le_top,?_⟩
  rcases Finset.mem_union.mp hu with h|h
  · obtain ⟨P,_,rfl⟩ := Finset.mem_image.mp h
    intro mP
    have sub (R : Sylow p G) : P = R :=
      Sylow.ext (P.is_maximal' R.isPGroup' (inside_all_sylows hp P.isPGroup' mP R)).symm
    haveI : Subsingleton (Sylow p G) := ⟨fun R T => (sub R).symm.trans (sub T)⟩
    exact nonuniq.ne' Nat.card_unique
  exact omitE U h

theorem sylow_lower (hp : p.Prime) (nonuniq : 1 < Nat.card (Sylow p G)) :
    p + 1 ≤ Nat.card (Sylow p G) ∧ p ∣ Nat.card G := by
  haveI := Fact.mk hp
  have d := (Nat.modEq_iff_dvd' nonuniq.le).mp (card_sylow_modEq_one p G).symm
  have lo := Nat.le_of_dvd (by omega) d
  refine ⟨by omega,?_⟩
  by_contra hd
  have bot (P : Sylow p G) : P.1 = ⊥ := by
    obtain ⟨n,cn⟩ := P.isPGroup'.exists_card_eq
    cases n with
    | zero => exact Subgroup.card_eq_one.mp (by simpa using cn)
    | succ n =>
      exact (hd ((dvd_pow_self p (Nat.succ_ne_zero n)).trans
        (cn.symm.dvd.trans P.1.card_subgroup_dvd_card))).elim
  haveI : Subsingleton (Sylow p G) := ⟨fun P R => Sylow.ext ((bot P).trans (bot R).symm)⟩
  exact nonuniq.ne' Nat.card_unique

theorem high_measure (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p^2*q) :
    (∃ U : Subgroup G, Nat.card G < m U) ∧ (q = 2 → ∃ U : Subgroup G, p*Nat.card G < m U) := by
  haveI := Fact.mk hp
  haveI := Fact.mk hq
  obtain ⟨P,pc⟩ := Sylow.exists_subgroup_card_pow_prime p (size.symm ▸ dvd_mul_right (p^2) q)
  obtain ⟨R,rc⟩ := Sylow.exists_subgroup_card_pow_prime q (n:=1)
    (by rw [size,pow_one]; exact dvd_mul_left q _)
  rw [pow_one] at rc
  haveI : IsMulCommutative P := ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq pc⟩⟩
  haveI : IsCyclic R := isCyclic_of_prime_card rc
  haveI : IsMulCommutative R := ⟨IsCyclic.commutative⟩
  have mp : p^2 * p^2 ≤ m P := by rw [← pc]; exact Nat.mul_le_mul_left _ (card_le_of_le P.le_centralizer)
  have mr : q * q ≤ m R := by rw [← rc]; exact Nat.mul_le_mul_left _ (card_le_of_le R.le_centralizer)
  have neq : p^2 ≠ q := fun h => ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp
    (h ▸ (dvd_pow_self p (show 2 ≠ 0 by decide))))
  constructor
  · rcases lt_or_gt_of_ne neq with lt|gt
    · exact ⟨R,by rw [size]; exact (Nat.mul_lt_mul_of_pos_right lt hq.pos).trans_le mr⟩
    exact ⟨P,by rw [size]; exact (Nat.mul_lt_mul_of_pos_left gt (pow_pos hp.pos _)).trans_le mp⟩
  intro h
  have pp := hp.two_le
  have lt : q < p := by omega
  have lt' := Nat.mul_lt_mul_of_pos_left lt hp.pos
  exact ⟨P,by rw [size,mul_left_comm]; apply lt_of_lt_of_le _ mp
              exact Nat.mul_lt_mul_of_pos_left (by simpa [sq] using lt') (pow_pos hp.pos _)⟩

theorem extra_at_two (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p^2*q) (even : 2 ∣ Nat.card G) :
    ∃ U : Subgroup G, U ≠ ⊥ ∧ ¬Maximal U ∧ ∀ P : Sylow 2 G, P.1 ≠ U := by
  haveI := Fact.mk hp
  haveI := Fact.mk hq
  haveI := Fact.mk Nat.prime_two
  obtain ⟨⟨V,hv⟩,big⟩ := high_measure hp hq ne size
  obtain ⟨A,ca⟩ := Sylow.exists_subgroup_card_pow_prime p (n:=1)
    (by rw [size]; exact dvd_mul_of_dvd_left (pow_dvd_pow _ (by decide)) _)
  rw [pow_one] at ca
  have na : A ≠ ⊥ := fun he => hp.ne_one (ca.symm.trans (he ▸ card_bot))
  by_cases qt : q = 2
  · obtain ⟨W,hw⟩ := big qt
    refine ⟨A,na,fun ma => ?_,fun P eq => ?_⟩
    · have c : m A ≤ p * Nat.card G := by
        unfold m; rw [ca]; exact Nat.mul_le_mul_left _ (C A).card_le_card_group
      exact (not_le.mpr hw) ((ma W).trans c)
    have dv := P.dvd_card_of_dvd_card even
    rw [eq,ca] at dv
    exact ne (((Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp dv).symm.trans qt.symm)
  have pt : p = 2 := by
    rw [size] at even
    rcases Nat.prime_two.dvd_mul.mp even with a|b
    · exact ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp
        (Nat.prime_two.dvd_of_dvd_pow a)).symm
    exact (qt ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hq).mp b).symm).elim
  subst pt
  obtain ⟨B,cb⟩ := Sylow.exists_subgroup_card_pow_prime q (n:=1)
    (by rw [size,pow_one]; exact dvd_mul_left q _)
  rw [pow_one] at cb
  have nb : B ≠ ⊥ := fun he => hq.ne_one (cb.symm.trans (he ▸ card_bot))
  by_cases ma : Maximal A
  · by_cases mb : Maximal B
    · have cz : Nat.card (center G) = 1 := Nat.eq_one_of_dvd_coprimes
        (distinct_cp Nat.prime_two hq ne) ((card_dvd_of_le (contains_center ma)).trans ca.dvd)
          ((card_dvd_of_le (contains_center mb)).trans cb.dvd)
      have ot : ¬ Maximal (⊤ : Subgroup G) := by
        intro mt
        have le := mt V
        conv at le => rhs; unfold m
        rw [card_top,coe_top,centralizer_univ,cz,mul_one] at le
        exact (not_le.mpr hv) le
      refine ⟨⊤,fun he => ?_,ot,fun P eq => ?_⟩
      · exact na (bot_unique (he ▸ (show A ≤ ⊤ from le_top)))
      obtain ⟨n,cn⟩ := P.isPGroup'.exists_card_eq
      rw [eq,card_top,size] at cn
      exact qt ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp
        (hq.dvd_of_dvd_pow (cn ▸ (dvd_mul_left q (2^2)))))
    refine ⟨B,nb,mb,fun P eq => ?_⟩
    have d := P.dvd_card_of_dvd_card even
    rw [eq,cb] at d
    exact ne ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hq).mp d)
  refine ⟨A,na,ma,fun P eq => ?_⟩
  have d := P.pow_dvd_card_of_pow_dvd_card (n:=2) (by rw [size]; exact dvd_mul_right _ _)
  rw [eq,ca] at d
  revert d
  decide

/-- Question 1 for every order p²q, with the primes in either order. -/
theorem square_times_prime (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p^2*q) : Bound G := by
  by_cases nil : Group.IsNilpotent G
  · exact (cubefree_classification (square_times_prime_free hp hq ne size)).1
  obtain ⟨r,hr,nr⟩ := moving_sylow nil
  have ⟨low,dv⟩ := sylow_lower hr nr
  haveI := Fact.mk hr
  have nonbot (R : Sylow r G) := R.ne_bot_of_dvd_card dv
  have om : ¬Maximal (⊥ : Subgroup G) := by
    obtain ⟨U,hu⟩ := (high_measure hp hq ne size).1
    intro mb
    have le := mb U
    conv at le => rhs; unfold m
    rw [card_bot,one_mul] at le
    exact (not_le.mpr hu) (le.trans (C (⊥ : Subgroup G)).card_le_card_group)
  have six : target G = 6 := by
    unfold target
    rw [size]
    have tq : tau q = 2 := by simpa using tau_prime_pow hq 1
    unfold tau
    rw [((distinct_cp hp hq ne).pow_left 2).card_divisors_mul]
    change tau (p^2) * tau q = 6
    rw [tau_prime_pow hp,tq]
  unfold Bound
  rw [six]
  by_cases rs : 4 ≤ Nat.card (Sylow r G)
  · have h := sylow_plus hr nr {⊥} (by simpa using om)
      (fun R => by simpa using nonbot R)
    rw [Finset.card_singleton] at h
    omega
  have rl := hr.two_le
  have re : r = 2 := by omega
  subst r
  obtain ⟨U,nu,mu,other⟩ := extra_at_two hp hq ne size dv
  have h := sylow_plus Nat.prime_two nr (insert U {⊥})
    (by intro K hk; simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl|rfl
        · exact mu
        exact om)
    (fun R => by simp [other R,nonbot R])
  rw [Finset.card_insert_of_not_mem (by simpa using nu), Finset.card_singleton] at h
  omega
end
end CD
