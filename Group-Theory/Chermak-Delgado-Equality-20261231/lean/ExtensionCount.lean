import MixedWitness
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {B L P J H Y : Subgroup G} {p a b t : ℕ}

def slots (B L P : Subgroup G) : Finset (Subgroup G) :=
  (pool _).filter fun U => U ≤ P ∧ ¬U ≤ B ∧ (U ≤ L ∨ ¬ IsCyclic U)

@[simp] theorem slot_mem {U : Subgroup G} :
    U ∈ slots B L P ↔ U ≤ P ∧ ¬U ≤ B ∧ (U ≤ L ∨ ¬ IsCyclic U) := by
  simp [slots,in_pool]

theorem slots_mono (jh : J ≤ H) : slots B L J ⊆ slots B L H := by
  intro U hu
  obtain ⟨uj,k⟩ := slot_mem.mp hu
  exact slot_mem.mpr ⟨uj.trans jh,k⟩

omit [Finite G] in
theorem avoid_two (jh : J < H) (out : ¬J ≤ B) :
    ∃ x ∈ H, x ∉ J ∧ x ∉ B := by
  by_contra! h
  exact out (jh.le.trans (complement_generates jh.2 h))

omit [Finite G] in
theorem two_generators (bl : B ≤ L) (yl : Y ≤ L) [IsMulCommutative Y] (out : ¬Y ≤ B)
    (gen : L ≤ B ⊔ Y) (yj : Y ≤ J) (jl : J < L)
    (nc : ¬L ≤ C (Y ⊓ B)) :
    ∃ x ∈ L, x ∉ J ∧ x ∉ B ∧ ∃ z ∈ L, z ∉ J ∧ z ∉ B ∧ zpowers z ≠ zpowers x := by
  obtain ⟨x,xl,xj,xb⟩ := avoid_two jl (fun e => out (yj.trans e))
  refine ⟨x,xl,xj,xb,?_⟩
  by_contra! same
  let A := Y ⊓ B
  let W := zpowers x
  have all (z : G) (zl : z ∈ L) (zj : z ∉ J) (zb : z ∉ B) : z ∈ W :=
    zpowers_le.mp (same z zl zj zb).le
  have aw : A ≤ W := by
    intro z hz
    exact (W.mul_mem_cancel_left (mem_zpowers x)).mp (all _ (L.mul_mem xl (yl hz.1))
      (fun e => xj ((J.mul_mem_cancel_right (yj hz.1)).mp e))
      (fun e => xb ((B.mul_mem_cancel_right hz.2).mp e)))
  have wc : W ≤ C A := W.le_centralizer.trans (centralizer_le aw)
  have yc : Y ≤ C A := Y.le_centralizer.trans (centralizer_le (show A ≤ Y from inf_le_left))
  have bj : ¬ B ≤ J := fun e => jl.2 (gen.trans (sup_le e yj))
  apply nc
  refine gen.trans (sup_le (complement_generates bj ?_) yc)
  intro u ub uj
  change ¬∀ g ∈ Y, g ∈ B at out
  push_neg at out
  obtain ⟨v,vy,vb⟩ := out
  exact ((C A).mul_mem_cancel_right (yc vy)).mp (wc (all _ (L.mul_mem (bl ub) (yl vy))
    (fun e => uj ((J.mul_mem_cancel_right (yj vy)).mp e))
    (fun e => vb ((B.mul_mem_cancel_left ub).mp e))))

theorem two_slots (jh : J < H) (hl : H ≤ L) (out : ¬J ≤ B) (nc : ¬IsCyclic H)
    (x : G) (xh : x ∈ H) (xj : x ∉ J) (xb : x ∉ B) :
    insert H (insert (zpowers x) (slots B L J)) ⊆ slots B L H ∧
      (insert H (insert (zpowers x) (slots B L J))).card = (slots B L J).card + 2 := by
  have n : H ≠ zpowers x := fun e => nc (H.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,e.symm⟩)
  have xs : zpowers x ∉ slots B L J := fun h => xj (zpowers_le.mp (slot_mem.mp h).1)
  have hs : H ∉ slots B L J := fun h => jh.2 (slot_mem.mp h).1
  refine ⟨insert_subset (slot_mem.mpr ⟨le_rfl,fun e => out (jh.le.trans e),Or.inl hl⟩)
    (insert_subset (slot_mem.mpr ⟨zpowers_le.mpr xh,fun e => xb (zpowers_le.mp e),
      Or.inl ((zpowers_le.mpr xh).trans hl)⟩) (slots_mono jh.le)),?_⟩
  rw [card_insert_of_not_mem (by simp [n,hs]),card_insert_of_not_mem xs]

