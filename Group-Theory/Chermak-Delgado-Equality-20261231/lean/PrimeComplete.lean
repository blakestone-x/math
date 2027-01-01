import BinaryEnd
open Subgroup
namespace CD
noncomputable section
open scoped Classical Pointwise
variable {G : Type} [Group G] [Finite G] {J H K X Y : Subgroup G} {p a : ℕ}

theorem normal_prime_step (hp : p.Prime) (pg : IsPGroup p G) (jh : J ≤ H)
    (sz : Nat.card H = Nat.card J * p) : H ≤ J.normalizer := by
  haveI := Fact.mk hp
  have nil := (pg.to_subgroup H).isNilpotent
  have ix : (J.subgroupOf H).index = p := by
    have c := (J.subgroupOf H).card_mul_index
    rw [Nat.card_congr (subgroupOfEquivOfLe jh).toEquiv,sz] at c
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos c
  apply (normal_subgroupOf_iff_le_normalizer jh).mp
  have co : ∀ B : Subgroup H, IsCoatom B → B.Normal :=
    ((isNilpotent_of_finite_tfae (G := H)).out 0 2).mp nil
  apply co
  refine ⟨fun e => hp.ne_one (ix.symm.trans (index_eq_one.mpr e)),?_⟩
  intro D lt
  rcases (Nat.dvd_prime hp).mp ((index_dvd_of_le lt.le).trans ix.dvd) with e|e
  · exact index_eq_one.mp e
  have c := D.card_mul_index.trans (J.subgroupOf H).card_mul_index.symm
  rw [ix,e] at c
  exact (lt.ne (eq_of_le_of_card_ge lt.le (Nat.eq_of_mul_eq_mul_right hp.pos c).le)).elim

omit [Finite G] in
theorem thin_choice (nj : H ≤ J.normalizer) (th : Thin J H) (xh : X ≤ H)
    (out : Maximal X ∨ ¬X ≤ J) : Maximal X ∨ H ≤ X.normalizer := by
  refine or_iff_not_imp_left.mpr fun bad => ?_
  have no := out.resolve_left bad
  apply (normal_subgroupOf_iff_le_normalizer xh).mp
  constructor
  intro x hx g
  let D := (MulAut.conj (g : G)).mapSubgroup X
  have dh : D ≤ H := by
    rintro _ ⟨z,hz,rfl⟩
    exact H.mul_mem (H.mul_mem g.2 (xh hz)) (H.inv_mem g.2)
  have dj : ¬D ≤ J := fun d => no (fun z hz =>
    (mem_normalizer_iff.mp (nj g.2) z).mpr (d (show (g : G)*z*(g : G)⁻¹ ∈ D from ⟨z,hz,rfl⟩)))
  have eq : D = X := th D X dh xh dj no (fun m => bad ((max_iso _ _).mpr m)) bad
  have mem : (g : G)*(x : G)*(g : G)⁻¹ ∈ D := ⟨x,hx,rfl⟩
  exact show (g : G)*(x : G)*(g : G)⁻¹ ∈ X from eq ▸ mem

theorem thin_covers (nj : H ≤ J.normalizer) (th : Thin J H) (kh : K ≤ H)
    (u v : K) (ou : Maximal (zpowers (u : G)) ∨ (u : G) ∉ J)
    (ov : (v : G) ∉ J) (gen : K ≤ zpowers (u : G) ⊔ zpowers (v : G)) :
    Covers (zpowers u) (zpowers v) := by
  let U := zpowers (u : G)
  let V := zpowers (v : G)
  have uh := zpowers_le.mpr (kh u.2)
  have vh := zpowers_le.mpr (kh v.2)
  have prod (g : K) : ∃ x : U, ∃ y : V, (x : G)*y = (g : G) := by
    have hx : Maximal U ∨ ¬U ≤ J := ou.imp_right fun n e => n (zpowers_le.mp e)
    have hy : Maximal V ∨ ¬V ≤ J := Or.inr fun e => ov (zpowers_le.mp e)
    have hg : (g : G) ∈ U ⊔ V := gen g.2
    suffices c : (g : G) ∈ (U : Set G) * (V : Set G) by
      obtain ⟨x,xm,y,ym,e⟩ := c
      exact ⟨⟨x,xm⟩,⟨y,ym⟩,e⟩
    rcases thin_choice nj th uh hx with mu|nu
    · rcases thin_choice nj th vh hy with mv|nv
      · obtain ⟨x,y,e⟩ := set_product mu mv _ hg
        exact ⟨x,x.2,y,y.2,e⟩
      rw [← coe_mul_of_left_le_normalizer_right _ _ (uh.trans nv)]
      exact hg
    rw [← coe_mul_of_right_le_normalizer_left _ _ (vh.trans nu)]
    exact hg
  intro g
  obtain ⟨x,y,e⟩ := prod g
  have ax : (x : G) ∈ (zpowers u).map K.subtype := by rw [MonoidHom.map_zpowers]; exact x.2
  have ay : (y : G) ∈ (zpowers v).map K.subtype := by rw [MonoidHom.map_zpowers]; exact y.2
  obtain ⟨r,hr,er⟩ := ax
  obtain ⟨s,hs,es⟩ := ay
  exact ⟨⟨r,hr⟩,⟨s,hs⟩,K.subtype_injective (show K.subtype (r*s) = K.subtype g by
    rw [map_mul,er,es]; exact e)⟩

