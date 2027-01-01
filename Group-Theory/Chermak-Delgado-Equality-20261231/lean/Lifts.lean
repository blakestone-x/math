import HallPart
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G Q : Type} [Group G] [Group Q] [Finite G] [Finite Q]
variable {v x y : G} {m : ℕ} {R : Subgroup G}

theorem power_preserves (h : (orderOf x).Coprime m) : zpowers (x^m) = zpowers x := by
  apply eq_of_le_of_card_ge (zpowers_le_of_mem ((zpowers x).pow_mem (mem_zpowers x) m))
  rw [Nat.card_zpowers,Nat.card_zpowers,orderOf_pow,h.gcd_eq_one,Nat.div_one]

omit [Finite G] in
theorem powers_equal (eq : zpowers x = zpowers y) (m : ℕ) : zpowers (x^m) = zpowers (y^m) := by
  have f {a b : G} (h : zpowers a = zpowers b) : zpowers (a^m) ≤ zpowers (b^m) := by
    obtain ⟨k,hk⟩ := mem_zpowers_iff.mp (show a ∈ zpowers b from h ▸ mem_zpowers a)
    apply zpowers_le_of_mem
    rw [← hk,← zpow_natCast (b^k) m,← zpow_mul,mul_comm k,zpow_mul,zpow_natCast]
    exact zpow_mem (mem_zpowers _) _
  exact le_antisymm (f eq) (f eq.symm)

theorem generator_lift {t : ℕ} (f : G →* Q) (sur : Function.Surjective f) (u : Q)
    (h : t.Coprime (orderOf u)) :
    ∃ v : G, zpowers (f v) = zpowers u ∧ (orderOf v).Coprime t := by
  obtain ⟨g,rfl⟩ := sur u
  let b := clean (orderOf g) (orderOf (f g))
  have gp : 0 < orderOf g := orderOf_pos g
  obtain ⟨dv,co,_⟩ := clean_spec gp (orderOf (f g))
  refine ⟨g^b,?_,?_⟩
  · rw [map_pow]; exact power_preserves co.symm
  rw [orderOf_pow,Nat.gcd_eq_right dv]
  exact stripped_coprime gp h

abbrev relC (R : Subgroup G) (v : G) := (C (zpowers v)).comap R.subtype
abbrev twist (g : G) (U : Subgroup G) := U.map (MulAut.conj g).toMonoidHom

omit [Finite G] in
theorem twist_gen (g x : G) : twist g (zpowers x) = zpowers (g*x*g⁻¹) := by
  rw [twist,MonoidHom.map_zpowers]; rfl

omit [Finite G] in
theorem orbit_separate [R.Normal] (co : (orderOf v).Coprime (Nat.card R)) (r s : R)
    (eq : twist (r : G) (zpowers v) = twist (s : G) (zpowers v)) :
    (r : R ⧸ relC R v) = s := by
  apply QuotientGroup.eq.mpr
  let g : G := (r : G)⁻¹ * s
  have gm : g ∈ R := R.mul_mem (R.inv_mem r.2) s.2
  have hv : g*v*g⁻¹ ∈ zpowers v := by
    have h : (s : G)*v*(s : G)⁻¹ ∈ twist (r : G) (zpowers v) :=
      eq.symm ▸ (show (s : G)*v*(s : G)⁻¹ ∈ twist (s : G) (zpowers v) by
        rw [twist_gen]; exact mem_zpowers _)
    rw [twist,Subgroup.mem_map_equiv] at h
    change (r : G)⁻¹ * (s*v*(s : G)⁻¹) * (r : G) ∈ zpowers v at h
    rw [show g*v*g⁻¹ = (r : G)⁻¹ * (s*v*(s : G)⁻¹) * (r : G) by unfold g; group]
    exact h
  have one : g*v*g⁻¹*v⁻¹ = 1 := by
    have d1 := (zpowers v).orderOf_dvd_natCard ((zpowers v).mul_mem hv (inv_mem (mem_zpowers v)))
    rw [Nat.card_zpowers] at d1
    have d2 := R.orderOf_dvd_natCard (R.mul_mem gm
      ((inferInstance : R.Normal).conj_mem _ (R.inv_mem gm) v))
    rw [← mul_assoc,← mul_assoc] at d2
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes co d1 d2)
  have cm : Commute v g := (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp one)).symm
  change g ∈ C (zpowers v)
  apply mem_centralizer_iff.mpr
  intro k hk
  obtain ⟨i,rfl⟩ := mem_zpowers_iff.mp hk
  exact cm.zpow_left _

