import PrimeComplete
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical Pointwise
variable {G : Type} [Group G] [Finite G] {N B R U V S : Subgroup G} {p q b : ℕ}

theorem local_extend (hp : p.Prime) (un : U ≤ N) {i j : ℕ}
    (cu : Nat.card U = p^i) (le : i ≤ j) (dv : p^j ∣ Nat.card N) :
    ∃ L : Subgroup G, U ≤ L ∧ L ≤ N ∧ Nat.card L = p^j := by
  haveI := Fact.mk hp
  obtain ⟨L,c,l⟩ := Sylow.exists_subgroup_card_pow_prime_le p dv (U.subgroupOf N)
    ((Nat.card_congr (subgroupOfEquivOfLe un).toEquiv).trans cu) le
  exact ⟨L.map N.subtype,fun x hx => ⟨⟨x,un hx⟩,l (show (⟨x,un hx⟩ : N) ∈ U.subgroupOf N from hx),rfl⟩,
    map_subtype_le _,(card_map_of_injective N.subtype_injective).trans c⟩

omit [Finite G] in
theorem hall_absorb (normal : (B.subgroupOf N).Normal)
    (un : U ≤ N) (co : (B.relindex N).Coprime (Nat.card U)) : U ≤ B := by
  have dv : B.relindex U ∣ B.relindex N := by
    rw [← relindex_subgroupOf un]
    exact relindex_dvd_index_of_normal _ _
  exact relindex_eq_one.mp (Nat.eq_one_of_dvd_coprimes co dv (relindex_dvd_card _ _))

theorem nil_component (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] (hp : p.Prime) :
    ∃ (B : Subgroup G) (b : ℕ), B ≤ N ∧ B.Normal ∧ Nat.card B = p^b ∧
      ¬p ∣ B.relindex N ∧ ∀ U : Subgroup G, U ≤ N → IsPGroup p U → U ≤ B := by
  haveI := Fact.mk hp
  let S : Sylow p N := default
  let B := S.1.map N.subtype
  have bn : B ≤ N := map_subtype_le _
  have sz : Nat.card B = Nat.card S := card_map_of_injective N.subtype_injective
  have ix : B.relindex N = S.1.index := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := B))
    rw [rel_card bn,sz,S.1.card_mul_index]
  have hn : ∀ (q : ℕ) (_ : Fact q.Prime) (T : Sylow q N), (T : Subgroup N).Normal :=
    ((isNilpotent_of_finite_tfae (G := N)).out 0 3).mp (inferInstance : Group.IsNilpotent N)
  have norm : (B.subgroupOf N).Normal := by
    have eq : B.subgroupOf N = S.1 := map_injective N.subtype_injective (map_subgroupOf_eq_of_le bn)
    rw [eq]; exact hn p (Fact.mk hp) S
  have ab (U : Subgroup G) (un : U ≤ N) (pu : IsPGroup p U) : U ≤ B := by
    obtain ⟨k,ck⟩ := pu.exists_card_eq
    apply hall_absorb norm un
    rw [ck,ix]
    exact (hp.coprime_iff_not_dvd.mpr S.not_dvd_index).symm.pow_right _
  refine ⟨B,_,bn,?_,sz.trans S.card_eq_multiplicity,ix.symm ▸ S.not_dvd_index,ab⟩
  constructor
  intro x hx g
  have sub : twist g B ≤ N := by
    rintro _ ⟨u,hu,rfl⟩
    exact (inferInstance : N.Normal).conj_mem u (bn hu) g
  exact ab _ sub ((IsPGroup.of_card (sz.trans S.card_eq_multiplicity)).map _) ⟨x,hx,rfl⟩

theorem sylow_image (hp : p.Prime) (N : Subgroup G) :
    ∃ S : Subgroup G, S ≤ N ∧ IsPGroup p S ∧ ¬p ∣ S.relindex N := by
  haveI := Fact.mk hp
  let D : Sylow p N := default
  let S := D.1.map N.subtype
  have sn : S ≤ N := map_subtype_le _
  have ix : S.relindex N = D.1.index := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := S))
    rw [rel_card sn,show Nat.card S = Nat.card D from card_map_of_injective N.subtype_injective,
      D.1.card_mul_index]
  exact ⟨S,sn,D.isPGroup'.map _,ix.symm ▸ D.not_dvd_index⟩

omit [Finite G] in
theorem C_normal [B.Normal] : (C B).Normal := by
  constructor
  intro x hx g
  apply mem_centralizer_iff.mpr
  intro z hz
  have w := mem_centralizer_iff.mp hx _ ((inferInstance : B.Normal).conj_mem z hz g⁻¹)
  rw [inv_inv] at w
  have h := congrArg (fun a : G => g*a*g⁻¹) w
  dsimp only at h
  convert h using 1 <;> group

