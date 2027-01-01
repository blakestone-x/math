import CenterTransfer
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {K U V R : Subgroup G} {p : ℕ}

/-- Inside any strict overgroup K of a maximizer U there is a proper
    subgroup B containing U, maximizing in G and normal in K. -/
theorem normal_step (mu : Maximal U) (uk : U < K) :
    ∃ B : Subgroup G, U ≤ B ∧ B < K ∧ Maximal B ∧ (B.subgroupOf K).Normal := by
  let S := (pool (Subgroup G)).filter fun B => U ≤ B ∧ B < K ∧ Maximal B
  have ne : S.Nonempty := ⟨U,mem_filter.mpr ⟨in_pool _,le_rfl,uk,mu⟩⟩
  obtain ⟨B,hb,largest⟩ := S.exists_max_image (fun H => Nat.card ↥H) ne
  obtain ⟨ub,bk,mb⟩ := (mem_filter.mp hb).2
  refine ⟨B,ub,bk,mb,?_⟩
  constructor
  intro x hx g
  let D := (MulAut.conj (g : G)).mapSubgroup B
  have md : Maximal D := (max_iso _ _).mp mb
  have dk : D ≤ K := by
    rintro _ ⟨z,hz,rfl⟩
    exact K.mul_mem (K.mul_mem g.2 (bk.le hz)) (K.inv_mem g.2)
  have jk : D ⊔ B < K := by
    refine lt_of_le_of_ne (sup_le dk bk.le) (fun eq => ?_)
    obtain ⟨d,b,h⟩ := set_product md mb (g : G) (eq.symm ▸ g.2)
    obtain ⟨y,hy,he⟩ := d.2
    change (g : G)*y*(g : G)⁻¹ = d at he
    rw [← he] at h
    have e : (g : G) = (b : G)*y := by
      have w : (g : G)⁻¹ * b = y⁻¹ := by
        apply mul_left_cancel (a := (g : G)*y)
        rw [← mul_assoc,h,mul_inv_cancel_right]
      have r := congrArg (fun z : G => (g : G)*z) w
      dsimp only at r
      rw [mul_inv_cancel_left] at r
      rw [r,inv_mul_cancel_right]
    have gb : (g : G) ∈ B := e ▸ B.mul_mem b.2 hy
    have db : D ≤ B := by
      rintro _ ⟨z,hz,rfl⟩
      exact B.mul_mem (B.mul_mem gb hz) (B.inv_mem gb)
    exact bk.ne (by rw [← eq,sup_eq_right.mpr db])
  have j : D ⊔ B ∈ S := mem_filter.mpr ⟨in_pool _,ub.trans le_sup_right,jk,(max_lattice md mb).2⟩
  have eq : B = D ⊔ B := eq_of_le_of_card_ge le_sup_right (largest _ j)
  have db : D ≤ B := le_sup_left.trans eq.ge
  exact db (show (g : G)*(x : G)*(g : G)⁻¹ ∈ D from ⟨x,hx,rfl⟩)

theorem relative_normal_dvd (bk : V ≤ K) (hn : (V.subgroupOf K).Normal) (R : Subgroup G) :
    R.relindex V ∣ R.relindex K := by
  have d : V.relindex (R ⊓ K) ∣ V.relindex K := by
    rw [← relindex_subgroupOf (show (R ⊓ K : Subgroup G) ≤ K from inf_le_right)]
    exact relindex_dvd_index_of_normal _ _
  have eq := (relindex_inf_mul_relindex R V K).trans (by
    rw [inf_comm R V,← relindex_inf_mul_relindex])
  rw [inf_eq_left.mpr bk] at eq
  have pos : 0 < V.relindex K := Nat.pos_of_dvd_of_pos (relindex_dvd_card V K) Nat.card_pos
  apply Nat.dvd_of_mul_dvd_mul_right pos
  rw [eq,mul_comm _ (V.relindex K)]
  exact Nat.mul_dvd_mul d dvd_rfl

