import Lattice
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p q : ℕ}

theorem sylow_size (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p*q) (P : Sylow p G) :
    Nat.card P = p ∧ (P : Subgroup G).index = q := by
  haveI := Fact.mk hp
  have hd := P.dvd_card_of_dvd_card (size.symm ▸ dvd_mul_right p q)
  obtain ⟨n,hn⟩ := P.isPGroup'.exists_card_eq
  have cp : (Nat.card P).Coprime q := by
    rw [hn]
    exact (hp.coprime_iff_not_dvd.mpr (fun h => ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h))).pow_left n
  have h : Nat.card P = p := Nat.dvd_antisymm
    (cp.dvd_of_dvd_mul_right (P.1.card_subgroup_dvd_card.trans size.dvd)) hd
  have hh := P.1.card_mul_index.trans size
  rw [h] at hh
  exact ⟨h,Nat.eq_of_mul_eq_mul_left hp.pos hh⟩

theorem noncommuting (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p*q) (nc : ¬IsCyclic G) (P : Sylow p G) (R : Sylow q G) :
    ¬ ∀ x y : G, x ∈ P → y ∈ R → Commute x y := by
  intro all
  have hc := (sylow_size hp hq ne size P).1
  have hr := (sylow_size hq hp ne.symm (size.trans (mul_comm _ _)) R).1
  haveI := Fact.mk hp
  haveI := Fact.mk hq
  haveI : IsCyclic P := isCyclic_of_prime_card hc
  haveI : IsCyclic R := isCyclic_of_prime_card hr
  obtain ⟨x,hx⟩ := isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic P)
  obtain ⟨y,hy⟩ := isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic R)
  have hx' : orderOf (x : G) = p := (orderOf_injective P.1.subtype P.1.subtype_injective x).trans (hx.trans hc)
  have hy' : orderOf (y : G) = q := (orderOf_injective R.1.subtype R.1.subtype_injective y).trans (hy.trans hr)
  have hco : (orderOf (x : G)).Coprime (orderOf (y : G)) := by
    rw [hx',hy']
    exact hp.coprime_iff_not_dvd.mpr (fun h => ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h))
  exact nc (isCyclic_of_orderOf_eq_card ((x : G)*(y : G))
    ((all x y x.2 y.2).orderOf_mul_eq_mul_orderOf_of_coprime hco |>.trans
      (by rw [hx',hy',size])))

theorem sylow_self (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p*q) (nc : ¬IsCyclic G) (P : Sylow p G) :
    C P = P.1 := by
  obtain ⟨hc,hi⟩ := sylow_size hp hq ne size P
  haveI := Fact.mk hp
  haveI : IsCyclic P := isCyclic_of_prime_card hc
  have hle : P.1 ≤ C P := P.1.le_centralizer
  have hd := Subgroup.index_dvd_of_le hle
  rw [hi] at hd
  rcases (Nat.dvd_prime hq).mp hd with h|h
  · have ht := Subgroup.index_eq_one.mp h
    exact (noncommuting hp hq ne size nc P (default : Sylow q G)
      (fun x y hx _ => mem_centralizer_iff.mp (show y ∈ C P from ht.symm ▸ mem_top y) x hx)).elim
  have eq := (C P).card_mul_index.trans size
  rw [h] at eq
  apply Eq.symm
  apply Subgroup.eq_of_le_of_card_ge hle
  exact ((Nat.eq_of_mul_eq_mul_right hq.pos eq).trans hc.symm).le

