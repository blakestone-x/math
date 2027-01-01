import FifthFree
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p a : ℕ} {J H X : Subgroup G}

/-- A crossing element of order dividing p² cannot centralize a long enough
    cyclic subgroup in J if every cyclic crossing contains the center. -/
theorem cancel_cross (hp : p.Prime) (pg : IsPGroup p G)
    (cz : Nat.card (center G) = p) (cx : Nat.card X = p^2)
    (zx : center G ≤ X) (xj : X ≤ J) (jh : J ≤ H) (th : Thin J H)
    [IsCyclic X] {u : G} (hu : u ∈ H) (out : u ∉ J) (up : u^(p^2) = 1)
    (comm : u ∈ C X) : False := by
  haveI := Fact.mk hp
  have long (v : G) (vh : v ∈ H) (vj : v ∉ J) : p < orderOf v := by
    have sub := thin_center hp pg jh (zx.trans xj) th vh vj
    have lt : center G < zpowers v := lt_of_le_of_ne sub (fun he =>
      vj (xj (zx (zpowers_le.mp he.ge))))
    rw [← Nat.card_zpowers,← cz]
    exact lt_of_not_ge (fun h => lt.ne (eq_of_le_of_card_ge lt.le h))
  have ou : orderOf u = p^(1+1) := by
    obtain ⟨i,hi,oi⟩ := (Nat.dvd_prime_pow hp).mp (orderOf_dvd_of_pow_eq_one up)
    have lb := long u hu out
    interval_cases i
    · rw [oi,pow_zero] at lb; have := hp.one_lt; omega
    · rw [oi,pow_one] at lb; omega
    exact oi
  obtain ⟨x,xe⟩ := X.isCyclic_iff_exists_zpowers_eq_top.mp (inferInstance : IsCyclic X)
  have ox : orderOf x = p^(1+1) := by rw [← Nat.card_zpowers,xe]; exact cx
  have c1 : Nat.card (center G) = p^1 := by simpa using cz
  have xp := prime_power_z hp ox (xe.symm ▸ zx) c1 pg
  have yp := prime_power_z hp ou (thin_center hp pg jh (zx.trans xj) th hu out) c1 pg
  have mem : (u^p)⁻¹ ∈ zpowers (x^p) := by rw [xp,← yp]; exact inv_mem (mem_zpowers _)
  obtain ⟨i,hi⟩ : (u^p)⁻¹ ∈ Submonoid.powers (x^p) := mem_powers_iff_mem_zpowers.mpr mem
  have kill : (x^i)^p = (u^p)⁻¹ := by rw [← pow_mul,mul_comm i,pow_mul]; exact hi
  have xi := X.pow_mem (xe ▸ mem_zpowers x) i
  have cm : Commute (x^i) u := mem_centralizer_iff.mp comm _ xi
  have short : (x^i * u)^p = 1 := by rw [cm.mul_pow,kill,inv_mul_cancel]
  have lb := long _ (H.mul_mem (jh (xj xi)) hu)
    (fun h => out ((J.mul_mem_cancel_left (xj xi)).mp h))
  exact (not_le.mpr lb) (Nat.le_of_dvd hp.pos (orderOf_dvd_of_pow_eq_one short))