theorem large_prime_fixes (hp : p.Prime) (hq : q.Prime) (lt : q < p)
    (ps : IsPGroup p S) [B.Normal] (cb : Nat.card B = q^b) (cy : IsCyclic B) : B ≤ C S := by
  haveI := Fact.mk hp
  have dv := card_dvd_of_injective _ (QuotientGroup.kerLift_injective B.normalizerMonoidHom)
  rw [normalizerMonoidHom_ker,← index,← relindex,normalizer_eq_top_iff.mpr (inferInstance : B.Normal),
    relindex_top_right,cy.card_mulAut,cb] at dv
  have co : p.Coprime (q^b).totient := by
    rcases eq_zero_or_pos b with rfl|hb
    · simp
    rw [Nat.totient_prime_pow hq hb]
    exact ((hp.coprime_iff_not_dvd.mpr (fun d => (not_le.mpr lt) (Nat.le_of_dvd hq.pos d))).pow_right _).mul_right
      (hp.coprime_iff_not_dvd.mpr (fun d => by have := Nat.le_of_dvd (by have := hq.one_lt; omega : 0 < q-1) d; omega))
  haveI : (C B).Normal := C_normal
  obtain ⟨s,cs⟩ := ps.exists_card_eq
  have le : S ≤ C B := relindex_eq_one.mp (Nat.eq_one_of_dvd_coprimes (co.pow_left s)
    ((relindex_dvd_card _ _).trans cs.dvd) ((relindex_dvd_index_of_normal _ _).trans dv))
  exact le_centralizer_iff.mp le