theorem first_slots (hp : p.Prime) (bl : B ≤ L) (yl : Y < L) [IsMulCommutative Y]
    (out : ¬Y ≤ B) (gen : L ≤ B ⊔ Y) (cy : Nat.card Y = p^(t+1))
    (cl : Nat.card L = p^(b+1))
    (large : ∀ K : Subgroup G, Y < K → K ≤ L → ¬ IsCyclic K) :
    2*b+1 ≤ (slots B L L).card+2*t ∧
    (¬L ≤ C (Y ⊓ B) → 2*b+2 ≤ (slots B L L).card+2*t) := by
  have lt := exp_strict hp cy cl yl
  have count (i : ℕ) (lo : t+1 ≤ i) (hi : i ≤ b+1)
      (H : Subgroup G) (yh : Y ≤ H) (hl : H ≤ L) (ch : Nat.card H = p^i) :
      2*i+1 ≤ (slots B L H).card + 2*(t+1) := by
    induction i generalizing H with
    | zero => omega
    | succ i ih =>
      by_cases h : i < t+1
      · have pos := Finset.card_pos.mpr (show (slots B L H).Nonempty from
          ⟨Y,slot_mem.mpr ⟨yh,out,Or.inl yl.le⟩⟩)
        omega
      obtain ⟨J,yj,jh,cj⟩ := local_extend hp yh cy (not_lt.mp h)
        (show p^i ∣ Nat.card H by rw [ch]; exact pow_dvd_pow _ (by omega))
      have strict : J < H := lt_of_le_of_ne jh (fun e => (Nat.not_succ_le_self i)
        (sub_exp_le hp ch cj e.ge))
      have jo : ¬J ≤ B := fun e => out (yj.trans e)
      obtain ⟨x,xh,xj,xb⟩ := avoid_two strict jo
      obtain ⟨inc,sz⟩ := two_slots strict hl jo (large H (yj.trans_lt strict) hl) x xh xj xb
      have k := card_le_card inc
      have z := ih (by omega) (by omega) J yj (jh.trans hl) cj
      omega
  refine ⟨by have h := count _ (by omega) le_rfl L yl.le le_rfl cl; omega,?_⟩
  intro miss
  obtain ⟨J,yj,jl,cj⟩ := local_extend hp yl.le cy (show t+1 ≤ b by omega)
    (by rw [cl]; exact pow_dvd_pow _ (by omega))
  have strict : J < L := lt_of_le_of_ne jl (fun e => (Nat.not_succ_le_self b) (sub_exp_le hp cl cj e.ge))
  obtain ⟨x,xl,xj,xb,z,zl,zj,zb,ne⟩ := two_generators bl yl.le out gen yj strict miss
  have nc := large L yl le_rfl
  obtain ⟨inc,sz⟩ := two_slots strict (le_refl L) (fun e => out (yj.trans e)) nc x xl xj xb
  have neq : zpowers z ≠ L := fun e => nc (L.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨z,e⟩)
  have zm : zpowers z ∈ slots B L L :=
    slot_mem.mpr ⟨zpowers_le.mpr zl,fun e => zb (zpowers_le.mp e),Or.inl (zpowers_le.mpr zl)⟩
  have no : zpowers z ∉ slots B L J := fun h => zj (zpowers_le.mp (slot_mem.mp h).1)
  have gt := card_lt_card (ssubset_iff_of_subset inc |>.mpr
    ⟨zpowers z,zm,by simp [neq,ne,no]⟩)
  have z0 := count b (by omega) (by omega) J yj jl cj
  omega


theorem higher_slots (hp : p.Prime) (bl : B < L) (nc : ¬ IsCyclic L)
    (lp : L ≤ P) (cl : Nat.card L = p^(b+1)) (cp : Nat.card P = p^a) :
    (slots B L L).card + a ≤ (slots B L P).card + (b+1) := by
  induction a generalizing P with
  | zero => have := sub_exp_le hp cl cp lp; omega
  | succ a ih =>
    rcases lp.eq_or_lt with rfl|lt
    · have := sub_exp_le hp cp cl le_rfl
      omega
    have ha := exp_strict hp cl cp lt
    obtain ⟨J,lj,jp,cj⟩ := local_extend hp lp cl (show b+1 ≤ a by omega)
      (by rw [cp]; exact pow_dvd_pow _ (by omega))
    have s := ih lj cj
    have no : P ∉ slots B L J := fun h => (Nat.not_succ_le_self a)
      (sub_exp_le hp cp cj (slot_mem.mp h).1)
    have pm : P ∈ slots B L P := slot_mem.mpr ⟨le_rfl,fun e => bl.2 (lp.trans e),
      Or.inr fun _ => nc (isCyclic_of_le lp)⟩
    have gt := card_lt_card (ssubset_iff_of_subset (slots_mono jp) |>.mpr ⟨P,pm,no⟩)
    omega

