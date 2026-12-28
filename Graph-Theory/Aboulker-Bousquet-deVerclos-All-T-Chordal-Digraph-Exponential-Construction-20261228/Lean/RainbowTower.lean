import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic

namespace RainbowTower
open Finset
noncomputable section

def Legal {V C : Type} (A : V → V → Prop) (c : V → C) : Prop :=
  ∀ (m : ℕ) (w : Fin (m+1) → V) (a : C),
    (∀ i, A (w i) (w (i+1))) → (∀ i, c (w i) = a) → False

theorem legal_pull {V W C : Type} {A : V → V → Prop} {B : W → W → Prop}
    {c : W → C} (h : Legal B c) (f : V → W)
    (hf : ∀ x y, A x y → B (f x) (f y)) : Legal A (c ∘ f) := by
  intro m w a hw hc
  exact h m (f ∘ w) a (fun i => hf _ _ (hw i)) hc

def Oriented {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y, A x y → ¬ A y x

def Copies (r n : ℕ) := ↥((univ : Finset (Fin r)).powersetCard n)

instance (r n : ℕ) : Fintype (Copies r n) := by
  unfold Copies
  infer_instance

theorem copies_card (r n : ℕ) : Fintype.card (Copies r n) = r.choose n := by
  unfold Copies
  rw [Fintype.card_coe, card_powersetCard]
  simp

theorem copy_card {r n : ℕ} (S : Copies r n) : S.val.card = n :=
  (mem_powersetCard.mp S.property).2

def copyEquiv {r n : ℕ} (S : Copies r n) : Fin n ≃ ↥S.val :=
  (Fintype.equivFinOfCardEq (by rw [Fintype.card_coe, copy_card S])).symm

abbrev Base (r n : ℕ) := Copies r n × Fin n

def label {r n : ℕ} (x : Base r n) : Fin r :=
  (copyEquiv x.1 x.2).val

def baseArc {r n : ℕ} (D : Fin n → Fin n → Prop) (x y : Base r n) : Prop :=
  x.1 = y.1 ∧ D x.2 y.2

theorem base_card (r n : ℕ) : Fintype.card (Base r n) = n * r.choose n := by
  rw [Fintype.card_prod, copies_card]
  simp [Nat.mul_comm]

theorem label_mem {r n : ℕ} (x : Base r n) : label x ∈ x.1.val :=
  (copyEquiv x.1 x.2).property

theorem label_inj_same_copy {r n : ℕ} (S : Copies r n) (i j : Fin n)
    (h : label (S,i) = label (S,j)) : i = j :=
  (copyEquiv S).injective (Subtype.ext h)

theorem base_label_independent {r n : ℕ} {D : Fin n → Fin n → Prop}
    (hD : Oriented D) {x y : Base r n} (h : label x = label y) :
    ¬ baseArc D x y := by
  rcases x with ⟨S,i⟩
  rcases y with ⟨T,j⟩
  intro ha
  rcases ha with ⟨rfl,hij⟩
  have he := label_inj_same_copy S i j h
  subst j
  exact hD i i hij hij

theorem base_oriented {r n : ℕ} {D : Fin n → Fin n → Prop}
    (hD : Oriented D) : Oriented (@baseArc r n D) := by
  intro x y hxy hyx
  exact hD _ _ hxy.2 hyx.2

theorem missing_fiber {n k r : ℕ} (hn : 0<n) (hr : k*(n-1)<r)
    (f : Fin r → Fin k) :
    ∃ a : Fin k, ∃ S : Copies r n, ∀ j ∈ S.val, f j = a := by
  classical
  by_contra! h
  have hf : ∀ a : Fin k, ((univ : Finset (Fin r)).filter (fun j => f j = a)).card ≤ n-1 := by
    intro a
    by_contra! hab
    have hle : n ≤ ((univ : Finset (Fin r)).filter (fun j => f j = a)).card := by omega
    rcases exists_subset_card_eq hle with ⟨S,hsub,hcard⟩
    let T : Copies r n := ⟨S, mem_powersetCard.mpr ⟨subset_univ _, hcard⟩⟩
    obtain ⟨j,hj,hnej⟩ := h a T
    exact hnej (mem_filter.mp (hsub hj)).2
  have hb := card_le_mul_card_image_of_maps_to
    (f := f) (s := univ) (t := univ) (fun _ _ => mem_univ _) (n-1) (fun b _ => hf b)
  simp at hb
  rw [Nat.mul_comm] at hb
  omega

def Misses {V C L : Type} (lab : V → L) (c : V → C) (j : L) : Prop :=
  ∃ a : C, ∀ x, lab x = j → c x ≠ a

theorem disjoint_rainbow {n k r : ℕ} (hn : 0<n) (hr : k*(n-1)<r)
    (D : Fin n → Fin n → Prop)
    (hall : ∀ c : Fin n → Fin k, Legal D c → Function.Surjective c)
    (c : Base r n → Fin k) (hc : Legal (baseArc D) c) :
    ∃ j : Fin r, ∀ a : Fin k, ∃ x, label x = j ∧ c x = a := by
  classical
  by_contra! h
  choose f hf using h
  obtain ⟨a,S,hS⟩ := missing_fiber hn hr f
  let e : Fin n → Base r n := fun i => (S,i)
  have he : Legal D (c ∘ e) := legal_pull hc e (by intro x y hxy; exact ⟨rfl,hxy⟩)
  obtain ⟨i,hi⟩ := hall (c ∘ e) he a
  have hmem : label (e i) ∈ S.val := label_mem _
  exact (hf (label (e i)) (e i) rfl) (hi.trans (hS _ hmem).symm)

def cyclicJoin {V : Type} {r : ℕ} (t : ℕ) (A : V → V → Prop)
    (lab : V → Fin r) (j : Fin r) (x y : Fin (t+3) × V) : Prop :=
  (x.1 = y.1 ∧ A x.2 y.2) ∨
  (y.1 = x.1+1 ∧ lab x.2 = j ∧ lab y.2 = j)

theorem fin_succ_ne {t : ℕ} (i : Fin (t+3)) : i+1 ≠ i := by
  intro h
  have hv := congrArg Fin.val h
  simp [Fin.val_add] at hv
  have hi := i.isLt
  by_cases hb : i.val+1 < t+3
  · rw [Nat.mod_eq_of_lt hb] at hv
    omega
  · have hle : t + 3 ≤ i.val + 1 := by omega
    have hsmall : i.val + 1 - (t + 3) < t + 3 := by omega
    rw [Nat.mod_eq_sub_mod hle, Nat.mod_eq_of_lt hsmall] at hv
    omega

theorem fin_succ_not_reciprocal {t : ℕ} (i : Fin (t+3)) :
    (i+1)+1 ≠ i := by
  intro h
  have hv := congrArg Fin.val h
  simp [Fin.val_add] at hv
  have hi := i.isLt
  by_cases hb : i.val+1+1 < t+3
  · rw [Nat.mod_eq_of_lt hb] at hv
    omega
  · have hle : t + 3 ≤ i.val + 1 + 1 := by omega
    have hsmall : i.val + 1 + 1 - (t + 3) < t + 3 := by omega
    rw [Nat.mod_eq_sub_mod hle, Nat.mod_eq_of_lt hsmall] at hv
    omega

theorem cyclicJoin_oriented {V : Type} {r t : ℕ} {A : V → V → Prop}
    (hA : Oriented A) (lab : V → Fin r) (j : Fin r) :
    Oriented (cyclicJoin t A lab j) := by
  intro x y hxy hyx
  rcases hxy with ⟨hxy,hAxy⟩ | ⟨hxy,_,_⟩ <;>
    rcases hyx with ⟨hyx,hAyx⟩ | ⟨hyx,_,_⟩
  · exact hA _ _ hAxy hAyx
  · exact fin_succ_ne _ (hyx.symm.trans hxy)
  · exact fin_succ_ne _ (hxy.symm.trans hyx)
  · exact fin_succ_not_reciprocal x.1 (by rw [← hxy, ← hyx])

theorem join_part_legal {V C : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {j : Fin r} {c : Fin (t+3) × V → C}
    (hc : Legal (cyclicJoin t A lab j) c) (a : Fin (t+3)) :
    Legal A (fun x => c (a,x)) :=
  legal_pull hc (fun x => (a,x)) (by intro x y h; exact Or.inl ⟨rfl,h⟩)

theorem join_missing_part {V C : Type} [Nonempty C] {r t : ℕ}
    {A : V → V → Prop} {lab : V → Fin r} {j : Fin r}
    {c : Fin (t+3) × V → C}
    (hc : Legal (cyclicJoin t A lab j) c) :
    ∃ a : Fin (t+3), Misses lab (fun x => c (a,x)) j := by
  classical
  by_contra! h
  let b : C := Classical.choice inferInstance
  have hh : ∀ a : Fin (t+3), ∃ x, lab x = j ∧ c (a,x) = b := by
    intro a
    have ha := h a
    unfold Misses at ha
    push Not at ha
    exact ha b
  choose w hw using hh
  exact hc (t+2) (fun a => (a,w a)) b
    (fun i => Or.inr ⟨rfl,(hw i).1,(hw (i+1)).1⟩)
    (fun i => (hw i).2)

theorem join_future_independent {V : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {j s : Fin r} (hjs : j ≠ s)
    (h : ∀ x y, lab x = s → lab y = s → ¬ A x y) :
    ∀ x y, lab x.2 = s → lab y.2 = s → ¬ cyclicJoin t A lab j x y := by
  intro x y hx hy ha
  rcases ha with ⟨_,ha⟩ | ⟨_,ha,_⟩
  · exact h x.2 y.2 hx hy ha
  · exact hjs (ha.symm.trans hx)

def Stage {r n k : ℕ} (D : Fin n → Fin n → Prop)
    (j : ℕ) (V : Type) (A : V → V → Prop) (lab : V → Fin r) : Prop :=
  Oriented A ∧
  (∀ s : Fin r, j ≤ s.val → ∀ x y, lab x = s → lab y = s → ¬ A x y) ∧
  (∀ c : V → Fin k, Legal A c →
    ∃ e : Base r n → V, Function.Injective e ∧
      (∀ x, lab (e x) = label x) ∧
      (∀ x y, baseArc D x y ↔ A (e x) (e y)) ∧
      (∀ s : Fin r, s.val < j → Misses label (c ∘ e) s))

theorem stage_zero {r n k : ℕ} {D : Fin n → Fin n → Prop}
    (hD : Oriented D) : @Stage r n k D 0 (Base r n) (baseArc D) label := by
  refine ⟨base_oriented hD, ?_, ?_⟩
  · intro s _ x y hx hy
    exact base_label_independent hD (hx.trans hy.symm)
  · intro c hc
    refine ⟨id,fun _ _ h => h,fun _ => rfl,fun _ _ => Iff.rfl,?_⟩
    intro s hs
    omega

theorem stage_succ {r n k t j : ℕ} {D : Fin n → Fin n → Prop}
    {V : Type} {A : V → V → Prop} {lab : V → Fin r}
    (hk : 0<k) (hj : j<r) (h : @Stage r n k D j V A lab) :
    @Stage r n k D (j+1) (Fin (t+3) × V) (cyclicJoin t A lab ⟨j,hj⟩)
      (fun x => lab x.2) := by
  let s : Fin r := ⟨j,hj⟩
  rcases h with ⟨hA,hind,hforce⟩
  refine ⟨cyclicJoin_oriented hA lab s, ?_, ?_⟩
  · intro p hp
    apply join_future_independent
    · intro he
      have := congrArg Fin.val he
      change j = p.val at this
      omega
    · exact hind p (by omega)
  · intro c hc
    letI : Nonempty (Fin k) := ⟨⟨0,hk⟩⟩
    obtain ⟨a,ha⟩ := join_missing_part hc
    obtain ⟨e,heinj,helab,hearc,heforce⟩ :=
      hforce (fun x => c (a,x)) (join_part_legal hc a)
    refine ⟨fun x => (a,e x), ?_, helab, ?_, ?_⟩
    · intro x y hxy
      exact heinj (congrArg Prod.snd hxy)
    · intro x y
      constructor
      · intro hxy
        exact Or.inl ⟨rfl,(hearc x y).mp hxy⟩
      · intro hxy
        rcases hxy with ⟨_,hxy⟩ | ⟨hxy,_,_⟩
        · exact (hearc x y).mpr hxy
        · exact False.elim (fin_succ_ne a hxy.symm)
    · intro p hp
      by_cases hlt : p.val<j
      · exact heforce p hlt
      · have hpj : p = s := Fin.ext (by change p.val = j; omega)
        subst p
        obtain ⟨b,hb⟩ := ha
        exact ⟨b,fun x hx => hb (e x) ((helab x).trans hx)⟩

theorem tower_exists {r n k : ℕ} (D : Fin n → Fin n → Prop)
    (hD : Oriented D) (hk : 0<k) (t : ℕ) (j : ℕ) (hj : j≤r) :
    ∃ (V : Type) (_ : Fintype V) (A : V → V → Prop) (lab : V → Fin r),
      Fintype.card V = n * r.choose n * (t+3)^j ∧ @Stage r n k D j V A lab := by
  induction j with
  | zero =>
    exact ⟨Base r n,inferInstance,baseArc D,label,by simpa using base_card r n,stage_zero hD⟩
  | succ j ih =>
    obtain ⟨V,fV,A,lab,hcard,hstage⟩ := ih (by omega)
    letI := fV
    refine ⟨Fin (t+3) × V,inferInstance,cyclicJoin t A lab ⟨j,by omega⟩,
      fun x => lab x.2,?_,stage_succ hk (by omega) hstage⟩
    rw [Fintype.card_prod, Fintype.card_fin, hcard, pow_succ]
    ac_rfl

theorem tower_no_k_coloring {n k r : ℕ} (hn : 0<n) (hk : 0<k)
    (hr : k*(n-1)<r) (D : Fin n → Fin n → Prop) (hD : Oriented D)
    (hall : ∀ c : Fin n → Fin k, Legal D c → Function.Surjective c)
    (t : ℕ) :
    ∃ (V : Type) (_ : Fintype V) (A : V → V → Prop),
      Fintype.card V = n * r.choose n * (t+3)^r ∧ Oriented A ∧
      ∀ c : V → Fin k, ¬ Legal A c := by
  obtain ⟨V,fV,A,lab,hcard,hstage⟩ := tower_exists D hD hk t r le_rfl
  refine ⟨V,fV,A,hcard,hstage.1,?_⟩
  intro c hc
  obtain ⟨e,_,_,hearc,hmiss⟩ := hstage.2.2 c hc
  have he : Legal (baseArc D) (c ∘ e) :=
    legal_pull hc e (fun x y => (hearc x y).mp)
  obtain ⟨s,hs⟩ := disjoint_rainbow hn hr D (fun c hc => hall c hc) (c ∘ e) he
  obtain ⟨a,ha⟩ := hmiss s s.isLt
  obtain ⟨x,hx,hcx⟩ := hs a
  exact ha x hx hcx

theorem label_surjective {r n : ℕ} (hn : 0<n) (hnr : n≤r) :
    Function.Surjective (@label r n) := by
  classical
  intro j
  have hcard : n-1 ≤ ((univ : Finset (Fin r)).erase j).card := by
    rw [card_erase_of_mem (mem_univ j)]
    simp
    omega
  obtain ⟨U,hU,hUc⟩ := exists_subset_card_eq hcard
  have hjU : j ∉ U := fun hj => (mem_erase.mp (hU hj)).1 rfl
  let S : Copies r n := ⟨insert j U,mem_powersetCard.mpr ⟨subset_univ _,by
    rw [card_insert_of_notMem hjU,hUc]
    omega⟩⟩
  have hjS : j ∈ S.val := mem_insert_self _ _
  let i : Fin n := (copyEquiv S).symm ⟨j,hjS⟩
  refine ⟨(S,i),?_⟩
  exact congrArg Subtype.val ((copyEquiv S).apply_symm_apply ⟨j,hjS⟩)

theorem exact_source_size {n k : ℕ} (hn : 0<n) (hk : 0<k)
    (D : Fin n → Fin n → Prop) (hD : Oriented D)
    (hall : ∀ c : Fin n → Fin k, Legal D c → Function.Surjective c)
    (t : ℕ) (ht : 3≤t) :
    let r := k*(n-1)+1
    ∃ (V : Type) (_ : Fintype V) (A : V → V → Prop),
      Fintype.card V = n * r.choose n * t^r ∧ Oriented A ∧
      ∀ c : V → Fin k, ¬ Legal A c := by
  have he : t-3+3=t := by omega
  simpa only [he] using tower_no_k_coloring (r := k*(n-1)+1) hn hk
    (by omega) D hD hall (t-3)

#print axioms legal_pull
#print axioms copies_card
#print axioms copy_card
#print axioms base_card
#print axioms label_mem
#print axioms label_inj_same_copy
#print axioms base_label_independent
#print axioms base_oriented
#print axioms missing_fiber
#print axioms disjoint_rainbow
#print axioms fin_succ_ne
#print axioms fin_succ_not_reciprocal
#print axioms cyclicJoin_oriented
#print axioms join_part_legal
#print axioms join_missing_part
#print axioms join_future_independent
#print axioms stage_zero
#print axioms stage_succ
#print axioms tower_exists
#print axioms tower_no_k_coloring
#print axioms label_surjective
#print axioms exact_source_size

end
end RainbowTower
