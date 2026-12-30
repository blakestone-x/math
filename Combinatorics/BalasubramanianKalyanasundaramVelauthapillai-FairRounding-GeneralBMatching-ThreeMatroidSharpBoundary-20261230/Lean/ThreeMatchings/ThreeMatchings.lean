import Mathlib.Tactic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Powerset
import Mathlib.Analysis.Convex.Hull
import Mathlib.Combinatorics.Matroid.IndepAxioms

namespace ThreeMatchings
noncomputable section
open Finset

variable {α : Type} [Fintype α] [DecidableEq α]

def fiber (A C : Finset α) : Finset (Equiv.Perm α) :=
  univ.filter (fun p => A.image p = C)

theorem mem_fiber (A C : Finset α) (p : Equiv.Perm α) :
    p ∈ fiber A C ↔ A.image p = C := by simp [fiber]

theorem move_subset (A C : Finset α) (h : A.card=C.card) :
    ∃ p : Equiv.Perm α, A.image p=C := by
  let e : (↑A : Set α) ≃ (↑C : Set α) := Fintype.equivOfCardEq (by
    change Fintype.card ↥A=Fintype.card ↥C
    rw [Fintype.card_coe,Fintype.card_coe,h])
  let f : ↑((↑A : Set α)ᶜ) ≃ ↑((↑C : Set α)ᶜ) := Fintype.equivOfCardEq (by
    rw [Fintype.card_compl_set,Fintype.card_compl_set]
    change Fintype.card α - Fintype.card ↥A = Fintype.card α - Fintype.card ↥C
    rw [Fintype.card_coe,Fintype.card_coe,h])
  let p := (Equiv.Set.sumCompl (↑A : Set α)).symm.trans
      ((Equiv.sumCongr e f).trans (Equiv.Set.sumCompl (↑C : Set α)))
  have hp (x : α) (hx : x∈A) : p x ∈ C := by
    change p x ∈ (↑C : Set α)
    unfold p
    simp only [Equiv.trans_apply,Equiv.Set.sumCompl_symm_apply_of_mem (show x∈(↑A : Set α) from hx),
      Equiv.sumCongr]
    exact (e ⟨x,hx⟩).property
  refine ⟨p,?_⟩
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
    exact hp y hy
  · rw [Finset.card_image_of_injective _ p.injective,h]

