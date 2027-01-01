import FourthLevel
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] {p d e z : ℕ} {x u : G}

def CentralCommutators (G : Type) [Group G] : Prop :=
  ∀ x u : G, (x*u)⁻¹ * (u*x) ∈ center G

omit [Group G] in
theorem power_choose_dvd (hp : p.Prime) (hd : 1 ≤ d) :
    p^(d-1) ∣ (p^d).choose 2 := by
  rw [Nat.choose_two_right]
  suffices 2 * p^(d-1) ∣ p^d * (p^d-1) by
    obtain ⟨k,hk⟩ := this
    rw [hk,mul_assoc,Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
    exact dvd_mul_right _ _
  rw [show p^d = p*p^(d-1) by rw [← pow_succ',show d-1+1 = d by omega]]
  rcases hp.eq_two_or_odd with h|h
  · rw [h]; exact dvd_mul_right _ _
  have od : Odd (p*p^(d-1)) := (Nat.odd_iff.mpr h).mul (Nat.odd_iff.mpr h).pow
  obtain ⟨k,hk⟩ := od
  rw [show p*p^(d-1)-1 = 2*k by omega]
  exact ⟨p*k,by ring⟩

theorem comm_power {c : G} (hc : c ∈ center G) (swap : u*x = x*(u*c))
    {n : ℕ} (hu : u^n ∈ center G) : c^n = 1 := by
  have h : SemiconjBy x (u*c) u := swap.symm
  have s := (h.pow_right n).eq
  rw [(show Commute u c from mem_center_iff.mp hc u).mul_pow,← mul_assoc,
    mem_center_iff.mp hu x] at s
  exact mul_left_cancel (s.trans (mul_one _).symm)

theorem swap_power {c : G} (hc : c ∈ center G) (swap : u*x = x*(u*c)) (j : ℕ) :
    u*x^j = x^j*(u*c^j) := by
  have h : SemiconjBy u x (x*c) := by
    rw [SemiconjBy,swap,mul_assoc,mem_center_iff.mp hc u]
  rw [(h.pow_right j).eq,(show Commute x c from mem_center_iff.mp hc x).mul_pow,
    mul_assoc,mem_center_iff.mp ((center G).pow_mem hc j) u]

theorem kill_dvd {a b : ℕ} {g : G} (dv : a ∣ b) (h : g^a = 1) : g^b = 1 := by
  obtain ⟨k,rfl⟩ := dv
  rw [pow_mul,h,one_pow]

variable [Finite G]

theorem line_match (hp : p.Prime) (pg : IsPGroup p G)
    (ox : orderOf x = p^e) (ou : orderOf u = p^(d+1))
    (zx : center G ≤ zpowers x) (zu : center G ≤ zpowers u)
    (cz : Nat.card (center G) = p^z) (hz : 0 < z)
    {m : ℕ} (hm : m+d < e) :
    ∃ i : ℕ, (x^(p^m*i))^(p^d) = (u^(p^d))⁻¹ := by
  haveI := (zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  haveI := (zpowers u).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨u,rfl⟩
  have cu : Nat.card (zpowers (u^(p^d))) = p := by
    rw [Nat.card_zpowers,orderOf_pow,ou,pow_succ,Nat.gcd_eq_right (dvd_mul_right _ _),
      Nat.mul_div_cancel_left _ (pow_pos hp.pos _)]
  have uc : zpowers (u^(p^d)) ≤ center G := by
    rcases nested hp pg (zpowers_le.mpr ((zpowers u).pow_mem (mem_zpowers u) (p^d))) zu with h|h
    · exact h
    exact (eq_of_le_of_card_ge h (by rw [cu,cz]; exact le_self_pow₀ hp.one_le (by omega))).ge
  have cx : p ≤ Nat.card (zpowers (x^(p^(m+d)))) := by
    rw [Nat.card_zpowers,orderOf_pow,ox,Nat.gcd_eq_right (pow_dvd_pow p hm.le),
      Nat.le_div_iff_mul_le (pow_pos hp.pos _),← pow_succ']
    exact pow_le_pow_right₀ hp.one_le hm
  have le : zpowers (u^(p^d)) ≤ zpowers (x^(p^(m+d))) := by
    rcases nested hp pg (uc.trans zx)
      (zpowers_le.mpr ((zpowers x).pow_mem (mem_zpowers x) (p^(m+d)))) with h|h
    · exact h
    exact (eq_of_le_of_card_ge h (cu.le.trans cx)).ge
  obtain ⟨i,hi⟩ : (u^(p^d))⁻¹ ∈ Submonoid.powers (x^(p^(m+d))) :=
    mem_powers_iff_mem_zpowers.mpr (le (inv_mem (mem_zpowers _)))
  exact ⟨i, by rw [← pow_mul,show p^m*i*p^d = p^(m+d)*i by rw [pow_add]; ring,pow_mul]; exact hi⟩

/-- A central commutator suffices, even for the binary square at the bottom.
    The element x can have arbitrarily large order. -/
theorem long_cancel (hp : p.Prime) (pg : IsPGroup p G)
    (ox : orderOf x = p^e) (ou : orderOf u = p^(d+1)) (de : d < e)
    (he : 3 ≤ e) (zx : center G ≤ zpowers x) (zu : center G ≤ zpowers u)
    (cz : Nat.card (center G) = p^z) (hz : 0 < z) (zd : z ≤ d)
    (hc : (x*u)⁻¹ * (u*x) ∈ center G) :
    ∃ j : ℕ, (x^j*u)^(p^d) = 1 := by
  let c := (x*u)⁻¹ * (u*x)
  have swap : u*x = x*(u*c) := by unfold c; rw [← mul_assoc,mul_inv_cancel_left]
  have ck : c^(p^z) = 1 := by
    rw [← cz]
    exact congrArg (fun a : center G => (a : G)) (pow_card_eq_one' (x := ⟨c,hc⟩))
  let m := if d = 1 then 1 else 0
  have hm : m+d < e := by unfold m; split <;> omega
  obtain ⟨i,hi⟩ := line_match hp pg ox ou zx zu cz hz hm
  have kill : (c^(p^m*i))^(p^(d-1)) = 1 := by
    rw [← pow_mul,show p^m*i*p^(d-1) = p^(m+(d-1))*i by rw [pow_add]; ring,pow_mul]
    suffices h : c^(p^(m+(d-1))) = 1 by rw [h,one_pow]
    by_cases le : z ≤ m+(d-1)
    · exact kill_dvd (pow_dvd_pow p le) ck
    have eq : z = d := by omega
    have up : u^p ∈ center G :=
      (prime_power_z hp ou zu (eq ▸ cz) pg) ▸ mem_zpowers _
    have ml : 1 ≤ m+(d-1) := by unfold m; split <;> omega
    exact kill_dvd (dvd_pow_self p (by omega)) (comm_power hc swap up)
  have hc' : c^(p^m*i) ∈ center G := (center G).pow_mem hc (p^m*i)
  have endpow := kill_dvd (power_choose_dvd hp (by omega : 1 ≤ d)) kill
  refine ⟨p^m*i,?_⟩
  rw [class_two_power (mem_center_iff.mp hc') (swap_power hc swap _),hi,inv_mul_cancel,
    endpow,one_mul]

theorem prime_central_commutators {a : ℕ} (hp : p.Prime) (size : Nat.card G = p^a)
    (nq : ¬Quaternion G) (cc : CentralCommutators G) : Bound G := by
  haveI := Fact.mk hp
  by_contra bad
  obtain ⟨X,A,J,H,hx,xa,_,_,aj,jh,_,_,_,_,_,_,cross,y,yh,yj,_,small⟩ :=
    obstruction_of_failure hp size bad
  have xj := xa.trans aj
  have pg := IsPGroup.of_card size
  haveI := hx.1
  obtain ⟨e,ce⟩ := (pg.to_subgroup X).exists_card_eq
  have big : 3 ≤ e := by
    by_contra! lo
    exact bad (square_max_bound hp size nq fun U cy mu =>
      (hx.2.2 U cy mu).trans (ce.le.trans (pow_le_pow_right₀ hp.one_le (by omega))))
  obtain ⟨x,xe⟩ := X.isCyclic_iff_exists_zpowers_eq_top.mp hx.1
  have ox : orderOf x = p^e := by rw [← Nat.card_zpowers,xe,ce]
  have zx := contains_center hx.2.1
  classical
  letI := Fintype.ofFinite G
  let S := Finset.univ.filter fun v : G => v ∈ H ∧ v ∉ J
  have ne : S.Nonempty := ⟨y,Finset.mem_filter.mpr ⟨Finset.mem_univ _,yh,yj⟩⟩
  obtain ⟨u,um,least⟩ := S.exists_min_image orderOf ne
  obtain ⟨uh,uj⟩ := (Finset.mem_filter.mp um).2
  have us := least y (Finset.mem_filter.mpr ⟨Finset.mem_univ _,yh,yj⟩)
  rw [← Nat.card_zpowers,← Nat.card_zpowers] at us
  obtain ⟨b,cb⟩ := (pg.to_subgroup (zpowers u)).exists_card_eq
  have be := (Nat.pow_le_pow_iff_right hp.one_lt).mp
    (cb.ge.trans (us.trans (small.trans ce.le)))
  have ea := sub_exp_le hp ce (card_top.trans size) le_top
  obtain ⟨z,hz,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by omega)
  have zu := cross u uh uj
  have lt := exp_strict hp cz cb (lt_of_le_of_ne zu
    (fun he => uj (xj (zx (he.ge (mem_zpowers u))))))
  obtain ⟨d,rfl⟩ : ∃ d, b = d+1 := ⟨b-1,by omega⟩
  have ou := (Nat.card_zpowers u).symm.trans cb
  obtain ⟨j,kill⟩ := long_cancel hp pg ox ou (by omega) big (xe.symm ▸ zx) zu cz hz
    (by omega) (cc x u)
  have xmem := xj (X.pow_mem (xe ▸ mem_zpowers x) j)
  have low := least (x^j*u) (Finset.mem_filter.mpr ⟨Finset.mem_univ _,H.mul_mem (jh.le xmem) uh,
    fun h => uj ((J.mul_mem_cancel_left xmem).mp h)⟩)
  rw [ou] at low
  exact (Nat.not_succ_le_self d) ((Nat.pow_le_pow_iff_right hp.one_lt).mp
    (low.trans (Nat.le_of_dvd (pow_pos hp.pos _) (orderOf_dvd_of_pow_eq_one kill))))

omit [Finite G] in
theorem central_inherit {A : Type} [Group A] (h : CentralCommutators G)
    (f : A →* G) (hf : Function.Injective f) : CentralCommutators A := by
  intro x u
  apply mem_center_iff.mpr
  intro y
  apply hf
  simp only [map_mul,map_inv]
  exact mem_center_iff.mp (h (f x) (f u)) (f y)

theorem nilpotent_central_commutators (G : Type) [Group G] [Finite G] [Group.IsNilpotent G]
    (free : CentralCommutators G) (nq : ¬Quaternion G) : Bound G := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    by_cases one : Nat.card G = 1
    · haveI := (Nat.card_eq_one_iff_unique.mp one).1
      exact (cyclic_count G).ge
    have pick : ∃ p : ℕ, p.Prime ∧ p ∣ Nat.card G ∧ (2 ∣ Nat.card G → p = 2) := by
      by_cases ev : 2 ∣ Nat.card G
      · exact ⟨2,Nat.prime_two,ev,fun _ => rfl⟩
      exact ⟨_,Nat.minFac_prime one,Nat.minFac_dvd _,fun h => (ev h).elim⟩
    obtain ⟨p,hp,dv,binary⟩ := pick
    obtain ⟨A,B,_,_,_,_,_,⟨e⟩,⟨a,ca⟩,da,cp,sm⟩ := split G p hp dv
    have prod : Nat.card G = Nat.card A * Nat.card B :=
      (Nat.card_congr e.symm.toEquiv).trans (Nat.card_prod _ _)
    have odd : ¬2 ∣ Nat.card B := by
      intro h
      have eq := binary (prod.symm ▸ dvd_mul_of_dvd_right h (Nat.card A))
      exact Nat.prime_two.coprime_iff_not_dvd.mp (cp.of_dvd_left (eq ▸ da : 2 ∣ Nat.card A)) h
    have fb : CentralCommutators B := central_inherit free
      (e.toMonoidHom.comp (MonoidHom.inr A B))
      (e.injective.comp (fun _ _ he => congrArg Prod.snd he))
    have fa : CentralCommutators A := central_inherit free
      (e.toMonoidHom.comp (MonoidHom.inl A B))
      (e.injective.comp (fun _ _ he => congrArg Prod.fst he))
    by_cases eb : Nat.card B = 1
    · rw [eb,mul_one,ca] at prod
      exact prime_central_commutators hp prod nq free
    have hb := ih (Nat.card B) (sm.trans_eq hn) B fb (fun q => odd (quat_even q)) rfl
    unfold Bound
    rw [← target_iso e,← delta_iso e]
    by_cases qa : Quaternion A
    · have pos := Nat.card_pos (α := B)
      exact q_prod_bound cp qa (by omega) hb
    exact prod_bound cp (prime_central_commutators hp ca qa fa) hb

def HigherResidual (G : Type) [Group G] [Finite G] : Prop :=
  LargeResidual G ∧ ¬CentralCommutators G

theorem higher_residual_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], HigherResidual G → Bound G) := by
  rw [large_residual_question_one]
  constructor
  · exact fun h G _ _ hr => h G hr.1
  intro h G _ _ hr
  by_contra bad
  apply bad
  apply h
  refine ⟨hr,fun cc => ?_⟩
  haveI : Group.IsNilpotent G := by
    haveI : IsMulCommutative (G ⧸ center G) := by
      constructor
      constructor
      intro a b
      induction a, b using Quotient.inductionOn₂ with
      | _ x u =>
        change (x : G ⧸ center G) * (u : G ⧸ center G) = (u : G ⧸ center G) * (x : G ⧸ center G)
        rw [← QuotientGroup.mk_mul,← QuotientGroup.mk_mul]
        exact QuotientGroup.eq.mpr (cc x u)
    apply of_quotient_center_nilpotent
    letI : CommGroup (G ⧸ center G) := { (inferInstance : Group (G ⧸ center G)) with mul_comm := IsMulCommutative.is_comm.comm }
    infer_instance
  exact bad (nilpotent_central_commutators G cc hr.1.1.1.1)
end
end CD