omit [Finite G] in
theorem twist_powers {r s : G} (eq : twist r (zpowers x) = twist s (zpowers y)) (n : ℕ) :
    twist r (zpowers (x^n)) = twist s (zpowers (y^n)) := by
  simp only [twist,MonoidHom.map_zpowers,map_pow] at eq ⊢
  exact powers_equal eq n

def selected (G : Type) [Group G] [Finite G] (j : ℕ) :=
  (cyclics (⊤ : Subgroup G)).filter fun L : Subgroup G => (Nat.card L).Coprime j

theorem selected_one (G : Type) [Group G] [Finite G] :
    selected G 1 = cyclics (⊤ : Subgroup G) := by simp [selected]

theorem clean_twice {n : ℕ} (hn : 0 < n) (j k : ℕ) :
    clean (clean n j) k = clean n (j*k) := by
  obtain ⟨a,b,c⟩ := clean_spec hn j
  obtain ⟨u,v,w⟩ := clean_spec (Nat.pos_of_dvd_of_pos a hn) k
  obtain ⟨d,e,f⟩ := clean_spec hn (j*k)
  exact Nat.dvd_antisymm
    (f _ (u.trans a) (Nat.coprime_mul_iff_right.mpr ⟨b.of_dvd_left u,v⟩))
    (w _ (c _ d (Nat.coprime_mul_iff_right.mp e).1) (Nat.coprime_mul_iff_right.mp e).2)

def liftSet (j : ℕ) (f : G →* Q) (U : Subgroup Q) :=
  (selected G j).filter fun L : Subgroup G => L.map f = U

theorem factor_powers (v y : G) (hy : y ∈ R)
    (hv : (orderOf v).Coprime (Nat.card R)) (cy : Commute v y) :
    zpowers ((v*y)^(Nat.card R)) = zpowers v ∧
    zpowers ((v*y)^(orderOf v)) = zpowers y := by
  have dy := R.orderOf_dvd_natCard hy
  have py := orderOf_dvd_iff_pow_eq_one.mp dy
  rw [cy.mul_pow,py,mul_one,cy.mul_pow,pow_orderOf_eq_one,one_mul]
  exact ⟨power_preserves hv,power_preserves (hv.of_dvd_right dy).symm⟩

