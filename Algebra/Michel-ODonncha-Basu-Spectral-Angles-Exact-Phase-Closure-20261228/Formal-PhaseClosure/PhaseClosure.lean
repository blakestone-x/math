import Mathlib.Algebra.Group.Defs
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Tactic

namespace PhaseClosure
open Finset
variable {V : Type*} [Fintype V] [LinearOrder V]
variable {A : Type*} [AddCommGroup A] [DecidableEq A]

structure Pattern (V : Type*) where
  pred : V → Finset V
  first : V → V
  first_mem : ∀ i, first i ∈ pred i

structure State (V : Type*) where
  root : V → V
  offset : V → ℤ

def initial : State V := ⟨id,fun _=>0⟩

def phase (s : State V) (θ : A) (b : V→A) (v : V) : A :=
  b (s.root v)+s.offset v • θ

def Represents (s : State V) (θ : A) (φ : V→A) : Prop :=
  ∃ b : V→A, ∀ v, φ v=phase s θ b v

def forcedEq (s : State V) (θ : A) (u v : V) : Prop :=
  s.root u=s.root v ∧ s.offset u • θ=s.offset v • θ

instance (s : State V) (θ : A) (u v : V) : Decidable (forcedEq s θ u v) := by
  unfold forcedEq
  infer_instance

def forcedShift (s : State V) (θ : A) (i j : V) : Prop :=
  s.root i=s.root j ∧ s.offset i • θ=s.offset j • θ-θ

instance (s : State V) (θ : A) (i j : V) : Decidable (forcedShift s θ i j) := by
  unfold forcedShift
  infer_instance

def ForcedRow (P : Pattern V) (s : State V) (θ : A) (i : V) : Prop :=
  ∀ j∈P.pred i,forcedEq s θ j (P.first i)

instance (P : Pattern V) (s : State V) (θ : A) (i : V) : Decidable (ForcedRow P s θ i) := by
  unfold ForcedRow
  infer_instance

def Bad (P : Pattern V) (s : State V) (θ : A) (i : V) : Prop :=
  ForcedRow P s θ i ∧ ¬forcedShift s θ i (P.first i)

instance (P : Pattern V) (s : State V) (θ : A) (i : V) : Decidable (Bad P s θ i) := by
  unfold Bad
  infer_instance

def badRows (P : Pattern V) (s : State V) (θ : A) : Finset V :=
  univ.filter (Bad P s θ)

def Solves (P : Pattern V) (θ : A) (φ : V→A) : Prop :=
  ∀ i,(∀ j∈P.pred i,φ j=φ (P.first i)) → φ i=φ (P.first i)-θ

def Stable (P : Pattern V) (s : State V) (θ : A) : Prop :=
  ∀ i,ForcedRow P s θ i → forcedShift s θ i (P.first i)

def merge (s : State V) (i j : V) : State V :=
  ⟨fun v=>if s.root v=s.root i then s.root j else s.root v,
   fun v=>if s.root v=s.root i then s.offset v+s.offset j-s.offset i-1 else s.offset v⟩

def classes (s : State V) : Finset V := univ.image s.root

theorem initial_rep (θ : A) (φ : V→A) : Represents initial θ φ := by
  exact ⟨φ,fun v=>by simp [phase,initial]⟩

theorem forced_eq_actual {s : State V} {θ : A} {φ : V→A} (h : Represents s θ φ)
    {u v : V} (he : forcedEq s θ u v) : φ u=φ v := by
  obtain ⟨b,hb⟩ := h
  rw [hb u,hb v]
  simp [phase,he.1,he.2]

theorem forced_shift_actual {s : State V} {θ : A} {φ : V→A} (h : Represents s θ φ)
    {i j : V} (he : forcedShift s θ i j) : φ i=φ j-θ := by
  obtain ⟨b,hb⟩ := h
  rw [hb i,hb j]
  simp only [phase,he.1,he.2]
  abel

theorem same_class_shift {s : State V} {θ : A} {φ : V→A} (h : Represents s θ φ)
    {i j : V} (hr : s.root i=s.root j) (hi : φ i=φ j-θ) : forcedShift s θ i j := by
  obtain ⟨b,hb⟩ := h
  rw [hb i,hb j,phase,phase,hr] at hi
  refine ⟨hr,?_⟩
  exact (add_left_cancel (show b (s.root j)+s.offset i • θ =
    b (s.root j)+(s.offset j • θ-θ) by simpa [sub_eq_add_neg,add_assoc] using hi))

