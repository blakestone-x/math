import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace BroadcastOptimalFace
open Finset
open scoped BigOperators
noncomputable section
variable {L V : Type*} [Fintype L] [Fintype V]

structure Flow (allowed : L→V→Prop) (M : ℕ) where
  leaf : L→V→ℤ
  slot : V→Fin M→ℤ
  leafUnit : ∀ w v,leaf w v=0 ∨ leaf w v=1
  slotUnit : ∀ v j,slot v j=0 ∨ slot v j=1
  legal : ∀ w v,¬allowed w v→leaf w v=0
  leafSupply : ∀ w,∑ v,leaf w v=1
  conservation : ∀ v,∑ w,leaf w v=∑ j,slot v j

structure Potential (L V : Type*) where
  leaf : L→ℤ
  clique : V→ℤ
  sink : ℤ

def marginal {M : ℕ} (j : Fin M) : ℤ := 2*(j.val:ℤ)+1

def leafRC (p : Potential L V) (w : L) (v : V) : ℤ := p.leaf w-p.clique v

def slotRC (p : Potential L V) (v : V) {M : ℕ} (j : Fin M) : ℤ :=
  marginal j+p.clique v-p.sink

def cost {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) : ℤ :=
  ∑ v,∑ j,marginal j*f.slot v j

