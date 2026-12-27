import BicircularPath
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Option
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Tactic

open Finset
namespace FerrersCounts
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p
variable {R C : Type*}

/-- A marked Ferrers template, in arbitrary finite column labels. -/
structure Template (R C : Type*) where
  row : R → Finset C
  first : C
  last : C
  first_ne_last : first ≠ last
  last_absent : ∀ i, last ∉ row i

def col [Fintype R] (A : R → Finset C) (c : C) : ℕ :=
  ∑ i, if c ∈ A i then 1 else 0

def Defect [Fintype R] (F : Template R C) (j : C) (A : R → Finset C) : Prop :=
  (∀ i, (A i).card = (F.row i).card) ∧
  ∀ c, col A c + (if c=F.first then 1 else 0) =
    col F.row c + (if c=j then 1 else 0)

abbrev Tables [Fintype R] (F : Template R C) (j : C) :=
  {A : R → Finset C // Defect F j A}

def count [Fintype R] (F : Template R C) (j : C) : ℕ := Nat.card (Tables F j)

theorem col_last_zero [Fintype R] (F : Template R C) : col F.row F.last=0 := by
  simp [col,F.last_absent]

theorem defect_last_zero [Fintype R] (F : Template R C) {j : C} (hj : j≠F.last)
    {A : R → Finset C} (hA : Defect F j A) :
    ∀ i, F.last ∉ A i := by
  have h := hA.2 F.last
  rw [col_last_zero] at h
  simp [F.first_ne_last.symm,hj.symm] at h
  intro i hi
  have hle : (if F.last ∈ A i then 1 else 0) ≤ col A F.last :=
    Finset.single_le_sum (f := fun i => if F.last ∈ A i then 1 else 0)
      (fun _ _ => Nat.zero_le _) (mem_univ i)
  simp [hi,h] at hle

def addRow [Fintype C] (F : Template R C) : Template (Option R) C where
  row := fun i => i.elim (univ.erase F.last) F.row
  first := F.first
  last := F.last
  first_ne_last := F.first_ne_last
  last_absent := by intro i; cases i <;> simp [F.last_absent]

def appendCol (F : Template R C) : Template R (Option C) where
  row := fun i => (F.row i).map Function.Embedding.some
  first := some F.first
  last := none
  first_ne_last := by simp
  last_absent := by simp

def extendRow (A : R → Finset C) (s : Finset C) : Option R → Finset C :=
  fun i => i.elim s A

theorem col_extendRow [Fintype R] (A : R → Finset C) (s : Finset C) (c : C) :
    col (extendRow A s) c = col A c + if c∈s then 1 else 0 := by
  unfold col
  rw [Fintype.sum_option]
  simp only [extendRow,Option.elim_none,Option.elim_some]
  exact Nat.add_comm _ _

theorem new_row_unique_hole [Fintype C] (F : Template R C) (s : Finset C)
    (h : s.card=(univ.erase F.last).card) : ∃! a : C, s=univ.erase a := by
  classical
  have hcard : (univ \ s).card=1 := by
    rw [card_sdiff_of_subset (subset_univ _),card_univ]
    rw [card_erase_of_mem (mem_univ _),card_univ] at h
    have hp : 0 < Fintype.card C := Fintype.card_pos_iff.mpr ⟨F.last⟩
    omega
  obtain ⟨a,ha⟩ := card_eq_one.mp hcard
  have he : s=univ.erase a := by
    ext x
    have hh : x ∉ s ↔ x=a := by
      have := congrArg (fun t : Finset C => x ∈ t) ha
      simpa using this
    simp [← hh]
  refine ⟨a,he,?_⟩
  intro b hb
  have hm : b ∉ s := by rw [hb]; simp
  rw [he] at hm
  simpa using hm

theorem defect_addRow_last_iff [Fintype R] [Fintype C] (F : Template R C)
    (A : R → Finset C) (a : C) :
    Defect (addRow F) F.last (extendRow A (univ.erase a)) ↔ Defect F a A := by
  classical
  unfold Defect
  have he : (addRow F).row = extendRow F.row (univ.erase F.last) := rfl
  simp only [extendRow,addRow,Option.forall,Option.elim_none,Option.elim_some]
  -- revert to full col equation with projection
  constructor
  · rintro ⟨⟨_,hr⟩,hc⟩
    refine ⟨hr,?_⟩
    intro c
    have hh := hc c
    change col (extendRow A (univ.erase a)) c + (if c=F.first then 1 else 0) =
      col (extendRow F.row (univ.erase F.last)) c + (if c=F.last then 1 else 0) at hh
    rw [col_extendRow,col_extendRow] at hh
    simp only [mem_erase,mem_univ,and_true] at hh
    have ha : (if c≠a then 1 else 0)+(if c=a then 1 else 0)=1 := by by_cases h:c=a <;> simp [h]
    have hl : (if c≠F.last then 1 else 0)+(if c=F.last then 1 else 0)=1 := by by_cases h:c=F.last <;> simp [h]
    omega
  · rintro ⟨hr,hc⟩
    refine ⟨⟨by simp,hr⟩,?_⟩
    intro c
    have hh := hc c
    change col (extendRow A (univ.erase a)) c + (if c=F.first then 1 else 0) =
      col (extendRow F.row (univ.erase F.last)) c + (if c=F.last then 1 else 0)
    rw [col_extendRow,col_extendRow]
    simp only [mem_erase,mem_univ,and_true]
    have ha : (if c≠a then 1 else 0)+(if c=a then 1 else 0)=1 := by by_cases h:c=a <;> simp [h]
    have hl : (if c≠F.last then 1 else 0)+(if c=F.last then 1 else 0)=1 := by by_cases h:c=F.last <;> simp [h]
    omega

theorem defect_addRow_old_iff [Fintype R] [Fintype C] (F : Template R C)
    (A : R → Finset C) (j : C) :
    Defect (addRow F) j (extendRow A (univ.erase F.last)) ↔ Defect F j A := by
  classical
  unfold Defect
  constructor
  · rintro ⟨hr,hc⟩
    refine ⟨fun i => hr (some i),?_⟩
    intro c
    have hh := hc c
    change col (extendRow A (univ.erase F.last)) c + (if c=F.first then 1 else 0) =
      col (extendRow F.row (univ.erase F.last)) c + (if c=j then 1 else 0) at hh
    rw [col_extendRow,col_extendRow] at hh
    omega
  · rintro ⟨hr,hc⟩
    refine ⟨?_,?_⟩
    · intro i
      cases i <;> simp [extendRow,addRow,hr]
    · intro c
      have hh := hc c
      change col (extendRow A (univ.erase F.last)) c + (if c=F.first then 1 else 0) =
        col (extendRow F.row (univ.erase F.last)) c + (if c=j then 1 else 0)
      rw [col_extendRow,col_extendRow]
      omega

def removeRow (A : Option R → Finset C) : R → Finset C := fun i => A (some i)

theorem extend_removeRow (A : Option R → Finset C) : extendRow (removeRow A) (A none)=A := by
  funext i; cases i <;> rfl

def rowLastEquiv [Fintype R] [Fintype C] (F : Template R C) :
    Tables (addRow F) F.last ≃ Σ a : C, Tables F a := by
  classical
  let hole (A : Tables (addRow F) F.last) := Classical.choose
    (new_row_unique_hole F (A.val none) (A.prop.1 none)).exists
  have hhole (A : Tables (addRow F) F.last) : A.val none=univ.erase (hole A) :=
    Classical.choose_spec (new_row_unique_hole F (A.val none) (A.prop.1 none)).exists
  let f : Tables (addRow F) F.last → Σ a : C, Tables F a := fun A =>
    ⟨hole A,⟨removeRow A.val,
      (defect_addRow_last_iff F _ _).mp (by rw [← hhole A,extend_removeRow]; exact A.prop)⟩⟩
  let g : (Σ a : C, Tables F a) → Tables (addRow F) F.last := fun p =>
    ⟨extendRow p.2.val (univ.erase p.1),(defect_addRow_last_iff F _ _).mpr p.2.prop⟩
  refine ⟨f,g,?_,?_⟩
  · intro A
    apply Subtype.ext
    change extendRow (removeRow A.val) (univ.erase (hole A))=A.val
    rw [← hhole A,extend_removeRow]
  · rintro ⟨a,A⟩
    have ha : hole (g ⟨a,A⟩)=a := by
      have he := hhole (g ⟨a,A⟩)
      change univ.erase a = univ.erase (hole (g ⟨a,A⟩)) at he
      have hn : hole (g ⟨a,A⟩) ∉ (univ.erase a : Finset C) := by rw [he]; simp
      simpa using hn
    unfold f
    apply Sigma.ext
    · exact ha
    · have hp : ∀ x, Defect F (hole (g ⟨a,A⟩)) x ↔ Defect F a x := by intro x; rw [ha]
      exact (Subtype.heq_iff_coe_eq hp).mpr rfl

def rowOldEquiv [Fintype R] [Fintype C] (F : Template R C) (j : C) (hj : j ≠ F.last) :
    Tables (addRow F) j ≃ Tables F j := by
  classical
  have hlast (A : Tables (addRow F) j) : A.val none=univ.erase F.last := by
    have hc := A.prop.1 none
    obtain ⟨a,ha,_⟩ := new_row_unique_hole F (A.val none) hc
    have hn := defect_last_zero (addRow F) hj A.prop none
    rw [ha] at hn
    have he : F.last=a := by simpa using hn
    rwa [← he] at ha
  let f : Tables (addRow F) j → Tables F j := fun A =>
    ⟨removeRow A.val,(defect_addRow_old_iff F _ j).mp (by rw [← hlast A,extend_removeRow]; exact A.prop)⟩
  let g : Tables F j → Tables (addRow F) j := fun A =>
    ⟨extendRow A.val (univ.erase F.last),(defect_addRow_old_iff F _ j).mpr A.prop⟩
  refine ⟨f,g,?_,?_⟩
  · intro A
    apply Subtype.ext
    change extendRow (removeRow A.val) (univ.erase F.last)=A.val
    rw [← hlast A,extend_removeRow]
  · intro A
    rfl

theorem count_row_last [Fintype R] [Fintype C] (F : Template R C) :
    count (addRow F) F.last = ∑ j : C, count F j := by
  classical
  unfold count
  rw [Nat.card_congr (rowLastEquiv F),Nat.card_sigma]

theorem count_row_other [Fintype R] [Fintype C] (F : Template R C) (j : C) (hj : j≠F.last) :
    count (addRow F) j=count F j := Nat.card_congr (rowOldEquiv F j hj)

def liftCol (A : R → Finset C) : R → Finset (Option C) :=
  fun i => (A i).map Function.Embedding.some

def removeCol (A : R → Finset (Option C)) : R → Finset C :=
  fun i => (A i).eraseNone

theorem lift_removeCol (A : R → Finset (Option C)) (h : ∀ i, none ∉ A i) :
    liftCol (removeCol A)=A := by
  classical
  funext i
  change (A i).eraseNone.map Function.Embedding.some=A i
  rw [map_some_eraseNone,erase_eq_of_notMem (h i)]

theorem col_lift_some [Fintype R] (A : R → Finset C) (c : C) :
    col (liftCol A) (some c)=col A c := by
  unfold col
  apply sum_congr rfl
  intro i _
  simp [liftCol]
theorem col_lift_none [Fintype R] (A : R → Finset C) :
    col (liftCol A) none=0 := by simp [col,liftCol]

theorem defect_append_some_iff [Fintype R] (F : Template R C) (A : R → Finset C) (j : C) :
    Defect (appendCol F) (some j) (liftCol A) ↔ Defect F j A := by
  classical
  constructor
  · rintro ⟨hr,hc⟩
    refine ⟨fun i => by simpa [appendCol,liftCol] using hr i,?_⟩
    intro c
    have h := hc (some c)
    rw [show (appendCol F).first = some F.first by rfl,
        show (appendCol F).row=liftCol F.row by rfl,col_lift_some,col_lift_some] at h
    simpa using h
  · rintro ⟨hr,hc⟩
    refine ⟨fun i => by simpa [appendCol,liftCol] using hr i,?_⟩
    rintro (_|c)
    · rw [show (appendCol F).first = some F.first by rfl,
          show (appendCol F).row=liftCol F.row by rfl,col_lift_none,col_lift_none]
      simp
    · rw [show (appendCol F).first = some F.first by rfl,
          show (appendCol F).row=liftCol F.row by rfl,col_lift_some,col_lift_some]
      simpa using hc c

def appendOldEquiv [Fintype R] (F : Template R C) (j : C) :
    Tables (appendCol F) (some j) ≃ Tables F j := by
  classical
  have hnone (A : Tables (appendCol F) (some j)) (i : R) : none∉A.val i :=
    defect_last_zero (appendCol F) (by simp [appendCol]) A.prop i
  let f : Tables (appendCol F) (some j) → Tables F j := fun A =>
    ⟨removeCol A.val,(defect_append_some_iff F _ j).mp (by rw [lift_removeCol A.val (hnone A)]; exact A.prop)⟩
  let g : Tables F j → Tables (appendCol F) (some j) := fun A =>
    ⟨liftCol A.val,(defect_append_some_iff F _ j).mpr A.prop⟩
  refine ⟨f,g,?_,?_⟩
  · intro A
    exact Subtype.ext (lift_removeCol A.val (hnone A))
  · intro A
    apply Subtype.ext
    funext i
    exact eraseNone_map_some _

theorem count_append_old [Fintype R] (F : Template R C) (j : C) :
    count (appendCol F) (some j)=count F j :=
  Nat.card_congr (appendOldEquiv F j)

/-- Swap the two zero-template columns in the appended template, fixing its first. -/
def swapLast (F : Template R C) : Option C ≃ Option C := Equiv.swap none (some F.last)

theorem swap_invol (F : Template R C) (c : Option C) :
    swapLast F (swapLast F c)=c := by simp [swapLast]
theorem swap_none (F : Template R C) : swapLast F none=some F.last := Equiv.swap_apply_left _ _
theorem swap_oldlast (F : Template R C) : swapLast F (some F.last)=none := Equiv.swap_apply_right _ _
theorem swap_other (F : Template R C) (c : Option C) (hn : c≠none) (hl : c≠some F.last) :
    swapLast F c=c := by exact Equiv.swap_apply_of_ne_of_ne hn hl
theorem swap_first (F : Template R C) : swapLast F (some F.first)=some F.first :=
  swap_other F _ (by simp) (by simpa using F.first_ne_last)

def swapTable (F : Template R C) (A : R → Finset (Option C)) : R → Finset (Option C) :=
  fun i => (A i).map (swapLast F).toEmbedding

theorem swapTable_invol (F : Template R C) (A : R → Finset (Option C)) :
    swapTable F (swapTable F A)=A := by
  classical
  funext i
  ext c
  simp only [swapTable,mem_map,Equiv.toEmbedding_apply]
  constructor
  · rintro ⟨x,⟨y,hy,hye⟩,hxc⟩
    rwa [← hxc,← hye,swap_invol] 
  · intro hc
    exact ⟨swapLast F c,⟨c,hc,rfl⟩,swap_invol F c⟩

theorem col_swap [Fintype R] (F : Template R C) (A : R → Finset (Option C)) (c : Option C) :
    col (swapTable F A) c=col A (swapLast F c) := by
  classical
  unfold col
  apply sum_congr rfl
  intro i _
  have he : c∈swapTable F A i ↔ swapLast F c∈A i := by
    simp only [swapTable,mem_map,Equiv.toEmbedding_apply]
    constructor
    · rintro ⟨x,hx,rfl⟩
      rwa [swap_invol]
    · intro h
      exact ⟨swapLast F c,h,swap_invol F c⟩
  simp [he]

theorem template_col_swap [Fintype R] (F : Template R C) (c : Option C) :
    col (appendCol F).row (swapLast F c)=col (appendCol F).row c := by
  by_cases hn : c=none
  · subst c
    simp [swap_none,appendCol,col,F.last_absent]
  · by_cases hl : c=some F.last
    · subst c
      simp [swap_oldlast,appendCol,col,F.last_absent]
    · rw [swap_other F c hn hl]

theorem swap_defect [Fintype R] (F : Template R C) (j : Option C) {A : R → Finset (Option C)}
    (h : Defect (appendCol F) j A) :
    Defect (appendCol F) (swapLast F j) (swapTable F A) := by
  classical
  refine ⟨fun i => by simp [swapTable,h.1 i],?_⟩
  intro c
  have hc := h.2 (swapLast F c)
  rw [col_swap,← template_col_swap F c]
  rw [show (appendCol F).first=some F.first by rfl]
  rw [show (appendCol F).first=some F.first by rfl] at hc
  have he₁ : swapLast F c=some F.first ↔ c=some F.first := by
    constructor
    · intro h
      have hh := congrArg (swapLast F) h
      simpa [swap_invol,swap_first] using hh
    · intro h
      rw [h,swap_first]
  have he₂ : swapLast F c=j ↔ c=swapLast F j := by
    constructor
    · intro h
      have hh := congrArg (swapLast F) h
      simpa [swap_invol] using hh
    · intro h
      rw [h,swap_invol]
  simp only [he₁,he₂] at hc
  split_ifs at hc ⊢ <;> omega

def appendLastEquiv [Fintype R] (F : Template R C) :
    Tables (appendCol F) none ≃ Tables (appendCol F) (some F.last) where
  toFun A := ⟨swapTable F A.val,by rw [← swap_none F]; exact swap_defect F none A.prop⟩
  invFun A := ⟨swapTable F A.val,by rw [← swap_oldlast F]; exact swap_defect F (some F.last) A.prop⟩
  left_inv A := Subtype.ext (swapTable_invol F A.val)
  right_inv A := Subtype.ext (swapTable_invol F A.val)

theorem count_append_last [Fintype R] (F : Template R C) :
    count (appendCol F) none=count F F.last :=
  (Nat.card_congr (appendLastEquiv F)).trans (count_append_old F F.last)

def S [Fintype R] (F : Template R C) : ℕ := count F F.last
def D [Fintype R] [Fintype C] (F : Template R C) : ℕ := ∑ j ∈ univ.erase F.last, count F j

theorem sum_defect [Fintype R] [Fintype C] (F : Template R C) :
    ∑ j : C, count F j = S F+D F := by
  classical
  unfold S D
  rw [add_comm,Finset.sum_erase_add _ _ (mem_univ _)]

theorem row_transition [Fintype R] [Fintype C] (F : Template R C) :
    S (addRow F)=S F+D F ∧ D (addRow F)=D F := by
  constructor
  · exact (count_row_last F).trans (sum_defect F)
  · unfold D
    change ∑ j ∈ univ.erase F.last, count (addRow F) j = ∑ j ∈ univ.erase F.last,count F j
    apply sum_congr rfl
    intro j hj
    exact count_row_other F j (mem_erase.mp hj).1

theorem column_transition [Fintype R] [Fintype C] (F : Template R C) :
    S (appendCol F)=S F ∧ D (appendCol F)=D F+S F := by
  constructor
  · exact count_append_last F
  · have he := sum_defect (appendCol F)
    rw [Fintype.sum_option,count_append_last] at he
    simp_rw [count_append_old] at he
    rw [sum_defect] at he
    have hs : S (appendCol F)=S F := count_append_last F
    change S F+ (S F+D F)=S (appendCol F)+D (appendCol F) at he
    omega

structure Data where
  Rows : Type
  Cols : Type
  [fr : Fintype Rows]
  [fc : Fintype Cols]
  F : Template Rows Cols
attribute [instance] Data.fr Data.fc

def baseTemplate : Template Unit Bool where
  row := fun _ => {false}
  first := false
  last := true
  first_ne_last := by decide
  last_absent := by simp

def base : Data := {Rows := Unit, Cols := Bool,F := baseTemplate}
def rowStep (P : Data) : Data :=
  {Rows := Option P.Rows,Cols := P.Cols,F := addRow P.F}
def colStep (P : Data) : Data :=
  {Rows := P.Rows,Cols := Option P.Cols,F := appendCol P.F}

def Data.s (P : Data) : ℕ := S P.F
def Data.d (P : Data) : ℕ := D P.F
def Data.size (P : Data) : ℕ := Nat.card P.Rows+Nat.card P.Cols

theorem base_defect_iff (j : Bool) (A : Unit → Finset Bool) :
    Defect baseTemplate j A ↔ A ()={j} := by
  classical
  have hcol (c : Bool) : col A c = if c∈A () then 1 else 0 := by
    unfold col
    rw [Fintype.sum_unique]
    by_cases h : c∈A () <;> simp [h]
  have hf (c : Bool) : col baseTemplate.row c = if c=false then 1 else 0 := by
    unfold col
    rw [Fintype.sum_unique]
    simp [baseTemplate]
  constructor
  · intro h
    have hj : j∈A () := by
      by_contra hn
      have hh := h.2 j
      rw [hf,hcol] at hh
      cases j <;> simp [baseTemplate,hn] at hh
    have hcard : (A ()).card=1 := by simpa [baseTemplate] using h.1 ()
    apply Eq.symm
    apply eq_of_subset_of_card_le
    · simpa using hj
    · simp [hcard]
  · intro h
    refine ⟨fun i => by cases i; simp [h,baseTemplate],?_⟩
    intro c
    rw [hcol,hf,h]
    cases c <;> cases j <;> simp [baseTemplate]

theorem base_count (j : Bool) : count baseTemplate j=1 := by
  let e : Tables baseTemplate j ≃ Unit :=
    { toFun := fun _ => (),invFun := fun _ => ⟨fun _ => {j},(base_defect_iff j _).mpr rfl⟩
      left_inv := fun A => Subtype.ext (by funext i; cases i; exact ((base_defect_iff j _).mp A.prop).symm)
      right_inv := fun _ => rfl }
  exact (Nat.card_congr e).trans (by simp)

theorem base_counts : base.s=1 ∧ base.d=1 ∧ base.size=3 := by
  constructor
  · exact base_count true
  constructor
  · have h := sum_defect baseTemplate
    simp_rw [base_count] at h
    simp at h
    have hs : S baseTemplate=1 := base_count true
    change D baseTemplate=1
    omega
  · simp [Data.size,base]

theorem rowStep_counts (P : Data) :
    (rowStep P).s=P.s+P.d ∧ (rowStep P).d=P.d ∧ (rowStep P).size=P.size+1 := by
  obtain ⟨hS,hD⟩ := row_transition P.F
  exact ⟨hS,hD,by simp [Data.size,rowStep,Fintype.card_option]; omega⟩

theorem colStep_counts (P : Data) :
    (colStep P).s=P.s ∧ (colStep P).d=P.d+P.s ∧ (colStep P).size=P.size+1 := by
  obtain ⟨hS,hD⟩ := column_transition P.F
  exact ⟨hS,hD,by simp [Data.size,colStep,Fintype.card_option]; omega⟩

def build : List Bool → Data
  | [] => base
  | b::bs => if b then rowStep (build bs) else colStep (build bs)

theorem build_size (ops : List Bool) : (build ops).size=ops.length+3 := by
  induction ops with
  | nil => exact base_counts.2.2
  | cons b bs ih =>
    cases b
    · simp [build,(colStep_counts (build bs)).2.2,ih]
    · simp [build,(rowStep_counts (build bs)).2.2,ih]

theorem build_matches_bicircular (ops : List Bool) :
    (build ops).s=(BicircularPath.build ops).B ∧
    (build ops).d=(BicircularPath.build ops).R ∧
    (build ops).size=(BicircularPath.build ops).m+2 := by
  induction ops with
  | nil =>
    obtain ⟨hS,hD,hn⟩ := base_counts
    obtain ⟨hR,hB,_,hm⟩ := BicircularPath.base_counts
    simp only [build,BicircularPath.build]
    exact ⟨hS.trans hB.symm,hD.trans hR.symm,by omega⟩
  | cons a ops ih =>
    cases a
    · obtain ⟨hS,hD,hn⟩ := colStep_counts (build ops)
      obtain ⟨hR,hB,_,hm⟩ := BicircularPath.bridge_counts (BicircularPath.build ops)
      simp only [build,BicircularPath.build,Bool.false_eq_true,if_false]
      rw [hS,hD,hn,hR,hB,hm,ih.1,ih.2.1,ih.2.2]
      omega
    · obtain ⟨hS,hD,hn⟩ := rowStep_counts (build ops)
      obtain ⟨hR,hB,_,hm⟩ := BicircularPath.loop_counts (BicircularPath.build ops)
      simp only [build,BicircularPath.build,if_true]
      rw [hS,hD,hn,hR,hB,hm,ih.1,ih.2.1,ih.2.2]
      omega

theorem build_counts_positive (ops : List Bool) : 0<(build ops).s ∧ 0<(build ops).d := by
  induction ops with
  | nil => rw [build,base_counts.1,base_counts.2.1]; decide
  | cons a ops ih =>
    cases a
    · obtain ⟨hS,hD,_⟩ := colStep_counts (build ops)
      simp only [build,Bool.false_eq_true,if_false,hS,hD]
      omega
    · obtain ⟨hS,hD,_⟩ := rowStep_counts (build ops)
      simp only [build,if_true,hS,hD]
      omega

theorem all_coprime_counts (s d : ℕ) (hs : 0<s) (hd : 0<d) (hc : Nat.Coprime d s) :
    ∃ ops : List Bool, (build ops).s=s ∧ (build ops).d=d ∧
      (build ops).size=BicircularPath.euclidQ d s+2 := by
  obtain ⟨ops,hR,hB,hm,_⟩ := BicircularPath.actual_quotient_pair d s hd hs hc
  obtain ⟨hS,hD,hn⟩ := build_matches_bicircular ops
  exact ⟨ops,hS.trans hB,hD.trans hR,by rw [hn,hm]⟩

def SameMargins [Fintype R] (A B : R → Finset C) : Prop :=
  (∀ i, (A i).card=(B i).card) ∧ ∀ j, col A j=col B j

abbrev MarginTables [Fintype R] (A : R → Finset C) := {B : R → Finset C // SameMargins B A}
def marginCount [Fintype R] (A : R → Finset C) : ℕ := Nat.card (MarginTables A)

theorem sameMargins_defect_iff [Fintype R] (F : Template R C) (j : C) (A₀ A : R → Finset C)
    (h₀ : Defect F j A₀) :
    SameMargins A A₀ ↔ Defect F j A := by
  constructor
  · rintro ⟨hr,hc⟩
    exact ⟨fun i => (hr i).trans (h₀.1 i),fun c => by rw [hc]; exact h₀.2 c⟩
  · intro h
    refine ⟨fun i => (h.1 i).trans (h₀.1 i).symm,?_⟩
    intro c
    have h₁ := h.2 c
    have h₂ := h₀.2 c
    omega

theorem count_to_marginCount [Fintype R] (F : Template R C) (j : C) (A₀ : R → Finset C)
    (h₀ : Defect F j A₀) : marginCount A₀=count F j :=
  Nat.card_congr (Equiv.subtypeEquivRight (fun A => sameMargins_defect_iff F j A₀ A h₀))

structure MarginData where
  Rows : Type
  Cols : Type
  [fr : Fintype Rows]
  [fc : Fintype Cols]
  A : Rows → Finset Cols
attribute [instance] MarginData.fr MarginData.fc

def Marg (ops : List Bool) : MarginData := by
  let P := build ops
  have h : 0<Nat.card (Tables P.F P.F.last) := (build_counts_positive ops).1
  let A := Classical.choice (Finite.card_pos_iff.mp h)
  exact {Rows := P.Rows,Cols := P.Cols,A := A.val}

theorem margin_matches (ops : List Bool) :
    marginCount (Marg ops).A=(build ops).s ∧
    Nat.card (Marg ops).Rows+Nat.card (Marg ops).Cols=(build ops).size := by
  exact ⟨count_to_marginCount _ _ _ (Classical.choice (Finite.card_pos_iff.mp
    (show 0<Nat.card (Tables (build ops).F (build ops).F.last) from (build_counts_positive ops).1))).prop,rfl⟩

theorem total_rows_cols [Fintype R] [Fintype C] (A : R → Finset C) :
    ∑ i, (A i).card = ∑ c, col A c := by
  classical
  unfold col
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro i _
  simp

def crossTable [Fintype C] (G : SimpleGraph (R⊕C)) (i : R) : Finset C :=
  univ.filter (fun j => G.Adj (Sum.inl i) (Sum.inr j))

def splitGraph (A : R → Finset C) : SimpleGraph (R⊕C) where
  Adj u v := match u,v with
    | Sum.inl i,Sum.inl k => i≠k
    | Sum.inr _,Sum.inr _ => False
    | Sum.inl i,Sum.inr j => j∈A i
    | Sum.inr j,Sum.inl i => j∈A i
  symm := by intro a b; cases a <;> cases b <;> simp [ne_comm]
  loopless := ⟨by intro a; cases a <;> simp⟩

theorem cross_split [Fintype C] (A : R → Finset C) : crossTable (splitGraph A)=A := by
  funext i
  ext j
  simp [crossTable,splitGraph]

theorem degree_left [Fintype R] [Fintype C] (G : SimpleGraph (R⊕C)) (i : R) :
    G.degree (Sum.inl i) = (G.comap Sum.inl).degree i + (crossTable G i).card := by
  classical
  have he : G.neighborFinset (Sum.inl i) =
      ((G.comap Sum.inl).neighborFinset i).disjSum (crossTable G i) := by
    ext (_|c) <;> simp [SimpleGraph.mem_neighborFinset,crossTable,SimpleGraph.comap]
  rw [← SimpleGraph.card_neighborFinset_eq_degree,he,card_disjSum,SimpleGraph.card_neighborFinset_eq_degree]

theorem degree_right [Fintype R] [Fintype C] (G : SimpleGraph (R⊕C)) (j : C) :
    G.degree (Sum.inr j) = col (crossTable G) j + (G.comap Sum.inr).degree j := by
  classical
  have he : G.neighborFinset (Sum.inr j) =
      (univ.filter fun i => j∈crossTable G i).disjSum ((G.comap Sum.inr).neighborFinset j) := by
    ext (_|c) <;> simp [SimpleGraph.mem_neighborFinset,crossTable,SimpleGraph.comap,SimpleGraph.adj_comm]
  rw [← SimpleGraph.card_neighborFinset_eq_degree,he,card_disjSum,SimpleGraph.card_neighborFinset_eq_degree]
  simp [col]

def DegreeOK [Fintype R] [Fintype C] (A : R → Finset C) (G : SimpleGraph (R⊕C)) : Prop :=
  (∀ i, G.degree (Sum.inl i)=Fintype.card R-1+(A i).card) ∧
  ∀ j, G.degree (Sum.inr j)=col A j

theorem splitGraph_degree [Fintype R] [Fintype C] (A : R → Finset C) :
    DegreeOK A (splitGraph A) := by
  classical
  constructor
  · intro i
    rw [degree_left,cross_split]
    congr 1
    rw [← SimpleGraph.card_neighborFinset_eq_degree]
    have he : ((splitGraph A).comap Sum.inl : SimpleGraph R).neighborFinset i = univ.erase i := by
      ext v
      simp [SimpleGraph.mem_neighborFinset,splitGraph,SimpleGraph.comap,ne_comm]
    rw [he,card_erase_of_mem (mem_univ _),card_univ]
  · intro j
    rw [degree_right,cross_split]
    rw [← SimpleGraph.card_neighborFinset_eq_degree]
    have he : ((splitGraph A).comap Sum.inr : SimpleGraph C).neighborFinset j = ∅ := by
      ext v
      simp [SimpleGraph.mem_neighborFinset,splitGraph,SimpleGraph.comap]
    simp [he]

theorem force_split [Fintype R] [Fintype C] {A : R → Finset C} {G : SimpleGraph (R⊕C)}
    (h : DegreeOK A G) :
    (∀ i k : R, i≠k → G.Adj (Sum.inl i) (Sum.inl k)) ∧
    (∀ j l : C, ¬ G.Adj (Sum.inr j) (Sum.inr l)) := by
  classical
  let U : SimpleGraph R := G.comap Sum.inl
  let W : SimpleGraph C := G.comap Sum.inr
  let X := crossTable G
  have hleft (i : R) : U.degree i+(X i).card = Fintype.card R-1+(A i).card := by
    rw [← degree_left]; exact h.1 i
  have hright (j : C) : col X j+W.degree j=col A j := by
    rw [← degree_right]; exact h.2 j
  have hsumL := sum_congr (s₁ := (univ : Finset R)) rfl (fun i _ => hleft i)
  have hsumR := sum_congr (s₁ := (univ : Finset C)) rfl (fun j _ => hright j)
  rw [sum_add_distrib,sum_add_distrib] at hsumL
  rw [sum_add_distrib] at hsumR
  rw [← total_rows_cols X,← total_rows_cols A] at hsumR
  have hu (i : R) : U.degree i ≤ Fintype.card R-1 := by
    have := U.degree_lt_card_verts i
    omega
  have hsumU : (∑ i, U.degree i) ≤ ∑ _i : R, (Fintype.card R-1) :=
    sum_le_sum fun i _ => hu i
  have hzero : ∑ j, W.degree j=0 := by omega
  have hsumUeq : ∑ i,U.degree i = ∑ _i : R, (Fintype.card R-1) := by omega
  have hu_eq (i : R) : U.degree i=Fintype.card R-1 := by
    by_contra hn
    have hlt := sum_lt_sum (s := (univ : Finset R)) (fun i _ => hu i)
      ⟨i,mem_univ _,lt_of_le_of_ne (hu i) hn⟩
    omega
  have hw0 (j : C) : W.degree j=0 := by
    have hj : W.degree j ≤ ∑ x, W.degree x :=
      single_le_sum (f := fun x => W.degree x) (fun _ _ => Nat.zero_le _) (mem_univ j)
    exact Nat.eq_zero_of_le_zero (hj.trans_eq hzero)
  constructor
  · intro i k hik
    by_contra hn
    have hco : Uᶜ.degree i=0 := by rw [SimpleGraph.degree_compl,hu_eq]; simp
    have hAdj : Uᶜ.Adj i k := (U.compl_adj i k).mpr ⟨hik,hn⟩
    have hp : 0<Uᶜ.degree i := by
      rw [← SimpleGraph.card_neighborFinset_eq_degree]
      exact card_pos.mpr ⟨k,(SimpleGraph.mem_neighborFinset _ _ _).mpr hAdj⟩
    omega
  · intro j l hjl
    have hp : 0<W.degree j := by
      rw [← SimpleGraph.card_neighborFinset_eq_degree]
      exact card_pos.mpr ⟨l,(SimpleGraph.mem_neighborFinset _ _ _).mpr hjl⟩
    have := hw0 j
    omega

theorem forced_graph_eq [Fintype R] [Fintype C] {A : R → Finset C} {G : SimpleGraph (R⊕C)}
    (h : DegreeOK A G) : G=splitGraph (crossTable G) := by
  obtain ⟨hu,hw⟩ := force_split h
  ext (u|u) (v|v)
  · constructor
    · exact fun h => fun he => by subst v; exact G.loopless.irrefl _ h
    · exact hu _ _
  · simp [splitGraph,crossTable]
  · simp [splitGraph,crossTable,SimpleGraph.adj_comm]
  · exact ⟨fun h => False.elim (hw _ _ h),False.elim⟩

abbrev DegreeGraphs [Fintype R] [Fintype C] (A : R → Finset C) :=
  {G : SimpleGraph (R⊕C) // DegreeOK A G}

def splitDegreeEquiv [Fintype R] [Fintype C] (A : R → Finset C) :
    MarginTables A ≃ DegreeGraphs A := by
  let f : MarginTables A → DegreeGraphs A := fun B =>
    ⟨splitGraph B.val,by
      have h := splitGraph_degree B.val
      exact ⟨fun i => by rw [h.1 i,B.prop.1 i],fun j => by rw [h.2 j,B.prop.2 j]⟩⟩
  let g : DegreeGraphs A → MarginTables A := fun G =>
    ⟨crossTable G.val,by
      have he := forced_graph_eq G.prop
      have h := splitGraph_degree (crossTable G.val)
      refine ⟨fun i => ?_,fun j => ?_⟩
      · have h₁ := G.prop.1 i
        rw [he] at h₁
        have h₂ := h.1 i
        omega
      · rw [← h.2 j,← he]
        exact G.prop.2 j⟩
  exact ⟨f,g,fun B => Subtype.ext (cross_split B.val),
    fun G => Subtype.ext (forced_graph_eq G.prop).symm⟩

theorem actual_split_degree_count [Fintype R] [Fintype C] (A : R → Finset C) :
    marginCount A=Nat.card (DegreeGraphs A) := Nat.card_congr (splitDegreeEquiv A)

variable {R' C' : Type*}
def combine [Fintype C'] (A : R → Finset C) (B : R' → Finset C') :
    R⊕R' → Finset (C⊕C') := Sum.elim (fun i => (A i).disjSum univ) (fun i => (∅ : Finset C).disjSum (B i))

def leftBlock (T : R⊕R' → Finset (C⊕C')) : R → Finset C := fun i => (T (Sum.inl i)).toLeft
def rightBlock (T : R⊕R' → Finset (C⊕C')) : R' → Finset C' := fun i => (T (Sum.inr i)).toRight
def upperBlock (T : R⊕R' → Finset (C⊕C')) : R → Finset C' := fun i => (T (Sum.inl i)).toRight
def lowerBlock (T : R⊕R' → Finset (C⊕C')) : R' → Finset C := fun i => (T (Sum.inr i)).toLeft