theorem merge_phase_equiv (s : State V) (θ : A) (φ : V→A) (i j : V)
    (hr : s.root i≠s.root j) :
    Represents (merge s i j) θ φ ↔ Represents s θ φ ∧ φ i=φ j-θ := by
  constructor
  · intro h
    obtain ⟨b,hb⟩ := h
    let c : V→A := fun r=>if r=s.root i then b (s.root j)+(s.offset j-s.offset i-1) • θ else b r
    have hc : ∀ v, φ v=phase s θ c v := by
      intro v
      rw [hb v]
      by_cases hv : s.root v=s.root i
      · simp only [phase,merge,hv,if_true,c,add_zsmul,sub_zsmul,one_zsmul]
        abel
      · simp [phase,merge,hv,c]
    refine ⟨⟨c,hc⟩,?_⟩
    rw [hb i,hb j]
    simp only [phase,merge,if_true,hr.symm,if_false,add_zsmul,sub_zsmul,one_zsmul]
    abel
  · rintro ⟨⟨b,hb⟩,he⟩
    have he' : b (s.root i)=b (s.root j)+(s.offset j-s.offset i-1) • θ := by
      rw [hb i,hb j] at he
      simp only [phase] at he
      simp only [sub_zsmul,one_zsmul]
      calc
        _ = (b (s.root i)+s.offset i • θ)-s.offset i • θ := by abel
        _ = _ := by rw [he]; abel
    refine ⟨b,?_⟩
    intro v
    rw [hb v]
    by_cases hv : s.root v=s.root i
    · simp only [phase,merge,hv,if_true,he',add_zsmul,sub_zsmul,one_zsmul]
      abel
    · simp [phase,merge,hv]

theorem merge_classes (s : State V) (i j : V) (hr : s.root i≠s.root j) :
    classes (merge s i j)=(classes s).erase (s.root i) := by
  ext r
  simp only [classes,Finset.mem_image,Finset.mem_univ,true_and,Finset.mem_erase]
  constructor
  · rintro ⟨v,hv⟩
    by_cases h : s.root v=s.root i
    · simp [merge,h] at hv
      exact ⟨by rw [←hv]; exact hr.symm,⟨j,hv⟩⟩
    · simp [merge,h] at hv
      exact ⟨by rw [←hv]; exact h,⟨v,hv⟩⟩
  · rintro ⟨hr',v,hv⟩
    refine ⟨v,?_⟩
    have hv' : s.root v≠s.root i := by rwa [hv]
    simp [merge,hv',hv,hr']

theorem merge_decrease (s : State V) (i j : V) (hr : s.root i≠s.root j) :
    (classes (merge s i j)).card<(classes s).card := by
  rw [merge_classes s i j hr]
  exact Finset.card_erase_lt_of_mem (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)

def close (P : Pattern V) (θ : A) (fuel : ℕ) (s : State V) : Option (State V) :=
  if h : (badRows P s θ).Nonempty then
    let i := (badRows P s θ).min' h
    let j := P.first i
    if s.root i=s.root j then none else
      match fuel with
      | 0 => none
      | n+1 => close P θ n (merge s i j)
  else some s

theorem min_bad (P : Pattern V) (θ : A) (s : State V) (h : (badRows P s θ).Nonempty) :
    Bad P s θ ((badRows P s θ).min' h) :=
  (Finset.mem_filter.mp (Finset.min'_mem _ h)).2

theorem stable_of_empty {P : Pattern V} {θ : A} {s : State V}
    (h : ¬(badRows P s θ).Nonempty) : Stable P s θ := by
  intro i hi
  by_contra hbad
  exact h ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi,hbad⟩⟩

theorem bad_solution_shift {P : Pattern V} {θ : A} {s : State V} {φ : V→A}
    (hs : Solves P θ φ) (hr : Represents s θ φ) {i : V} (hb : Bad P s θ i) :
    φ i=φ (P.first i)-θ :=
  hs i (fun j hj=>forced_eq_actual hr (hb.1 j hj))

theorem close_stable (P : Pattern V) (θ : A) (n : ℕ) (s out : State V)
    (h : close P θ n s=some out) : Stable P out θ := by
  induction n generalizing s with
  | zero =>
    by_cases hn : (badRows P s θ).Nonempty
    · rw [close,dif_pos hn] at h
      dsimp at h
      split at h <;> contradiction
    · have he : s=out := by simpa [close,hn] using h
      subst out
      exact stable_of_empty hn
  | succ n ih =>
    by_cases hn : (badRows P s θ).Nonempty
    · let i := (badRows P s θ).min' hn
      let j := P.first i
      rw [close,dif_pos hn] at h
      change (if s.root i=s.root j then none else close P θ n (merge s i j))=some out at h
      by_cases hd : s.root i=s.root j
      · simp [hd] at h
      · rw [if_neg hd] at h
        exact ih _ h
    · have he : s=out := by simpa [close,hn] using h
      subst out
      exact stable_of_empty hn

theorem close_complete (P : Pattern V) (θ : A) (n : ℕ) (s : State V) (φ : V→A)
    (hs : Solves P θ φ) (hr : Represents s θ φ) (hn : (classes s).card≤n) :
    ∃ out,close P θ n s=some out := by
  induction n generalizing s with
  | zero =>
    by_cases h : (badRows P s θ).Nonempty
    · let i := (badRows P s θ).min' h
      have hp : 0<(classes s).card := Finset.card_pos.mpr ⟨s.root i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩
      omega
    · exact ⟨s,by simp [close,h]⟩
  | succ n ih =>
    by_cases h : (badRows P s θ).Nonempty
    · let i := (badRows P s θ).min' h
      let j := P.first i
      have hb : Bad P s θ i := min_bad P θ s h
      have hshift : φ i=φ j-θ := bad_solution_shift hs hr hb
      have hd : s.root i≠s.root j := by
        intro he
        exact hb.2 (same_class_shift hr he hshift)
      have hr' : Represents (merge s i j) θ φ := (merge_phase_equiv s θ φ i j hd).2 ⟨hr,hshift⟩
      have hdec := merge_decrease s i j hd
      obtain ⟨out,hout⟩ := ih (merge s i j) hr' (by omega)
      refine ⟨out,?_⟩
      unfold close
      rw [dif_pos h]
      change (if s.root i=s.root j then none else close P θ n (merge s i j)) = some out
      rw [if_neg hd,hout]
    · exact ⟨s,by simp [close,h]⟩

def SeparatedOn (D : Finset A) (S : Finset V) (b : V→A) : Prop :=
  ∀ r∈S,∀ r'∈S,r≠r' → ∀ d∈D,∀ d'∈D,b r+d≠b r'+d'

theorem separated_assignment [Infinite A] (D : Finset A) (S : Finset V) :
    ∃ b : V→A,SeparatedOn D S b := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    exact ⟨fun _=>0,by simp [SeparatedOn]⟩
  | @insert a S ha ih =>
    obtain ⟨b,hb⟩ := ih
    let forbid : Finset A := S.biUnion fun r=>D.biUnion fun d=>D.image fun e=>b r+e-d
    obtain ⟨y,hy⟩ := forbid.exists_notMem
    let b' := fun r => if r=a then y else b r
    have hy' : ∀ r∈S,∀ d∈D,∀ e∈D,y+d≠b r+e := by
      intro r hr d hd e he heq
      apply hy
      refine Finset.mem_biUnion.mpr ⟨r,hr,Finset.mem_biUnion.mpr ⟨d,hd,Finset.mem_image.mpr ⟨e,he,?_⟩⟩⟩
      rw [← heq]
      abel
    refine ⟨b',?_⟩
    intro r hr r' hr' hne d hd e he
    rcases Finset.mem_insert.mp hr with hra | hrS
    · subst r
      have hr'S : r'∈S := (Finset.mem_insert.mp hr').resolve_left (Ne.symm hne)
      simpa only [b',if_pos rfl,if_neg (Ne.symm hne)] using hy' r' hr'S d hd e he
    · rcases Finset.mem_insert.mp hr' with hra' | hr'S
      · subst r'
        simpa only [b',if_pos rfl,if_neg hne] using (hy' r hrS e he d hd).symm
      · have hna : r≠a := fun h=>ha (h ▸ hrS)
        have hna' : r'≠a := fun h=>ha (h ▸ hr'S)
        simpa only [b',if_neg hna,if_neg hna'] using hb r hrS r' hr'S hne d hd e he

theorem generic_rep [Infinite A] (s : State V) (θ : A) :
    ∃ φ : V→A, Represents s θ φ ∧ ∀ u v,φ u=φ v ↔ forcedEq s θ u v := by
  let D : Finset A := univ.image fun v : V=>s.offset v • θ
  obtain ⟨b,hb⟩ := separated_assignment D (Finset.univ : Finset V)
  let φ := phase s θ b
  refine ⟨φ,⟨b,fun _=>rfl⟩,?_⟩
  intro u v
  constructor
  · intro he
    have hr : s.root u=s.root v := by
      by_contra hd
      exact hb _ (Finset.mem_univ _) _ (Finset.mem_univ _) hd _
        (Finset.mem_image.mpr ⟨u,Finset.mem_univ _,rfl⟩) _
        (Finset.mem_image.mpr ⟨v,Finset.mem_univ _,rfl⟩) he
    refine ⟨hr,?_⟩
    change b (s.root u)+s.offset u • θ=b (s.root v)+s.offset v • θ at he
    rw [hr] at he
    exact add_left_cancel he
  · exact forced_eq_actual ⟨b,fun _=>rfl⟩

theorem stable_solution [Infinite A] (P : Pattern V) (s : State V) (θ : A)
    (hs : Stable P s θ) : ∃ φ : V→A,Solves P θ φ := by
  obtain ⟨φ,hr,he⟩ := generic_rep s θ
  refine ⟨φ,?_⟩
  intro i hi
  exact forced_shift_actual hr (hs i (fun j hj=>(he j (P.first i)).1 (hi j hj)))

def solve (P : Pattern V) (θ : A) : Option (State V) :=
  close P θ (Fintype.card V) initial

theorem solve_correct [Infinite A] (P : Pattern V) (θ : A) :
    (∃ s,solve P θ=some s) ↔ ∃ φ : V→A,Solves P θ φ := by
  constructor
  · rintro ⟨s,hs⟩
    exact stable_solution P s θ (close_stable P θ _ _ _ hs)
  · rintro ⟨φ,hφ⟩
    exact close_complete P θ _ initial φ hφ (initial_rep θ φ)
      (by unfold classes; simpa using Finset.card_image_le (s := (Finset.univ : Finset V)) (f := (initial : State V).root))

def fiber (s : State V) (r : V) : Finset V := univ.filter fun v=>s.root v=r

def BoundedOffsets (s : State V) : Prop :=
  ∀ u v,s.root u=s.root v →
    s.offset u-s.offset v≤((fiber s (s.root u)).card:ℤ)-1

theorem initial_bounded : BoundedOffsets (initial : State V) := by
  intro u v hr
  have hpos : 0<(fiber (initial : State V) (initial.root u)).card :=
    Finset.card_pos.mpr ⟨u,by simp [fiber,initial]⟩
  have hp : (1:ℤ)≤(fiber (initial : State V) (initial.root u)).card := by exact_mod_cast hpos
  simp [initial] at *
  omega

theorem fiber_subset_merge (s : State V) (i j u : V) :
    fiber s (s.root u)⊆fiber (merge s i j) ((merge s i j).root u) := by
  intro v hv
  have he : s.root v=s.root u := by simpa [fiber] using hv
  simp [fiber,merge,he]

theorem fiber_disjoint (s : State V) {r r' : V} (h : r≠r') :
    Disjoint (fiber s r) (fiber s r') := by
  rw [Finset.disjoint_left]
  intro v hv hv'
  have he : s.root v=r := by simpa [fiber] using hv
  have he' : s.root v=r' := by simpa [fiber] using hv'
  exact h (he.symm.trans he')

theorem merge_cross_card (s : State V) (i j : V) (hr : s.root i≠s.root j) :
    ((fiber s (s.root i)).card:ℤ)+((fiber s (s.root j)).card:ℤ) ≤
      ((fiber (merge s i j) (s.root j)).card:ℤ) := by
  have h1 : fiber s (s.root i)⊆fiber (merge s i j) (s.root j) := by
    have h := fiber_subset_merge s i j i
    simpa [merge] using h
  have h2 : fiber s (s.root j)⊆fiber (merge s i j) (s.root j) := by
    have h := fiber_subset_merge s i j j
    simpa [merge,hr.symm] using h
  have hu := Finset.card_le_card (Finset.union_subset h1 h2)
  rw [Finset.card_union_of_disjoint (fiber_disjoint s hr)] at hu
  exact_mod_cast hu

theorem merge_bounded (s : State V) (i j : V) (hr : s.root i≠s.root j)
    (hb : BoundedOffsets s) : BoundedOffsets (merge s i j) := by
  intro u v huv
  have hu : ((fiber s (s.root u)).card:ℤ)≤((fiber (merge s i j) ((merge s i j).root u)).card:ℤ) :=
    by exact_mod_cast Finset.card_le_card (fiber_subset_merge s i j u)
  have hcross := merge_cross_card s i j hr
  by_cases hui : s.root u=s.root i
  · by_cases hvi : s.root v=s.root i
    · have he : s.root u=s.root v := hui.trans hvi.symm
      have h := hb u v he
      simp only [merge,hui,hvi,if_true] at *
      omega
    · have hvj : s.root v=s.root j := by
        simpa [merge,hui,hvi] using huv.symm
      have h1 := hb u i hui
      have h2 := hb j v hvj.symm
      simp only [merge,hui,hvi,if_true,if_false] at *
      omega
  · by_cases hvi : s.root v=s.root i
    · have huj : s.root u=s.root j := by
        simpa [merge,hui,hvi] using huv
      have h1 := hb u j huj
      have h2 := hb i v hvi.symm
      simp only [merge,hui,hvi,if_true,if_false] at *
      rw [huj] at *
      omega
    · have he : s.root u=s.root v := by simpa [merge,hui,hvi] using huv
      have h := hb u v he
      simp only [merge,hui,hvi,if_false] at *
      omega

theorem offset_diff_bound (s : State V) (hb : BoundedOffsets s) {u v : V}
    (hr : s.root u=s.root v) :
    |s.offset u-s.offset v|≤((Fintype.card V:ℕ):ℤ)-1 := by
  have hu := hb u v hr
  have hv := hb v u hr.symm
  have hcard : ((fiber s (s.root u)).card:ℤ)≤(Fintype.card V:ℤ) := by
    exact_mod_cast Finset.card_le_univ (fiber s (s.root u))
  rw [hr] at hu hcard
  exact abs_le.mpr ⟨by omega,by omega⟩

theorem offset_shift_bound (s : State V) (hb : BoundedOffsets s) {u v : V}
    (hr : s.root u=s.root v) :
    |s.offset u-s.offset v+1|≤(Fintype.card V:ℤ) := by
  have h := abs_le.mp (offset_diff_bound s hb hr)
  exact abs_le.mpr ⟨by omega,by omega⟩

variable {B : Type*} [AddCommGroup B] [DecidableEq B]

def KernelAgreement (N : ℕ) (θ : A) (η : B) : Prop :=
  ∀ k : ℤ,|k|≤(N:ℤ) → (k • θ=0 ↔ k • η=0)

theorem forcedEq_zero (s : State V) (θ : A) (u v : V) :
    forcedEq s θ u v ↔ s.root u=s.root v ∧ (s.offset u-s.offset v) • θ=0 := by
  unfold forcedEq
  simp only [sub_zsmul]
  constructor
  · rintro ⟨hr,h⟩
    exact ⟨hr,by rw [h,add_neg_cancel]⟩
  · rintro ⟨hr,h⟩
    exact ⟨hr,sub_eq_zero.mp (by simpa only [sub_eq_add_neg] using h)⟩

theorem forcedShift_zero (s : State V) (θ : A) (u v : V) :
    forcedShift s θ u v ↔ s.root u=s.root v ∧ (s.offset u-s.offset v+1) • θ=0 := by
  unfold forcedShift
  simp only [add_zsmul,sub_zsmul,one_zsmul]
  constructor
  · rintro ⟨hr,h⟩
    refine ⟨hr,?_⟩
    rw [h]
    abel
  · rintro ⟨hr,h⟩
    refine ⟨hr,?_⟩
    calc
      _ = (s.offset u • θ - s.offset v • θ + θ)+(s.offset v • θ-θ) := by abel
      _ = _ := by simp only [sub_eq_add_neg,h,zero_add]

theorem forcedEq_agree (s : State V) (hs : BoundedOffsets s) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) (u v : V) :
    forcedEq s θ u v ↔ forcedEq s η u v := by
  rw [forcedEq_zero,forcedEq_zero]
  constructor <;> rintro ⟨hr,hz⟩
  · exact ⟨hr,(ha _ (by have h:=offset_diff_bound s hs hr; omega)).1 hz⟩
  · exact ⟨hr,(ha _ (by have h:=offset_diff_bound s hs hr; omega)).2 hz⟩

theorem forcedShift_agree (s : State V) (hs : BoundedOffsets s) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) (u v : V) :
    forcedShift s θ u v ↔ forcedShift s η u v := by
  rw [forcedShift_zero,forcedShift_zero]
  constructor <;> rintro ⟨hr,hz⟩
  · exact ⟨hr,(ha _ (offset_shift_bound s hs hr)).1 hz⟩
  · exact ⟨hr,(ha _ (offset_shift_bound s hs hr)).2 hz⟩

theorem badRows_agree (P : Pattern V) (s : State V) (hs : BoundedOffsets s) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) :
    badRows P s θ=badRows P s η := by
  ext i
  simp only [badRows,Finset.mem_filter,Finset.mem_univ,true_and,Bad,ForcedRow,
    forcedEq_agree s hs θ η ha,forcedShift_agree s hs θ η ha]

theorem close_agree (P : Pattern V) (s : State V) (hs : BoundedOffsets s) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) (n : ℕ) :
    close P θ n s=close P η n s := by
  induction n generalizing s with
  | zero =>
    have he := badRows_agree P s hs θ η ha
    by_cases hθ : (badRows P s θ).Nonempty
    · have hη : (badRows P s η).Nonempty := he ▸ hθ
      rw [close,close,dif_pos hθ,dif_pos hη]
      simp
    · have hη : ¬(badRows P s η).Nonempty := he ▸ hθ
      rw [close,close,dif_neg hθ,dif_neg hη]
  | succ n ih =>
    have he := badRows_agree P s hs θ η ha
    by_cases hθ : (badRows P s θ).Nonempty
    · have hη : (badRows P s η).Nonempty := he ▸ hθ
      let i := (badRows P s θ).min' hθ
      let j := P.first i
      have hi : (badRows P s η).min' hη=i := by
        unfold i
        apply le_antisymm
        · apply Finset.min'_le
          rw [←he]
          exact Finset.min'_mem _ hθ
        · apply Finset.min'_le
          rw [he]
          exact Finset.min'_mem _ hη
      rw [close,close,dif_pos hθ,dif_pos hη]
      change (if s.root i=s.root j then none else close P θ n (merge s i j)) =
        (if s.root ((badRows P s η).min' hη)=s.root (P.first ((badRows P s η).min' hη))
          then none else close P η n (merge s ((badRows P s η).min' hη) (P.first ((badRows P s η).min' hη))))
      rw [hi]
      change (if s.root i=s.root j then none else close P θ n (merge s i j)) =
        (if s.root i=s.root j then none else close P η n (merge s i j))
      by_cases hd : s.root i=s.root j
      · simp [hd]
      · rw [if_neg hd,if_neg hd]
        exact ih _ (merge_bounded s i j hd hs)
    · have hη : ¬(badRows P s η).Nonempty := he ▸ hθ
      rw [close,close,dif_neg hθ,dif_neg hη]

theorem solve_agree (P : Pattern V) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) : solve P θ=solve P η :=
  close_agree P initial initial_bounded θ η ha _

theorem phase_exists_agree [Infinite A] [Infinite B] (P : Pattern V) (θ : A) (η : B)
    (ha : KernelAgreement (Fintype.card V) θ η) :
    (∃ φ : V→A,Solves P θ φ) ↔ ∃ ψ : V→B,Solves P η ψ := by
  rw [← solve_correct,← solve_correct,solve_agree P θ η ha]

theorem kernel_same_order (N : ℕ) (θ : A) (η : B)
    (h : addOrderOf θ=addOrderOf η) : KernelAgreement N θ η := by
  intro k hk
  rw [←addOrderOf_dvd_iff_zsmul_eq_zero,←addOrderOf_dvd_iff_zsmul_eq_zero,h]

theorem kernel_generic (N : ℕ) (θ : A) (h : addOrderOf θ=0 ∨ N<addOrderOf θ) :
    ∀ k : ℤ, |k|≤(N:ℤ) → (k • θ=0 ↔ k=0) := by
  intro k hk
  constructor
  · intro hz
    have hd := addOrderOf_dvd_iff_zsmul_eq_zero.mpr hz
    rcases h with h0 | hN
    · simpa [h0] using hd
    · by_contra hn
      have hab := Int.natAbs_le_of_dvd_ne_zero hd hn
      simp only [Int.natAbs_natCast] at hab
      have hc : (addOrderOf θ:ℤ)≤(k.natAbs:ℤ) := by exact_mod_cast hab
      rw [Int.natCast_natAbs] at hc
      omega
  · rintro rfl
    simp

theorem generic_agreement (N : ℕ) (θ : A) (η : B)
    (hθ : addOrderOf θ=0 ∨ N<addOrderOf θ)
    (hη : addOrderOf η=0 ∨ N<addOrderOf η) :
    KernelAgreement N θ η := by
  intro k hk
  exact (kernel_generic N θ hθ k hk).trans (kernel_generic N η hη k hk).symm

theorem solve_same_order (P : Pattern V) (θ : A) (η : B)
    (h : addOrderOf θ=addOrderOf η) : solve P θ=solve P η :=
  solve_agree P θ η (kernel_same_order _ θ η h)

theorem solve_generic_order (P : Pattern V) (θ : A) (η : B)
    (hθ : addOrderOf θ=0 ∨ Fintype.card V<addOrderOf θ)
    (hη : addOrderOf η=0 ∨ Fintype.card V<addOrderOf η) : solve P θ=solve P η :=
  solve_agree P θ η (generic_agreement _ θ η hθ hη)

end PhaseClosure

#print axioms PhaseClosure.Pattern
#print axioms PhaseClosure.State
#print axioms PhaseClosure.initial
#print axioms PhaseClosure.phase
#print axioms PhaseClosure.Represents
#print axioms PhaseClosure.forcedEq
#print axioms PhaseClosure.forcedShift
#print axioms PhaseClosure.ForcedRow
#print axioms PhaseClosure.Bad
#print axioms PhaseClosure.badRows
#print axioms PhaseClosure.Solves
#print axioms PhaseClosure.Stable
#print axioms PhaseClosure.merge
#print axioms PhaseClosure.classes
#print axioms PhaseClosure.initial_rep
#print axioms PhaseClosure.forced_eq_actual
#print axioms PhaseClosure.forced_shift_actual
#print axioms PhaseClosure.same_class_shift
#print axioms PhaseClosure.merge_phase_equiv
#print axioms PhaseClosure.merge_classes
#print axioms PhaseClosure.merge_decrease
#print axioms PhaseClosure.close
#print axioms PhaseClosure.min_bad
#print axioms PhaseClosure.stable_of_empty
#print axioms PhaseClosure.bad_solution_shift
#print axioms PhaseClosure.close_stable
#print axioms PhaseClosure.close_complete
#print axioms PhaseClosure.SeparatedOn
#print axioms PhaseClosure.separated_assignment
#print axioms PhaseClosure.generic_rep
#print axioms PhaseClosure.stable_solution
#print axioms PhaseClosure.solve
#print axioms PhaseClosure.solve_correct
#print axioms PhaseClosure.fiber
#print axioms PhaseClosure.BoundedOffsets
#print axioms PhaseClosure.initial_bounded
#print axioms PhaseClosure.fiber_subset_merge
#print axioms PhaseClosure.fiber_disjoint
#print axioms PhaseClosure.merge_cross_card
#print axioms PhaseClosure.merge_bounded
#print axioms PhaseClosure.offset_diff_bound
#print axioms PhaseClosure.offset_shift_bound
#print axioms PhaseClosure.KernelAgreement
#print axioms PhaseClosure.forcedEq_zero
#print axioms PhaseClosure.forcedShift_zero
#print axioms PhaseClosure.forcedEq_agree
#print axioms PhaseClosure.forcedShift_agree
#print axioms PhaseClosure.badRows_agree
#print axioms PhaseClosure.close_agree
#print axioms PhaseClosure.solve_agree
#print axioms PhaseClosure.phase_exists_agree
#print axioms PhaseClosure.kernel_same_order
#print axioms PhaseClosure.kernel_generic
#print axioms PhaseClosure.generic_agreement
#print axioms PhaseClosure.solve_same_order
#print axioms PhaseClosure.solve_generic_order