/-- Relative indices along the subnormal chain divide the original index. -/
theorem maximizer_relindex (mu : Maximal U) (uk : U ≤ K) (R : Subgroup G) :
    R.relindex U ∣ R.relindex K := by
  generalize hn : Nat.card K = n
  induction n using Nat.strong_induction_on generalizing K with
  | h n ih =>
    rcases uk.eq_or_lt with rfl|lt
    · exact dvd_rfl
    obtain ⟨B,ub,bk,_,normal⟩ := normal_step mu lt
    have sm : Nat.card B < Nat.card K :=
      lt_of_not_ge (fun le => bk.ne (eq_of_le_of_card_ge bk.le le))
    exact (ih _ (sm.trans_eq hn) ub rfl).trans (relative_normal_dvd bk.le normal R)

theorem maximize_index (mu : Maximal U) (R : Subgroup G) :
    R.relindex U ∣ R.index := by
  rw [← relindex_top_right]
  exact maximizer_relindex mu le_top _

theorem core_index (mu : Maximal U) [Group.IsNilpotent U] [Fact p.Prime] (P : Sylow p G) :
    ¬p ∣ P.1.normalCore.relindex U := by
  let Q (A : Sylow p G) : Sylow p U :=
    (A.isPGroup'.comap_of_injective U.subtype U.subtype_injective).toSylow
      (fun dv => A.not_dvd_index (dv.trans (maximize_index mu A.1)))
  have hn : ∀ (q : ℕ) (_ : Fact q.Prime) (S : Sylow q U), (S : Subgroup U).Normal :=
    ((isNilpotent_of_finite_tfae (G := U)).out 0 3).mp (inferInstance : Group.IsNilpotent U)
  haveI := (Q P).unique_of_normal (hn p inferInstance (Q P))
  have le : (Q P).1 ≤ P.1.normalCore.subgroupOf U := by
    intro x hx g
    have mem : (x : G) ∈ (g⁻¹ • P : Sylow p G).1 :=
      (show x ∈ (Q (g⁻¹ • P)).1 from Subsingleton.elim (Q P) (Q (g⁻¹ • P)) ▸ hx)
    obtain ⟨y,hy,he⟩ := mem
    change g⁻¹*y*(g⁻¹)⁻¹ = (x : G) at he
    change g*(x : G)*g⁻¹ ∈ P.1
    rw [← he,inv_inv,← mul_assoc,mul_inv_cancel_left,mul_inv_cancel_right]
    exact hy
  exact fun h => (Q P).not_dvd_index (h.trans (index_dvd_of_le le))

theorem core_criterion
    (indices : ∀ (p : ℕ) (_ : Fact p.Prime) (P : Sylow p G),
      ¬p ∣ P.1.normalCore.relindex U) : Group.IsNilpotent U := by
  apply ((isNilpotent_of_finite_tfae (G := U)).out 0 3).mpr
  intro p hp R
  obtain ⟨P⟩ := Sylow.nonempty (p := p) (G := G)
  have pg : IsPGroup p (P.1.normalCore.subgroupOf U) :=
    (P.isPGroup'.to_le P.1.normalCore_le).comap_of_injective U.subtype U.subtype_injective
  let Q := pg.toSylow (indices p hp P)
  haveI := Q.unique_of_normal (by change (P.1.normalCore.subgroupOf U).Normal; infer_instance)
  rw [Subsingleton.elim R Q]
  change (P.1.normalCore.subgroupOf U).Normal
  infer_instance

theorem join_image_dvd (mu : Maximal U) (mv : Maximal V)
    (R : Subgroup G) [R.Normal] :
    R.relindex (U ⊔ V) ∣ R.relindex U * R.relindex V := by
  let f := QuotientGroup.mk' R
  let D := (U ⊔ V : Subgroup G).map f
  have lu : U.map f ≤ D := Subgroup.map_mono le_sup_left
  have lv : V.map f ≤ D := Subgroup.map_mono le_sup_right
  have cov : Covers ((U.map f).subgroupOf D) ((V.map f).subgroupOf D) := by
    rintro ⟨z,x,hx,rfl⟩
    obtain ⟨u,v,rfl⟩ := set_product mu mv x hx
    have hu : f u ∈ U.map f := ⟨u,u.2,rfl⟩
    have hv : f v ∈ V.map f := ⟨v,v.2,rfl⟩
    exact ⟨⟨⟨f u,lu hu⟩,hu⟩,⟨⟨f v,lv hv⟩,hv⟩,Subtype.ext (map_mul f _ _).symm⟩
  have eq := cov.order
  rw [Nat.card_congr (subgroupOfEquivOfLe lu).toEquiv,
      Nat.card_congr (subgroupOfEquivOfLe lv).toEquiv] at eq
  have kr : f.ker = R := QuotientGroup.ker_mk' _
  rw [← kr,relindex_ker,relindex_ker,relindex_ker,eq]
  exact dvd_mul_left _ _

theorem join_nilpotent (mu : Maximal U) (mv : Maximal V)
    [Group.IsNilpotent U] [Group.IsNilpotent V] : Group.IsNilpotent ↥(U ⊔ V) := by
  apply core_criterion
  intro p hp P
  exact fun dv => hp.out.not_dvd_mul (core_index mu P) (core_index mv P)
    (dv.trans (join_image_dvd mu mv _))

/-- The largest nilpotent maximizer, if the class is nonempty. -/
def Envelope (N : Subgroup G) :=
  Maximal N ∧ Group.IsNilpotent N ∧ N.Normal ∧
    (∀ U : Subgroup G, Group.IsNilpotent U → Maximal U → U ≤ N) ∧
    (∀ e : G ≃* G, e.mapSubgroup N = N)

theorem largest_nilpotent (mu : Maximal U) [Group.IsNilpotent U] :
    ∃ N : Subgroup G, Envelope N := by
  let S := (pool (Subgroup G)).filter fun V : Subgroup G => Group.IsNilpotent V ∧ Maximal V
  have ne : S.Nonempty := ⟨U,mem_filter.mpr ⟨in_pool _,inferInstance,mu⟩⟩
  obtain ⟨N,mn,large⟩ := S.exists_max_image (fun H => Nat.card ↥H) ne
  obtain ⟨nil,mx⟩ := (mem_filter.mp mn).2
  have incl (V : Subgroup G) (nv : Group.IsNilpotent V) (mv : Maximal V) : V ≤ N := by
    have mem : N ⊔ V ∈ S := mem_filter.mpr ⟨in_pool _,join_nilpotent mx mv,(max_lattice mx mv).2⟩
    have eq : N = N ⊔ V := eq_of_le_of_card_ge le_sup_left (large _ mem)
    exact le_sup_right.trans eq.ge
  have fix (e : G ≃* G) : e.mapSubgroup N = N := by
    have sub := incl _ ((Group.isNilpotent_congr (e.subgroupMap N)).mp nil) ((max_iso e N).mp mx)
    exact eq_of_le_of_card_ge sub (Nat.card_congr (e.subgroupMap N).toEquiv).le
  refine ⟨N,mx,nil,?_,incl,fix⟩
  constructor
  intro x hx g
  have h : g*x*g⁻¹ ∈ (MulAut.conj g).mapSubgroup N := ⟨x,hx,rfl⟩
  rwa [fix] at h

omit [Finite G] in
theorem Envelope.capture (h : Envelope U) (V : Subgroup G) (cy : IsCyclic V) (mv : Maximal V) :
    V ≤ U := by
  letI := IsCyclic.commGroup (α := V)
  exact h.2.2.2.1 V inferInstance mv

theorem envelope_of_many (many : 0 < (cyclicMax G).card) :
    ∃ N : Subgroup G, Envelope N := by
  obtain ⟨U,h⟩ := card_pos.mp many
  obtain ⟨c,mu⟩ := mem_filter.mp h
  haveI := ((mem_cyclics _ _).mp c).1
  letI := IsCyclic.commGroup (α := U)
  exact largest_nilpotent mu

omit [Finite G] in
theorem Envelope.proper (h : Envelope U) (nn : ¬Group.IsNilpotent G) : U < ⊤ := by
  refine lt_top_iff_ne_top.mpr fun he => nn ?_
  exact (Group.isNilpotent_congr Subgroup.topEquiv).mp (he ▸ h.2.1)

theorem Envelope.estimate (h : Envelope U) (nn : ¬Group.IsNilpotent G) :
    target G + (misses U).card < target U + delta G := by
  haveI := h.2.1
  haveI := h.2.2.1
  have H := (universal_crossings U).2 (Or.inr nn)
  have K := crossing_omissions h.capture
  omega

end
end CD