theorem fiber_card_eq (A C D : Finset α) (h : C.card=D.card) :
    (fiber A C).card=(fiber A D).card := by
  obtain ⟨q,hq⟩ := move_subset C D h
  have hq' : D.image q.symm=C := by
    rw [← hq,Finset.image_image]
    simp
  refine Finset.card_bij' (fun p _ => p.trans q) (fun p _ => p.trans q.symm) ?_ ?_ ?_ ?_
  · intro p hp
    rw [mem_fiber] at hp ⊢
    change A.image (q ∘ p)=D
    rw [← Finset.image_image,hp,hq]
  · intro p hp
    rw [mem_fiber] at hp ⊢
    change A.image (q.symm ∘ p)=C
    rw [← Finset.image_image,hp,hq']
  · intro p hp
    ext x
    simp
  · intro p hp
    ext x
    simp

theorem fiber_pos (A : Finset α) : 0<(fiber A A).card := by
  apply Finset.card_pos.mpr
  refine ⟨Equiv.refl α,?_⟩
  rw [mem_fiber]
  simp

def good (A S : Finset α) : Finset (Equiv.Perm α) :=
  univ.filter (fun p => A.image p ⊆ S)

theorem mem_good (A S : Finset α) (p : Equiv.Perm α) :
    p∈good A S ↔ A.image p⊆S := by simp [good]

theorem good_partition (A S : Finset α) :
    good A S=(S.powersetCard A.card).biUnion (fiber A) := by
  ext p
  rw [mem_good,Finset.mem_biUnion]
  constructor
  · intro h
    refine ⟨A.image p,Finset.mem_powersetCard.mpr ⟨h,Finset.card_image_of_injective _ p.injective⟩,?_⟩
    simp [mem_fiber]
  · rintro ⟨C,hC,hp⟩
    rw [(mem_fiber A C p).mp hp]
    exact (Finset.mem_powersetCard.mp hC).1

theorem fibers_disjoint (A S : Finset α) :
    (↑(S.powersetCard A.card) : Set (Finset α)).PairwiseDisjoint (fiber A) := by
  intro C hC D hD hne
  rw [Function.onFun,Finset.disjoint_left]
  intro p hpC hpD
  exact hne ((mem_fiber A C p).mp hpC |>.symm.trans ((mem_fiber A D p).mp hpD))

theorem good_card (A S : Finset α) :
    (good A S).card=S.card.choose A.card*(fiber A A).card := by
  rw [good_partition,Finset.card_biUnion (fibers_disjoint A S)]
  calc
    ∑ C ∈ S.powersetCard A.card, (fiber A C).card =
        ∑ _C ∈ S.powersetCard A.card, (fiber A A).card := by
      apply Finset.sum_congr rfl
      intro C hC
      exact fiber_card_eq A C A (Finset.mem_powersetCard.mp hC).2
    _ = _ := by simp [Finset.card_powersetCard]

theorem total_perm (A : Finset α) :
    Fintype.card (Equiv.Perm α) = (Fintype.card α).choose A.card*(fiber A A).card := by
  have h := good_card A (univ : Finset α)
  simpa [good] using h

theorem central_lower (k : ℕ) : 2^(2*k) ≤ (2*k+1)*(2*k).choose k := by
  rw [← Nat.sum_range_choose]
  calc
    ∑ i ∈ Finset.range (2*k+1), (2*k).choose i ≤
        ∑ _i ∈ Finset.range (2*k+1), (2*k).choose k := by
      apply Finset.sum_le_sum
      intro i hi
      have h := Nat.choose_le_middle i (2*k)
      rwa [show 2*k/2=k by omega] at h
    _ = _ := by simp

theorem choose_weighted (n k : ℕ) (h : k≤n) :
    n.choose k * 16^(n-k) ≤ 17^n := by
  have hsum := add_pow (1:ℕ) 16 n
  have hsingle := Finset.single_le_sum (f:=fun m => (1:ℕ)^m*16^(n-m)*n.choose m)
      (s:=Finset.range (n+1)) (fun _ _ => Nat.zero_le _) (Finset.mem_range.mpr (show k<n+1 by omega))
  simp only [Nat.cast_id,one_pow,one_mul] at hsum hsingle
  rw [← hsum] at hsingle
  simpa [mul_comm] using hsingle

theorem choose_small (m : ℕ) (hm : 0<m) :
    (51*m).choose (49*m) < 2^(14*m) := by
  rw [← Nat.choose_symm (show 49*m≤51*m by omega)]
  rw [show 51*m-49*m=2*m by omega]
  have h := choose_weighted (51*m) (2*m) (by omega)
  rw [show 51*m-2*m=49*m by omega] at h
  have hh : 17^51 < 2^14*16^49 := by norm_num
  have hp := Nat.pow_lt_pow_left hh (Nat.ne_of_gt hm)
  rw [mul_pow,← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_mul] at hp
  exact Nat.lt_of_mul_lt_mul_right (h.trans_lt hp)

theorem linear_vs_exp (m : ℕ) (hm : 0<m) : 98*m+1 < 2^(56*m) := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h0 : m=0
    · subst m
      norm_num
    · have hpos : 0<m := Nat.pos_of_ne_zero h0
      have h := ih hpos
      rw [show 56*(m+1)=56*m+56 by omega,pow_add]
      have h' : 98*(m+1)+1 ≤ 2*(98*m+1) := by omega
      have h'' : 2*(98*m+1) < 2*(2^(56*m)) := Nat.mul_lt_mul_of_pos_left h (by decide)
      have h''' : 2*(2^(56*m)) ≤ 2^(56*m)*2^56 := by
        rw [mul_comm 2]
        exact Nat.mul_le_mul_left _ (by norm_num)
      exact h'.trans_lt (h''.trans_le h''')

theorem choose_large (m : ℕ) (hm : 0<m) :
    2^(42*m) < (100*m).choose (49*m) := by
  have h := central_lower (49*m)
  rw [show 2*(49*m)=98*m by omega] at h
  have hb := Nat.choose_le_choose (49*m) (show 98*m≤100*m by omega)
  have hc : 2^(98*m) ≤ (98*m+1)*(100*m).choose (49*m) :=
    h.trans (Nat.mul_le_mul_left _ hb)
  have hd : 2^(42*m)*(98*m+1) < 2^(98*m) := by
    have he := Nat.mul_lt_mul_of_pos_left (linear_vs_exp m hm) (pow_pos (by decide : 0<(2:ℕ)) (42*m))
    rw [← pow_add] at he
    rwa [show 42*m+56*m=98*m by omega] at he
  apply Nat.lt_of_mul_lt_mul_right
  rw [mul_comm ((100*m).choose (49*m))]
  exact hd.trans_le hc