def ResidualOK {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (p : Potential L V) : Prop :=
  (∀ w v,allowed w v→
    (f.leaf w v=0→0≤leafRC p w v) ∧ (f.leaf w v=1→leafRC p w v≤0)) ∧
  (∀ v j,(f.slot v j=0→0≤slotRC p v j) ∧ (f.slot v j=1→slotRC p v j≤0))

def SameFace {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M) (p : Potential L V) : Prop :=
  (∀ w v,leafRC p w v≠0→g.leaf w v=f.leaf w v) ∧
  (∀ v j,slotRC p v j≠0→g.slot v j=f.slot v j)

theorem total_leaf {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) :
    (∑ w:L,∑ v:V,f.leaf w v)=(Fintype.card L:ℤ) := by
  simp [f.leafSupply]

theorem total_slot {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) :
    (∑ v:V,∑ j:Fin M,f.slot v j)=(Fintype.card L:ℤ) := by
  simp_rw [←f.conservation]
  rw [sum_comm,total_leaf]

theorem weighted_leaf_potential {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) :
    (∑ w:L,∑ v:V,leafRC p w v*f.leaf w v)=
      (∑ w:L,p.leaf w)-(∑ v:V,p.clique v*(∑ j:Fin M,f.slot v j)) := by
  simp_rw [leafRC,sub_mul,sum_sub_distrib,←mul_sum,f.leafSupply,mul_one]
  congr 1
  rw [sum_comm]
  simp_rw [←mul_sum,f.conservation]

theorem weighted_slot_potential {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) :
    (∑ v:V,∑ j:Fin M,slotRC p v j*f.slot v j)=
      cost f+(∑ v:V,p.clique v*(∑ j:Fin M,f.slot v j))-p.sink*(Fintype.card L:ℤ) := by
  simp_rw [slotRC,sub_mul,add_mul,sum_sub_distrib,sum_add_distrib,←mul_sum]
  rw [total_slot]
  rfl

theorem reduced_difference {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) :
    (∑ w:L,∑ v:V,leafRC p w v*(g.leaf w v-f.leaf w v))+
    (∑ v:V,∑ j:Fin M,slotRC p v j*(g.slot v j-f.slot v j))=cost g-cost f := by
  simp_rw [mul_sub,sum_sub_distrib,weighted_leaf_potential,weighted_slot_potential]
  ring

theorem unit_residual_nonneg (a b rc : ℤ) (ha : a=0∨a=1) (hb : b=0∨b=1)
    (h0 : a=0 → 0≤rc) (h1 : a=1 → rc≤0) : 0≤rc*(b-a) := by
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp_all

theorem unit_fixed_of_zero (a b rc : ℤ) (hn : rc≠0) (h : rc*(b-a)=0) : b=a := by
  have h' := (mul_eq_zero.mp h).resolve_left hn
  omega

theorem leaf_term_nonneg {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (w : L) (v : V) :
    0≤leafRC p w v*(g.leaf w v-f.leaf w v) := by
  classical
  by_cases ha : allowed w v
  · exact unit_residual_nonneg _ _ _ (f.leafUnit w v) (g.leafUnit w v) (h.1 w v ha).1 (h.1 w v ha).2
  · simp [f.legal w v ha,g.legal w v ha]

theorem slot_term_nonneg {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (v : V) (j : Fin M) :
    0≤slotRC p v j*(g.slot v j-f.slot v j) :=
  unit_residual_nonneg _ _ _ (f.slotUnit v j) (g.slotUnit v j) (h.2 v j).1 (h.2 v j).2

theorem residual_optimal {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) : cost f≤cost g := by
  have h1 : 0≤∑ w:L,∑ v:V,leafRC p w v*(g.leaf w v-f.leaf w v) :=
    sum_nonneg (fun w _=>sum_nonneg (fun v _=>leaf_term_nonneg f g p h w v))
  have h2 : 0≤∑ v:V,∑ j:Fin M,slotRC p v j*(g.slot v j-f.slot v j) :=
    sum_nonneg (fun v _=>sum_nonneg (fun j _=>slot_term_nonneg f g p h v j))
  have hh := reduced_difference f g p
  omega

theorem optimal_face_exact {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) : cost g=cost f ↔ SameFace f g p := by
  constructor
  · intro hc
    have h1 : 0≤∑ w:L,∑ v:V,leafRC p w v*(g.leaf w v-f.leaf w v) :=
      sum_nonneg (fun w _=>sum_nonneg (fun v _=>leaf_term_nonneg f g p h w v))
    have h2 : 0≤∑ v:V,∑ j:Fin M,slotRC p v j*(g.slot v j-f.slot v j) :=
      sum_nonneg (fun v _=>sum_nonneg (fun j _=>slot_term_nonneg f g p h v j))
    have hh := reduced_difference f g p
    have hleaf : (∑ w:L,∑ v:V,leafRC p w v*(g.leaf w v-f.leaf w v))=0 := by omega
    have hslot : (∑ v:V,∑ j:Fin M,slotRC p v j*(g.slot v j-f.slot v j))=0 := by omega
    refine ⟨?_,?_⟩
    · intro w v hn
      apply unit_fixed_of_zero _ _ _ hn
      have hw := (sum_eq_zero_iff_of_nonneg (fun w _=>sum_nonneg (fun v _=>leaf_term_nonneg f g p h w v))).mp hleaf w (mem_univ _)
      exact (sum_eq_zero_iff_of_nonneg (fun v _=>leaf_term_nonneg f g p h w v)).mp hw v (mem_univ _)
    · intro v j hn
      apply unit_fixed_of_zero _ _ _ hn
      have hv := (sum_eq_zero_iff_of_nonneg (fun v _=>sum_nonneg (fun j _=>slot_term_nonneg f g p h v j))).mp hslot v (mem_univ _)
      exact (sum_eq_zero_iff_of_nonneg (fun j _=>slot_term_nonneg f g p h v j)).mp hv j (mem_univ _)
  · rintro ⟨hl,hs⟩
    have h1 (w : L) (v : V) : leafRC p w v*(g.leaf w v-f.leaf w v)=0 := by
      by_cases hh:leafRC p w v=0
      · simp [hh]
      · simp [hl w v hh]
    have h2 (v : V) (j : Fin M) : slotRC p v j*(g.slot v j-f.slot v j)=0 := by
      by_cases hh:slotRC p v j=0
      · simp [hh]
      · simp [hs v j hh]
    have hh := reduced_difference f g p
    simp [h1,h2] at hh
    omega


theorem leaf_negative_fixed {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (w : L) (v : V) (ha : allowed w v) (hr : leafRC p w v<0) :
    f.leaf w v=1 ∧ g.leaf w v=1 := by
  have hf : f.leaf w v=1 := by
    rcases f.leafUnit w v with h0|h1
    · have hh := (h.1 w v ha).1 h0
      omega
    · exact h1
  exact ⟨hf,(hface.1 w v (by omega)).trans hf⟩

theorem leaf_positive_fixed {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (w : L) (v : V) (hr : 0<leafRC p w v) :
    f.leaf w v=0 ∧ g.leaf w v=0 := by
  classical
  have hf : f.leaf w v=0 := by
    by_cases ha : allowed w v
    · rcases f.leafUnit w v with h0|h1
      · exact h0
      · have hh := (h.1 w v ha).2 h1
        omega
    · exact f.legal w v ha
  exact ⟨hf,(hface.1 w v (by omega)).trans hf⟩

theorem leaf_nonneg {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (w : L) (v : V) :
    0≤f.leaf w v := by rcases f.leafUnit w v with h|h <;> omega

theorem leaf_used_unique {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (w : L) (v u : V) (hv : f.leaf w v=1) (huv : u≠v) : f.leaf w u=0 := by
  classical
  rcases f.leafUnit w u with h|h
  · exact h
  · have hh : (∑ x∈({u,v} : Finset V),f.leaf w x)≤∑ x:V,f.leaf w x :=
      sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _=>leaf_nonneg f w x)
    rw [sum_insert (by simp [huv]),sum_singleton,h,hv,f.leafSupply] at hh
    omega

theorem leaf_fixed_whole {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (w : L) (v : V) (ha : allowed w v) (hr : leafRC p w v<0) :
    ∀ u,g.leaf w u=f.leaf w u := by
  obtain ⟨hf,hg⟩ := leaf_negative_fixed f g p h hface w v ha hr
  intro u
  by_cases he : u=v
  · subst u; rw [hf,hg]
  · rw [leaf_used_unique g w v u hg he,leaf_used_unique f w v u hf he]

def FreeLeaf (allowed : L→V→Prop) (p : Potential L V) (w : L) : Prop :=
  ∀ v,allowed w v→0≤leafRC p w v

theorem leaf_free_used_same_potential {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (w : L) (hf : FreeLeaf allowed p w) (v : V) (hg : g.leaf w v≠0) :
    allowed w v ∧ p.clique v=p.leaf w := by
  classical
  have ha : allowed w v := by by_contra! hn; exact hg (g.legal w v hn)
  have hp := hf v ha
  have hzero : leafRC p w v=0 := by
    by_contra! he
    have hr : 0<leafRC p w v := by omega
    exact hg (leaf_positive_fixed f g p h hface w v hr).2
  exact ⟨ha,by unfold leafRC at hzero; omega⟩

theorem leaf_used_exists {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (w : L) :
    ∃ v,f.leaf w v=1 := by
  by_contra! h
  have hzero (v : V) : f.leaf w v=0 := (f.leafUnit w v).resolve_right (h v)
  have hh := f.leafSupply w
  simp [hzero] at hh

theorem leaf_free_group_nonempty {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (w : L) (hf : FreeLeaf allowed p w) :
    ∃ v,allowed w v ∧ p.clique v=p.leaf w := by
  obtain ⟨v,hv⟩ := leaf_used_exists f w
  exact ⟨v,leaf_free_used_same_potential f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ w hf v (by omega)⟩

def negativeSlots (p : Potential L V) (v : V) (M : ℕ) : Finset (Fin M) :=
  univ.filter (fun j=>slotRC p v j<0)

def zeroSlots (p : Potential L V) (v : V) (M : ℕ) : Finset (Fin M) :=
  univ.filter (fun j=>slotRC p v j=0)

def base (p : Potential L V) (v : V) (M : ℕ) := (negativeSlots p v M).card

def load {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (v : V) : ℤ := ∑ w,f.leaf w v

theorem slot_negative_fixed {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (v : V) (j : Fin M) (hr : slotRC p v j<0) :
    f.slot v j=1 ∧ g.slot v j=1 := by
  have hf : f.slot v j=1 := by
    rcases f.slotUnit v j with h0|h1
    · have hh := (h.2 v j).1 h0
      omega
    · exact h1
  exact ⟨hf,(hface.2 v j (by omega)).trans hf⟩

theorem slot_positive_fixed {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (v : V) (j : Fin M) (hr : 0<slotRC p v j) :
    f.slot v j=0 ∧ g.slot v j=0 := by
  have hf : f.slot v j=0 := by
    rcases f.slotUnit v j with h0|h1
    · exact h0
    · have hh := (h.2 v j).2 h1
      omega
  exact ⟨hf,(hface.2 v j (by omega)).trans hf⟩

omit [Fintype L] [Fintype V] in
theorem slotRC_strictMono (p : Potential L V) (v : V) (M : ℕ) :
    StrictMono (fun j : Fin M=>slotRC p v j) := by
  intro i j hij
  unfold slotRC marginal
  dsimp only
  change i.val<j.val at hij
  omega

omit [Fintype L] [Fintype V] in
theorem zeroSlots_card_le (p : Potential L V) (v : V) (M : ℕ) :
    (zeroSlots p v M).card≤1 := by
  apply card_le_one.mpr
  intro i hi j hj
  have hi' := (mem_filter.mp hi).2
  have hj' := (mem_filter.mp hj).2
  exact (slotRC_strictMono p v M).injective (hi'.trans hj'.symm)

theorem load_base_plus_zero {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p) (v : V) :
    load g v=(base p v M:ℤ)+∑ j∈zeroSlots p v M,g.slot v j := by
  classical
  have he (j : Fin M) : g.slot v j=(if slotRC p v j<0 then (1:ℤ) else 0)+
      (if slotRC p v j=0 then g.slot v j else 0) := by
    rcases lt_trichotomy (slotRC p v j) 0 with hh|hh|hh
    · rw [(slot_negative_fixed f g p h hface v j hh).2]
      simp [hh,ne_of_lt hh]
    · simp [hh]
    · rw [(slot_positive_fixed f g p h hface v j hh).2]
      simp [not_lt.mpr hh.le,ne_of_gt hh]
  unfold load
  rw [g.conservation]
  calc
    _ = ∑ j:Fin M, ((if slotRC p v j<0 then (1:ℤ) else 0)+
      (if slotRC p v j=0 then g.slot v j else 0)) := sum_congr rfl (fun j _=>he j)
    _ = _ := by
      rw [sum_add_distrib,←sum_filter,←sum_filter]
      simp [base,negativeSlots,zeroSlots]


omit [Fintype L] [Fintype V] in
theorem zeroSlot_unique (p : Potential L V) (v : V) (M : ℕ) (j : Fin M)
    (hz : slotRC p v j=0) : zeroSlots p v M={j} := by
  ext i
  simp only [zeroSlots,mem_filter,mem_univ,true_and,mem_singleton]
  exact ⟨fun hi=>(slotRC_strictMono p v M).injective (hi.trans hz.symm),fun hi=>hi.symm▸hz⟩

theorem no_optional_load {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p) (v : V)
    (hz : ∀ j : Fin M,slotRC p v j≠0) :
    load g v=base p v M := by
  have he : zeroSlots p v M=∅ := by
    ext j; simp [zeroSlots,hz j]
  rw [load_base_plus_zero f g p h hface v,he,sum_empty,add_zero]

theorem optional_load {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p) (v : V)
    (j : Fin M) (hz : slotRC p v j=0) :
    load g v=(base p v M:ℤ) ∨ load g v=(base p v M:ℤ)+1 := by
  rw [load_base_plus_zero f g p h hface v,zeroSlot_unique p v M j hz,sum_singleton]
  rcases g.slotUnit v j with hh|hh
  · left; simp [hh]
  · right; simp [hh]

omit [Fintype L] [Fintype V] in
theorem base_same_potential (p : Potential L V) (u v : V) (M : ℕ) (hp : p.clique u=p.clique v) :
    base p u M=base p v M := by
  simp [base,negativeSlots,slotRC,hp]

omit [Fintype L] [Fintype V] in
theorem optional_same_potential (p : Potential L V) (u v : V) (M : ℕ) (hp : p.clique u=p.clique v) :
    zeroSlots p u M=zeroSlots p v M := by
  ext j
  simp [zeroSlots,slotRC,hp]

omit [Fintype L] [Fintype V] in
theorem negative_slot_count_at_zero (p : Potential L V) (v : V) (M : ℕ) (j : Fin M)
    (hz : slotRC p v j=0) : base p v M=j.val := by
  classical
  have he (i : Fin M) : i∈negativeSlots p v M ↔ i.val<j.val := by
    simp only [negativeSlots,mem_filter,mem_univ,true_and]
    unfold slotRC marginal at hz ⊢
    omega
  let e : ↥(negativeSlots p v M) ≃ Fin j.val :=
    { toFun := fun i=>⟨i.val.val,(he i.val).mp i.property⟩
      invFun := fun k=>⟨⟨k.val,lt_trans k.isLt j.isLt⟩,(he _).mpr k.isLt⟩
      left_inv := fun i=>by apply Subtype.ext; apply Fin.ext; rfl
      right_inv := fun i=>by apply Fin.ext; rfl }
  have hh := Fintype.card_congr e
  rw [Fintype.card_coe,Fintype.card_fin] at hh
  exact hh

omit [Fintype L] [Fintype V] in
theorem optional_base_unique_potential (p : Potential L V) (u v : V) (M : ℕ)
    (i j : Fin M) (hi : slotRC p u i=0) (hj : slotRC p v j=0)
    (hb : base p u M=base p v M) : p.clique u=p.clique v := by
  rw [negative_slot_count_at_zero p u M i hi,negative_slot_count_at_zero p v M j hj] at hb
  unfold slotRC marginal at hi hj
  omega

def group (p : Potential L V) (r : ℤ) : Finset V :=
  univ.filter (fun v=>p.clique v=r)

theorem leaf_group_total_same {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p) (w : L) (r : ℤ) :
    (∑ v∈group p r,g.leaf w v) =∑ v∈group p r,f.leaf w v := by
  classical
  by_cases hf : FreeLeaf allowed p w
  · by_cases he : p.leaf w=r
    · have h1 : (∑ v∈group p r,g.leaf w v)=∑ v:V,g.leaf w v := by
        apply sum_subset (subset_univ _)
        intro v hv hnot
        by_contra! hnonzero
        have hh := (leaf_free_used_same_potential f g p h hface w hf v hnonzero).2
        exact hnot (by simp [group,hh,he])
      have h2 : (∑ v∈group p r,f.leaf w v)=∑ v:V,f.leaf w v := by
        apply sum_subset (subset_univ _)
        intro v hv hnot
        by_contra! hnonzero
        have hh := (leaf_free_used_same_potential f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ w hf v hnonzero).2
        exact hnot (by simp [group,hh,he])
      rw [h1,h2,g.leafSupply,f.leafSupply]
    · have h1 : (∑ v∈group p r,g.leaf w v)=0 := by
        apply sum_eq_zero
        intro v hv
        by_contra! hnonzero
        have hh := (leaf_free_used_same_potential f g p h hface w hf v hnonzero).2
        exact he (hh.symm.trans (mem_filter.mp hv).2)
      have h2 : (∑ v∈group p r,f.leaf w v)=0 := by
        apply sum_eq_zero
        intro v hv
        by_contra! hnonzero
        have hh := (leaf_free_used_same_potential f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ w hf v hnonzero).2
        exact he (hh.symm.trans (mem_filter.mp hv).2)
      rw [h1,h2]
  · unfold FreeLeaf at hf
    push Not at hf
    obtain ⟨v,ha,hr⟩ := hf
    exact sum_congr rfl (fun u _=>leaf_fixed_whole f g p h hface w v ha hr u)

theorem group_load_same {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p) (r : ℤ) :
    (∑ v∈group p r,load g v)=∑ v∈group p r,load f v := by
  unfold load
  rw [sum_comm,sum_comm (s:=group p r)]
  exact sum_congr rfl (fun w _=>leaf_group_total_same f g p h hface w r)


omit [Fintype L] [Fintype V] in
theorem negativeSlots_prefix (p : Potential L V) (v : V) (M : ℕ) (i j : Fin M)
    (hij : i≤j) (hj : j∈negativeSlots p v M) : i∈negativeSlots p v M := by
  exact mem_filter.mpr ⟨mem_univ _,lt_of_le_of_lt ((slotRC_strictMono p v M).monotone hij) (mem_filter.mp hj).2⟩

def highVertices {allowed : L→V→Prop} {M : ℕ} (g : Flow allowed M) (p : Potential L V)
    (r : ℤ) (b : ℕ) : Finset V := (group p r).filter (fun v=>load g v=(b:ℤ)+1)

theorem optional_group_load {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (u : V) (j : Fin M) (hz : slotRC p u j=0) :
    (∑ v∈group p (p.clique u),load g v)=
      (base p u M:ℤ)*((group p (p.clique u)).card:ℤ)+
        ((highVertices g p (p.clique u) (base p u M)).card:ℤ) := by
  classical
  let b := base p u M
  let G := group p (p.clique u)
  have he (v : V) (hv : v∈G) : load g v=(b:ℤ) ∨ load g v=(b:ℤ)+1 := by
    have hvp : p.clique v=p.clique u := (mem_filter.mp hv).2
    have hzero : slotRC p v j=0 := by simpa [slotRC,hvp] using hz
    have hh := optional_load f g p h hface v j hzero
    rw [base_same_potential p v u M hvp] at hh
    exact hh
  have hin (v : V) (hv : v∈G) : load g v=(b:ℤ)+(if load g v=(b:ℤ)+1 then 1 else 0) := by
    rcases he v hv with hh|hh <;> simp [hh]
  change (∑ v∈G,load g v)=(b:ℤ)*(G.card:ℤ)+_
  calc
    _=∑ v∈G,((b:ℤ)+(if load g v=(b:ℤ)+1 then 1 else 0)) := sum_congr rfl hin
    _=_ := by
      rw [sum_add_distrib,←sum_filter]
      simp [highVertices,G,b,mul_comm]

theorem optional_group_high_count_fixed {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (u : V) (j : Fin M) (hz : slotRC p u j=0) :
    (highVertices g p (p.clique u) (base p u M)).card=
      (highVertices f p (p.clique u) (base p u M)).card := by
  have hh := group_load_same f g p h hface (p.clique u)
  rw [optional_group_load f g p h hface u j hz,
    optional_group_load f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ u j hz] at hh
  omega

theorem fixed_group_load {allowed : L→V→Prop} {M : ℕ} (f g : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hface : SameFace f g p)
    (u v : V) (hp : p.clique v=p.clique u) (hz : ∀ j : Fin M,slotRC p u j≠0) :
    load g v=base p u M := by
  rw [←base_same_potential p v u M hp]
  exact no_optional_load f g p h hface v (fun j=>by simpa [slotRC,hp] using hz j)


def mixGroups {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (g : ℤ→Flow allowed M)
    (hg : ∀ r,SameFace f (g r) p) : Flow allowed M := by
  classical
  refine ⟨fun w v=>(g (p.clique v)).leaf w v,fun v j=>(g (p.clique v)).slot v j,
    fun w v=>(g (p.clique v)).leafUnit w v,fun v j=>(g (p.clique v)).slotUnit v j,
    fun w v ha=>(g (p.clique v)).legal w v ha,?_,?_⟩
  · intro w
    by_cases hf : FreeLeaf allowed p w
    · have he (v : V) : (g (p.clique v)).leaf w v=(g (p.leaf w)).leaf w v := by
        by_cases hp : p.clique v=p.leaf w
        · rw [hp]
        · have h1 : (g (p.clique v)).leaf w v=0 := by
            by_contra hn
            exact hp (leaf_free_used_same_potential f (g (p.clique v)) p h (hg _) w hf v hn).2
          have h2 : (g (p.leaf w)).leaf w v=0 := by
            by_contra hn
            exact hp (leaf_free_used_same_potential f (g (p.leaf w)) p h (hg _) w hf v hn).2
          rw [h1,h2]
      simp_rw [he]
      exact (g (p.leaf w)).leafSupply w
    · unfold FreeLeaf at hf
      push Not at hf
      obtain ⟨v,ha,hr⟩ := hf
      have he (u : V) : (g (p.clique u)).leaf w u=f.leaf w u :=
        leaf_fixed_whole f (g (p.clique u)) p h (hg _) w v ha hr u
      simp_rw [he]
      exact f.leafSupply w
  · intro v
    exact (g (p.clique v)).conservation v

theorem mixGroups_face {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (g : ℤ→Flow allowed M)
    (hg : ∀ r,SameFace f (g r) p) : SameFace f (mixGroups f p h g hg) p :=
  ⟨fun w v hn=>(hg (p.clique v)).1 w v hn,fun v j hn=>(hg (p.clique v)).2 v j hn⟩

theorem mixGroups_cost {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (g : ℤ→Flow allowed M)
    (hg : ∀ r,SameFace f (g r) p) : cost (mixGroups f p h g hg)=cost f :=
  (optimal_face_exact f _ p h).mpr (mixGroups_face f p h g hg)

theorem mixGroups_load {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (g : ℤ→Flow allowed M)
    (hg : ∀ r,SameFace f (g r) p) (v : V) :
    load (mixGroups f p h g hg) v=load (g (p.clique v)) v := rfl

theorem mixGroups_high_vertices {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (g : ℤ→Flow allowed M)
    (hg : ∀ r,SameFace f (g r) p) (r : ℤ) (b : ℕ) :
    highVertices (mixGroups f p h g hg) p r b=highVertices (g r) p r b := by
  ext v
  simp only [highVertices,mem_filter]
  constructor
  · rintro ⟨hv,he⟩
    have hp : p.clique v=r := (mem_filter.mp hv).2
    rw [mixGroups_load,hp] at he
    exact ⟨hv,he⟩
  · rintro ⟨hv,he⟩
    have hp : p.clique v=r := (mem_filter.mp hv).2
    exact ⟨hv,by rw [mixGroups_load,hp]; exact he⟩


def prefixSlots (M k : ℕ) : Finset (Fin M) := univ.filter (fun j=>j.val<k)

theorem prefixSlots_card (M k : ℕ) (hk : k≤M) : (prefixSlots M k).card=k := by
  calc
    _=(range k).card := by
      apply card_bij (fun j _=>j.val)
      · intro j hj; exact mem_range.mpr ((mem_filter.mp hj).2)
      · intro i hi j hj he; exact Fin.ext he
      · intro i hi
        have hlt := mem_range.mp hi
        exact ⟨⟨i,lt_of_lt_of_le hlt hk⟩,mem_filter.mpr ⟨mem_univ _,hlt⟩,rfl⟩
    _=k := card_range k

theorem odd_range_sum (k : ℕ) : (∑ j∈range k,(2*(j:ℤ)+1))=(k:ℤ)^2 := by
  induction k with
  | zero=>simp
  | succ k ih =>
    rw [sum_range_succ,ih]
    push_cast
    ring

theorem prefixSlots_cost (M k : ℕ) (hk : k≤M) :
    (∑ j∈prefixSlots M k,marginal j)=(k:ℤ)^2 := by
  rw [←odd_range_sum]
  apply sum_bij (fun j _=>j.val)
  · intro j hj; exact mem_range.mpr ((mem_filter.mp hj).2)
  · intro i hi j hj he; exact Fin.ext he
  · intro i hi
    have hlt := mem_range.mp hi
    exact ⟨⟨i,lt_of_lt_of_le hlt hk⟩,mem_filter.mpr ⟨mem_univ _,hlt⟩,rfl⟩
  · intro j hj; rfl

def usedSlots {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (v : V) : Finset (Fin M) :=
  univ.filter (fun j=>f.slot v j=1)

theorem usedSlots_load {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (v : V) :
    load f v=(usedSlots f v).card := by
  unfold load
  rw [f.conservation]
  have he (j : Fin M) : f.slot v j=if j∈usedSlots f v then 1 else 0 := by
    rcases f.slotUnit v j with hh|hh <;> simp [usedSlots,hh]
  calc
    _=∑ j:Fin M,if j∈usedSlots f v then (1:ℤ) else 0 := sum_congr rfl (fun j _=>he j)
    _=_ := by rw [←sum_filter,filter_mem_eq_inter,univ_inter]; simp

theorem usedSlots_cost {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (v : V) :
    (∑ j:Fin M,marginal j*f.slot v j)=∑ j∈usedSlots f v,marginal j := by
  have he (j : Fin M) : marginal j*f.slot v j=if j∈usedSlots f v then marginal j else 0 := by
    rcases f.slotUnit v j with hh|hh <;> simp [usedSlots,hh]
  calc
    _=∑ j:Fin M,if j∈usedSlots f v then marginal j else 0 := sum_congr rfl (fun j _=>he j)
    _=_ := by rw [←sum_filter,filter_mem_eq_inter,univ_inter]

theorem prefix_of_downward (M : ℕ) (S : Finset (Fin M))
    (hdown : ∀ i j,i≤j→j∈S→i∈S) :
    S=prefixSlots M S.card := by
  ext j
  simp only [prefixSlots,mem_filter,mem_univ,true_and]
  constructor
  · intro hj
    have hsub : prefixSlots M (j.val+1)⊆S := by
      intro i hi
      have hh := (mem_filter.mp hi).2
      exact hdown i j (show i.val≤j.val by omega) hj
    have hcard := card_le_card hsub
    rw [prefixSlots_card M (j.val+1) (by have := j.isLt; omega)] at hcard
    omega
  · intro hj
    by_contra hn
    have hsub : S⊆prefixSlots M j.val := by
      intro i hi
      apply mem_filter.mpr
      refine ⟨mem_univ _,?_⟩
      by_contra! hle
      exact hn (hdown j i hle hi)
    have hh := card_le_card hsub
    rw [prefixSlots_card M j.val j.isLt.le] at hh
    omega

theorem residual_used_prefix {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (v : V) :
    usedSlots f v=prefixSlots M (usedSlots f v).card := by
  apply prefix_of_downward
  intro i j hij hj
  by_cases he : i=j
  · simpa [he] using hj
  · have hlt : i<j := lt_of_le_of_ne hij he
    have hj' := (mem_filter.mp hj).2
    have hh := (h.2 v j).2 hj'
    have hi := (slotRC_strictMono p v M hlt).trans_le hh
    exact mem_filter.mpr ⟨mem_univ _,(slot_negative_fixed f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ v i hi).1⟩

theorem residual_cost_square {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) :
    cost f=∑ v:V,(load f v)^2 := by
  unfold cost
  apply sum_congr rfl
  intro v hv
  rw [usedSlots_cost,usedSlots_load]
  have hcard : (usedSlots f v).card≤M := (card_le_univ _).trans_eq (Fintype.card_fin M)
  conv_lhs => rw [residual_used_prefix f p h v]
  exact prefixSlots_cost M (usedSlots f v).card hcard


def assignmentLoad (a : L→V) (v : V) : ℕ := by
  classical
  exact ((univ : Finset L).filter (fun w=>a w=v)).card

omit [Fintype V] in
theorem assignmentLoad_le (a : L→V) (v : V) : assignmentLoad a v≤Fintype.card L := card_le_univ _

def assignmentFlow (allowed : L→V→Prop) (M : ℕ) (a : L→V)
    (ha : ∀ w,allowed w (a w)) (hM : Fintype.card L≤M) : Flow allowed M := by
  classical
  refine ⟨fun w v=>if a w=v then 1 else 0,
    fun v j=>if j.val<assignmentLoad a v then 1 else 0,?_,?_,?_,?_,?_⟩
  · intro w v; dsimp only; split <;> simp
  · intro v j; dsimp only; split <;> simp
  · intro w v hn
    have he : a w≠v := fun h=>hn (h ▸ ha w)
    simp [he]
  · intro w
    simp [eq_comm]
  · intro v
    rw [←sum_filter,←sum_filter]
    simp only [sum_const,nsmul_eq_mul,mul_one]
    change (assignmentLoad a v:ℤ)=(prefixSlots M (assignmentLoad a v)).card
    rw [prefixSlots_card _ _ ((assignmentLoad_le a v).trans hM)]

theorem assignmentFlow_cost (allowed : L→V→Prop) (M : ℕ) (a : L→V)
    (ha : ∀ w,allowed w (a w)) (hM : Fintype.card L≤M) :
    cost (assignmentFlow allowed M a ha hM)=∑ v:V,(assignmentLoad a v:ℤ)^2 := by
  unfold cost
  apply sum_congr rfl
  intro v hv
  change (∑ j:Fin M,marginal j*(if j.val<assignmentLoad a v then 1 else 0))=_
  simp only [mul_ite,mul_one,mul_zero]
  rw [←sum_filter]
  exact prefixSlots_cost M (assignmentLoad a v) ((assignmentLoad_le a v).trans hM)

def parent {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (w : L) : V :=
  (leaf_used_exists f w).choose

theorem parent_used {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (w : L) :
    f.leaf w (parent f w)=1 := (leaf_used_exists f w).choose_spec

theorem parent_legal {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (w : L) :
    allowed w (parent f w) := by
  by_contra! hn
  have h0 := f.legal w (parent f w) hn
  have h1 := parent_used f w
  omega

theorem parent_load {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M) (v : V) :
    (assignmentLoad (parent f) v:ℤ)=load f v := by
  classical
  unfold assignmentLoad load
  calc
    _=∑ w:L,if parent f w=v then (1:ℤ) else 0 := by rw [←sum_filter]; simp
    _=_ := by
      apply sum_congr rfl
      intro w hw
      by_cases he:parent f w=v
      · have hh := parent_used f w
        rw [he] at hh
        simp [he,hh]
      · simp [he,leaf_used_unique f w (parent f w) v (parent_used f w) (Ne.symm he)]

theorem residual_parent_min_square {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (hM : Fintype.card L≤M)
    (a : L→V) (ha : ∀ w,allowed w (a w)) :
    (∑ v:V,(assignmentLoad (parent f) v:ℤ)^2)≤∑ v:V,(assignmentLoad a v:ℤ)^2 := by
  simp_rw [parent_load]
  rw [←residual_cost_square f p h,←assignmentFlow_cost allowed M a ha hM]
  exact residual_optimal f _ p h


theorem assignmentFlow_load (allowed : L→V→Prop) (M : ℕ) (a : L→V)
    (ha : ∀ w,allowed w (a w)) (hM : Fintype.card L≤M) (v : V) :
    load (assignmentFlow allowed M a ha hM) v=(assignmentLoad a v:ℤ) := by
  classical
  unfold load
  change (∑ w:L,if a w=v then (1:ℤ) else 0)=_
  rw [←sum_filter]
  simp [assignmentLoad]

def AssignmentFace {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (a : L→V) : Prop := by
  classical
  exact (∀ w v,leafRC p w v≠0→(if a w=v then (1:ℤ) else 0)=f.leaf w v) ∧
    ∀ v,assignmentLoad a v=base p v M ∨
      ∃ j : Fin M,slotRC p v j=0 ∧ assignmentLoad a v=base p v M+1

omit [Fintype L] [Fintype V] in
theorem negativeSlots_eq_prefix (p : Potential L V) (v : V) (M : ℕ) :
    negativeSlots p v M=prefixSlots M (base p v M) :=
  prefix_of_downward M _ (negativeSlots_prefix p v M)

theorem assignment_face_exact {allowed : L→V→Prop} {M : ℕ} (f : Flow allowed M)
    (p : Potential L V) (h : ResidualOK f p) (a : L→V) (ha : ∀ w,allowed w (a w))
    (hM : Fintype.card L≤M) :
    cost (assignmentFlow allowed M a ha hM)=cost f ↔ AssignmentFace f p a := by
  classical
  let g := assignmentFlow allowed M a ha hM
  rw [optimal_face_exact f g p h]
  constructor
  · intro hs
    refine ⟨hs.1,?_⟩
    intro v
    by_cases hex : ∃ j : Fin M,slotRC p v j=0
    · obtain ⟨j,hj⟩ := hex
      have hh := optional_load f g p h hs v j hj
      rw [assignmentFlow_load] at hh
      rcases hh with hh|hh
      · left; exact_mod_cast hh
      · right; exact ⟨j,hj,by exact_mod_cast hh⟩
    · have hh := no_optional_load f g p h hs v (fun j hj=>hex ⟨j,hj⟩)
      rw [assignmentFlow_load] at hh
      left; exact_mod_cast hh
  · rintro ⟨hl,hload⟩
    refine ⟨hl,?_⟩
    intro v j hn
    change (if j.val<assignmentLoad a v then (1:ℤ) else 0)=f.slot v j
    have hbase : base p v M≤assignmentLoad a v := by
      rcases hload v with hh|⟨i,hi,hh⟩ <;> omega
    rcases lt_or_gt_of_ne hn with hneg|hpos
    · have hf := (slot_negative_fixed f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ v j hneg).1
      have hj : j∈negativeSlots p v M := mem_filter.mpr ⟨mem_univ _,hneg⟩
      rw [negativeSlots_eq_prefix p v M] at hj
      have hlt := (mem_filter.mp hj).2
      have hh : j.val<assignmentLoad a v := hlt.trans_le hbase
      simp [hh,hf]
    · have hf := (slot_positive_fixed f f p h ⟨fun _ _ _=>rfl,fun _ _ _=>rfl⟩ v j hpos).1
      have hlt : ¬j.val<assignmentLoad a v := by
        intro hh
        rcases hload v with he|⟨i,hi,he⟩
        · have hj : j∈prefixSlots M (base p v M) := mem_filter.mpr ⟨mem_univ _,by omega⟩
          rw [←negativeSlots_eq_prefix p v M] at hj
          have hh' := (mem_filter.mp hj).2
          omega
        · have hb := negative_slot_count_at_zero p v M i hi
          unfold slotRC marginal at hi hpos
          omega
      simp [hlt,hf]

end
end BroadcastOptimalFace
#print axioms BroadcastOptimalFace.total_leaf
#print axioms BroadcastOptimalFace.total_slot
#print axioms BroadcastOptimalFace.weighted_leaf_potential
#print axioms BroadcastOptimalFace.weighted_slot_potential
#print axioms BroadcastOptimalFace.reduced_difference
#print axioms BroadcastOptimalFace.unit_residual_nonneg
#print axioms BroadcastOptimalFace.unit_fixed_of_zero
#print axioms BroadcastOptimalFace.leaf_term_nonneg
#print axioms BroadcastOptimalFace.slot_term_nonneg
#print axioms BroadcastOptimalFace.residual_optimal
#print axioms BroadcastOptimalFace.optimal_face_exact
#print axioms BroadcastOptimalFace.leaf_negative_fixed
#print axioms BroadcastOptimalFace.leaf_positive_fixed
#print axioms BroadcastOptimalFace.leaf_nonneg
#print axioms BroadcastOptimalFace.leaf_used_unique
#print axioms BroadcastOptimalFace.leaf_fixed_whole
#print axioms BroadcastOptimalFace.leaf_free_used_same_potential
#print axioms BroadcastOptimalFace.leaf_used_exists
#print axioms BroadcastOptimalFace.leaf_free_group_nonempty
#print axioms BroadcastOptimalFace.slot_negative_fixed
#print axioms BroadcastOptimalFace.slot_positive_fixed
#print axioms BroadcastOptimalFace.slotRC_strictMono
#print axioms BroadcastOptimalFace.zeroSlots_card_le
#print axioms BroadcastOptimalFace.load_base_plus_zero
#print axioms BroadcastOptimalFace.zeroSlot_unique
#print axioms BroadcastOptimalFace.no_optional_load
#print axioms BroadcastOptimalFace.optional_load
#print axioms BroadcastOptimalFace.base_same_potential
#print axioms BroadcastOptimalFace.optional_same_potential
#print axioms BroadcastOptimalFace.negative_slot_count_at_zero
#print axioms BroadcastOptimalFace.optional_base_unique_potential
#print axioms BroadcastOptimalFace.leaf_group_total_same
#print axioms BroadcastOptimalFace.group_load_same
#print axioms BroadcastOptimalFace.negativeSlots_prefix
#print axioms BroadcastOptimalFace.optional_group_load
#print axioms BroadcastOptimalFace.optional_group_high_count_fixed
#print axioms BroadcastOptimalFace.fixed_group_load
#print axioms BroadcastOptimalFace.mixGroups_face
#print axioms BroadcastOptimalFace.mixGroups_cost
#print axioms BroadcastOptimalFace.mixGroups_load
#print axioms BroadcastOptimalFace.mixGroups_high_vertices
#print axioms BroadcastOptimalFace.prefixSlots_card
#print axioms BroadcastOptimalFace.odd_range_sum
#print axioms BroadcastOptimalFace.prefixSlots_cost
#print axioms BroadcastOptimalFace.usedSlots_load
#print axioms BroadcastOptimalFace.usedSlots_cost
#print axioms BroadcastOptimalFace.prefix_of_downward
#print axioms BroadcastOptimalFace.residual_used_prefix
#print axioms BroadcastOptimalFace.residual_cost_square
#print axioms BroadcastOptimalFace.assignmentLoad_le
#print axioms BroadcastOptimalFace.assignmentFlow_cost
#print axioms BroadcastOptimalFace.parent_used
#print axioms BroadcastOptimalFace.parent_legal
#print axioms BroadcastOptimalFace.parent_load
#print axioms BroadcastOptimalFace.residual_parent_min_square
#print axioms BroadcastOptimalFace.assignmentFlow_load
#print axioms BroadcastOptimalFace.negativeSlots_eq_prefix
#print axioms BroadcastOptimalFace.assignment_face_exact
