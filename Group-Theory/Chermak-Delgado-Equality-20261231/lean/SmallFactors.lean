import QRecognition
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] {x y c : G} {p : ℕ}

theorem class_two_power (cy : ∀ g, g*c = c*g) (swap : y*x = x*(y*c)) (n : ℕ) :
    (x*y)^n = x^n * y^n * c^(n.choose 2) := by
  have step (i : ℕ) : y^i*x = x*(y^i*c^i) := by
    have h : SemiconjBy x (y*c) y := swap.symm
    have eq := (h.pow_right i).eq.symm
    rwa [(show Commute y c from cy y).mul_pow] at eq
  have comm (g : G) (i : ℕ) : c^i * g = g * c^i :=
    ((show Commute g c from cy g).pow_right i).symm.eq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,ih,Nat.choose_succ_succ,Nat.choose_one_right,pow_add c,pow_succ x n,pow_succ y n]
    rw [mul_assoc (x^n*y^n),comm (x*y),← mul_assoc, mul_assoc (x^n) (y^n) (x*y),
      ← mul_assoc (y^n),step]
    simp only [mul_assoc]
    rw [← mul_assoc (c^n) y,comm y n,mul_assoc]

theorem power_at_odd_prime (hp : p.Prime) (odd : p ≠ 2) (I : Subgroup G)
    (cent : I ≤ center G) (ci : Nat.card I = p) (cg : Nat.card G = p^3) (u v : G) :
    (u*v)^p = u^p * v^p := by
  haveI := Fact.mk hp
  haveI : I.Normal := ⟨fun n hn g => by
    rw [mem_center_iff.mp (cent hn) g,mul_inv_cancel_right]; exact hn⟩
  have cq : Nat.card (G ⧸ I) = p^2 := by
    have eq := I.card_mul_index.trans cg
    rw [ci,index_eq_card,show p^3 = p*p^2 by ring] at eq
    exact Nat.eq_of_mul_eq_mul_left hp.pos eq
  let z := (u*v)⁻¹ * (v*u)
  have hz : z ∈ I := by
    apply QuotientGroup.eq.mp
    rw [QuotientGroup.mk_mul,QuotientGroup.mk_mul]
    exact IsPGroup.commutative_of_card_eq_prime_sq cq _ _
  have swap : v*u = u*(v*z) := by unfold z; rw [← mul_assoc,mul_inv_cancel_left]
  have zpow : z^p = 1 := by
    rw [← ci]
    exact congrArg (fun a : I => (a : G)) (pow_card_eq_one' (x := ⟨z,hz⟩))
  have h := hp.eq_two_or_odd.resolve_left odd
  have hd : p ∣ p.choose 2 := by
    rw [Nat.choose_two_right]
    have he : p-1 = (p/2)*2 := by omega
    rw [he,← mul_assoc,Nat.mul_div_cancel _ (by decide : 0 < 2)]
    exact dvd_mul_right _ _
  obtain ⟨k,hk⟩ := hd
  rw [class_two_power (mem_center_iff.mp (cent hz)) swap,hk,pow_mul,zpow,one_pow,mul_one]

variable [Finite G]
theorem factor_power_subgroup (hp : p.Prime) (hx : orderOf x = p^2)
    (cg : Nat.card G = p^3) {I : Subgroup G} (ci : Nat.card I = p) (incl : I ≤ zpowers x) :
    orderOf (x^p) = p ∧ zpowers (x^p) = I := by
  have op : orderOf (x^p) = p := by
    rw [orderOf_pow,hx,sq,Nat.gcd_eq_right (dvd_mul_right _ _),Nat.mul_div_cancel_left _ hp.pos]
  have sub : zpowers (x^p) ≤ zpowers x := zpowers_le.mpr ((zpowers x).pow_mem (mem_zpowers x) p)
  haveI := (zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  refine ⟨op,?_⟩
  rcases nested hp (IsPGroup.of_card cg) sub incl with h|h
  · exact eq_of_le_of_card_ge h (by rw [Nat.card_zpowers,op,ci])
  exact (eq_of_le_of_card_ge h (by rw [Nat.card_zpowers,op,ci])).symm

/-- The prime-square case t=2 in the equal-factor lemma.
    Internal maximality is unnecessary here. -/
theorem small_factors (hp : p.Prime) (h : Covers (zpowers x) (zpowers y))
    (hx : orderOf x = p^2) (hy : orderOf y = p^2) (ne : zpowers x ≠ zpowers y)
    (common : zpowers x ⊓ zpowers y ≠ ⊥)
    (orders : ∀ j : ℕ, 1 ≤ j → j < p → orderOf (x*y^j) = p^2) :
    p = 2 ∧ Quaternion G := by
  let X := zpowers x
  let Y := zpowers y
  let I := X ⊓ Y
  have cx : Nat.card X = p^2 := (Nat.card_zpowers _).trans hx
  have cy : Nat.card Y = p^2 := (Nat.card_zpowers _).trans hy
  have ix : I ≤ X := inf_le_left
  have iy : I ≤ Y := inf_le_right
  have ci : Nat.card I = p := by
    obtain ⟨a,ha,he⟩ := (Nat.dvd_prime_pow hp).mp ((card_dvd_of_le ix).trans cx.dvd)
    interval_cases a
    · exact (common (Subgroup.card_eq_one.mp (by simpa using he : Nat.card I = 1))).elim
    · simpa using he
    exact (ne ((eq_of_le_of_card_ge ix (cx.trans he.symm).le).symm.trans
      (eq_of_le_of_card_ge iy (cy.trans he.symm).le))).elim
  have cg : Nat.card G = p^3 := by
    have he : Nat.card X * Nat.card Y = Nat.card I * Nat.card G := h.order
    rw [cx,cy,ci] at he
    exact Nat.eq_of_mul_eq_mul_left hp.pos (he.symm.trans (by ring))
  have two : p = 2 := by
    by_contra odd
    haveI : IsCyclic X := X.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
    haveI : IsCyclic Y := Y.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩
    haveI : IsMulCommutative X := ⟨IsCyclic.commutative⟩
    haveI : IsMulCommutative Y := ⟨IsCyclic.commutative⟩
    have cent : I ≤ center G := by
      rw [← h.centers]
      exact le_inf (ix.trans X.le_centralizer) (iy.trans Y.le_centralizer)
    obtain ⟨ox,ex⟩ := factor_power_subgroup hp hx cg ci ix
    obtain ⟨oy,ey⟩ := factor_power_subgroup hp hy cg ci iy
    have mem : (x^p)⁻¹ ∈ zpowers (y^p) := by rw [ey,← ex]; exact inv_mem (mem_zpowers _)
    obtain ⟨n,hn⟩ : (x^p)⁻¹ ∈ Submonoid.powers (y^p) := mem_powers_iff_mem_zpowers.mpr mem
    have k := (pow_mod_orderOf (y^p) n).trans hn
    rw [oy] at k
    have pos : 1 ≤ n%p := by
      by_contra! bad
      rw [show n%p=0 by omega,pow_zero,eq_comm,inv_eq_one] at k
      exact hp.ne_one (ox.symm.trans (orderOf_eq_one_iff.mpr k))
    have kill : (x*y^(n%p))^p = 1 := by
      rw [power_at_odd_prime hp odd I cent ci cg,← pow_mul,mul_comm (n%p),pow_mul,k,mul_inv_cancel]
    have dl := orderOf_dvd_of_pow_eq_one kill
    rw [orders _ pos (Nat.mod_lt _ hp.pos)] at dl
    have lt : p < p^2 := by simpa using pow_lt_pow_right₀ hp.one_lt (show 1 < 2 by decide)
    exact (not_le.mpr lt) (Nat.le_of_dvd hp.pos dl)
  have o := orders 1 le_rfl hp.one_lt
  rw [pow_one,two] at o
  rw [two] at cg hx hy
  exact ⟨two,recognize_Q h cg hx hy o⟩
end
end CD