theorem key_choose_gap (m : ℕ) (hm : 0<m) :
    ((100*m-49*m).choose (49*m))^3 < (100*m).choose (49*m) := by
  rw [show 100*m-49*m=51*m by omega]
  have h := Nat.pow_lt_pow_left (choose_small m hm) (by decide : 3≠0)
  rw [← Nat.pow_mul,show 14*m*3=42*m by omega] at h
  exact h.trans (choose_large m hm)

theorem diag_fiber_uniform (A C : Finset α) (h : A.card=C.card) :
    (fiber A A).card=(fiber C C).card := by
  have h1 := total_perm A
  have h2 := total_perm C
  rw [h] at h1
  exact Nat.mul_left_cancel (Nat.choose_pos (by simpa using Finset.card_le_univ C)) (h1.symm.trans h2)

abbrev Triple (α : Type) := Equiv.Perm α × Equiv.Perm α × Equiv.Perm α

def rectBad (A B : Finset α) : Finset (Triple α) :=
  (good A Bᶜ) ×ˢ ((good A Bᶜ) ×ˢ (good A Bᶜ))

theorem mem_rectBad (A B : Finset α) (p : Triple α) :
    p∈rectBad A B ↔ A.image p.1 ⊆ Bᶜ ∧ A.image p.2.1 ⊆ Bᶜ ∧ A.image p.2.2 ⊆ Bᶜ := by
  simp [rectBad,mem_good]

theorem card_rectBad (A B : Finset α) :
    (rectBad A B).card=((Fintype.card α-B.card).choose A.card*(fiber A A).card)^3 := by
  rw [rectBad,Finset.card_product,Finset.card_product,good_card,Finset.card_compl]
  ring

def allPairs (a : ℕ) : Finset (Finset α × Finset α) :=
  (univ : Finset α).powersetCard a ×ˢ (univ : Finset α).powersetCard a

omit [DecidableEq α] in
theorem mem_allPairs (a : ℕ) (A B : Finset α) :
    (A,B) ∈ allPairs a ↔ A.card=a ∧ B.card=a := by
  simp [allPairs,Finset.mem_powersetCard]

omit [DecidableEq α] in
theorem card_allPairs (a : ℕ) :
    (allPairs (α:=α) a).card=((Fintype.card α).choose a)^2 := by
  simp [allPairs,Finset.card_powersetCard,pow_two]

def allBad (a : ℕ) : Finset (Triple α) :=
  (allPairs (α:=α) a).biUnion (fun AB => rectBad AB.1 AB.2)

theorem mem_allBad (a : ℕ) (p : Triple α) :
    p∈allBad a ↔ ∃ A B : Finset α, A.card=a ∧ B.card=a ∧ p∈rectBad A B := by
  rw [allBad,Finset.mem_biUnion]
  constructor
  · rintro ⟨⟨A,B⟩,hAB,hp⟩
    obtain ⟨hA,hB⟩ := (mem_allPairs a A B).mp hAB
    exact ⟨A,B,hA,hB,hp⟩
  · rintro ⟨A,B,hA,hB,hp⟩
    exact ⟨(A,B),(mem_allPairs a A B).mpr ⟨hA,hB⟩,hp⟩

theorem allBad_card_bound (a : ℕ) (A0 : Finset α) (hA0 : A0.card=a) :
    (allBad (α:=α) a).card ≤
      ((Fintype.card α).choose a)^2 *
        (((Fintype.card α-a).choose a)*(fiber A0 A0).card)^3 := by
  unfold allBad
  calc
    _ ≤ ∑ AB ∈ allPairs (α:=α) a, (rectBad AB.1 AB.2).card := Finset.card_biUnion_le
    _ =
        ∑ _AB ∈ allPairs (α:=α) a,
          (((Fintype.card α-a).choose a)*(fiber A0 A0).card)^3 := by
      apply Finset.sum_congr rfl
      rintro ⟨A,B⟩ hAB
      obtain ⟨hA,hB⟩ := (mem_allPairs a A B).mp hAB
      rw [card_rectBad,diag_fiber_uniform A A0 (hA.trans hA0.symm),hA,hB]
    _ = _ := by simp [card_allPairs]

