import ExtensionCount
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {B L P J H A D F U V : Subgroup G} {p a b t e : ℕ}

omit [Finite G] in
theorem co_disjoint (co : (Nat.card U).Coprime (Nat.card V)) : Disjoint U V :=
  disjoint_iff.mpr (Subgroup.card_eq_one.mp (Nat.eq_one_of_dvd_coprimes co
    (card_dvd_of_le inf_le_left) (card_dvd_of_le inf_le_right)))

omit [Finite G] in
theorem c_normalizes (cm : U ≤ C V) : U ≤ V.normalizer := by
  intro x hx
  apply mem_normalizer_iff.mpr
  intro y
  constructor
  · intro hy
    rw [← mem_centralizer_iff.mp (cm hx) _ hy,mul_inv_cancel_right]
    exact hy
  intro h
  have w := mem_centralizer_iff.mp (cm hx) _ h
  rw [inv_mul_cancel_right] at w
  exact (mul_left_cancel w : y = x*y*x⁻¹).symm ▸ h

omit [Finite G] in
theorem commuting_pair (cm : U ≤ C V) (dis : Disjoint U V) :
    Nonempty ((U × V) ≃* ↥(U ⊔ V)) := by
  let f : U × V →* G := {
    toFun := fun z => (z.1 : G)*z.2
    map_one' := one_mul _
    map_mul' := by
      intro u v
      change (u.1 : G)*v.1*((u.2 : G)*v.2) = _ * _ * (_ * _)
      rw [← mul_assoc,mul_assoc (u.1 : G),
        ← mem_centralizer_iff.mp (cm v.1.2) _ u.2.2,← mul_assoc,mul_assoc _ _ (v.2 : G)] }
  have eq : f.range = U ⊔ V := by
    refine le_antisymm ?_ (sup_le (fun u hu => ⟨(⟨u,hu⟩,1),mul_one _⟩)
      (fun v hv => ⟨(1,⟨v,hv⟩),one_mul _⟩))
    rintro _ ⟨z,rfl⟩
    exact mul_mem_sup z.1.2 z.2.2
  have inj : Function.Injective f := by
    rintro ⟨u,v⟩ ⟨w,z⟩ he
    change (u : G)*v = (w : G)*z at he
    have e : (w : G)⁻¹*u = (z : G)*(v : G)⁻¹ := by
      apply mul_right_cancel (b := (v : G))
      rw [mul_assoc,he,inv_mul_cancel_left,inv_mul_cancel_right]
    have m : (w : G)⁻¹*u = 1 := Subgroup.disjoint_def.mp dis
      (U.mul_mem (U.inv_mem w.2) u.2) (e.symm ▸ V.mul_mem z.2 (V.inv_mem v.2))
    have uw : w = u := Subtype.ext (inv_mul_eq_one.mp m)
    subst w
    exact Prod.ext rfl (Subtype.ext (mul_left_cancel he))
  rw [← eq]
  exact ⟨MulEquiv.ofBijective f.rangeRestrict
    ⟨fun _ _ h => inj (congrArg Subtype.val h),f.rangeRestrict_surjective⟩⟩

omit [Finite G] in
theorem comm_order (cm : U ≤ C V) (co : (Nat.card U).Coprime (Nat.card V)) :
    Nat.card ↥(U ⊔ V) = Nat.card U * Nat.card V := by
  obtain ⟨h⟩ := commuting_pair cm (co_disjoint co)
  exact (Nat.card_congr h.symm.toEquiv).trans (Nat.card_prod _ _)

def slice (B F : Subgroup G) : Finset (Subgroup G) :=
  (pool _).filter fun U => U ≤ B ∧ ¬Maximal (U ⊔ F)

@[simp] theorem slice_mem :
    U ∈ slice B F ↔ U ≤ B ∧ ¬Maximal (U ⊔ F) := by simp [slice,in_pool]