theorem square_join (hp : p.Prime) (pg : IsPGroup p G)
    (cz : Nat.card (center G) = p) (cx : Nat.card X = p^2)
    (mx : Maximal X) (xj : X ≤ J) (jh : J ≤ H) (th : Thin J H)
    [IsCyclic X] {u : G} (hu : u ∈ H) (out : u ∉ J) (mu : Maximal (zpowers u))
    (cu : Nat.card (zpowers u) = p^2) :
    ∃ K : Subgroup G, X ≤ K ∧ Maximal K ∧ Nat.card K = p^3 ∧
      ¬IsMulCommutative K ∧ K ⊔ C K = ⊤ := by
  haveI := Fact.mk hp
  let Y := zpowers u
  let K := X ⊔ Y
  have zm := contains_center mx
  have ix : center G ≤ X ⊓ Y := le_inf zm (contains_center mu)
  have lt : X ⊓ Y < Y := lt_of_le_of_ne inf_le_right
    (fun eq => out (xj (zpowers_le.mp (eq.ge.trans inf_le_left))))
  obtain ⟨i,ci⟩ := (pg.to_subgroup (X ⊓ Y)).exists_card_eq
  have lb := sub_exp_le hp (show Nat.card (center G) = p^1 by simpa using cz) ci ix
  have ub := exp_strict hp ci cu lt
  rw [show i = 1 by omega,pow_one] at ci
  have prod : Nat.card X * Nat.card Y = Nat.card ↥(X ⊓ Y) * Nat.card K :=
    maximizing_product mx mu
  change Nat.card Y = p^2 at cu
  rw [cx,cu,ci] at prod
  have ck : Nat.card K = p^3 := Nat.eq_of_mul_eq_mul_left hp.pos (prod.symm.trans (by ring))
  have nc : ¬ IsMulCommutative K := by
    intro ab
    have xu : u ∈ C X := by
      apply mem_centralizer_iff.mpr
      intro x hx
      exact congrArg K.subtype (mul_comm (⟨x,mem_sup_left hx⟩ : K)
        (⟨u,mem_sup_right (mem_zpowers u)⟩ : K))
    have ou : orderOf u = p^2 := (Nat.card_zpowers _).symm.trans cu
    exact cancel_cross hp pg cz cx zm xj jh th hu out (ou ▸ pow_orderOf_eq_one u) xu
  have mk : Maximal K := (max_lattice mx mu).2
  refine ⟨K,le_sup_left,mk,ck,nc,?_⟩
  have small : Nat.card ↥(K ⊓ C K) ≤ p := by
    rw [← lift_center,card_map_of_injective K.subtype_injective]
    obtain ⟨z,hz,ez⟩ := IsPGroup.card_center_eq_prime_pow ck (by decide)
    have hi : z < 2 := lt_of_not_ge (fun h => nc (large_center_comm hp ck
      (ez.symm ▸ (pow_le_pow_right₀ hp.one_le h : p^2 ≤ p^z))))
    rw [ez,show z = 1 by omega,pow_one]
  apply (K ⊔ C K).card_eq_iff_eq_top.mp
  refine le_antisymm (K ⊔ C K).card_le_card_group ?_
  have h := mk (⊤ : Subgroup G)
  rw [m,card_top,coe_top,centralizer_univ,cz,mul_comm] at h
  exact Nat.le_of_mul_le_mul_left (h.trans ((subgroup_ineq K (C K)).trans
    (Nat.mul_le_mul_right _ small))) hp.pos

/-- The central product forces every step above the nonabelian cube to
    supply two omissions, with no hypothesis on the exponent of G. -/
theorem above_cube (hp : p.Prime) (pg : IsPGroup p G)
    (cz : Nat.card (center G) = p) (cx : Nat.card X = p^2)
    (zx : center G ≤ X) [IsCyclic X]
    (low : ∀ U : Subgroup G, IsCyclic U → Maximal U → Nat.card U ≤ p^2)
    {K : Subgroup G} (xk : X ≤ K) (mk : Maximal K) (ck : Nat.card K = p^3)
    (nc : ¬IsMulCommutative K) (all : K ⊔ C K = ⊤)
    (kj : K ≤ J) (jh : J < H) : ¬Thin J H := by
  haveI := Fact.mk hp
  intro th
  have non : ¬IsCyclic H := by
    intro ch
    haveI := Subgroup.isCyclic_of_le (kj.trans jh.le)
    exact nc ⟨IsCyclic.commutative⟩
  obtain ⟨u,hu,uj,mu⟩ := good_crossing th jh non
  have up : u^(p^2) = 1 := by
    obtain ⟨b,cb⟩ := (pg.to_subgroup (zpowers u)).exists_card_eq
    have cy := (zpowers u).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨u,rfl⟩
    have le := (Nat.pow_le_pow_iff_right hp.one_lt).mp (cb.ge.trans (low _ cy mu))
    apply orderOf_dvd_iff_pow_eq_one.mp
    rw [← Nat.card_zpowers,cb]
    exact pow_dvd_pow p le
  obtain ⟨k,c,rfl⟩ := max_covers mk (max_dual mk).1 all u
  have kp : (k : G)^(p^2) = 1 := by
    obtain ⟨b,cb⟩ := (pg.to_subgroup (zpowers (k : G))).exists_card_eq
    have lt : zpowers (k : G) < K := lt_of_le_of_ne (zpowers_le.mpr k.2) (fun eq => by
      haveI := K.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨_,eq⟩
      exact nc ⟨IsCyclic.commutative⟩)
    have le := exp_strict hp cb ck lt
    apply orderOf_dvd_iff_pow_eq_one.mp
    rw [← Nat.card_zpowers,cb]
    exact pow_dvd_pow p (by omega)
  have commute : Commute (k : G) (c : G) := mem_centralizer_iff.mp c.2 _ k.2
  rw [commute.mul_pow,kp,one_mul] at up
  exact cancel_cross hp pg cz cx zx (xk.trans kj) jh.le th
    ((H.mul_mem_cancel_left (jh.le (kj k.2))).mp hu)
    (fun cj => uj (J.mul_mem (kj k.2) cj)) up (centralizer_le xk c.2)

