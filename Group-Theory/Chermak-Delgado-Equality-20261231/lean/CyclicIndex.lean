import FourthFree
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p a : ℕ}

theorem sub_exp_le (hp : p.Prime) {U V : Subgroup G} {b c : ℕ}
    (hu : Nat.card U = p^b) (hv : Nat.card V = p^c) (le : U ≤ V) : b ≤ c :=
  (Nat.pow_le_pow_iff_right hp.one_lt).mp
    (hu.ge.trans ((card_le_of_le le).trans hv.le))

theorem large_center_comm (hp : p.Prime) (sz : Nat.card G = p^(a+1))
    (hc : p^a ≤ Nat.card (center G)) : IsMulCommutative G := by
  haveI := Fact.mk hp
  have eq := (center G).card_mul_index.trans sz
  rw [pow_succ, index_eq_card] at eq
  obtain ⟨b,cb⟩ := ((IsPGroup.of_card sz).to_subgroup (center G)).exists_card_eq
  have lb := (Nat.pow_le_pow_iff_right hp.one_lt).mp (hc.trans cb.le)
  have ub := sub_exp_le hp cb (card_top.trans sz) le_top
  haveI : IsCyclic (G ⧸ center G) := by
    rcases (show b = a ∨ b = a+1 by omega) with hb|hb
    · rw [cb,hb] at eq
      exact isCyclic_of_prime_card (p := p) (Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos a) eq)
    rw [cb,hb,pow_succ] at eq
    have one : Nat.card (G ⧸ center G) = 1 :=
      Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (pow_pos hp.pos _) hp.pos) (eq.trans (mul_one _).symm)
    haveI := (Nat.card_eq_one_iff_unique.mp one).1
    infer_instance
  exact ⟨⟨commutative_of_cyclic_center_quotient (QuotientGroup.mk' (center G))
    (by rw [QuotientGroup.ker_mk'])⟩⟩

theorem prime_power_z (hp : p.Prime) {x : G}
    (ox : orderOf x = p^(a+1)) (cen : center G ≤ zpowers x)
    (cz : Nat.card (center G) = p^a) (pg : IsPGroup p G) :
    zpowers (x^p) = center G := by
  haveI := (zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  have eq : Nat.card (zpowers (x^p)) = Nat.card (center G) := by
    rw [Nat.card_zpowers,orderOf_pow,ox,pow_succ,Nat.gcd_eq_right (dvd_mul_left _ _),
      Nat.mul_div_cancel _ hp.pos,cz]
  have sub := zpowers_le.mpr ((zpowers x).pow_mem (mem_zpowers x) p)
  rcases nested hp pg sub cen with h|h
  · exact eq_of_le_of_card_ge h eq.ge
  exact (eq_of_le_of_card_ge h eq.le).symm

omit [Finite G] in
/-- In a group of central index p², a product with cancelling pth powers has order at most p². -/
theorem cancel_powers (hp : p.Prime) (cq : Nat.card (G ⧸ center G) = p^2)
    {u v : G} (hu : u^p ∈ center G) (hc : u^p = (v^p)⁻¹) :
    orderOf (u*v) ≤ p^2 := by
  haveI := Fact.mk hp
  let z := (u*v)⁻¹ * (v*u)
  have hz : z ∈ center G := by
    apply QuotientGroup.eq.mp
    rw [QuotientGroup.mk_mul,QuotientGroup.mk_mul]
    exact IsPGroup.commutative_of_card_eq_prime_sq cq _ _
  have swap : v*u = u*(v*z) := by unfold z; rw [← mul_assoc,mul_inv_cancel_left]
  have sem : SemiconjBy v u (u*z) := by
    exact swap.trans (by rw [mul_assoc,mem_center_iff.mp hz v,← mul_assoc])
  have step := (sem.pow_right p).eq
  rw [(show Commute u z from mem_center_iff.mp hz u).mul_pow,mem_center_iff.mp hu v,
    mul_assoc] at step
  have zp : z^p = 1 := mul_right_cancel
    ((mul_left_cancel step).symm.trans (one_mul v).symm)
  have kill : (u*v)^(p^2) = 1 := by
    rw [sq,pow_mul,class_two_power (mem_center_iff.mp hz) swap,hc,inv_mul_cancel,one_mul,
      ← pow_mul,mul_comm (p.choose 2),pow_mul,zp,one_pow]
  exact Nat.le_of_dvd (pow_pos hp.pos _) (orderOf_dvd_of_pow_eq_one kill)

/-- A p-group of order at least p^4 with a cyclic subgroup of index p satisfies Question 1. -/
theorem cyclic_index_prime (hp : p.Prime) (size : Nat.card G = p^(a+2)) (hi : 2 ≤ a)
    {A : Subgroup G} [IsCyclic A] (ca : Nat.card A = p^(a+1)) : Bound G := by
  haveI := Fact.mk hp
  by_contra bad
  have pg := IsPGroup.of_card size
  have na : ¬IsMulCommutative G := fun _ => bad abelian_classification.1
  have thin := mt (bound_from_steps hp size A) bad
  push_neg at thin
  obtain ⟨J,H,aj,jh,_,th⟩ := thin
  obtain ⟨b,cb⟩ := (pg.to_subgroup J).exists_card_eq
  obtain ⟨d,cd⟩ := (pg.to_subgroup H).exists_card_eq
  have h1 := sub_exp_le hp ca cb aj
  have h2 := exp_strict hp cb cd jh
  have h3 := sub_exp_le hp cd (card_top.trans size) le_top
  have ej := eq_of_le_of_card_ge aj (by rw [ca,cb,show b = a+1 by omega])
  have eh := H.card_eq_iff_eq_top.mp (cd.trans (by rw [size,show d = a+2 by omega]))
  subst J H
  have nc : ¬IsCyclic (⊤ : Subgroup G) := by
    intro c
    obtain ⟨x,hx⟩ := (⊤ : Subgroup G).isCyclic_iff_exists_zpowers_eq_top.mp c
    haveI : IsCyclic G := isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,hx⟩
    exact bad (cyclic_count G).ge
  have top := thin_noncyclic th le_rfl jh.2 nc
  haveI : IsMulCommutative A := ⟨IsCyclic.commutative⟩
  obtain ⟨t,ct⟩ := (pg.to_subgroup (C A)).exists_card_eq
  have ht := sub_exp_le hp ca ct A.le_centralizer
  have ht' := sub_exp_le hp ct (card_top.trans size) le_top
  have ce : A = C A := by
    by_cases e : t = a+1
    · exact eq_of_le_of_card_ge A.le_centralizer (by rw [ca,ct,e])
    have full := (C A).card_eq_iff_eq_top.mp (ct.trans (by rw [size,show t = a+2 by omega]))
    have az : A ≤ center G := by
      have h := le_double A
      rwa [full,C,coe_top,centralizer_univ] at h
    exact (na (large_center_comm hp size (ca.ge.trans (card_le_of_le az)))).elim
  have za : center G ≤ A := (center_le_centralizer _).trans ce.ge
  have zlt : center G < A := lt_of_le_of_ne za fun h =>
    na (large_center_comm hp size (h.symm ▸ ca.ge : p^(a+1) ≤ Nat.card (center G)))
  obtain ⟨z,cz⟩ := (pg.to_subgroup (center G)).exists_card_eq
  have zu := exp_strict hp cz ca zlt
  have zl : a ≤ z := by
    have he : Nat.card A * Nat.card (C A) ≤ m (⊤ : Subgroup G) := top A
    rw [← ce,ca,m,card_top,coe_top,centralizer_univ,size,cz,← pow_add,← pow_add] at he
    have := (Nat.pow_le_pow_iff_right hp.one_lt).mp he
    omega
  rw [show z = a by omega] at cz
  have cq : Nat.card (G ⧸ center G) = p^2 := by
    have h := (center G).card_mul_index.trans size
    rw [index_eq_card,cz,pow_add] at h
    exact Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) h
  have outer (x : G) (out : x ∉ A) : center G ≤ zpowers x ∧ orderOf x = p^(a+1) := by
    have cen := thin_center hp pg jh.le za th (mem_top x) out
    obtain ⟨i,ci⟩ := (pg.to_subgroup (zpowers x)).exists_card_eq
    have lo := exp_strict hp cz ci (lt_of_le_of_ne cen (fun h => out (zpowers_le.mp (h ▸ za))))
    have ne : zpowers x ≠ ⊤ := fun eq =>
      nc ((⊤ : Subgroup G).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,eq⟩)
    have up := exp_strict hp ci (card_top.trans size) (lt_of_le_of_ne le_top ne)
    exact ⟨cen,(Nat.card_zpowers _).symm.trans (ci.trans (by rw [show i = a+1 by omega]))⟩
  obtain ⟨x,xe⟩ := A.isCyclic_iff_exists_zpowers_eq_top.mp (inferInstance : IsCyclic A)
  have ox : orderOf x = p^(a+1) := by rw [← Nat.card_zpowers,xe,ca]
  have xp := prime_power_z hp ox (xe.symm ▸ za) cz pg
  obtain ⟨y,_,out,_⟩ := good_crossing th jh nc
  obtain ⟨zy,oy⟩ := outer y out
  have yp := prime_power_z hp oy zy cz pg
  have mem : (y^p)⁻¹ ∈ zpowers (x^p) := by rw [xp,← yp]; exact inv_mem (mem_zpowers _)
  obtain ⟨i,h⟩ : (y^p)⁻¹ ∈ Submonoid.powers (x^p) := mem_powers_iff_mem_zpowers.mpr mem
  have kill : (x^i)^p = (y^p)⁻¹ := by rw [← pow_mul,mul_comm i,pow_mul]; exact h
  have short := cancel_powers hp cq (kill.symm ▸ (xp ▸ mem) : (x^i)^p ∈ center G) kill
  have long := (outer (x^i*y) (fun h => out ((A.mul_mem_cancel_left
    (A.pow_mem (xe ▸ mem_zpowers x) i)).mp h))).2
  rw [long,Nat.pow_le_pow_iff_right hp.one_lt] at short
  omega
end
end CD