theorem no_long_thin (hp : p.Prime) (pg : IsPGroup p G) (nj : H ≤ J.normalizer)
    (th : Thin J H) (kh : K ≤ H) (x y : K)
    (gen : K ≤ zpowers (x : G) ⊔ zpowers (y : G))
    (xm : Maximal (zpowers (x : G))) (xj : (x : G) ∈ J) (yj : (y : G) ∉ J)
    (common : 1 < Nat.card ↥(zpowers (x : G) ⊓ zpowers (y : G)))
    (big : p^2 < orderOf (x : G)) (le : orderOf (y : G) ≤ orderOf (x : G))
    (least : ∀ z ∈ H, z ∉ J → orderOf (y : G) ≤ orderOf z) : False := by
  haveI := Fact.mk hp
  have cv := thin_covers nj th kh x y (Or.inl xm) yj gen
  have twist (u : K) (hx : (u : G) ∈ zpowers (x : G)) : ((u*y : K) : G) ∉ J :=
    fun e => yj ((J.mul_mem_cancel_left (zpowers_le.mpr xj hx)).mp e)
  have all (u : K) (hu : u ∈ zpowers x) :
      Covers (zpowers x) (zpowers (u*y)) ∧ orderOf y ≤ orderOf (u*y) := by
    have ux : (u : G) ∈ zpowers (x : G) := by
      rw [← show K.subtype x = (x : G) from rfl,← MonoidHom.map_zpowers]
      exact ⟨u,hu,rfl⟩
    have out := twist u ux
    refine ⟨thin_covers nj th kh x (u*y) (Or.inl xm) out (gen.trans (sup_le le_sup_left ?_)),?_⟩
    · apply zpowers_le.mpr
      exact (mul_mem_cancel_left (mem_sup_left ux)).mp (mem_sup_right (mem_zpowers _))
    rw [← orderOf_coe,← orderOf_coe]
    exact least _ (kh (u*y).2) out
  have pair (u : K) (hx : zpowers (u : G) = zpowers (x : G)) :
      Covers (zpowers y) (zpowers (u*y)) := by
    have ux : (u : G) ∈ zpowers (x : G) := by rw [← hx]; exact mem_zpowers _
    apply thin_covers nj th kh y (u*y) (Or.inr yj) (twist u ux)
    apply gen.trans
    rw [← hx]
    refine sup_le (zpowers_le.mpr ?_) le_sup_left
    exact (mul_mem_cancel_right (mem_sup_left (mem_zpowers (y : G)))).mp (mem_sup_right (mem_zpowers _))
  have pos := pair x rfl
  have neg := pair x⁻¹ zpowers_inv
  have meet : 1 < Nat.card ↥(zpowers x ⊓ zpowers y) := by
    rw [← card_map_of_injective K.subtype_injective,map_inf _ _ _ K.subtype_injective,
      MonoidHom.map_zpowers,MonoidHom.map_zpowers]
    exact common
  rw [orderOf_coe,orderOf_coe] at le
  rw [orderOf_coe] at big
  obtain ⟨eq,two,prod⟩ := transfer_test hp (pg.to_subgroup K) cv le meet all pos neg
  obtain ⟨r,cr⟩ := ((pg.to_subgroup K).to_subgroup (zpowers x ⊓ zpowers y)).exists_card_eq
  have pr : 0 < r := by
    apply Nat.pos_of_ne_zero
    intro z
    rw [z,pow_zero,two] at cr
    contradiction
  have pe := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
    ((dvd_pow_self p pr.ne').trans (cr.symm.trans two).dvd)
  subst p
  obtain ⟨e,ce⟩ := ((pg.to_subgroup K).to_subgroup (zpowers x)).exists_card_eq
  rw [Nat.card_zpowers] at ce
  have ge := (Nat.pow_lt_pow_iff_right hp.one_lt).mp (big.trans_eq ce)
  obtain ⟨k,rfl⟩ : ∃ k, e = k+2 := ⟨e-2,by omega⟩
  exact binary_end (by omega : 0 < k) cv (all x (mem_zpowers _)).1 pos ce
    (eq.trans ce) (prod.trans ce) two


/-- The prime power bound with only the genuine quaternion exception. -/
theorem prime_complete (hp : p.Prime) (size : Nat.card G = p^a) (nq : ¬Quaternion G) :
    Bound G := by
  haveI := Fact.mk hp
  by_contra bad
  obtain ⟨X,A,J,H,hx,xa,_,_,aj,jh,sz,_,th,_,_,_,cross,y,yh,yj,_,small⟩ :=
    obstruction_of_failure hp size bad
  have xj := xa.trans aj
  have pg := IsPGroup.of_card size
  have big : p^2 < Nat.card X := lt_of_not_ge fun le =>
    bad (square_max_bound hp size nq fun U cy mu => (hx.2.2 U cy mu).trans le)
  obtain ⟨x,xe⟩ := X.isCyclic_iff_exists_zpowers_eq_top.mp hx.1
  haveI := Fintype.ofFinite G
  let S := Finset.univ.filter fun v : G => v ∈ H ∧ v ∉ J
  have ne : S.Nonempty := ⟨y,Finset.mem_filter.mpr ⟨Finset.mem_univ _,yh,yj⟩⟩
  obtain ⟨u,um,least⟩ := S.exists_min_image orderOf ne
  obtain ⟨uh,uj⟩ := (Finset.mem_filter.mp um).2
  have li (z : G) (zh : z ∈ H) (zj : z ∉ J) :=
    least z (Finset.mem_filter.mpr ⟨Finset.mem_univ _,zh,zj⟩)
  have us := li y yh yj
  have ae := (Nat.pow_lt_pow_iff_right hp.one_lt).mp
    (big.trans_le (X.card_le_card_group.trans size.le))
  obtain ⟨z,hz,cz⟩ := IsPGroup.card_center_eq_prime_pow size (by omega)
  have lb : 1 < Nat.card ↥(X ⊓ zpowers u) :=
    lt_of_lt_of_le ((one_lt_pow₀ hp.one_lt hz.ne').trans_eq cz.symm)
      (card_le_of_le (le_inf (contains_center hx.2.1) (cross u uh uj)))
  let L := X ⊔ zpowers u
  have xl : x ∈ L := mem_sup_left (show x ∈ X from xe ▸ mem_zpowers x)
  have ul : u ∈ L := mem_sup_right (mem_zpowers u)
  have lh : L ≤ H := sup_le (xj.trans jh.le) (zpowers_le.mpr uh)
  apply no_long_thin hp pg (normal_prime_step hp pg jh.le sz) th lh ⟨x,xl⟩ ⟨u,ul⟩
  · change L ≤ zpowers x ⊔ zpowers u
    rw [xe]
  · exact show Maximal (zpowers x) from xe.symm ▸ hx.2.1
  · exact xj (xe ▸ mem_zpowers x)
  · exact uj
  · exact show 1 < Nat.card ↥(zpowers x ⊓ zpowers u) from by rwa [xe]
  · exact show p^2 < orderOf x from by rwa [← Nat.card_zpowers,xe]
  · change orderOf u ≤ orderOf x
    rw [← Nat.card_zpowers x,xe]
    rw [Nat.card_zpowers] at small
    exact us.trans small
  exact li


theorem nilpotent_complete (G : Type) [Group G] [Finite G] [Group.IsNilpotent G]
    (nq : ¬Quaternion G) : Bound G := by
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
    by_cases eb : Nat.card B = 1
    · rw [eb,mul_one,ca] at prod
      exact prime_complete hp prod nq
    have hb := ih (Nat.card B) (sm.trans_eq hn) B (fun q => odd (quat_even q)) rfl
    unfold Bound
    rw [← target_iso e,← delta_iso e]
    by_cases qa : Quaternion A
    · have pos := Nat.card_pos (α := B)
      exact q_prod_bound cp qa (by omega) hb
    exact prod_bound cp (prime_complete hp ca qa) hb

theorem nonnilpotent_reduction :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], TwoCases G → SharedCenter G → Bound G) := by
  rw [two_cases_question_one]
  constructor
  · exact fun h G _ _ t _ => h G t
  intro Gbound G _ _ t
  rcases t.2.2.2.2 with ⟨p,_,hp,size,_⟩|s
  · exact prime_complete hp size t.1.1
  exact Gbound G t s
end
end CD
