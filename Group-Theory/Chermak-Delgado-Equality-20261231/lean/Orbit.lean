import StrictCount
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {N R : Subgroup G} {v : G} {p : ℕ}

theorem index_at_least_three [R.Normal] (hp : p.Prime) (co : (Nat.card R).Coprime p)
    (ph : IsPGroup p (zpowers v)) (moves : ¬R ≤ C (zpowers v)) :
    3 ≤ (relC R v).index := by
  haveI := Fact.mk hp
  letI : MulAction (zpowers v) R := MulAction.compHom R
    (ConjAct.toConjAct.toMonoidHom.comp (zpowers v).subtype)
  have fix : MulAction.fixedPoints (zpowers v) R = (relC R v : Set R) := by
    ext r
    change (∀ a : zpowers v, a • r = r) ↔ (r : G) ∈ C (zpowers v)
    rw [mem_centralizer_iff]
    constructor
    · intro h a ha
      have k : a*r*a⁻¹ = (r : G) := congrArg R.subtype (h ⟨a,ha⟩)
      exact mul_inv_eq_iff_eq_mul.mp k
    intro h a
    apply Subtype.ext
    change (a : G)*r*(a : G)⁻¹ = (r : G)
    exact mul_inv_eq_iff_eq_mul.mpr (h a a.2)
  have mod := ph.card_modEq_card_fixedPoints R
  rw [fix] at mod
  let D := relC R v
  have ne : D.index ≠ 1 := by
    intro e
    have top := index_eq_one.mp e
    apply moves
    intro r hr
    exact (show (⟨r,hr⟩ : R) ∈ D by rw [top]; trivial)
  have pos : 0 < D.index := by rw [index_eq_card]; exact Nat.card_pos
  by_contra! fail
  have size := D.card_mul_index
  rw [show D.index = 2 by change D.index < 3 at fail; omega] at size
  change Nat.card R ≡ Nat.card D [MOD p] at mod
  rw [← size] at mod
  have dv := (Nat.modEq_iff_dvd' (show Nat.card D ≤ Nat.card D*2 by omega)).mp mod.symm
  rw [show Nat.card D*2 - Nat.card D = Nat.card D by omega] at dv
  exact hp.coprime_iff_not_dvd.mp co.symm (dv.trans D.card_subgroup_dvd_card)

theorem normalizer_hall (N : Subgroup G) [N.Normal] (P : Sylow p G) (hp : p.Prime)
    (size : Nat.card R = clean (Nat.card N) p) (rn : R ≤ N) (rp : R ≤ P.1.normalizer) :
    N ≤ P.1.normalizer := by
  haveI := Fact.mk hp
  let A := P.1.normalizer
  let i := A.relindex (A ⊔ N)
  have i1 : i ∣ P.1.index := (relindex_dvd_index_of_le le_sup_left).trans
    (index_dvd_of_le le_normalizer)
  have co : i.Coprime p :=
    (hp.coprime_iff_not_dvd.mpr P.not_dvd_index).symm.of_dvd_left i1
  have eq : Nat.card ↥(A ⊓ N) * i = Nat.card N := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := A))
    rw [mul_comm (Nat.card ↥(A ⊓ N)) i,← mul_assoc,show Nat.card A * i = Nat.card ↥(A ⊔ N) from rel_card le_sup_left]
    have x := rel_card (show (A ⊓ N) ≤ A from inf_le_left)
    rw [inf_relindex_left] at x
    have y := rel_card (show N ≤ A ⊔ N from le_sup_right)
    rw [relindex_sup_right] at y
    rw [← y,← x]
    ring
  have dv : i ∣ Nat.card N / clean (Nat.card N) p := by
    rw [← size,Nat.dvd_div_iff_mul_dvd (card_dvd_of_le rn)]
    exact (Nat.mul_dvd_mul (card_dvd_of_le (show R ≤ A ⊓ N from le_inf rp rn)) (dvd_refl i)).trans eq.dvd
  have one : i = 1 :=
    Nat.eq_one_of_dvd_coprimes (stripped_coprime (Nat.card_pos (α := N)) co) dv dvd_rfl
  have h := eq_of_le_of_card_ge (show A ≤ A ⊔ N from le_sup_left)
    (by rw [← rel_card (show A ≤ A ⊔ N from le_sup_left),show A.relindex (A ⊔ N) = 1 from one,mul_one])
  exact le_sup_right.trans h.ge

omit [Finite G] in
theorem normal_if_large (N : Subgroup G) [N.Normal] [IsCyclic (G ⧸ N)]
    {B : Subgroup G} (le : N ≤ B) : B.Normal := by
  constructor
  intro b hb g
  have h : g*b*g⁻¹*b⁻¹ ∈ N := by
    rw [← QuotientGroup.ker_mk' N,MonoidHom.mem_ker,map_mul,map_mul,map_mul,map_inv,map_inv,
      IsCyclic.commutative.comm ((QuotientGroup.mk' N) g) ((QuotientGroup.mk' N) b),
      mul_inv_cancel_right,mul_inv_cancel]
  exact (B.mul_mem_cancel_right (B.inv_mem hb)).mp (le h)