theorem col_block_left [Fintype R] [Fintype R'] (T : R⊕R' → Finset (C⊕C')) (c : C) :
    col T (Sum.inl c)=col (leftBlock T) c+col (lowerBlock T) c := by
  unfold col
  rw [Fintype.sum_sum_type]
  simp only [leftBlock,lowerBlock,Finset.mem_toLeft]
  congr 1 <;> apply sum_congr rfl <;> intro i _ <;> split_ifs <;> rfl

theorem col_block_right [Fintype R] [Fintype R'] (T : R⊕R' → Finset (C⊕C')) (c : C') :
    col T (Sum.inr c)=col (upperBlock T) c+col (rightBlock T) c := by
  unfold col
  rw [Fintype.sum_sum_type]
  simp only [upperBlock,rightBlock,Finset.mem_toRight]
  congr 1 <;> apply sum_congr rfl <;> intro i _ <;> split_ifs <;> rfl

theorem row_block_left (T : R⊕R' → Finset (C⊕C')) (i : R) :
    (T (Sum.inl i)).card=(leftBlock T i).card+(upperBlock T i).card := by
  rw [← toLeft_disjSum_toRight (u := T (Sum.inl i)),card_disjSum]
  simp [leftBlock,upperBlock]
theorem row_block_right (T : R⊕R' → Finset (C⊕C')) (i : R') :
    (T (Sum.inr i)).card=(lowerBlock T i).card+(rightBlock T i).card := by
  rw [← toLeft_disjSum_toRight (u := T (Sum.inr i)),card_disjSum]
  simp [lowerBlock,rightBlock]

theorem combine_blocks [Fintype C'] (A : R → Finset C) (B : R' → Finset C') :
    leftBlock (combine A B)=A ∧ rightBlock (combine A B)=B ∧
    upperBlock (combine A B)=(fun _ => univ) ∧ lowerBlock (combine A B)=(fun _ => ∅) := by
  constructor
  · funext i; simp [leftBlock,combine]
  constructor
  · funext i; ext j; simp [rightBlock,combine]
  constructor
  · funext i; simp [upperBlock,combine]
  · funext i; ext j; simp [lowerBlock,combine]

theorem sameMargins_combine [Fintype R] [Fintype R'] [Fintype C']
    {A A' : R → Finset C} {B B' : R' → Finset C'}
    (ha : SameMargins A' A) (hb : SameMargins B' B) :
    SameMargins (combine A' B') (combine A B) := by
  obtain ⟨hL,hR,hU,hD⟩ := combine_blocks A B
  obtain ⟨hL',hR',hU',hD'⟩ := combine_blocks A' B'
  constructor
  · rintro (i|i)
    · rw [row_block_left,row_block_left,hL,hL',hU,hU',ha.1]
    · rw [row_block_right,row_block_right,hR,hR',hD,hD',hb.1]
  · rintro (j|j)
    · rw [col_block_left,col_block_left,hL,hL',hD,hD',ha.2]
    · rw [col_block_right,col_block_right,hR,hR',hU,hU',hb.2]

theorem forced_combine [Fintype R] [Fintype R'] [Fintype C] [Fintype C']
    (A : R → Finset C) (B : R' → Finset C') (T : R⊕R' → Finset (C⊕C'))
    (h : SameMargins T (combine A B)) :
    SameMargins (leftBlock T) A ∧ SameMargins (rightBlock T) B ∧
    T=combine (leftBlock T) (rightBlock T) := by
  classical
  obtain ⟨hL,hR,hU,hD⟩ := combine_blocks A B
  have hr (i : R) : (leftBlock T i).card+(upperBlock T i).card =
      (A i).card+Fintype.card C' := by
    have hh := h.1 (Sum.inl i)
    rw [row_block_left,row_block_left,hL,hU,card_univ] at hh
    exact hh
  have hc (c : C) : col (leftBlock T) c+col (lowerBlock T) c=col A c := by
    have hh := h.2 (Sum.inl c)
    rw [col_block_left,col_block_left,hL,hD] at hh
    simpa [col] using hh
  have hsR := sum_congr (s₁ := (univ : Finset R)) rfl (fun i _ => hr i)
  have hsC := sum_congr (s₁ := (univ : Finset C)) rfl (fun c _ => hc c)
  rw [sum_add_distrib,sum_add_distrib] at hsR
  rw [sum_add_distrib,← total_rows_cols (leftBlock T),← total_rows_cols A,
    ← total_rows_cols (lowerBlock T)] at hsC
  have hUle (i : R) : (upperBlock T i).card≤Fintype.card C' := card_le_univ _
  have hsumU : ∑ i,(upperBlock T i).card ≤ ∑ _i : R,Fintype.card C' :=
    sum_le_sum fun i _ => hUle i
  have hzero : ∑ i,(lowerBlock T i).card=0 := by omega
  have hsumUeq : ∑ i,(upperBlock T i).card = ∑ _i : R,Fintype.card C' := by omega
  have hu : upperBlock T=(fun _ => univ) := by
    funext i
    apply eq_univ_of_card
    by_contra hn
    have hlt := sum_lt_sum (s := (univ : Finset R)) (fun i _ => hUle i)
      ⟨i,mem_univ _,lt_of_le_of_ne (hUle i) hn⟩
    omega
  have hd : lowerBlock T=(fun _ => ∅) := by
    funext i
    apply card_eq_zero.mp
    have hh : (lowerBlock T i).card ≤ ∑ i,(lowerBlock T i).card :=
      single_le_sum (f := fun i => (lowerBlock T i).card) (fun _ _ => Nat.zero_le _) (mem_univ i)
    exact Nat.eq_zero_of_le_zero (hh.trans_eq hzero)
  have he : T=combine (leftBlock T) (rightBlock T) := by
    funext i
    cases i with
    | inl i =>
      change T (Sum.inl i)=(leftBlock T i).disjSum univ
      have h := toLeft_disjSum_toRight (u := T (Sum.inl i))
      change (leftBlock T i).disjSum (upperBlock T i)=T (Sum.inl i) at h
      rw [hu] at h
      exact h.symm
    | inr i =>
      change T (Sum.inr i)=(∅ : Finset C).disjSum (rightBlock T i)
      have h := toLeft_disjSum_toRight (u := T (Sum.inr i))
      change (lowerBlock T i).disjSum (rightBlock T i)=T (Sum.inr i) at h
      rw [hd] at h
      exact h.symm
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,he⟩
  · intro i; have hh := hr i; rw [hu,card_univ] at hh; omega
  · intro c; have hh := hc c; rw [hd] at hh; simpa [col] using hh
  · intro i
    have hh := h.1 (Sum.inr i)
    rw [row_block_right,row_block_right,hd,hD,hR] at hh
    simpa using hh
  · intro c
    have hh := h.2 (Sum.inr c)
    rw [col_block_right,col_block_right,hu,hU,hR] at hh
    omega

def combineMarginEquiv [Fintype R] [Fintype R'] [Fintype C] [Fintype C']
    (A : R → Finset C) (B : R' → Finset C') :
    MarginTables (combine A B) ≃ MarginTables A × MarginTables B where
  toFun T := ⟨⟨leftBlock T.val,(forced_combine A B T.val T.prop).1⟩,
    ⟨rightBlock T.val,(forced_combine A B T.val T.prop).2.1⟩⟩
  invFun P := ⟨combine P.1.val P.2.val,sameMargins_combine P.1.prop P.2.prop⟩
  left_inv T := Subtype.ext (forced_combine A B T.val T.prop).2.2.symm
  right_inv P := Prod.ext (Subtype.ext (combine_blocks P.1.val P.2.val).1)
    (Subtype.ext (combine_blocks P.1.val P.2.val).2.1)

theorem margin_count_product [Fintype R] [Fintype R'] [Fintype C] [Fintype C']
    (A : R → Finset C) (B : R' → Finset C') :
    marginCount (combine A B)=marginCount A*marginCount B := by
  unfold marginCount
  rw [Nat.card_congr (combineMarginEquiv A B),Nat.card_prod]

def MarginData.size (P : MarginData) : ℕ := Nat.card P.Rows+Nat.card P.Cols
def MarginData.number (P : MarginData) : ℕ := marginCount P.A

def marginForest : List (List Bool) → MarginData
  | [] => {Rows := Empty,Cols := Empty,A := Empty.elim}
  | ops::rest =>
    {Rows := (Marg ops).Rows ⊕ (marginForest rest).Rows,
     Cols := (Marg ops).Cols ⊕ (marginForest rest).Cols,
     A := combine (Marg ops).A (marginForest rest).A}

theorem empty_margin_count : (marginForest []).number=1 := by
  let e : MarginTables (marginForest []).A ≃ Unit :=
    ⟨fun _ => (),fun _ => ⟨Empty.elim,⟨fun i => i.elim,fun j => j.elim⟩⟩,
      fun A => Subtype.ext (by funext i; exact i.elim),fun _ => rfl⟩
  exact (Nat.card_congr e).trans (by simp)

theorem marginForest_matches (L : List (List Bool)) :
    (marginForest L).number=(BicircularPath.forest L).B ∧
    (marginForest L).size ≤ 3*(BicircularPath.forest L).m := by
  induction L with
  | nil =>
    constructor
    · exact empty_margin_count.trans BicircularPath.empty_Bcount.symm
    · simp [marginForest,MarginData.size]
  | cons ops rest ih =>
    have hmarg : (marginForest (ops::rest)).number=(Marg ops).number*(marginForest rest).number :=
      margin_count_product _ _
    have hsz : (marginForest (ops::rest)).size=(Marg ops).size+(marginForest rest).size := by
      simp [marginForest,MarginData.size]
      omega
    have hBC := BicircularPath.forest_product (ops::rest)
    have hBC' := BicircularPath.forest_product rest
    have hm := (margin_matches ops).1
    have hn := (margin_matches ops).2
    have hbuild := build_matches_bicircular ops
    have hmb : (Marg ops).number=(BicircularPath.build ops).B := hm.trans hbuild.1
    have hms : (Marg ops).size=(BicircularPath.build ops).m+2 := hn.trans hbuild.2.2
    have hmpos : 1≤(BicircularPath.build ops).m := by
      have := (BicircularPath.build_size ops).1
      omega
    simp only [List.map_cons,List.prod_cons,List.sum_cons] at hBC
    constructor
    · rw [hmarg,hmb,ih.1,hBC.1,← hBC'.1]
    · rw [hsz,hms,hBC.2.1,← hBC'.2.1]
      omega

theorem positive_bicircular_forest_count (L : List (List Bool)) :
    0<BicircularPath.Bcount (BicircularPath.forest L).graph := by
  change 0<(BicircularPath.forest L).B
  induction L with
  | nil => rw [BicircularPath.empty_Bcount]; decide
  | cons ops rest ih =>
    have hp : 0<(BicircularPath.build ops).B := by
      rw [← (build_matches_bicircular ops).1]
      exact (build_counts_positive ops).1
    have he : (BicircularPath.forest (ops::rest)).B=
        (BicircularPath.build ops).B*(BicircularPath.forest rest).B :=
      BicircularPath.sum_Bcount _ _
    rw [he]
    exact Nat.mul_pos hp ih

theorem all_positive_degree_counts (k : ℕ) (hk : 0<k) :
    ∃ P : MarginData, P.number=k ∧ Nat.card (DegreeGraphs P.A)=k := by
  obtain ⟨ops,hB⟩ := BicircularPath.all_positive_counts k hk
  have h := (margin_matches ops).1.trans ((build_matches_bicircular ops).1.trans hB)
  exact ⟨Marg ops,h,(actual_split_degree_count _).symm.trans h⟩

theorem conditional_degree_concise (C : ℕ)
    (hKS : ∀ p : ℕ, p.Prime → ∃ r, 0<r ∧ Nat.Coprime r p ∧
      BicircularPath.euclidQ r p ≤ C*(Nat.log 2 p)*(1+Nat.log 2 (1+Nat.log 2 p)))
    (k : ℕ) (hk : 0<k) :
    ∃ P : MarginData, P.number=k ∧ Nat.card (DegreeGraphs P.A)=k ∧
      Nat.card (P.Rows⊕P.Cols) ≤ 6*C*(Nat.log 2 k)*(1+Nat.log 2 (1+Nat.log 2 k)) := by
  obtain ⟨L,hB,hsize⟩ := BicircularPath.conditional_prime_quotient_concise C hKS k hk
  have hBC := BicircularPath.basisCount_eq_Bcount_of_positive _ (positive_bicircular_forest_count L)
  have hnum := (marginForest_matches L).1
  have hM : (marginForest L).number=k := hnum.trans (hBC.symm.trans hB)
  have hn := (marginForest_matches L).2
  refine ⟨marginForest L,hM,(actual_split_degree_count _).symm.trans hM,?_⟩
  rw [Nat.card_sum]
  change (marginForest L).size ≤ _
  have hb : 3*(BicircularPath.forest L).m ≤
      3*(2*C*(Nat.log 2 k)*(1+Nat.log 2 (1+Nat.log 2 k))) := Nat.mul_le_mul_left _ (by omega)
  exact hn.trans (hb.trans_eq (by ring))

/-- Actual Ferrers prefix template, up to the explicit ordering of labeled columns. -/
def PrefixTemplate (F : Template R C) : Prop :=
  ∃ rank : C → ℕ, Function.Injective rank ∧
    (∀ c, rank c < Nat.card C) ∧ rank F.first=0 ∧ rank F.last=Nat.card C-1 ∧
    ∀ i c, c∈F.row i ↔ rank c<(F.row i).card

theorem base_is_prefix : PrefixTemplate baseTemplate := by
  refine ⟨fun c => if c then 1 else 0,?_,?_,?_,?_,?_⟩
  · intro a b h
    cases a <;> cases b <;> simp at h ⊢
  · intro c; cases c <;> simp
  · rfl
  · simp [baseTemplate]
  · intro i c; cases c <;> simp [baseTemplate]

theorem row_preserves_prefix [Fintype C] (F : Template R C) (h : PrefixTemplate F) :
    PrefixTemplate (addRow F) := by
  obtain ⟨rank,hinj,hrange,hfirst,hlast,hrow⟩ := h
  refine ⟨rank,hinj,hrange,hfirst,hlast,?_⟩
  rintro (_|i) c
  · have hc : (univ.erase F.last : Finset C).card=Nat.card C-1 := by
      rw [card_erase_of_mem (mem_univ _),card_univ,Nat.card_eq_fintype_card]
    change c∈univ.erase F.last ↔ rank c < (univ.erase F.last).card
    rw [hc]
    simp only [mem_erase,mem_univ,and_true]
    constructor
    · intro hn
      have hne : rank c≠rank F.last := fun h => hn (hinj h)
      have hr := hrange c
      omega
    · intro hlt he
      subst c
      omega
  · exact hrow i c

theorem col_preserves_prefix [Fintype C] (F : Template R C) (h : PrefixTemplate F) :
    PrefixTemplate (appendCol F) := by
  obtain ⟨rank,hinj,hrange,hfirst,hlast,hrow⟩ := h
  let r' : Option C → ℕ := fun c => c.elim (Nat.card C) rank
  refine ⟨r',?_,?_,hfirst,by simp [r',appendCol],?_⟩
  · rintro (_|a) (_|b) h
    · rfl
    · have hh := hrange b
      change Nat.card C=rank b at h
      omega
    · have hh := hrange a
      change rank a=Nat.card C at h
      omega
    · exact congrArg some (hinj h)
  · rintro (_|c)
    · simp [r']
    · have h := hrange c
      simp [r']
      rw [Nat.card_eq_fintype_card] at h
      omega
  · intro i c
    cases c with
    | none =>
      have hle : (F.row i).card ≤ Nat.card C := by rw [Nat.card_eq_fintype_card]; exact card_le_univ _
      simp [appendCol,r']
      rw [Nat.card_eq_fintype_card] at hle
      omega
    | some c => simp [appendCol,r',hrow i c]

theorem build_is_ferrers (ops : List Bool) : PrefixTemplate (build ops).F := by
  induction ops with
  | nil => exact base_is_prefix
  | cons b bs ih =>
    cases b
    · exact col_preserves_prefix _ ih
    · exact row_preserves_prefix _ ih

end
end FerrersCounts

#print axioms FerrersCounts.col_last_zero
#print axioms FerrersCounts.defect_last_zero
#print axioms FerrersCounts.col_extendRow
#print axioms FerrersCounts.new_row_unique_hole
#print axioms FerrersCounts.defect_addRow_last_iff
#print axioms FerrersCounts.defect_addRow_old_iff
#print axioms FerrersCounts.extend_removeRow
#print axioms FerrersCounts.count_row_last
#print axioms FerrersCounts.count_row_other
#print axioms FerrersCounts.lift_removeCol
#print axioms FerrersCounts.col_lift_some
#print axioms FerrersCounts.col_lift_none
#print axioms FerrersCounts.defect_append_some_iff
#print axioms FerrersCounts.count_append_old
#print axioms FerrersCounts.swap_invol
#print axioms FerrersCounts.swap_none
#print axioms FerrersCounts.swap_oldlast
#print axioms FerrersCounts.swap_other
#print axioms FerrersCounts.swap_first
#print axioms FerrersCounts.swapTable_invol
#print axioms FerrersCounts.col_swap
#print axioms FerrersCounts.template_col_swap
#print axioms FerrersCounts.swap_defect
#print axioms FerrersCounts.count_append_last
#print axioms FerrersCounts.sum_defect
#print axioms FerrersCounts.row_transition
#print axioms FerrersCounts.column_transition
#print axioms FerrersCounts.base_defect_iff
#print axioms FerrersCounts.base_count
#print axioms FerrersCounts.base_counts
#print axioms FerrersCounts.rowStep_counts
#print axioms FerrersCounts.colStep_counts
#print axioms FerrersCounts.build_size
#print axioms FerrersCounts.build_matches_bicircular
#print axioms FerrersCounts.build_counts_positive
#print axioms FerrersCounts.all_coprime_counts
#print axioms FerrersCounts.sameMargins_defect_iff
#print axioms FerrersCounts.count_to_marginCount
#print axioms FerrersCounts.margin_matches
#print axioms FerrersCounts.total_rows_cols
#print axioms FerrersCounts.cross_split
#print axioms FerrersCounts.degree_left
#print axioms FerrersCounts.degree_right
#print axioms FerrersCounts.splitGraph_degree
#print axioms FerrersCounts.force_split
#print axioms FerrersCounts.forced_graph_eq
#print axioms FerrersCounts.actual_split_degree_count
#print axioms FerrersCounts.col_block_left
#print axioms FerrersCounts.col_block_right
#print axioms FerrersCounts.row_block_left
#print axioms FerrersCounts.row_block_right
#print axioms FerrersCounts.combine_blocks
#print axioms FerrersCounts.sameMargins_combine
#print axioms FerrersCounts.forced_combine
#print axioms FerrersCounts.margin_count_product
#print axioms FerrersCounts.empty_margin_count
#print axioms FerrersCounts.marginForest_matches
#print axioms FerrersCounts.positive_bicircular_forest_count
#print axioms FerrersCounts.all_positive_degree_counts
#print axioms FerrersCounts.conditional_degree_concise
#print axioms FerrersCounts.base_is_prefix
#print axioms FerrersCounts.row_preserves_prefix
#print axioms FerrersCounts.col_preserves_prefix
#print axioms FerrersCounts.build_is_ferrers