theorem exists_no_rectangle (a : ℕ) (ha : a≤Fintype.card α)
    (hgap : (((Fintype.card α-a).choose a)^3)<(Fintype.card α).choose a) :
    ∃ p : Triple α, ∀ A B : Finset α, A.card=a → B.card=a →
      ¬(A.image p.1⊆Bᶜ ∧ A.image p.2.1⊆Bᶜ ∧ A.image p.2.2⊆Bᶜ) := by
  obtain ⟨A0,_,hA0⟩ := Finset.exists_subset_card_eq (s:=(univ : Finset α)) (by simpa using ha)
  let C := (Fintype.card α).choose a
  let D := (Fintype.card α-a).choose a
  let K := (fiber A0 A0).card
  have hC : C>0 := Nat.choose_pos ha
  have hK : K>0 := fiber_pos A0
  have hb : (allBad (α:=α) a).card≤C^2*(D*K)^3 := allBad_card_bound a A0 hA0
  have ht : Fintype.card (Triple α)=(C*K)^3 := by
    have h := total_perm A0
    rw [hA0] at h
    change Fintype.card (Equiv.Perm α)=C*K at h
    simp [Fintype.card_prod,h]
    ring
  have hstrict : C^2*(D*K)^3 < (C*K)^3 := by
    have h := Nat.mul_lt_mul_of_pos_left hgap (show 0<C^2*K^3 by positivity)
    change C^2*K^3*D^3 < C^2*K^3*C at h
    convert h using 1 <;> ring
  have hproper : (allBad (α:=α) a).card < (univ : Finset (Triple α)).card := by
    rw [Finset.card_univ,ht]
    exact hb.trans_lt hstrict
  by_contra! hh
  have hall : (univ : Finset (Triple α)) ⊆ allBad a := by
    intro p hp
    obtain ⟨A,B,hA,hB,hp⟩ := hh p
    exact (mem_allBad a p).mpr ⟨A,B,hA,hB,(mem_rectBad A B p).mpr hp⟩
  exact (not_le_of_gt hproper) (Finset.card_le_card hall)

abbrev Ground (α : Type) := α ⊕ α

def blockIndex (p : Equiv.Perm α) : Ground α → α :=
  Sum.elim id p.symm

def Indep (p : Equiv.Perm α) (S : Finset (Ground α)) : Prop :=
  Set.InjOn (blockIndex p) (↑S : Set (Ground α))

/-- Actual blocks of the capacity-one partition matroid. -/
def block (p : Equiv.Perm α) (i : α) : Finset (Ground α) :=
  {Sum.inl i,Sum.inr (p i)}

omit [Fintype α] in
theorem blockIndex_mem (p : Equiv.Perm α) (i : α) (u : Ground α) :
    u∈block p i ↔ blockIndex p u=i := by
  cases u <;> simp [block,blockIndex,Equiv.symm_apply_eq]

omit [Fintype α] in
theorem block_card_two (p : Equiv.Perm α) (i : α) : (block p i).card=2 := by
  simp [block]

omit [Fintype α] in
theorem unique_block (p : Equiv.Perm α) (u : Ground α) :
    ∃! i, u∈block p i := by
  refine ⟨blockIndex p u,(blockIndex_mem p _ u).mpr rfl,?_⟩
  intro i hi
  exact ((blockIndex_mem p i u).mp hi).symm

omit [Fintype α] in
theorem indep_iff_capacity (p : Equiv.Perm α) (S : Finset (Ground α)) :
    Indep p S ↔ ∀ i : α, (S∩block p i).card≤1 := by
  constructor
  · intro h i
    apply Finset.card_le_one.mpr
    intro u hu v hv
    have hu' := Finset.mem_inter.mp hu
    have hv' := Finset.mem_inter.mp hv
    exact h hu'.1 hv'.1 (((blockIndex_mem p i u).mp hu'.2).trans ((blockIndex_mem p i v).mp hv'.2).symm)
  · intro h u hu v hv heq
    apply Finset.card_le_one.mp (h (blockIndex p u))
    · exact Finset.mem_inter.mpr ⟨hu,(blockIndex_mem p _ _).mpr rfl⟩
    · exact Finset.mem_inter.mpr ⟨hv,(blockIndex_mem p _ _).mpr heq.symm⟩

omit [Fintype α] [DecidableEq α] in
theorem indep_empty (p : Equiv.Perm α) : Indep p ∅ := by
  simp [Indep]

omit [Fintype α] [DecidableEq α] in
theorem indep_subset (p : Equiv.Perm α) {S T : Finset (Ground α)}
    (hT : Indep p T) (hs : S⊆T) : Indep p S :=
  fun _ hu _ hv heq => hT (hs hu) (hs hv) heq