theorem moving_extension (hp : p.Prime) [B.Normal] (cb : Nat.card B = p^b)
    (ps : IsPGroup p S) (mv : ¬B ≤ C S) (cy : IsCyclic B) :
    ∃ L : Subgroup G, B ≤ L ∧ Nat.card L = p^(b+1) ∧ ¬IsCyclic L := by
  haveI := Fact.mk hp
  have h : ¬ S ≤ C B := fun e => mv (le_centralizer_iff.mp e)
  change ¬∀ x ∈ S, x ∈ C B at h
  push_neg at h
  obtain ⟨y,ys,ny⟩ := h
  haveI : IsMulCommutative B := ⟨IsCyclic.commutative⟩
  have yb : y ∉ B := fun e => ny (B.le_centralizer e)
  let Y := zpowers y
  haveI : IsCyclic Y := Y.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩
  have pt := (IsPGroup.of_card cb).to_sup_of_normal_left (ps.to_le (zpowers_le.mpr ys))
  obtain ⟨j,cj⟩ := pt.exists_card_eq
  have lt : b < j := exp_strict hp cb cj (lt_of_le_of_ne le_sup_left
    (fun e => yb (e.ge (mem_sup_right (mem_zpowers _)))))
  obtain ⟨L,bl,lt',cl⟩ := local_extend hp le_sup_left cb (Nat.le_succ b)
    (show p^(b+1) ∣ Nat.card ↥(B ⊔ Y) by rw [cj]; exact pow_dvd_pow _ lt)
  refine ⟨L,bl,cl,fun c => ?_⟩
  have no : ¬ L ≤ B := fun le => (Nat.not_succ_le_self b) (sub_exp_le hp cl cb le)
  change ¬∀ x ∈ L, x ∈ B at no
  push_neg at no
  obtain ⟨z,zl,zb⟩ := no
  have zm : z ∈ (B : Set G) * (Y : Set G) := by rw [← normal_mul]; exact lt' zl
  obtain ⟨u,ub,v,vy,rfl⟩ := zm
  have vb : v ∉ B := fun e => zb (B.mul_mem ub e)
  have vl := (L.mul_mem_cancel_left (bl ub)).mp zl
  haveI : IsCyclic (L.subgroupOf (B ⊔ Y)) := (cyclic_iso (subgroupOfEquivOfLe lt')).mpr c
  have vv : (⟨v,lt' vl⟩ : ↥(B ⊔ Y)) ∈ L.subgroupOf (B ⊔ Y) := vl
  have bb : B.subgroupOf (B ⊔ Y) ≤ L.subgroupOf (B ⊔ Y) := fun _ h => bl h
  rcases nested hp pt (zpowers_le.mpr vv) bb with r|r
  · have e := zpowers_le.mp r
    exact vb e
  have byy : B ≤ Y := by
    have m := Subgroup.map_mono (f := (B ⊔ Y).subtype) r
    rw [map_subgroupOf_eq_of_le le_sup_left,MonoidHom.map_zpowers] at m
    exact m.trans (zpowers_le.mpr vy)
  exact ny (centralizer_le byy (Y.le_centralizer (mem_zpowers _)))


/-- A lost part of the center gives a single prime at which one can
    choose a noncyclic extension of index p over the kernel component. -/
theorem center_extension [N.Normal] [Group.IsNilpotent N] (mn : Maximal N)
    (mu : Maximal U) (lost : ¬N ⊓ C N ≤ U) :
    ∃ (q b : ℕ) (B L : Subgroup G), Nat.Prime q ∧ B.Normal ∧ B ≤ N ∧
      Nat.card B = q^b ∧ ¬q ∣ B.relindex N ∧ B ≤ L ∧
      Nat.card L = q^(b+1) ∧ ¬IsCyclic L := by
  let Z := N ⊓ C N
  let M := U ⊓ Z
  have zm : Maximal Z := (max_lattice mn (max_dual mn).1).1
  have mm : Maximal M := (max_lattice mu zm).1
  have mz : M ≤ Z := inf_le_right
  let i := M.relindex Z
  have dv : i ∣ N.index := missed_center_index mn mu
  have pos : i ≠ 0 := (Nat.pos_of_dvd_of_pos dv (by rw [index_eq_card]; exact Nat.card_pos)).ne'
  have ne : i ≠ 1 := fun e => lost ((relindex_eq_one.mp e).trans inf_le_left)
  obtain ⟨l,hl,dl⟩ := Nat.exists_prime_and_dvd ne
  obtain ⟨p,hp',big⟩ := i.primeFactors.exists_max_image id
    ⟨l,Nat.mem_primeFactors.mpr ⟨hl,dl,pos⟩⟩
  obtain ⟨hp,dp,_⟩ := Nat.mem_primeFactors.mp hp'
  obtain ⟨S,sm,ps,full⟩ := sylow_image hp (C M)
  have no : ¬ Z ≤ C S := by
    intro z
    have sc : S ≤ C Z := le_centralizer_iff.mp z
    apply full
    apply dvd_trans _ (relindex_dvd_of_le_left _ sc)
    rwa [← dual_index mm zm mz]
  obtain ⟨q,hq,dq⟩ := Nat.exists_prime_and_dvd
    (show (C S).relindex Z ≠ 1 from mt relindex_eq_one.mp no)
  have qi := dq.trans (relindex_dvd_of_le_left Z (le_centralizer_iff.mp sm : M ≤ C S))
  have qp : q ≤ p := big _ (Nat.mem_primeFactors.mpr ⟨hq,qi,pos⟩)
  obtain ⟨B,b,bn,nb,cb,co,_⟩ := nil_component N hq
  have mv : ¬ B ≤ C S := by
    intro bs
    have h := relative_normal_dvd (show Z ≤ N from inf_le_left)
      (show (Z.subgroupOf N).Normal from (normal_subgroupOf_iff_le_normalizer inf_le_left).mpr
        (by haveI : (C N).Normal := C_normal; exact le_normalizer_of_normal)) B
    exact co (dq.trans ((relindex_dvd_of_le_left Z bs).trans h))
  suffices ex : ∃ L : Subgroup G, B ≤ L ∧ Nat.card L = q^(b+1) ∧ ¬IsCyclic L by
    obtain ⟨L,e⟩ := ex
    exact ⟨q,b,B,L,hq,nb,bn,cb,co,e⟩
  by_cases cy : IsCyclic B
  · rcases qp.eq_or_lt with rfl|lt
    · exact moving_extension hp cb ps mv cy
    exact (mv (large_prime_fixes hp hq lt ps cb cy)).elim
  haveI := Fact.mk hq
  obtain ⟨P,bp⟩ := (IsPGroup.of_card cb).exists_le_sylow
  obtain ⟨k,ck⟩ := P.isPGroup'.exists_card_eq
  have lt : b < k := by
    apply exp_strict hq cb ck
    refine lt_of_le_of_ne bp fun e => P.not_dvd_index ?_
    rw [← e]
    exact (qi.trans dv).trans (index_dvd_of_le bn)
  obtain ⟨L,bl,_,cl⟩ := local_extend hq bp cb (Nat.le_succ b) (by rw [ck]; exact pow_dvd_pow _ lt)
  exact ⟨L,bl,cl,fun _ => cy (isCyclic_of_le bl)⟩
end
end CD