theorem slice_span (hp : p.Prime) (cm : A ≤ C F)
    (co : (Nat.card A).Coprime (Nat.card F)) (ua : U ≤ A) (va : V ≤ A)
    (mu : Maximal (U ⊔ F)) (mv : Maximal (V ⊔ F))
    (cu : Nat.card U = p^t) (cv : Nat.card V = p^b) (le : t ≤ b) :
    p^(b-t) ∣ (C (A ⊔ F)).relindex (C F) := by
  have eq : m (U ⊔ F) = m (V ⊔ F) := le_antisymm (mv _) (mu _)
  unfold m at eq
  rw [comm_order (ua.trans cm) (co.of_dvd_left (card_dvd_of_le ua)),
    comm_order (va.trans cm) (co.of_dvd_left (card_dvd_of_le va)),cu,cv,
    show p^b = p^t * p^(b-t) by rw [← pow_add,Nat.add_sub_of_le le]] at eq
  have un : C (U ⊔ F) ≤ C F := centralizer_le (show F ≤ U ⊔ F from le_sup_right)
  have vn : C (V ⊔ F) ≤ C F := centralizer_le (show F ≤ V ⊔ F from le_sup_right)
  have rat : Nat.card (C (U ⊔ F)) = p^(b-t)*Nat.card (C (V ⊔ F)) := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (pow_pos hp.pos t) (Nat.card_pos (α := F)))
    exact eq.trans (by change _ * Nat.card (C (V ⊔ F)) = _; ring)
  have diff := (rel_card un).trans (rel_card vn).symm
  rw [rat,mul_comm (p^(b-t)),mul_assoc] at diff
  have r := Nat.eq_of_mul_eq_mul_left Nat.card_pos diff
  exact dvd_trans (show p^(b-t) ∣ (C (V ⊔ F)).relindex (C F) from ⟨_,r.symm⟩)
    (relindex_dvd_of_le_left _ (centralizer_le (sup_le_sup_right va F)))

theorem slice_bound (hp : p.Prime) (ab : A ≤ B) (ca : Nat.card A = p^t)
    (cm : A ≤ C F) (co : (Nat.card A).Coprime (Nat.card F))
    (cap : ∀ s : ℕ, p^s ∣ (C (A ⊔ F)).relindex (C F) → s+t+e ≤ a) :
    2*t+e ≤ (slice B F).card + a := by
  have small := cap 0 (by simp)
  have ex (i : ℕ) : ∃ U : Subgroup G, U ≤ A ∧ Nat.card U = p^(min i t) := by
    obtain ⟨U,_,ua,k⟩ := local_extend hp (bot_le : (⊥ : Subgroup G) ≤ A)
      (card_bot.trans (pow_zero p).symm) (Nat.zero_le (min i t))
      (by rw [ca]; exact pow_dvd_pow p (min_le_right _ _))
    exact ⟨U,ua,k⟩
  choose X xa cx using ex
  let T := (range (t+1)).filter fun i => Maximal (X i ⊔ F)
  have sz (i : ℕ) (m : i ∈ range (t+1)) : Nat.card (X i) = p^i := by
    rw [cx,min_eq_left (Nat.le_of_lt_succ (mem_range.mp m))]
  have cnt : ((range (t+1)) \ T).card ≤ (slice B F).card := by
    apply card_le_card_of_injOn X
    · intro i hi
      obtain ⟨m,n⟩ := mem_sdiff.mp hi
      exact slice_mem.mpr ⟨(xa i).trans ab,fun e => n (mem_filter.mpr ⟨m,e⟩)⟩
    intro i hi j hj h
    have eq := (sz i (mem_sdiff.mp hi).1).symm.trans ((congrArg (fun Z : Subgroup G =>
      Nat.card Z) h).trans (sz j (mem_sdiff.mp hj).1))
    exact (Nat.pow_right_injective hp.one_lt) eq
  have partition := card_sdiff_add_card_eq_card (show T ⊆ range (t+1) from filter_subset _ _)
  rw [card_range] at partition
  have upper : T.card ≤ a+1-(t+e) := by
    rcases T.eq_empty_or_nonempty with empty|ne
    · rw [empty,card_empty]; omega
    obtain ⟨i,mi,lo⟩ := T.exists_min_image id ne
    obtain ⟨u,t1⟩ := mem_filter.mp mi
    have sub : T ⊆ Icc i (i+(a-(t+e))) := by
      intro j mj
      obtain ⟨v,t2⟩ := mem_filter.mp mj
      have ij : i ≤ j := lo j mj
      have lim := cap _ (slice_span hp cm co (xa i) (xa j) t1 t2 (sz i u) (sz j v) ij)
      exact mem_Icc.mpr ⟨ij,by omega⟩
    have k := card_le_card sub
    rw [Nat.card_Icc] at k
    omega
  omega


