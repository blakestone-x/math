import Slice
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical Pointwise
variable {G : Type} [Group G] [Finite G] {U V W P R F K N : Subgroup G}

omit [Finite G] in
theorem product_inter (cm : V ≤ C F) (fr : F ≤ R) (dis : Disjoint V R) :
    (V ⊔ F) ⊓ R = F := by
  apply le_antisymm _ (le_inf le_sup_right fr)
  intro g hg
  have z : g ∈ (V : Set G) * (F : Set G) := by
    rw [← coe_mul_of_left_le_normalizer_right _ _ (c_normalizes cm)]; exact hg.1
  obtain ⟨x,hx,y,hy,rfl⟩ := z
  have e := Subgroup.disjoint_def.mp dis hx ((R.mul_mem_cancel_right (fr hy)).mp hg.2)
  change x*y ∈ F
  rwa [e,one_mul]

omit [Finite G] in
theorem twist_sub {g : G} (gm : g ∈ R) (V : Subgroup G) :
    twist g V ≤ R ⊔ V := by
  rintro _ ⟨x,hx,rfl⟩
  exact (R ⊔ V).mul_mem ((R ⊔ V).mul_mem (mem_sup_left gm) (mem_sup_right hx))
    (mem_sup_left (R.inv_mem gm))

omit [Finite G] in
theorem cut_recover [R.Normal] (pr : Disjoint P R) (vp : V ≤ P)
    {g : G} (gm : g ∈ R) (fr : F ≤ R) :
    P ⊓ (R ⊔ twist g (V ⊔ F)) = V := by
  apply le_antisymm
  · have le : R ⊔ twist g (V ⊔ F) ≤ R ⊔ V :=
      sup_le le_sup_left ((twist_sub gm _).trans (sup_le le_sup_left
        (sup_le le_sup_right (fr.trans le_sup_left))))
    intro x hx
    have m : x ∈ (R : Set G) * (V : Set G) := by rw [← normal_mul]; exact le hx.2
    obtain ⟨r,hr,v,hv,rfl⟩ := m
    have e := Subgroup.disjoint_def.mp pr ((P.mul_mem_cancel_right (vp hv)).mp hx.1) hr
    change r*v ∈ V
    rwa [e,one_mul]
  apply le_inf vp
  intro x hx
  have ym : g*x*g⁻¹ ∈ twist g (V ⊔ F) := ⟨x,mem_sup_left hx,rfl⟩
  let H := R ⊔ twist g (V ⊔ F)
  exact (H.mul_mem_cancel_left (mem_sup_left gm)).mp
    ((H.mul_mem_cancel_right (mem_sup_left (R.inv_mem gm))).mp (mem_sup_right ym))

theorem conjugate_separate [R.Normal] (co : (Nat.card V).Coprime (Nat.card R))
    (fr : F ≤ R) (cm : V ≤ C F) (r s : R)
    (le : twist (s : G) V ≤ twist (r : G) (V ⊔ F)) :
    (r : R ⧸ (C V).subgroupOf R) = s := by
  apply QuotientGroup.eq.mpr
  let g : G := (r : G)⁻¹ * s
  have gm : g ∈ R := R.mul_mem (R.inv_mem r.2) s.2
  have h : twist g V ≤ V ⊔ F := by
    rintro _ ⟨v,hv,rfl⟩
    have w := le (show (s : G)*v*(s : G)⁻¹ ∈ twist (s : G) V from ⟨v,hv,rfl⟩)
    rw [twist,Subgroup.mem_map_equiv] at w
    change (r : G)⁻¹ * (s*v*(s : G)⁻¹) * (r : G) ∈ V ⊔ F at w
    change g*v*g⁻¹ ∈ V ⊔ F
    rw [show g*v*g⁻¹ = (r : G)⁻¹ * (s*v*(s : G)⁻¹) * (r : G) by unfold g; group]
    exact w
  have index : V.relindex (V ⊔ F) = Nat.card F := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := V))
    rw [rel_card le_sup_left,comm_order cm (co.of_dvd_right (card_dvd_of_le fr))]
  have sub : twist g V ≤ V := by
    apply hall_absorb ((normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
      (sup_le le_normalizer (c_normalizes (le_centralizer_iff.mp cm)))) h
    rw [index,twist,card_map_of_injective (MulAut.conj g).injective]
    exact co.symm.of_dvd_left (card_dvd_of_le fr)
  change g ∈ C V
  apply mem_centralizer_iff.mpr
  intro v hv
  have vn : g*v*g⁻¹ ∈ V := sub ⟨v,hv,rfl⟩
  have c : g*v*g⁻¹*v⁻¹ ∈ R := by
    rw [mul_assoc, mul_assoc]
    exact R.mul_mem gm (by rw [← mul_assoc]; exact (inferInstance : R.Normal).conj_mem _ (R.inv_mem gm) v)
  have e := Subgroup.disjoint_def.mp (co_disjoint co) (V.mul_mem vn (V.inv_mem hv)) c
  exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp e)).symm

