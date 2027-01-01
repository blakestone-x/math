import SimpleCounts
open CD Subgroup Finset
namespace Solvability
open scoped Classical
noncomputable section
def lower (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => if 2*n ∣ i.factorial then lower n i else i+1

theorem lower_le {n t : ℕ} (dv : 2*n ∣ t.factorial) (i : ℕ) : lower n i ≤ t := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih =>
    rw [lower]
    split
    · exact ih
    rename_i no
    exact Nat.lt_of_not_ge fun h => no (dv.trans (Nat.factorial_dvd_factorial h))

variable {G : Type} [Group G] [Finite G] [IsSimpleGroup G] {p a : ℕ} (ns : ¬IsSolvable G)
include ns

theorem proper_power (hp : p.Prime) (d : p^a ∣ Nat.card G) : p^a < Nat.card G := by
  haveI := Fact.mk hp
  refine lt_of_le_of_ne (Nat.le_of_dvd Nat.card_pos d) ?_
  intro e
  haveI := (IsPGroup.of_card e.symm).isNilpotent
  exact ns inferInstance

theorem sylow_size' (hp : p.Prime) (d : p ∣ Nat.card G) (P : Sylow p G) :
    1 < Nat.card P ∧ Nat.card P < Nat.card G := by
  haveI := Fact.mk hp
  have l := P.dvd_card_of_dvd_card d
  refine ⟨hp.one_lt.trans_le (Nat.le_of_dvd Nat.card_pos l),?_⟩
  obtain ⟨i,h⟩ := P.isPGroup'.exists_card_eq
  rw [h]
  exact proper_power ns hp (h.symm.dvd.trans P.1.card_subgroup_dvd_card)

theorem transfer (hp : p.Prime) (d : p ∣ Nat.card G) (P : Sylow p G) :
    ¬ P.1.normalizer ≤ C P.1 := by
  haveI := Fact.mk hp
  intro h
  let f := MonoidHom.transferSylow P h
  have e : f.ker.index = Nat.card P := (MonoidHom.ker_transferSylow_isComplement' P h).symm.index_eq_card
  obtain ⟨lo,hi⟩ := sylow_size' ns hp d P
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal _ f.normal_ker with k|k
  · rw [k,index_bot] at e
    omega
  rw [index_eq_one.mpr k] at e
  omega

theorem least_square (hp : p.Prime) (mn : (Nat.card G).minFac = p) : p^2 ∣ Nat.card G := by
  haveI := Fact.mk hp
  have d : p ∣ Nat.card G := mn ▸ Nat.minFac_dvd _
  let P := (default : Sylow p G)
  obtain ⟨e,he⟩ := P.isPGroup'.exists_card_eq
  have l := (sylow_size' ns hp d P).1
  have le : 2 ≤ e := by
    by_contra! h
    interval_cases e
    · simp [he] at l
    have cy : IsCyclic P := isCyclic_of_prime_card (p := p) (by simpa using he)
    exact transfer ns hp d P (cy.normalizer_le_centralizer mn)
  exact (pow_dvd_pow _ le).trans (he.symm.dvd.trans P.1.card_subgroup_dvd_card)

theorem layer (hp : p.Prime) (ha : 0 < a) (d : p^a ∣ Nat.card G) :
    lower (Nat.card G) 19 ≤ number G (p^a) := by
  haveI := Fact.mk hp
  obtain ⟨H,hH⟩ := Sylow.exists_subgroup_card_pow_prime p d
  have h := normalizer_small (H := H)
    ((one_lt_pow₀ hp.one_lt ha.ne').trans_eq hH.symm) (hH.trans_lt (proper_power ns hp d))
  exact (lower_le (degree ns h) 19).trans (hH ▸ orbit_bound H)

theorem bounded_order (few : total G ≤ 58) :
    2 * Nat.card G ∣ Nat.factorial 18 ∧ (2 ∣ Nat.card G → 4 ∣ Nat.card G) ∧
      4 < Nat.card G := by
  have pos := Finite.one_lt_card (α := G)
  let p := (Nat.card G).minFac
  have hp : p.Prime := Nat.minFac_prime pos.ne'
  haveI := Fact.mk hp
  have ps := least_square ns hp rfl
  have pl := proper_power ns hp ps
  have pd : p ∣ Nat.card G := Nat.minFac_dvd _
  let P := (default : Sylow p G)
  have pi := one_lt_index_of_ne_top (show P.1 ≠ ⊤ from
    fun h => (sylow_size' ns hp pd P).2.ne (P.1.card_eq_iff_eq_top.mpr h))
  obtain ⟨q,hq,dq⟩ := Nat.exists_prime_and_dvd pi.ne'
  have qd := dq.trans P.1.index_dvd_card
  have pq : p ≠ q := fun e => P.not_dvd_index (e.symm ▸ dq)
  have nq : q ≠ p^2 := fun e => pq (((Nat.prime_dvd_prime_iff_eq hp hq).mp
    (e.symm ▸ dvd_pow_self p (by decide : 2 ≠ 0))))
  have pp : p ≠ p^2 := by simpa using (Nat.pow_lt_pow_right hp.one_lt (show 1 < 2 by decide)).ne
  have three := budget G {p,p^2,q,1,Nat.card G}
  have s1 : 1 ≤ number G 1 := by
    simpa using (show 1 ≤ number G (Nat.card (⊥ : Subgroup G)) from
      (Nat.pos_of_dvd_of_pos (index_dvd_card _) Nat.card_pos).trans_le (orbit_bound _))
  have sn : 1 ≤ number G (Nat.card G) := by
    simpa using (show 1 ≤ number G (Nat.card (⊤ : Subgroup G)) from
      (Nat.pos_of_dvd_of_pos (index_dvd_card _) Nat.card_pos).trans_le (orbit_bound _))
  have a1 := layer ns hp (by decide : 0 < 1) (by rw [pow_one]; exact pd)
  have a2 := layer ns hp (by decide : 0 < 2) ps
  have a3 := layer ns hq (by decide : 0 < 1) (by rw [pow_one]; exact qd)
  rw [pow_one] at a1 a3
  have pn := proper_power ns hp (a := 1) (by rw [pow_one]; exact pd)
  have qn := proper_power ns hq (a := 1) (by rw [pow_one]; exact qd)
  rw [pow_one] at pn qn
  simp only [sum_insert (show p ∉ ({p^2,q,1,Nat.card G} : Finset ℕ) by simp [pp,pq,hp.ne_one,pn.ne]),
    sum_insert (show p^2 ∉ ({q,1,Nat.card G} : Finset ℕ) by
      simp [Ne.symm nq,pl.ne,(one_lt_pow₀ hp.one_lt (by decide : 2 ≠ 0)).ne']),
    sum_insert (show q ∉ ({1,Nat.card G} : Finset ℕ) by simp [hq.ne_one,qn.ne]),
    sum_insert (show 1 ∉ ({Nat.card G} : Finset ℕ) by simp [pos.ne]),sum_singleton] at three
  refine ⟨?_,fun ev => least_square ns Nat.prime_two ((Nat.minFac_eq_two_iff _).mpr ev),
    lt_of_le_of_lt (Nat.pow_le_pow_left hp.two_le 2) pl⟩
  by_contra bad
  have cut : lower (Nat.card G) 19 = 19 := by rw [lower,if_neg bad]
  omega
end
end Solvability