omit [Finite Q] in
/-- Construct all the lifts selected in the orbit argument, with disjointness. -/
theorem lift_injection {j : ℕ} (f : G →* Q) (k : R ≤ f.ker) [R.Normal]
    (hv : (orderOf v).Coprime (Nat.card R)) (vj : (orderOf v).Coprime j)
    (rj : (Nat.card R).Coprime j) :
    (relC R v).index * (cyclics (⊤ : Subgroup (relC R v))).card ≤
      (liftSet j f (zpowers (f v))).card := by
  let D := relC R v
  let S := cyclics (⊤ : Subgroup D)
  let inc := R.subtype.comp D.subtype
  have hi : Function.Injective inc := R.subtype_injective.comp D.subtype_injective
  have pick (U : ↥S) : ∃ y : G, y ∈ R ∧ Commute v y ∧ zpowers y = U.val.map inc := by
    obtain ⟨w,hw⟩ := U.val.isCyclic_iff_exists_zpowers_eq_top.mp ((mem_cyclics _ _).mp U.2).1
    exact ⟨inc w,w.1.2,mem_centralizer_iff.mp (show inc w ∈ C (zpowers v) from w.2)
      _ (mem_zpowers _),by rw [← hw,MonoidHom.map_zpowers]⟩
  choose y yr yc ye using pick
  let rep (q : R ⧸ D) : G := q.out.val
  let F (q : R ⧸ D) (U : ↥S) := twist (rep q) (zpowers (v*y U))
  have mem (q : R ⧸ D) (U : ↥S) : F q U ∈ liftSet j f (zpowers (f v)) := by
    have fr : f (rep q) = 1 := k q.out.2
    have fy : f (y U) = 1 := k (yr U)
    unfold F
    rw [twist_gen]
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨(mem_cyclics _ _).mpr
      ⟨(zpowers _).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨_,rfl⟩,le_top⟩,?_⟩,?_⟩
    · have dy := R.orderOf_dvd_natCard (yr U)
      have eq : orderOf (rep q * (v*y U) * (rep q)⁻¹) = orderOf (v*y U) :=
        orderOf_injective (MulAut.conj (rep q)).toMonoidHom (MulAut.conj (rep q)).injective _
      rw [Nat.card_zpowers,eq,(yc U).orderOf_mul_eq_mul_orderOf_of_coprime (hv.of_dvd_right dy)]
      exact Nat.coprime_mul_iff_left.mpr ⟨vj,rj.of_dvd_left dy⟩
    rw [MonoidHom.map_zpowers,map_mul,map_mul,map_mul,map_inv,fr,fy,inv_one,one_mul,
      mul_one,mul_one]
  let W : (R ⧸ D) × ↥S → ↥(liftSet j f (zpowers (f v))) :=
    fun a => ⟨F a.1 a.2,mem a.1 a.2⟩
  have inj : Function.Injective W := by
    rintro ⟨q,U⟩ ⟨q',U'⟩ he
    have eq : F q U = F q' U' := congrArg Subtype.val he
    obtain ⟨l,r⟩ := factor_powers v _ (yr U) hv (yc U)
    obtain ⟨l',r'⟩ := factor_powers v _ (yr U') hv (yc U')
    unfold F at eq
    have left := twist_powers eq (Nat.card R)
    rw [l,l'] at left
    have same : q = q' := by
      have tmp := orbit_separate hv q.out q'.out left
      rw [QuotientGroup.out_eq',QuotientGroup.out_eq'] at tmp
      exact tmp
    subst q'
    have right := twist_powers eq (orderOf v)
    rw [r,r',ye,ye] at right
    have un : U.val = U'.val := Subgroup.map_injective hi
      (Subgroup.map_injective (MulAut.conj (rep q)).injective right)
    exact Prod.ext rfl (Subtype.ext un)
  have cnt := Nat.card_le_card_of_injective W inj
  rw [Nat.card_prod,Nat.card_eq_fintype_card (α := ↥S),Fintype.card_coe,
    Nat.card_eq_fintype_card (α := ↥(liftSet j f (zpowers (f v)))),Fintype.card_coe] at cnt
  rw [index_eq_card]
  exact cnt

/-- Each cyclic subgroup of any quotient has enough distinct cyclic lifts
    whenever the kernel is nilpotent. This includes the trivial subgroup. -/
theorem selected_lifts {j : ℕ} (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    (U : Subgroup (G ⧸ N)) (cu : IsCyclic U) (uj : (Nat.card U).Coprime j) :
    weight (clean (Nat.card N) j) U ≤ (liftSet j (QuotientGroup.mk' N) U).card := by
  let f := QuotientGroup.mk' N
  obtain ⟨u,rfl⟩ := U.isCyclic_iff_exists_zpowers_eq_top.mp cu
  rw [Nat.card_zpowers] at uj
  obtain ⟨R,rn,nr,nil,sz⟩ := normal_hall N (j*orderOf u)
  have cp : (Nat.card R).Coprime (j*orderOf u) := sz.symm ▸ (clean_spec Nat.card_pos _).2.1
  obtain ⟨rj,ru⟩ := Nat.coprime_mul_iff_right.mp cp
  obtain ⟨v,eq,cv⟩ := generator_lift f (QuotientGroup.mk'_surjective N) u
    (Nat.coprime_mul_iff_left.mpr ⟨ru,uj.symm⟩)
  obtain ⟨hv,vj⟩ := Nat.coprime_mul_iff_right.mp cv
  have k : R ≤ f.ker := by rw [QuotientGroup.ker_mk']; exact rn
  have bound := lift_injection f k hv vj rj
  rw [eq] at bound
  apply le_trans _ bound
  rw [weight,Nat.card_zpowers,clean_twice Nat.card_pos,← sz]
  have best := (nilpotent_enough (relC R v)).1 _ dvd_rfl
  rw [full_cycDiv] at best
  have ord : (relC R v).index * Nat.card (relC R v) = Nat.card R :=
    (mul_comm _ _).trans (relC R v).card_mul_index
  have pos : 0 < (relC R v).index := by rw [index_eq_card]; exact Nat.card_pos
  exact (ord ▸ tau_over_index pos (Nat.card_pos (α := relC R v)) :
    tau (Nat.card R) ≤ _).trans (Nat.mul_le_mul_left _ best)
theorem weighted_lifts (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    (U : Subgroup (G ⧸ N)) (cu : IsCyclic U) :
    weight (Nat.card N) U ≤ (liftSet 1 (QuotientGroup.mk' N) U).card := by
  have h := selected_lifts N U cu (Nat.coprime_one_right _)
  have c := clean_spec (Nat.card_pos (α := N)) 1
  rwa [Nat.dvd_antisymm c.1 (c.2.2 _ dvd_rfl (Nat.coprime_one_right _))] at h
end
end CD