omit [Fintype α] in
theorem indep_augmentation (p : Equiv.Perm α) (S T : Finset (Ground α))
    (hS : Indep p S) (hT : Indep p T) (hcard : S.card<T.card) :
    ∃ u ∈ T, u∉S ∧ Indep p (insert u S) := by
  have hcard' : (S.image (blockIndex p)).card < (T.image (blockIndex p)).card := by
    rw [Finset.card_image_of_injOn hS,Finset.card_image_of_injOn hT]
    exact hcard
  have hnot : ¬T.image (blockIndex p)⊆S.image (blockIndex p) :=
    fun h => (not_le_of_gt hcard') (Finset.card_le_card h)
  obtain ⟨i,hiT,hiS⟩ := Finset.not_subset.mp hnot
  obtain ⟨u,hu,heu⟩ := Finset.mem_image.mp hiT
  have hnu : u∉S := by
    intro h
    exact hiS (Finset.mem_image.mpr ⟨u,h,heu⟩)
  refine ⟨u,hu,hnu,?_⟩
  intro x hx y hy hxy
  have hx' := Finset.mem_insert.mp hx
  have hy' := Finset.mem_insert.mp hy
  rcases hx' with rfl|hx'
  · rcases hy' with rfl|hy'
    · rfl
    · exfalso
      exact hiS (Finset.mem_image.mpr ⟨y,hy',hxy.symm.trans heu⟩)
  · rcases hy' with rfl|hy'
    · exfalso
      exact hiS (Finset.mem_image.mpr ⟨x,hx',hxy.trans heu⟩)
    · exact hS hx' hy' hxy

def left (S : Finset (Ground α)) : Finset α :=
  univ.filter (fun u => Sum.inl u∈S)

def right (S : Finset (Ground α)) : Finset α :=
  univ.filter (fun u => Sum.inr u∈S)

theorem mem_left (S : Finset (Ground α)) (u : α) : u∈left S ↔ Sum.inl u∈S := by
  simp [left]

theorem mem_right (S : Finset (Ground α)) (u : α) : u∈right S ↔ Sum.inr u∈S := by
  simp [right]

theorem independent_iff_no_cross (p : Equiv.Perm α) (S : Finset (Ground α)) :
    Indep p S ↔ (left S).image p ⊆ (right S)ᶜ := by
  rw [Finset.image_subset_iff]
  constructor
  · intro h u hu
    apply Finset.mem_compl.mpr
    intro hv
    have hh : (Sum.inl u : Ground α)=Sum.inr (p u) :=
      h ((mem_left S u).mp hu) ((mem_right S (p u)).mp hv) (by simp [blockIndex])
    contradiction
  · intro h x hx y hy heq
    cases x with
    | inl u =>
      cases y with
      | inl v => simpa [blockIndex] using heq
      | inr v =>
        have hh : p u=v := by simpa [blockIndex, Equiv.eq_symm_apply] using heq
        exfalso
        have hnv := Finset.mem_compl.mp (h u ((mem_left S u).mpr hx))
        exact hnv (hh ▸ (mem_right S v).mpr hy)
    | inr u =>
      cases y with
      | inl v =>
        have hh : p v=u := by simpa [blockIndex, Equiv.eq_symm_apply] using heq.symm
        exfalso
        have hnv := Finset.mem_compl.mp (h v ((mem_left S v).mpr hy))
        exact hnv (hh ▸ (mem_right S u).mpr hx)
      | inr v => simpa [blockIndex] using heq

def Common (p : Triple α) (S : Finset (Ground α)) : Prop :=
  Indep p.1 S ∧ Indep p.2.1 S ∧ Indep p.2.2 S

theorem common_iff (p : Triple α) (S : Finset (Ground α)) :
    Common p S ↔ p∈rectBad (left S) (right S) := by
  simp [Common,independent_iff_no_cross,mem_rectBad]

theorem no_large_common (a : ℕ) (p : Triple α)
    (hp : ∀ A B : Finset α, A.card=a → B.card=a → p∉rectBad A B)
    (S : Finset (Ground α)) (hs : Common p S) :
    (left S).card<a ∨ (right S).card<a := by
  by_contra! h
  obtain ⟨A,hA,hAc⟩ := Finset.exists_subset_card_eq h.1
  obtain ⟨B,hB,hBc⟩ := Finset.exists_subset_card_eq h.2
  have hcross := (mem_rectBad (left S) (right S) p).mp ((common_iff p S).mp hs)
  apply hp A B hAc hBc
  rw [mem_rectBad]
  exact ⟨(Finset.image_subset_image hA).trans (hcross.1.trans (Finset.compl_subset_compl.mpr hB)),
    (Finset.image_subset_image hA).trans (hcross.2.1.trans (Finset.compl_subset_compl.mpr hB)),
    (Finset.image_subset_image hA).trans (hcross.2.2.trans (Finset.compl_subset_compl.mpr hB))⟩

/-- An actual Mathlib Matroid, constructed from the verified finite
independence and augmentation axioms of the capacity-one blocks. -/
def matchingMatroid (p : Equiv.Perm α) : Matroid (Ground α) :=
  (IndepMatroid.ofFinset Set.univ (Indep p) (indep_empty p)
    (fun _ _ h hsub => indep_subset p h hsub)
    (fun I J hI hJ hcard => indep_augmentation p I J hI hJ hcard)
    (fun _ _ => Set.subset_univ _)).matroid

omit [Fintype α] in
theorem matchingMatroid_ground (p : Equiv.Perm α) :
    (matchingMatroid p).E = Set.univ := rfl

omit [Fintype α] in
theorem matchingMatroid_indep (p : Equiv.Perm α) (S : Finset (Ground α)) :
    (matchingMatroid p).Indep S ↔ Indep p S := by
  unfold matchingMatroid
  rw [IndepMatroid.matroid_indep_iff,IndepMatroid.ofFinset_indep]

omit [Fintype α] in
theorem matchingMatroid_capacity (p : Equiv.Perm α) (S : Finset (Ground α)) :
    (matchingMatroid p).Indep S ↔ ∀ i : α, (S∩block p i).card≤1 :=
  (matchingMatroid_indep p S).trans (indep_iff_capacity p S)

omit [Fintype α] in
theorem actual_common_iff (p : Triple α) (S : Finset (Ground α)) :
    Common p S ↔ (matchingMatroid p.1).Indep S ∧
      (matchingMatroid p.2.1).Indep S ∧ (matchingMatroid p.2.2).Indep S := by
  simp [Common,matchingMatroid_indep]

def leftSide : Finset (Ground α) := univ.image Sum.inl
def rightSide : Finset (Ground α) := univ.image Sum.inr

theorem leftSide_common (p : Triple α) : Common p (leftSide (α:=α)) := by
  rw [common_iff,mem_rectBad]
  have h : right (leftSide (α:=α))=∅ := by
    ext u
    simp [right,leftSide]
  simp [h]

theorem rightSide_common (p : Triple α) : Common p (rightSide (α:=α)) := by
  rw [common_iff,mem_rectBad]
  have h : left (rightSide (α:=α))=∅ := by
    ext u
    simp [left,rightSide]
  simp [h]

def indicator (S : Finset (Ground α)) : Ground α → ℝ :=
  fun x => if x∈S then 1 else 0

def halfVector : Ground α → ℝ := fun _ => 1/2

def trueHull (p : Triple α) : Set (Ground α → ℝ) :=
  convexHull ℝ {x | ∃ S : Finset (Ground α), Common p S ∧ x=indicator S}

theorem side_average :
    (1/2:ℝ) • indicator (leftSide (α:=α)) +
      (1/2:ℝ) • indicator (rightSide (α:=α)) = halfVector (α:=α) := by
  funext x
  cases x <;> simp [indicator,leftSide,rightSide,halfVector]

theorem half_in_trueHull (p : Triple α) : halfVector (α:=α)∈trueHull p := by
  have hL : indicator (leftSide (α:=α))∈trueHull p :=
    subset_convexHull ℝ _ ⟨leftSide,leftSide_common p,rfl⟩
  have hR : indicator (rightSide (α:=α))∈trueHull p :=
    subset_convexHull ℝ _ ⟨rightSide,rightSide_common p,rfl⟩
  have hc : Convex ℝ (trueHull p) := convex_convexHull ℝ _
  rw [← side_average]
  exact hc hL hR (by norm_num) (by norm_num) (by norm_num)

def leftWeight (x : Ground α → ℝ) : ℝ := ∑ u : α, x (Sum.inl u)
def rightWeight (x : Ground α → ℝ) : ℝ := ∑ u : α, x (Sum.inr u)

omit [DecidableEq α] in
theorem leftWeight_half : leftWeight (halfVector (α:=α)) = (Fintype.card α : ℝ)/2 := by
  simp [leftWeight,halfVector,nsmul_eq_mul,div_eq_mul_inv]

omit [DecidableEq α] in
theorem rightWeight_half : rightWeight (halfVector (α:=α)) = (Fintype.card α : ℝ)/2 := by
  simp [rightWeight,halfVector,nsmul_eq_mul,div_eq_mul_inv]

theorem leftWeight_indicator (S : Finset (Ground α)) :
    leftWeight (indicator S) = ((left S).card : ℝ) := by
  rw [leftWeight,left,Finset.card_filter]
  push_cast
  simp [indicator]

theorem rightWeight_indicator (S : Finset (Ground α)) :
    rightWeight (indicator S) = ((right S).card : ℝ) := by
  rw [rightWeight,right,Finset.card_filter]
  push_cast
  simp [indicator]

/-- All positive multiples of 100, genuine two-color common independence
hull of three capacity-one partition matroids; every feasible integral
set has a strictly linear loss in one color. -/
theorem three_partition_true_hull_linear_gap (m : ℕ) (hm : 0<m) :
    ∃ p : Triple (Fin (100*m)),
      halfVector (α:=Fin (100*m))∈trueHull p ∧
      (∀ S : Finset (Ground (Fin (100*m))),
        (matchingMatroid p.1).Indep S → (matchingMatroid p.2.1).Indep S →
        (matchingMatroid p.2.2).Indep S →
          (m:ℝ) < leftWeight (halfVector (α:=Fin (100*m)))-leftWeight (indicator S) ∨
          (m:ℝ) < rightWeight (halfVector (α:=Fin (100*m)))-rightWeight (indicator S)) := by
  have ha : 49*m≤Fintype.card (Fin (100*m)) := by simp; omega
  have hgap : ((Fintype.card (Fin (100*m))-49*m).choose (49*m))^3<
      (Fintype.card (Fin (100*m))).choose (49*m) := by
    simpa using key_choose_gap m hm
  obtain ⟨p,hp⟩ := exists_no_rectangle (α:=Fin (100*m)) (49*m) ha hgap
  refine ⟨p,half_in_trueHull p,?_⟩
  intro S h1 h2 h3
  have hs : Common p S := (actual_common_iff p S).mpr ⟨h1,h2,h3⟩
  have h : (left S).card<49*m ∨ (right S).card<49*m :=
    no_large_common (49*m) p (fun A B hA hB hh => hp A B hA hB ((mem_rectBad A B p).mp hh)) S hs
  rw [leftWeight_half,rightWeight_half,leftWeight_indicator,rightWeight_indicator]
  simp only [Fintype.card_fin,Nat.cast_mul,Nat.cast_ofNat]
  rcases h with h|h
  · left
    have h' : ((left S).card:ℝ)<49*(m:ℝ) := by exact_mod_cast h
    linarith
  · right
    have h' : ((right S).card:ℝ)<49*(m:ℝ) := by exact_mod_cast h
    linarith

def actualHull (p : Triple α) : Set (Ground α → ℝ) :=
  convexHull ℝ {x | ∃ S : Finset (Ground α),
    ((matchingMatroid p.1).Indep S ∧ (matchingMatroid p.2.1).Indep S ∧
     (matchingMatroid p.2.2).Indep S) ∧ x=indicator S}

omit [Fintype α] in
theorem actualHull_eq_trueHull (p : Triple α) :
    actualHull p=trueHull p := by
  unfold actualHull trueHull
  congr 1
  ext x
  simp only [Set.mem_setOf_eq,actual_common_iff]

theorem partition_true_hull_gap_exact_ground_fraction (m : ℕ) (hm : 0<m) :
    ∃ p : Triple (Fin (100*m)),
      halfVector (α:=Fin (100*m))∈actualHull p ∧
      (∀ S : Finset (Ground (Fin (100*m))),
        (matchingMatroid p.1).Indep S → (matchingMatroid p.2.1).Indep S →
        (matchingMatroid p.2.2).Indep S →
          (Fintype.card (Ground (Fin (100*m))) : ℝ)/200 <
            leftWeight (halfVector (α:=Fin (100*m)))-leftWeight (indicator S) ∨
          (Fintype.card (Ground (Fin (100*m))) : ℝ)/200 <
            rightWeight (halfVector (α:=Fin (100*m)))-rightWeight (indicator S)) := by
  obtain ⟨p,hp,h⟩ := three_partition_true_hull_linear_gap m hm
  refine ⟨p,(actualHull_eq_trueHull p).symm ▸ hp,?_⟩
  intro S h1 h2 h3
  have he : (Fintype.card (Ground (Fin (100*m))) : ℝ)/200 = (m:ℝ) := by
    simp [Ground,Fintype.card_sum]
    ring
  rw [he]
  exact h S h1 h2 h3

/-- Exact source-level result including partition capacities, entire
ground sets, the explicit two-set convex decomposition, and color loss. -/
theorem full_three_partition_counterexample (m : ℕ) (hm : 0<m) :
    ∃ p : Triple (Fin (100*m)),
      (matchingMatroid p.1).E=Set.univ ∧ (matchingMatroid p.2.1).E=Set.univ ∧
      (matchingMatroid p.2.2).E=Set.univ ∧
      (∀ q : Equiv.Perm (Fin (100*m)), ∀ S : Finset (Ground (Fin (100*m))),
        (matchingMatroid q).Indep S ↔ ∀ i, (S∩block q i).card≤1) ∧
      (1/2:ℝ) • indicator (leftSide (α:=Fin (100*m))) +
        (1/2:ℝ) • indicator (rightSide (α:=Fin (100*m)))=halfVector ∧
      halfVector (α:=Fin (100*m))∈actualHull p ∧
      (∀ S : Finset (Ground (Fin (100*m))),
        (matchingMatroid p.1).Indep S → (matchingMatroid p.2.1).Indep S →
        (matchingMatroid p.2.2).Indep S →
          (Fintype.card (Ground (Fin (100*m))) : ℝ)/200 <
            leftWeight (halfVector (α:=Fin (100*m)))-leftWeight (indicator S) ∨
          (Fintype.card (Ground (Fin (100*m))) : ℝ)/200 <
            rightWeight (halfVector (α:=Fin (100*m)))-rightWeight (indicator S)) := by
  obtain ⟨p,hp,h⟩ := partition_true_hull_gap_exact_ground_fraction m hm
  exact ⟨p,matchingMatroid_ground _,matchingMatroid_ground _,matchingMatroid_ground _,
    matchingMatroid_capacity,side_average,hp,h⟩

end
end ThreeMatchings






#print axioms ThreeMatchings.mem_fiber
#print axioms ThreeMatchings.move_subset
#print axioms ThreeMatchings.fiber_card_eq
#print axioms ThreeMatchings.fiber_pos
#print axioms ThreeMatchings.mem_good
#print axioms ThreeMatchings.good_partition
#print axioms ThreeMatchings.fibers_disjoint
#print axioms ThreeMatchings.good_card
#print axioms ThreeMatchings.total_perm
#print axioms ThreeMatchings.central_lower
#print axioms ThreeMatchings.choose_weighted
#print axioms ThreeMatchings.choose_small
#print axioms ThreeMatchings.linear_vs_exp
#print axioms ThreeMatchings.choose_large
#print axioms ThreeMatchings.key_choose_gap
#print axioms ThreeMatchings.diag_fiber_uniform
#print axioms ThreeMatchings.mem_rectBad
#print axioms ThreeMatchings.card_rectBad
#print axioms ThreeMatchings.mem_allPairs
#print axioms ThreeMatchings.card_allPairs
#print axioms ThreeMatchings.mem_allBad
#print axioms ThreeMatchings.allBad_card_bound
#print axioms ThreeMatchings.exists_no_rectangle
#print axioms ThreeMatchings.blockIndex_mem
#print axioms ThreeMatchings.block_card_two
#print axioms ThreeMatchings.unique_block
#print axioms ThreeMatchings.indep_iff_capacity
#print axioms ThreeMatchings.indep_empty
#print axioms ThreeMatchings.indep_subset
#print axioms ThreeMatchings.indep_augmentation
#print axioms ThreeMatchings.mem_left
#print axioms ThreeMatchings.mem_right
#print axioms ThreeMatchings.independent_iff_no_cross
#print axioms ThreeMatchings.common_iff
#print axioms ThreeMatchings.no_large_common
#print axioms ThreeMatchings.matchingMatroid_ground
#print axioms ThreeMatchings.matchingMatroid_indep
#print axioms ThreeMatchings.matchingMatroid_capacity
#print axioms ThreeMatchings.actual_common_iff
#print axioms ThreeMatchings.leftSide_common
#print axioms ThreeMatchings.rightSide_common
#print axioms ThreeMatchings.side_average
#print axioms ThreeMatchings.half_in_trueHull
#print axioms ThreeMatchings.leftWeight_half
#print axioms ThreeMatchings.rightWeight_half
#print axioms ThreeMatchings.leftWeight_indicator
#print axioms ThreeMatchings.rightWeight_indicator
#print axioms ThreeMatchings.three_partition_true_hull_linear_gap
#print axioms ThreeMatchings.actualHull_eq_trueHull
#print axioms ThreeMatchings.partition_true_hull_gap_exact_ground_fraction
#print axioms ThreeMatchings.full_three_partition_counterexample