/-- One cyclic subgroup and its centralizer pay for the missing slot if
    the last step produces just one new cyclic subgroup outside B. -/
theorem slot_line (hp : p.Prime) [B.Normal] (bl : B ≤ L) (nc : ¬IsCyclic L)
    (cb : Nat.card B = p^b) (cl : Nat.card L = p^(b+1))
    (lp : L ≤ P) (cp : Nat.card P = p^a) :
    ∃ (A : Subgroup G) (t e : ℕ), A ≤ B ∧ IsCyclic A ∧ Nat.card A = p^t ∧
      (∃ D : Subgroup G, D ≤ L ∧ D ≤ C A ∧ p^(t+e) ∣ Nat.card D) ∧
      p^(t+e) ∣ Nat.card ↥(B ⊓ C A) * p ∧
      b+a+2 ≤ (slots B L P).card + 2*t + e := by
  haveI := Fact.mk hp
  have lt : B < L := lt_of_le_of_ne bl fun e => (Nat.not_succ_le_self b) (sub_exp_le hp cl cb e.ge)
  let T := (cyclics L).filter fun Y => ¬ Y ≤ B
  have ne : T.Nonempty := by
    have h : ¬∀ x ∈ L, x ∈ B := lt.2
    push_neg at h
    obtain ⟨x,xl,xb⟩ := h
    exact ⟨zpowers x,mem_filter.mpr ⟨(mem_cyclics _ _).mpr
      ⟨(zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩,zpowers_le.mpr xl⟩,
      fun s => xb (zpowers_le.mp s)⟩⟩
  obtain ⟨Y,hy,largest⟩ := T.exists_max_image (fun U => Nat.card U) ne
  obtain ⟨h,out⟩ := mem_filter.mp hy
  obtain ⟨cy,yl⟩ := (mem_cyclics _ _).mp h
  have large (K : Subgroup G) (yk : Y < K) (kl : K ≤ L) (cyk : IsCyclic K) : False :=
    yk.ne (eq_of_le_of_card_ge yk.le (largest K (mem_filter.mpr
      ⟨(mem_cyclics _ _).mpr ⟨cyk,kl⟩,fun e => out (yk.le.trans e)⟩)))
  have gen : L ≤ B ⊔ Y := by
    have sub := sup_le bl yl
    obtain ⟨s,_,cs⟩ := (Nat.dvd_prime_pow hp).mp ((card_dvd_of_le sub).trans cl.dvd)
    have lb := exp_strict hp cb cs (lt_of_le_of_ne le_sup_left
      (fun e => out (le_sup_right.trans e.ge)))
    exact (eq_of_le_of_card_ge sub (by rw [cl,cs]; exact pow_le_pow_right₀ hp.one_le lb)).ge
  let A := Y ⊓ B
  have ab : A ≤ B := inf_le_right
  have ay : A ≤ Y := inf_le_left
  obtain ⟨t,_,ct⟩ := (Nat.dvd_prime_pow hp).mp ((card_dvd_of_le ab).trans cb.dvd)
  have ix : B.relindex Y = p := by
    have i := rel_card bl
    rw [cb,cl,pow_succ] at i
    rw [← relindex_sup_left,le_antisymm (sup_le bl yl) gen]
    exact Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) i
  have sy : Nat.card Y = p^(t+1) := by
    have k := rel_card ay
    rw [inf_relindex_left,ct,ix] at k
    exact k.symm.trans (pow_succ _ _).symm
  have yl' : Y < L := lt_of_le_of_ne yl (fun e => nc (e ▸ cy))
  have tl := exp_strict hp sy cl yl'
  haveI : IsMulCommutative Y := ⟨IsCyclic.commutative⟩
  obtain ⟨lo,hi⟩ := first_slots hp bl yl' out gen sy cl large
  have up := higher_slots hp lt nc lp cl cp
  by_cases cent : L ≤ C A
  · refine ⟨A,t,2,ab,isCyclic_of_le ay,ct,⟨L,le_rfl,cent,?_⟩,?_,by omega⟩
    · rw [cl]; exact pow_dvd_pow _ (by omega)
    rw [inf_eq_left.mpr (bl.trans cent),cb,← pow_succ]
    exact pow_dvd_pow _ (by omega)
  specialize hi cent
  refine ⟨A,t,1,ab,isCyclic_of_le ay,ct,
    ⟨Y,yl,Y.le_centralizer.trans (centralizer_le ay),sy.symm.dvd⟩,?_,by omega⟩
  rw [pow_succ,← ct]
  exact Nat.mul_dvd_mul (card_dvd_of_le (le_inf ab
    (ay.trans (Y.le_centralizer.trans (centralizer_le ay))))) dvd_rfl
end
end CD
