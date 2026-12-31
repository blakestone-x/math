import Mathlib.Tactic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod

open scoped BigOperators
namespace AlmostAvoid
abbrev Cell := ℕ × ℕ
abbrev Diagram := Finset Cell

def DownClosed (D : Diagram) : Prop :=
  ∀ p ∈ D, ∀ q : Cell, q.1 ≤ p.1 → q.2 ≤ p.2 → q ∈ D

def row (i n : ℕ) : Diagram := (Finset.range n).image (fun j => (i,j))

theorem mem_row {i n : ℕ} {p : Cell} : p ∈ row i n ↔ p.1=i ∧ p.2<n := by
  rcases p with ⟨a,b⟩
  simp [row,Prod.mk.injEq,eq_comm,and_comm]

theorem row_card (i n : ℕ) : (row i n).card = n := by
  unfold row
  rw [Finset.card_image_of_injective]
  · simp
  · intro a b h; exact congrArg Prod.snd h

def top (a b : ℕ) : Diagram := row 0 a ∪ row 1 b

theorem mem_top {a b : ℕ} {p : Cell} :
    p ∈ top a b ↔ (p.1=0 ∧ p.2<a) ∨ (p.1=1 ∧ p.2<b) := by simp [top,mem_row]

theorem top_disjoint (a b : ℕ) : Disjoint (row 0 a) (row 1 b) := by
  rw [Finset.disjoint_left]
  intro p hp hq
  have h0 := (mem_row.mp hp).1
  have h1 := (mem_row.mp hq).1
  omega

theorem top_card (a b : ℕ) : (top a b).card = a+b := by
  rw [top,Finset.card_union_of_disjoint (top_disjoint a b),row_card,row_card]

def shift : Cell ↪ Cell where
  toFun p := (p.1+2,p.2)
  inj' := by
    intro p q h
    apply Prod.ext
    · have := congrArg Prod.fst h; simp at this; exact this
    · have H := congrArg Prod.snd h
      exact H

def tail (D : Diagram) : Diagram := D.map shift

theorem tail_mem {D : Diagram} {p : Cell} : shift p ∈ tail D ↔ p ∈ D := by simp [tail]

theorem top_tail_disjoint (a b : ℕ) (D : Diagram) :
    Disjoint (top a b) (tail D) := by
  rw [Finset.disjoint_left]
  intro p hp hq
  obtain ⟨q,hq,rfl⟩ := Finset.mem_map.mp hq
  rw [mem_top] at hp
  simp [shift] at hp

def join (a b : ℕ) (D : Diagram) : Diagram := top a b ∪ tail D

theorem join_card (a b : ℕ) (D : Diagram) : (join a b D).card = a+b+D.card := by
  rw [join,Finset.card_union_of_disjoint (top_tail_disjoint a b D),top_card,tail,Finset.card_map]

def armleg (p q : Cell) : Prop :=
  (p.1=q.1 ∧ p.2<q.2) ∨ (p.1<q.1 ∧ p.2=q.2)

instance (p q : Cell) : Decidable (armleg p q) := by unfold armleg; infer_instance

def hook (D : Diagram) (p : Cell) : ℕ :=
  1+(D.filter (armleg p)).card

def height (D : Diagram) (j : ℕ) : ℕ :=
  (D.filter (fun p => p.2=j)).card

theorem hook_pos (D : Diagram) (p : Cell) : 0 < hook D p := by simp [hook]

theorem width_le_card {D : Diagram} (hD : DownClosed D) {p : Cell} (hp : p ∈ D) :
    p.2 < D.card := by
  have hs : row p.1 (p.2+1) ⊆ D := by
    intro q hq
    obtain ⟨h1,h2⟩ := mem_row.mp hq
    exact hD p hp q (by omega) (by omega)
  have hh := Finset.card_le_card hs
  rw [row_card] at hh
  omega

theorem height_nonzero_width {D : Diagram} (hD : DownClosed D) {j : ℕ}
    (h : height D j ≠ 0) : j < D.card := by
  have hn : (D.filter (fun p => p.2=j)).Nonempty := by
    rw [← Finset.card_pos]
    exact Nat.pos_of_ne_zero h
  obtain ⟨p,hp⟩ := hn
  obtain ⟨hmem,he⟩ := Finset.mem_filter.mp hp
  rw [← he]; exact width_le_card hD hmem

theorem join_downClosed {a b : ℕ} {D : Diagram} (hab : b ≤ a) (hD : DownClosed D)
    (hsize : ∀ p ∈ D, p.2 < b) :
    DownClosed (join a b D) := by
  intro p hp q hrow hcol
  rw [join,Finset.mem_union] at hp ⊢
  rcases hp with hp | hp
  · rcases mem_top.mp hp with ⟨h0,hp⟩ | ⟨h1,hp⟩
    · exact Or.inl (mem_top.mpr (Or.inl ⟨by omega,by omega⟩))
    · by_cases h : q.1 = 0
      · exact Or.inl (mem_top.mpr (Or.inl ⟨h,by omega⟩))
      · exact Or.inl (mem_top.mpr (Or.inr ⟨by omega,by omega⟩))
  · obtain ⟨r,hr,rfl⟩ := Finset.mem_map.mp hp
    have hsz := hsize r hr
    change q.1 ≤ r.1+2 at hrow
    change q.2 ≤ r.2 at hcol
    by_cases hq : q.1 < 2
    · by_cases h0 : q.1 = 0
      · exact Or.inl (mem_top.mpr (Or.inl ⟨h0,by omega⟩))
      · exact Or.inl (mem_top.mpr (Or.inr ⟨by omega,by omega⟩))
    · let s : Cell := (q.1-2,q.2)
      have hs : s ∈ D := hD r hr s (by dsimp [s]; omega) hcol
      exact Or.inr (Finset.mem_map.mpr ⟨s,hs,by apply Prod.ext <;> simp [s,shift]; omega⟩)