/-- Arbitrary p-powers. Only the cyclic maximizers are size constrained. -/
theorem square_max_bound (hp : p.Prime) (size : Nat.card G = p^a)
    (nq : ¬Quaternion G)
    (low : ∀ U : Subgroup G, IsCyclic U → Maximal U → Nat.card U ≤ p^2) :
    Bound G := by
  haveI := Fact.mk hp
  have ha : 5 ≤ a ∨ a ≤ 4 := by omega
  rcases ha with ha|ha
  case inr =>
    interval_cases a
    · haveI := (Nat.card_eq_one_iff_unique.mp (show Nat.card G = 1 by simpa using size)).1
      exact (cyclic_count G).ge
    · haveI : IsCyclic G := isCyclic_of_prime_card (p := p) (by simpa using size)
      exact (cyclic_count G).ge
    · haveI : IsMulCommutative G := ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq size⟩⟩
      exact abelian_classification.1
    · exact prime_cube hp size nq
    exact prime_fourth hp size
  by_contra bad
  obtain ⟨X,A,J,H,hx,xa,_,_,aj,jh,_,_,th,_,_,_,cross,y,yh,yj,my,small⟩ :=
    obstruction_of_failure hp size bad
  have xj := xa.trans aj
  have pg := IsPGroup.of_card size
  haveI := hx.1
  obtain ⟨e,ce⟩ := (pg.to_subgroup X).exists_card_eq
  obtain ⟨d,cd⟩ := (pg.to_subgroup (zpowers y)).exists_card_eq
  obtain ⟨z,hz,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by omega)
  have out : ¬zpowers y ≤ X := fun he => yj (zpowers_le.mp (he.trans xj))
  have lt := exp_strict hp cz cd (lt_of_le_of_ne (cross y yh yj)
    (fun he => out (he.ge.trans (contains_center hx.2.1))))
  have de := (Nat.pow_le_pow_iff_right hp.one_lt).mp (cd.ge.trans (small.trans ce.le))
  have eu := (Nat.pow_le_pow_iff_right hp.one_lt).mp (ce.ge.trans (low _ hx.1 hx.2.1))
  rw [show e = 2 by omega] at ce
  rw [show d = 2 by omega] at cd
  rw [show z = 1 by omega,pow_one] at cz
  obtain ⟨K,xk,mk,ck,nc,all⟩ := square_join hp pg cz ce hx.2.1 xj jh.le th yh yj my cd
  have step := chain_estimate hp size ck (fun _ _ kj lt _ =>
    above_cube hp pg cz ce (contains_center hx.2.1) low xk mk ck nc all kj lt)
  have init := low_levels hp size ck (show 1 ≤ 3+1 by decide)
    ⟨⊤,by rw [m,card_top,coe_top,centralizer_univ,cz,size,pow_add,pow_one,mul_comm]⟩
  apply bad
  unfold Bound target
  rw [size,tau_prime_pow hp]
  omega

theorem square_exponent (hp : p.Prime) (size : Nat.card G = p^a) (nq : ¬Quaternion G)
    (exp : ∀ x : G, x^(p^2) = 1) : Bound G := by
  apply square_max_bound hp size nq
  intro U cy _
  obtain ⟨x,hx⟩ := U.isCyclic_iff_exists_zpowers_eq_top.mp cy
  rw [← hx,Nat.card_zpowers]
  exact Nat.le_of_dvd (pow_pos hp.pos _) (orderOf_dvd_of_pow_eq_one (exp x))
end
end CD