theorem moving_element (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsCyclic (G ⧸ N)] (nn : ¬Group.IsNilpotent G) :
    ∃ p : ℕ, p.Prime ∧ ∃ (R : Subgroup G) (v : G), R ≤ N ∧ R.Normal ∧
      Group.IsNilpotent R ∧ Nat.card R = clean (Nat.card N) p ∧
      IsPGroup p (zpowers v) ∧ v ∉ N ∧ ¬R ≤ C (zpowers v) := by
  by_contra! no
  apply nn
  apply ((isNilpotent_of_finite_tfae (G := G)).out 0 3).mpr
  intro p hp P
  apply P.normal_of_normalizer_normal
  apply normal_if_large N
  by_cases incl : P.1 ≤ N
  · apply (normal_subgroupOf_iff_le_normalizer incl).mp
    have hn : ∀ (q : ℕ) (_ : Fact q.Prime) (S : Sylow q N), (S : Subgroup N).Normal :=
      ((isNilpotent_of_finite_tfae (G := N)).out 0 3).mp (inferInstance : Group.IsNilpotent N)
    exact hn p hp (P.subtype incl)
  obtain ⟨R,rn,nr,nil,size⟩ := normal_hall N p
  apply normalizer_hall N P hp.out size rn
  have h : P.1 ≤ C R := by
    apply complement_generates incl
    intro v hv vn
    have pg := P.isPGroup'.to_le (zpowers_le_of_mem hv)
    have le := no p hp.out R v rn nr nil size pg vn
    exact centralizer_le le (le_double (zpowers v) (mem_zpowers _))
  intro r hr
  have cr : r ∈ C P.1 := centralizer_le h (le_double R hr)
  apply mem_normalizer_iff.mpr
  intro x
  constructor
  · intro hx
    rw [← mem_centralizer_iff.mp cr x hx,mul_inv_cancel_right]
    exact hx
  intro hx
  have eq := mem_centralizer_iff.mp cr _ hx
  rw [inv_mul_cancel_right] at eq
  have xeq : r*x*r⁻¹ = x := mul_left_cancel (a := r)
    eq.symm
  exact xeq ▸ hx