def packets (R V : Subgroup G) :=
  (pool (Subgroup G)).filter fun W =>
    ∃ r ∈ R, ∃ F : Subgroup G, F ≤ R ∧ V ≤ C F ∧ W = twist r (V ⊔ F)

theorem packet_count [R.Normal] (co : (Nat.card V).Coprime (Nat.card R)) :
    target R ≤ (packets R V).card := by
  let D := (C V).subgroupOf R
  let S := cyclics (⊤ : Subgroup D)
  let inc := R.subtype.comp D.subtype
  have inj : Function.Injective inc := R.subtype_injective.comp D.subtype_injective
  let H (U : ↥S) := U.val.map inc
  have hr (U : ↥S) : H U ≤ R := by rintro _ ⟨z,_,rfl⟩; exact z.1.2
  have hc (U : ↥S) : V ≤ C (H U) := by
    apply le_centralizer_iff.mp
    rintro _ ⟨z,_,rfl⟩
    exact z.2
  let w (q : R ⧸ D) (U : ↥S) := twist (q.out : G) (V ⊔ H U)
  have mem (q : R ⧸ D) (U : ↥S) : w q U ∈ packets R V :=
    mem_filter.mpr ⟨in_pool _,q.out,q.out.2,_,hr U,hc U,rfl⟩
  let f : (R ⧸ D) × ↥S → ↥(packets R V) := fun z => ⟨_,mem z.1 z.2⟩
  have fi : Function.Injective f := by
    rintro ⟨q,U⟩ ⟨l,W⟩ eq
    have e : w q U = w l W := congrArg Subtype.val eq
    have ql : q = l := by
      have le : twist (l.out : G) V ≤ w q U := by rw [e]; exact map_mono le_sup_left
      have k := conjugate_separate co (hr U) (hc U) q.out l.out le
      change (q.out : R ⧸ D) = l.out at k
      rwa [QuotientGroup.out_eq',QuotientGroup.out_eq'] at k
    subst l
    have eqv : V ⊔ H U = V ⊔ H W := map_injective (MulAut.conj (q.out : G)).injective e
    have he := congrArg (fun Z : Subgroup G => Z ⊓ R) eqv
    dsimp only at he
    rw [product_inter (hc U) (hr U) (co_disjoint co),product_inter (hc W) (hr W) (co_disjoint co)] at he
    exact Prod.ext rfl (Subtype.ext (map_injective inj he))
  have cnt := Nat.card_le_card_of_injective f fi
  rw [Nat.card_prod,← index_eq_card,Nat.card_eq_fintype_card (α := ↥S),Fintype.card_coe,
    Nat.card_eq_fintype_card (α := ↥(packets R V)),Fintype.card_coe] at cnt
  have pos : 0 < D.index := by rw [index_eq_card]; exact Nat.card_pos
  unfold target
  rw [← D.card_mul_index,mul_comm]
  exact (tau_over_index pos Nat.card_pos).trans ((Nat.mul_le_mul_left _ (cyclic_lower D)).trans cnt)


theorem packets_disjoint [R.Normal] (co : (Nat.card P).Coprime (Nat.card R))
    (uv : U ≤ P) (vv : V ≤ P) (ne : U ≠ V) :
    Disjoint (packets R U) (packets R V) := by
  apply Finset.disjoint_left.mpr
  intro W hu hv
  obtain ⟨r,hr,F,hf,_,rfl⟩ := (mem_filter.mp hu).2
  obtain ⟨s,hs,K,hk,_,eq⟩ := (mem_filter.mp hv).2
  have e := cut_recover (co_disjoint co) uv hr hf
  rw [eq,cut_recover (co_disjoint co) vv hs hk] at e
  exact ne e.symm