theorem armleg_shift (p q : Cell) : armleg (shift p) (shift q) ↔ armleg p q := by
  simp [armleg,shift]

theorem filter_tail_hook (D : Diagram) (p : Cell) :
    (tail D).filter (armleg (shift p)) = (D.filter (armleg p)).map shift := by
  ext q
  simp only [Finset.mem_filter,tail,Finset.mem_map]
  constructor
  · rintro ⟨⟨r,hr,rfl⟩,h⟩
    exact ⟨r,⟨hr,(armleg_shift p r).1 h⟩,rfl⟩
  · rintro ⟨r,⟨hr,h⟩,rfl⟩
    exact ⟨⟨r,hr,rfl⟩,(armleg_shift p r).2 h⟩

theorem filter_top_tailhook (a b : ℕ) (p : Cell) :
    (top a b).filter (armleg (shift p)) = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro q h
  obtain ⟨hq,hh⟩ := Finset.mem_filter.mp h
  rcases mem_top.mp hq with ⟨hrow,_⟩ | ⟨hrow,_⟩ <;>
    simp [armleg,shift,hrow] at hh

theorem hook_tail (a b : ℕ) (D : Diagram) (p : Cell) :
    hook (join a b D) (shift p) = hook D p := by
  simp [hook,join,Finset.filter_union,filter_top_tailhook,filter_tail_hook]

theorem filter_tail_topHook {a b : ℕ} (D : Diagram) {p : Cell} (hp : p ∈ top a b) :
    (tail D).filter (armleg p) = (D.filter (fun q => q.2=p.2)).map shift := by
  have hrow : p.1 < 2 := by rcases mem_top.mp hp with h | h <;> omega
  ext q
  simp only [Finset.mem_filter,tail,Finset.mem_map]
  constructor
  · rintro ⟨⟨r,hr,rfl⟩,h⟩
    have he : r.2=p.2 := by
      rcases h with ⟨h,_⟩ | ⟨_,h⟩
      · change p.1 = r.1+2 at h; omega
      · exact h.symm
    exact ⟨r,⟨hr,he⟩,rfl⟩
  · rintro ⟨r,⟨hr,h⟩,rfl⟩
    refine ⟨⟨r,hr,rfl⟩,Or.inr ⟨?_,h.symm⟩⟩
    change p.1 < r.1+2
    omega

theorem hook_top {a b : ℕ} (D : Diagram) {p : Cell} (hp : p ∈ top a b) :
    hook (join a b D) p = hook (top a b) p + height D p.2 := by
  unfold hook height join
  rw [Finset.filter_union,Finset.card_union_of_disjoint]
  · rw [filter_tail_topHook D hp,Finset.card_map]
    omega
  · exact (top_tail_disjoint a b D).mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)

theorem hook_top_lower {a b : ℕ} (hab : b ≤ a) {p : Cell} (hp : p ∈ top a b)
    (hj : p.2 < b) : b-p.2 ≤ hook (top a b) p := by
  let S := (Finset.range (b-p.2-1)).image (fun j => (p.1,p.2+1+j))
  have hs : S ⊆ (top a b).filter (armleg p) := by
    intro q hq
    obtain ⟨j,hj',rfl⟩ := Finset.mem_image.mp hq
    have hlt := Finset.mem_range.mp hj'
    refine Finset.mem_filter.mpr ⟨?_,Or.inl ⟨rfl,by simp; omega⟩⟩
    rcases mem_top.mp hp with ⟨h0,_⟩ | ⟨h1,_⟩
    · exact mem_top.mpr (Or.inl ⟨h0,by simp; omega⟩)
    · exact mem_top.mpr (Or.inr ⟨h1,by simp; omega⟩)
  have hc : S.card = b-p.2-1 := by
    rw [show S = _ from rfl,Finset.card_image_of_injective]
    · simp
    · intro x y h; have := congrArg Prod.snd h; simp at this; exact this
  have hh := Finset.card_le_card hs
  rw [hc] at hh
  unfold hook
  omega

end AlmostAvoid

#print axioms AlmostAvoid.mem_row
#print axioms AlmostAvoid.row_card
#print axioms AlmostAvoid.mem_top
#print axioms AlmostAvoid.top_disjoint
#print axioms AlmostAvoid.top_card
#print axioms AlmostAvoid.tail_mem
#print axioms AlmostAvoid.top_tail_disjoint
#print axioms AlmostAvoid.join_card
#print axioms AlmostAvoid.hook_pos
#print axioms AlmostAvoid.width_le_card
#print axioms AlmostAvoid.height_nonzero_width
#print axioms AlmostAvoid.join_downClosed
#print axioms AlmostAvoid.armleg_shift
#print axioms AlmostAvoid.filter_tail_hook
#print axioms AlmostAvoid.filter_top_tailhook
#print axioms AlmostAvoid.hook_tail
#print axioms AlmostAvoid.filter_tail_topHook
#print axioms AlmostAvoid.hook_top
#print axioms AlmostAvoid.hook_top_lower