theorem conjugate_inside (hp : p.Prime) (P : Sylow p G)
    (full : ¬p ∣ F.index) : ∃ g : G, twist g P.1 ≤ F := by
  haveI := Fact.mk hp
  obtain ⟨S,sf,ps,hi⟩ := sylow_image hp F
  obtain ⟨T,st⟩ := ps.exists_le_sylow
  have ni : ¬ p ∣ S.index := by
    rw [← relindex_mul_index sf]
    exact hp.not_dvd_mul hi full
  have eq : S = T.1 := by
    obtain ⟨u,cu⟩ := ps.exists_card_eq
    obtain ⟨v,cv⟩ := T.isPGroup'.exists_card_eq
    apply eq_of_le_of_card_ge st
    by_contra! lt
    rw [cu,cv] at lt
    have h := (Nat.pow_lt_pow_iff_right hp.one_lt).mp lt
    have dv : p^(u+1) ∣ Nat.card G :=
      (pow_dvd_pow p h).trans (cv.symm.dvd.trans T.1.card_subgroup_dvd_card)
    rw [pow_succ,← cu,← S.card_mul_index] at dv
    exact ni ((Nat.mul_dvd_mul_iff_left Nat.card_pos).mp dv)
  obtain ⟨g,rfl⟩ := MulAction.exists_smul_eq G P T
  exact ⟨g,eq.ge.trans sf⟩

theorem slot_slice (hp : p.Prime) [B.Normal] (bl : B ≤ L) (nc : ¬IsCyclic L)
    (cb : Nat.card B = p^b) (cl : Nat.card L = p^(b+1))
    (T : Sylow p G) (lp : L ≤ T.1) (bf : B ≤ C F) (co : (Nat.card B).Coprime (Nat.card F)) :
    b+2 ≤ (slots B L T.1).card + (slice B F).card := by
  haveI := Fact.mk hp
  obtain ⟨a,cp⟩ := T.isPGroup'.exists_card_eq
  obtain ⟨A,t,e,ab,_,ca,⟨D,dl,dc,dd⟩,db,ineq⟩ := slot_line hp bl nc cb cl lp cp
  have test (X : Subgroup G) (xb : X ≤ B) (cx : Nat.card X = p^t)
      (dv : p^(t+e) ∣ Nat.card (C (X ⊔ F)) * (C F).index) :
      b+2 ≤ (slots B L T.1).card + (slice B F).card := by
    have cap (s : ℕ) (hs : p^s ∣ (C (X ⊔ F)).relindex (C F)) : s+t+e ≤ a := by
      have h : p^(s+t+e) ∣ Nat.card G := by
        rw [add_assoc,pow_add]
        apply (Nat.mul_dvd_mul hs dv).trans
        rw [← mul_assoc,mul_comm _ (Nat.card (C (X ⊔ F))),
          rel_card (centralizer_le (show F ≤ X ⊔ F from le_sup_right) : C (X ⊔ F) ≤ C F),
          card_mul_index]
      apply (Nat.pow_dvd_pow_iff_le_right hp.one_lt).mp
      rw [← cp]
      rw [← T.1.card_mul_index] at h
      exact ((hp.coprime_iff_not_dvd.mpr T.not_dvd_index).pow_left _).dvd_of_dvd_mul_right h
    have low := slice_bound hp xb cx (xb.trans bf) (co.of_dvd_left (card_dvd_of_le xb)) cap
    omega
  by_cases dv : p ∣ (C F).index
  · apply test A ab ca
    rw [central_join,inf_comm (C A)]
    exact db.trans (Nat.mul_dvd_mul (card_dvd_of_le (inf_le_inf_right _ bf)) dv)
  obtain ⟨g,sub⟩ := conjugate_inside hp T dv
  have xb : twist g A ≤ B := by
    rintro _ ⟨z,hz,rfl⟩
    exact (inferInstance : B.Normal).conj_mem z (ab hz) g
  apply test _ xb ((card_map_of_injective (MulAut.conj g).injective).trans ca)
  have dx : twist g D ≤ C (twist g A) := by
    rintro _ ⟨z,hz,rfl⟩
    apply mem_centralizer_iff.mpr
    rintro _ ⟨y,hy,rfl⟩
    simp only [← map_mul,mem_centralizer_iff.mp (dc hz) y hy]
  have df : twist g D ≤ C F := (map_mono (dl.trans lp)).trans sub
  rw [central_join]
  have eg : Nat.card (twist g D) = Nat.card D := card_map_of_injective (MulAut.conj g).injective
  exact dvd_mul_of_dvd_left (dd.trans (eg.symm.dvd.trans (card_dvd_of_le (le_inf dx df)))) _
end
end CD