theorem packets_total [R.Normal] (co : (Nat.card P).Coprime (Nat.card R))
    (S : Finset (Subgroup G)) (sp : ∀ V ∈ S, V ≤ P) :
    S.card * target R ≤ (S.biUnion (packets R)).card := by
  have dis : (S : Set (Subgroup G)).PairwiseDisjoint (packets R) :=
    fun _ hx _ hy => packets_disjoint co (sp _ hx) (sp _ hy)
  rw [card_biUnion dis,← smul_eq_mul,← sum_const]
  exact sum_le_sum fun V hv => packet_count (co.of_dvd_left (card_dvd_of_le (sp V hv)))

theorem packet_properties [N.Normal] [Group.IsNilpotent R] [Group.IsNilpotent V]
    (rn : R ≤ N) (co : (Nat.card V).Coprime (Nat.card R))
    (mem : W ∈ packets R V) :
    Group.IsNilpotent W ∧ (IsCyclic W → IsCyclic V) ∧
    W.map (QuotientGroup.mk' N) = V.map (QuotientGroup.mk' N) := by
  obtain ⟨r,hr,F,hf,cm,rfl⟩ := (mem_filter.mp mem).2
  let e := (MulAut.conj r).subgroupMap (V ⊔ F)
  haveI : Group.IsNilpotent F := (Group.isNilpotent_congr (subgroupOfEquivOfLe hf)).mp inferInstance
  obtain ⟨j⟩ := commuting_pair cm (co_disjoint (co.of_dvd_right (card_dvd_of_le hf)))
  refine ⟨(Group.isNilpotent_congr (j.trans e)).mp inferInstance,fun cy => ?_,?_⟩
  · haveI := (cyclic_iso e).mpr cy
    exact isCyclic_of_le (show V ≤ V ⊔ F from le_sup_left)
  let f := QuotientGroup.mk' N
  have ke : f.ker = N := QuotientGroup.ker_mk' _
  have kr : f r = 1 := show r ∈ f.ker from ke.symm ▸ rn hr
  have comp : f.comp (MulAut.conj r).toMonoidHom = f := by
    ext x
    change f (r*x*r⁻¹) = f x
    rw [map_mul,map_mul,map_inv,kr,one_mul,inv_one,mul_one]
  have z : F.map f = ⊥ := (Subgroup.map_eq_bot_iff _).mpr (hf.trans (rn.trans ke.ge))
  change (twist r (V ⊔ F)).map f = V.map f
  rw [twist,Subgroup.map_map,comp,Subgroup.map_sup,z,sup_bot_eq]

theorem slice_sum (B R : Subgroup G) (bn : B ≤ N) (rn : R ≤ N)
    (cm : B ≤ C R) (co : (Nat.card B).Coprime (Nat.card R)) :
    ∑ F ∈ cyclics R, (slice B F).card ≤ (misses N).card := by
  let cut (W : Subgroup G) := W ⊓ R
  refine le_trans ?_ ((sum_card_fiberwise_eq_card_filter (misses N) (cyclics R) cut).le.trans
    (card_le_card (filter_subset _ _)))
  apply sum_le_sum
  intro F hf
  have fr := ((mem_cyclics _ _).mp hf).2
  apply card_le_card_of_injOn (fun U => U ⊔ F)
  · intro U hu
    obtain ⟨ub,miss⟩ := slice_mem.mp hu
    exact mem_filter.mpr ⟨mem_misses.mpr ⟨sup_le (ub.trans bn) (fr.trans rn),miss⟩,
      product_inter (ub.trans (cm.trans (centralizer_le fr))) fr ((co_disjoint co).mono_left ub)⟩
  intro U hu V hv eq
  have ub := (slice_mem.mp hu).1
  have vb := (slice_mem.mp hv).1
  have sub : F ≤ C B := fr.trans (le_centralizer_iff.mp cm)
  have di := (co_disjoint co).symm.mono_left fr
  have k := congrArg (fun Z : Subgroup G => Z ⊓ B) eq
  dsimp only at k
  rw [sup_comm U,sup_comm V,product_inter (sub.trans (centralizer_le ub)) ub di,
    product_inter (sub.trans (centralizer_le vb)) vb di] at k
  exact k
end
end CD