theorem tau_orbit {a b : ℕ} (ha : 3 ≤ a) (hb : 0 < b) : tau (a*b) < a*tau b := by
  apply lt_of_le_of_lt (coprime_divisor_cover (by omega : 0 < a) hb)
  have small (u : ℕ) : tau (clean b u) ≤ tau b :=
    card_le_card (Nat.divisors_subset_of_dvd hb.ne' (clean_spec hb u).1)
  have pos : 0 < tau b := card_pos.mpr ⟨1,Nat.mem_divisors.mpr ⟨one_dvd _,hb.ne'⟩⟩
  calc
    _ ≤ ∑ _u ∈ a.divisors, tau b := sum_le_sum fun u _ => small u
    _ = a.divisors.card * tau b := by simp
    _ < _ := Nat.mul_lt_mul_of_pos_right (tau_strict ha) pos

theorem strict_fiber (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsCyclic (G ⧸ N)] (nn : ¬Group.IsNilpotent G) :
    ∃ U : Subgroup (G ⧸ N), IsCyclic U ∧ U ≠ ⊥ ∧
      weight (Nat.card N) U < (liftSet 1 (QuotientGroup.mk' N) U).card := by
  obtain ⟨p,hp,R,v,rn,nr,nil,sz,pg,vn,moves⟩ := moving_element N nn
  haveI := Fact.mk hp
  let f := QuotientGroup.mk' N
  have ne : f v ≠ 1 := fun h => vn ((QuotientGroup.eq_one_iff _).mp h)
  have nz : zpowers (f v) ≠ ⊥ := fun h => ne
    (show f v ∈ (⊥ : Subgroup (G ⧸ N)) from h ▸ mem_zpowers _)
  refine ⟨zpowers (f v),(zpowers _).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨_,rfl⟩,nz,?_⟩
  obtain ⟨a,ca⟩ := pg.exists_card_eq
  rw [Nat.card_zpowers] at ca
  have cp : (Nat.card R).Coprime p := sz.symm ▸ (clean_spec Nat.card_pos _).2.1
  have cv : (orderOf v).Coprime (Nat.card R) := ca.symm ▸ cp.symm.pow_left a
  have dv : p ∣ orderOf (f v) := by
    obtain ⟨i,_,he⟩ := (Nat.dvd_prime_pow hp).mp ((orderOf_map_dvd f v).trans ca.dvd)
    rw [he]
    exact dvd_pow_self p (fun h => ne (orderOf_eq_one_iff.mp (he.trans (by rw [h,pow_zero]))))
  have k : R ≤ f.ker := by rw [QuotientGroup.ker_mk']; exact rn
  have part := clean_spec (Nat.card_pos (α := N)) (orderOf (f v))
  have sub : clean (Nat.card N) (orderOf (f v)) ∣ Nat.card R := by
    rw [sz]
    exact (clean_spec Nat.card_pos p).2.2 _ part.1 (part.2.1.of_dvd_right dv)
  apply lt_of_lt_of_le _ (lift_injection f k cv (Nat.coprime_one_right _) (Nat.coprime_one_right _))
  change tau (clean (Nat.card N) (Nat.card (zpowers (f v)))) < _
  rw [Nat.card_zpowers]
  apply lt_of_le_of_lt (show tau (clean (Nat.card N) (orderOf (f v))) ≤ tau (Nat.card R) from
    card_le_card (Nat.divisors_subset_of_dvd Nat.card_pos.ne' sub))
  have best := (nilpotent_enough (relC R v)).1 _ dvd_rfl
  rw [full_cycDiv] at best
  have ord : (relC R v).index * Nat.card (relC R v) = Nat.card R :=
    (mul_comm _ _).trans (relC R v).card_mul_index
  have high := tau_orbit (index_at_least_three hp cp pg moves)
    (Nat.card_pos (α := relC R v))
  rw [ord] at high
  exact high.trans_le (Nat.mul_le_mul_left _ best)

theorem strict_cyclic_crossings (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsCyclic (G ⧸ N)] (nn : ¬Group.IsNilpotent G) :
    target G < target N + (crossings N).card := by
  haveI : IsMulCommutative (G ⧸ N) := ⟨IsCyclic.commutative⟩
  haveI : IsSolvable (G ⧸ N) := isSolvable_of_comm IsMulCommutative.is_comm.comm
  apply lt_of_le_of_lt (soluble_quotient_weights N)
  let f := QuotientGroup.mk' N
  let S := cyclics (⊤ : Subgroup (G ⧸ N))
  have hb : (⊥ : Subgroup (G ⧸ N)) ∈ S := by simp [S]; infer_instance
  have bot : weight (Nat.card N) (⊥ : Subgroup (G ⧸ N)) = target N := by
    rw [weight,card_bot,clean_one Nat.card_pos]; rfl
  change (∑ U ∈ S, weight (Nat.card N) U) < _
  rw [← add_sum_erase _ _ hb,bot]
  apply Nat.add_lt_add_left
  apply lt_of_lt_of_le (b := ∑ U ∈ S.erase ⊥, (liftSet 1 f U).card)
  · apply sum_lt_sum (fun U hu => weighted_lifts N U ((mem_cyclics _ _).mp (mem_of_mem_erase hu)).1)
    obtain ⟨U,cy,ne,lt⟩ := strict_fiber N nn
    exact ⟨U,mem_erase.mpr ⟨ne,(mem_cyclics _ _).mpr ⟨cy,le_top⟩⟩,lt⟩
  unfold liftSet
  apply (sum_card_fiberwise_eq_card_filter (selected G 1) (S.erase ⊥)
    (Subgroup.map f)).le.trans
  rw [selected_one]
  apply card_le_card
  intro U hu
  obtain ⟨cy,ms⟩ := mem_filter.mp hu
  refine mem_filter.mpr ⟨cy,fun h => (mem_erase.mp ms).1 ?_⟩
  rw [Subgroup.map_eq_bot_iff,QuotientGroup.ker_mk']
  exact h

/-- The full strict outside count for solvable quotients. -/
theorem strict_crossings (N : Subgroup G) [N.Normal] [Group.IsNilpotent N]
    [IsSolvable (G ⧸ N)] (nn : ¬Group.IsNilpotent G) :
    target G < target N + (crossings N).card := by
  by_cases cy : IsCyclic (G ⧸ N)
  · exact strict_cyclic_crossings N nn
  exact strict_soluble_crossings N cy

theorem nonnilpotent_step [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)]
    (nn : ¬Group.IsNilpotent G)
    (inside : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N)
    (localCount : target N ≤ (misses N).card + 2) : Bound G := by
  have h := strict_crossings N nn
  have k := crossing_omissions inside
  unfold Bound
  omega

theorem hall_strict [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)]
    (nn : ¬Group.IsNilpotent G) (mx : Maximal N) (sc : C N ≤ N)
    (cp : (Nat.card N).Coprime N.index) (bn : Bound N) : target G ≤ delta G := by
  have h := strict_crossings N nn
  have k := crossing_omissions (N := N) (fun _ _ mu => hall_max_contains mx sc cp mu)
  have j := hall_internal mx sc cp
  unfold Bound at bn
  omega

def OrbitResidual (G : Type) [Group G] [Finite G] : Prop :=
  LiftResidual G ∧ (¬Group.IsNilpotent G →
    ∀ (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] [IsSolvable (G ⧸ N)],
      (∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N) →
      (misses N).card + 2 < target N)

theorem orbit_residual_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], OrbitResidual G → Bound G) := by
  rw [lift_residual_question_one]
  constructor
  · exact fun h G _ _ hr => h G hr.1
  intro h G _ _ hr
  by_contra bad
  exact bad (h G ⟨hr,fun nn _ _ _ _ inside =>
    lt_of_not_ge (fun k => bad (nonnilpotent_step nn inside k))⟩)
end
end CD