/-- No unproved group-theoretic premise. Covers, in particular, S3. -/
theorem two_primes (hp : p.Prime) (hq : q.Prime) (lt : p < q)
    (size : Nat.card G = p*q) (nc : ¬IsCyclic G) : q + 2 ≤ delta G := by
  classical
  haveI := Fact.mk hp
  haveI := Fact.mk hq
  let P : Sylow p G := default
  let R : Sylow q G := default
  have sv := size.trans (mul_comm _ _)
  obtain ⟨cp,ip⟩ := sylow_size hp hq lt.ne size P
  obtain ⟨cq,iq⟩ := sylow_size hq hp lt.ne.symm sv R
  have dn := IsPGroup.disjoint_of_ne p q lt.ne _ _ P.isPGroup' R.isPGroup'
  have cardR : Nat.card (Sylow q G) = 1 := by
    have d := R.card_dvd_index
    rw [iq] at d
    rcases (Nat.dvd_prime hp).mp d with h|h
    · exact h
    have hm := card_sylow_modEq_one q G
    rw [h] at hm
    change p % q = 1 % q at hm
    rw [Nat.mod_eq_of_lt lt,Nat.mod_eq_of_lt hq.one_lt] at hm
    exact (hp.ne_one hm).elim
  have cardP : Nat.card (Sylow p G) = q := by
    have d := P.card_dvd_index
    rw [ip] at d
    rcases (Nat.dvd_prime hq).mp d with h|h
    · have hP := normalizer_eq_top_iff.mp (index_eq_one.mp (P.card_eq_index_normalizer.symm.trans h))
      have hR := normalizer_eq_top_iff.mp (index_eq_one.mp (R.card_eq_index_normalizer.symm.trans cardR))
      exact (noncommuting hp hq lt.ne size nc P R
        (commute_of_normal_of_disjoint _ _ hP hR dn)).elim
    exact h
  have hqC := sylow_self hq hp lt.ne.symm sv nc R
  have hpC := sylow_self hp hq lt.ne size nc P
  have cz : center G = ⊥ := by
    have le1 : center G ≤ P.1 := (center_le_centralizer _).trans hpC.le
    have le2 : center G ≤ R.1 := (center_le_centralizer _).trans hqC.le
    exact bot_unique (dn le1 le2)
  have vb : m R.1 = q*q := by change Nat.card R * Nat.card (C R.1) = _; rw [hqC,cq]
  have cg : Nat.card G < q*q := by rw [size]; exact Nat.mul_lt_mul_of_pos_right lt hq.pos
  have top : ¬Maximal (⊤ : Subgroup G) := by
    intro ht
    have h := ht R
    rw [vb] at h
    change _ ≤ Nat.card (⊤ : Subgroup G) * Nat.card (centralizer (Set.univ : Set G)) at h
    rw [card_top,centralizer_univ,cz,card_bot,mul_one] at h
    exact not_le_of_gt cg h
  have bot : ¬Maximal (⊥ : Subgroup G) := by
    intro hb
    have h := hb R
    rw [vb] at h
    unfold m at h
    rw [card_bot,one_mul] at h
    exact not_le_of_gt cg (h.trans (card_le_card_group _))
  have small (S : Sylow p G) : ¬Maximal S.1 := by
    intro hs
    have h := hs R
    change m R.1 ≤ Nat.card S * Nat.card (C S.1) at h
    rw [vb,sylow_self hp hq lt.ne size nc S,(sylow_size hp hq lt.ne size S).1] at h
    exact not_le_of_gt (Nat.mul_self_lt_mul_self lt) h
  letI := Fintype.ofFinite (Sylow p G)
  letI := Fintype.ofFinite (Subgroup G)
  let D := (Finset.univ : Finset (Sylow p G)).image (fun S : Sylow p G => S.1)
  have hd : D.card = q := by
    rw [← cardP,Nat.card_eq_fintype_card]
    exact (Finset.card_image_of_injective _ (fun (T U : Sylow p G) h => Sylow.ext h)).trans Finset.card_univ
  have out (H : Subgroup G) (hh : H ∈ D) : Nat.card H = p ∧ ¬Maximal H := by
    obtain ⟨S,_,rfl⟩ := Finset.mem_image.mp hh
    exact ⟨(sylow_size hp hq lt.ne size S).1,small S⟩
  have nt : ⊤ ∉ D := by
    intro h
    have z := (out ⊤ h).1
    rw [card_top,size] at z
    exact (Nat.ne_of_gt (by simpa using Nat.mul_lt_mul_of_pos_left hq.one_lt hp.pos : p < p*q)) z
  have nb : (⊥ : Subgroup G) ∉ insert ⊤ D := by
    intro h
    rcases Finset.mem_insert.mp h with h|h
    · have ho : Nat.card (⊥ : Subgroup G) = Nat.card (⊤ : Subgroup G) := by rw [h]
      rw [card_bot,card_top,size] at ho
      nlinarith [hp.one_lt,hq.one_lt]
    · have hh := (out ⊥ h).1
      rw [card_bot] at hh
      exact hp.ne_one hh.symm
  have sub : insert ⊥ (insert ⊤ D) ⊆ Finset.univ.filter (fun H : Subgroup G => ¬Maximal H) := by
    intro H h
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    simp only [Finset.mem_insert] at h
    rcases h with rfl|rfl|h
    · exact bot
    · exact top
    · exact (out H h).2
  have h := Finset.card_le_card sub
  rw [Finset.card_insert_of_not_mem nb,Finset.card_insert_of_not_mem nt,hd] at h
  unfold delta
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  exact h
end
end CD
