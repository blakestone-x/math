import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Tactic
namespace YoungHook
def bead (Y : YoungDiagram) (i : ℕ) : ℤ := (Y.rowLen i : ℤ) - i - 1
def hole (Y : YoungDiagram) (j : ℕ) : ℤ := (j : ℤ) - Y.colLen j
def hookLength (Y : YoungDiagram) (i j : ℕ) : ℤ :=
  (Y.rowLen i : ℤ) - j + (Y.colLen j : ℤ) - i - 1
def occupied (Y : YoungDiagram) (x : ℤ) : Prop := ∃ i, bead Y i = x
def vacant (Y : YoungDiagram) (x : ℤ) : Prop := ∃ j, hole Y j = x
theorem bead_hole_diff (Y : YoungDiagram) (i j : ℕ) :
    bead Y i - hole Y j = hookLength Y i j := by
  unfold bead hole hookLength
  ring
theorem bead_strictAnti (Y : YoungDiagram) : StrictAnti (bead Y) := by
  intro i k hk
  have h := Y.rowLen_anti i k (le_of_lt hk)
  unfold bead
  omega
theorem hole_strictMono (Y : YoungDiagram) : StrictMono (hole Y) := by
  intro j k hk
  have h := Y.colLen_anti j k (le_of_lt hk)
  unfold hole
  omega
theorem hook_pos_iff (Y : YoungDiagram) (i j : ℕ) :
    0 < hookLength Y i j ↔ (i,j) ∈ Y := by
  constructor
  · intro hp
    by_contra hn
    have hr : ¬ j < Y.rowLen i := fun h => hn (YoungDiagram.mem_iff_lt_rowLen.mpr h)
    have hc : ¬ i < Y.colLen j := fun h => hn (YoungDiagram.mem_iff_lt_colLen.mpr h)
    unfold hookLength at hp
    omega
  · intro h
    have hr := YoungDiagram.mem_iff_lt_rowLen.mp h
    have hc := YoungDiagram.mem_iff_lt_colLen.mp h
    unfold hookLength
    omega
theorem hook_nonzero (Y : YoungDiagram) (i j : ℕ) :
    hookLength Y i j ≠ 0 := by
  by_cases h : (i,j) ∈ Y
  · have := (hook_pos_iff Y i j).mpr h
    omega
  · have hr : ¬ j < Y.rowLen i := fun h' => h (YoungDiagram.mem_iff_lt_rowLen.mpr h')
    have hc : ¬ i < Y.colLen j := fun h' => h (YoungDiagram.mem_iff_lt_colLen.mpr h')
    unfold hookLength
    omega
theorem bead_hole_disjoint (Y : YoungDiagram) (x : ℤ) :
    ¬ (occupied Y x ∧ vacant Y x) := by
  rintro ⟨⟨i,hi⟩,⟨j,hj⟩⟩
  have h := hook_nonzero Y i j
  rw [← bead_hole_diff, hi,hj, sub_self] at h
  exact h rfl
theorem bead_eventual (Y : YoungDiagram) (x : ℤ) : ∃ i, bead Y i < x := by
  let i := Y.rowLen 0 + x.natAbs + 2
  have h := Y.rowLen_anti 0 i (Nat.zero_le _)
  dsimp [i] at h
  refine ⟨i, ?_⟩
  unfold bead
  dsimp [i]
  omega
theorem bead_or_hole (Y : YoungDiagram) (x : ℤ) :
    occupied Y x ∨ vacant Y x := by
  by_cases ho : occupied Y x
  · exact Or.inl ho
  right
  let i := Nat.find (bead_eventual Y x)
  have hi : bead Y i < x := Nat.find_spec (bead_eventual Y x)
  have hmin : ∀ k < i, ¬ bead Y k < x := fun k hk => Nat.find_min (bead_eventual Y x) hk
  let j := (x + (i : ℤ)).toNat
  have hnon : 0 ≤ x + (i : ℤ) := by
    unfold bead at hi
    omega
  have hj : (j : ℤ) = x + i := Int.toNat_of_nonneg hnon
  have hr : Y.rowLen i ≤ j := by
    unfold bead at hi
    omega
  have hcolle : Y.colLen j ≤ i := by
    by_contra hn
    have hm := YoungDiagram.mem_iff_lt_colLen.mpr (show i < Y.colLen j by omega)
    have := YoungDiagram.mem_iff_lt_rowLen.mp hm
    omega
  have hcolge : i ≤ Y.colLen j := by
    by_cases hz : i = 0
    · omega
    have hp := hmin (i-1) (by omega)
    have hne : bead Y (i-1) ≠ x := fun he => ho ⟨i-1,he⟩
    unfold bead at hp hne
    have hh : j < Y.rowLen (i-1) := by omega
    have hm := YoungDiagram.mem_iff_lt_rowLen.mpr hh
    have := YoungDiagram.mem_iff_lt_colLen.mp hm
    omega
  refine ⟨j, ?_⟩
  unfold hole
  omega
theorem vacant_iff_not_occupied (Y : YoungDiagram) (x : ℤ) :
    vacant Y x ↔ ¬ occupied Y x := by
  constructor
  · intro h ho
    exact bead_hole_disjoint Y x ⟨ho,h⟩
  · intro h
    rcases bead_or_hole Y x with ho | hv
    · exact False.elim (h ho)
    · exact hv
def hookCells (Y : YoungDiagram) (t : ℤ) : Finset (ℕ × ℕ) :=
  Y.cells.filter (fun c => hookLength Y c.1 c.2 = t)
def hookBeads (Y : YoungDiagram) (t : ℤ) : Finset ℤ :=
  (hookCells Y t).image (fun c => bead Y c.1)
theorem hook_beads_mem (Y : YoungDiagram) (t x : ℤ) (ht : 0 < t) :
    x ∈ hookBeads Y t ↔ occupied Y x ∧ vacant Y (x-t) := by
  constructor
  · intro h
    rcases Finset.mem_image.mp h with ⟨⟨i,j⟩,hc,hx⟩
    have hh := (Finset.mem_filter.mp hc).2
    change hookLength Y i j = t at hh
    change bead Y i = x at hx
    rw [← bead_hole_diff] at hh
    exact ⟨⟨i,hx⟩,⟨j,by omega⟩⟩
  · rintro ⟨⟨i,hi⟩,⟨j,hj⟩⟩
    have hh : hookLength Y i j = t := by
      rw [← bead_hole_diff]
      omega
    have hc := (hook_pos_iff Y i j).mp (by omega)
    apply Finset.mem_image.mpr
    exact ⟨(i,j),Finset.mem_filter.mpr ⟨hc,hh⟩,hi⟩
theorem hook_beads_card (Y : YoungDiagram) (t : ℤ) :
    (hookBeads Y t).card = (hookCells Y t).card := by
  unfold hookBeads
  apply Finset.card_image_iff.mpr
  rintro ⟨i,j⟩ hi ⟨k,l⟩ hk he
  have hik : i = k := (bead_strictAnti Y).injective he
  subst k
  have h1 := (Finset.mem_filter.mp hi).2
  have h2 := (Finset.mem_filter.mp hk).2
  change hookLength Y i j = t at h1
  change hookLength Y i l = t at h2
  rw [← bead_hole_diff] at h1 h2
  have hjl : j = l := (hole_strictMono Y).injective (by omega)
  subst l
  rfl
theorem no_hook_iff_bead_closed (Y : YoungDiagram) (t : ℤ) (ht : 0 < t) :
    hookCells Y t = ∅ ↔ ∀ x, occupied Y x → occupied Y (x-t) := by
  constructor
  · intro h x hx
    by_contra hn
    have hf := (hook_beads_mem Y t x ht).mpr ⟨hx,(vacant_iff_not_occupied Y _).mpr hn⟩
    simp [hookBeads,h] at hf
  · intro h
    by_contra hn
    have hne : (hookCells Y t).Nonempty := Finset.nonempty_iff_ne_empty.mpr hn
    rcases hne with ⟨c,hc⟩
    have hx : bead Y c.1 ∈ hookBeads Y t := Finset.mem_image.mpr ⟨c,hc,rfl⟩
    rcases (hook_beads_mem Y t _ ht).mp hx with ⟨ho,hv⟩
    exact bead_hole_disjoint Y _ ⟨h _ ho,hv⟩
theorem bead_closed_multiple (Y : YoungDiagram) (t : ℤ)
    (h : ∀ x, occupied Y x → occupied Y (x-t)) (m : ℕ)
    (x : ℤ) (hx : occupied Y x) : occupied Y (x-(m : ℤ)*t) := by
  induction m with
  | zero => simpa using hx
  | succ m ih =>
    have hh := h _ ih
    convert hh using 1
    push_cast
    ring
theorem no_exact_hook_implies_no_multiple (Y : YoungDiagram) (t : ℤ) (ht : 0 < t)
    (h : hookCells Y t = ∅) (m : ℕ) (hm : 0 < m) :
    hookCells Y ((m : ℤ)*t) = ∅ := by
  have hc := (no_hook_iff_bead_closed Y t ht).mp h
  apply (no_hook_iff_bead_closed Y _ (mul_pos (by exact_mod_cast hm) ht)).mpr
  intro x hx
  exact bead_closed_multiple Y t hc m x hx

-- The rim strip corresponding to cell (i,j) starts in row i and ends in
-- row k = colLen(j)-1. Each earlier row drops to the next old row length minus 1.
def cutLen (Y : YoungDiagram) (i j r : ℕ) : ℕ :=
  let k := Y.colLen j - 1
  if r < i then Y.rowLen r
  else if r < k then Y.rowLen (r+1) - 1
  else if r = k then j else Y.rowLen r
theorem cutLen_le (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) (r : ℕ) :
    cutLen Y i j r ≤ Y.rowLen r := by
  have hc := YoungDiagram.mem_iff_lt_colLen.mp h
  have hr := Y.rowLen_anti r (r+1) (by omega)
  unfold cutLen
  dsimp only
  split
  · rfl
  split
  · omega
  split
  · rename_i he
    have hm : (r,j) ∈ Y := YoungDiagram.mem_iff_lt_colLen.mpr (by omega)
    have := YoungDiagram.mem_iff_lt_rowLen.mp hm
    omega
  · rfl
theorem cutLen_anti (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) :
    Antitone (cutLen Y i j) := by
  apply antitone_nat_of_succ_le
  intro r
  let k := Y.colLen j - 1
  have hc := YoungDiagram.mem_iff_lt_colLen.mp h
  have hik : i ≤ k := by dsimp [k]; omega
  have h1 := Y.rowLen_anti r (r+1) (by omega)
  have h2 := Y.rowLen_anti (r+1) (r+2) (by omega)
  have hk : j < Y.rowLen k := YoungDiagram.mem_iff_lt_rowLen.mp
    (YoungDiagram.mem_iff_lt_colLen.mpr (by dsimp [k]; omega))
  have hk' : Y.rowLen (k+1) ≤ j := by
    by_contra hn
    have hm := YoungDiagram.mem_iff_lt_rowLen.mpr (show j < Y.rowLen (k+1) by omega)
    have := YoungDiagram.mem_iff_lt_colLen.mp hm
    dsimp [k] at *
    omega
  change (if r+1 < i then Y.rowLen (r+1) else if r+1 < k then Y.rowLen (r+2) - 1
    else if r+1 = k then j else Y.rowLen (r+1)) ≤
    (if r < i then Y.rowLen r else if r < k then Y.rowLen (r+1) - 1
    else if r = k then j else Y.rowLen r)
  have ha : r + 1 = k → j < Y.rowLen (r+1) := fun he => he ▸ hk
  have hb : r = k → Y.rowLen (r+1) ≤ j := fun he => by rw [he]; exact hk'
  split_ifs <;> omega
def removeRim (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) : YoungDiagram where
  cells := Y.cells.filter (fun c => c.2 < cutLen Y i j c.1)
  isLowerSet := by
    intro a b hab hb
    rcases a with ⟨r,s⟩
    rcases b with ⟨u,v⟩
    have hb' := Finset.mem_filter.mp hb
    exact Finset.mem_filter.mpr ⟨Y.up_left_mem hab.1 hab.2 hb'.1,
      lt_of_le_of_lt hab.2 (lt_of_lt_of_le hb'.2 ((cutLen_anti Y i j h) hab.1))⟩
theorem removeRim_mem (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) (r s : ℕ) :
    (r,s) ∈ removeRim Y i j h ↔ s < cutLen Y i j r := by
  change (r,s) ∈ Y.cells.filter (fun c => c.2 < cutLen Y i j c.1) ↔ _
  rw [Finset.mem_filter]
  exact ⟨And.right, fun hs => ⟨YoungDiagram.mem_iff_lt_rowLen.mpr
    (lt_of_lt_of_le hs (cutLen_le Y i j h r)),hs⟩⟩
theorem removeRim_rowLen (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) (r : ℕ) :
    (removeRim Y i j h).rowLen r = cutLen Y i j r := by
  apply Nat.le_antisymm
  · by_contra hn
    have hm := YoungDiagram.mem_iff_lt_rowLen.mpr (show cutLen Y i j r < (removeRim Y i j h).rowLen r by omega)
    have := (removeRim_mem Y i j h r _).mp hm
    omega
  · by_contra hn
    have hm := (removeRim_mem Y i j h r _).mpr (show (removeRim Y i j h).rowLen r < cutLen Y i j r by omega)
    have := YoungDiagram.mem_iff_lt_rowLen.mp hm
    omega
theorem removeRim_le (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) :
    removeRim Y i j h ≤ Y := by
  intro c hc
  exact (Finset.mem_filter.mp hc).1

open scoped BigOperators
theorem card_rows (Y : YoungDiagram) (N : ℕ) (hN : Y.colLen 0 ≤ N) :
    Y.card = ∑ r ∈ Finset.range N, Y.rowLen r := by
  change Y.cells.card = _
  have hh : ∀ c ∈ Y.cells, c.1 ∈ Finset.range N := by
    intro c hc
    have h0 : (c.1,0) ∈ Y := Y.up_left_mem (le_refl _) (Nat.zero_le _) hc
    have hh := YoungDiagram.mem_iff_lt_colLen.mp h0
    exact Finset.mem_range.mpr (by omega)
  rw [Finset.card_eq_sum_card_fiberwise hh]
  apply Finset.sum_congr rfl
  intro r hr
  rw [YoungDiagram.rowLen_eq_card]
  rfl
theorem row_telescoping (f : ℕ → ℤ) (i k : ℕ) (h : i ≤ k) :
    ∑ r ∈ Finset.Ico i k, (f r - f (r+1) + 1) = f i - f k + (k : ℤ) - i := by
  induction k with
  | zero =>
    have : i=0 := by omega
    subst i
    simp
  | succ k ih =>
    by_cases he : i = k+1
    · subst i
      simp
    have hk : i ≤ k := by omega
    rw [Finset.sum_Ico_succ_top hk, ih hk]
    push_cast
    ring
theorem removeRim_card (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) :
    (Y.card : ℤ) - ((removeRim Y i j h).card : ℤ) = hookLength Y i j := by
  let k := Y.colLen j - 1
  let N := Y.colLen 0
  have hc := YoungDiagram.mem_iff_lt_colLen.mp h
  have hik : i ≤ k := by dsimp [k]; omega
  have hkN : k < N := by
    have hmono := Y.colLen_anti 0 j (Nat.zero_le _)
    dsimp [k,N]
    omega
  have hN' : (removeRim Y i j h).colLen 0 ≤ N := by
    by_contra hn
    have hm := YoungDiagram.mem_iff_lt_colLen.mpr (show N < (removeRim Y i j h).colLen 0 by omega)
    have ho := removeRim_le Y i j h hm
    have hh := YoungDiagram.mem_iff_lt_colLen.mp ho
    dsimp [N] at *
    omega
  rw [card_rows Y N (le_refl _),card_rows (removeRim Y i j h) N hN']
  simp only [Nat.cast_sum, removeRim_rowLen]
  rw [← Finset.sum_sub_distrib]
  have hsub : Finset.Ico i (k+1) ⊆ Finset.range N := by
    intro r hr
    have hh := Finset.mem_Ico.mp hr
    exact Finset.mem_range.mpr (by omega)
  rw [← Finset.sum_subset hsub]
  · rw [Finset.sum_Ico_succ_top hik]
    have hh : (∑ r ∈ Finset.Ico i k, ((Y.rowLen r : ℤ) - (cutLen Y i j r : ℤ))) =
        ∑ r ∈ Finset.Ico i k, ((Y.rowLen r : ℤ) - (Y.rowLen (r+1) : ℤ) + 1) := by
      apply Finset.sum_congr rfl
      intro r hr
      have hr' := Finset.mem_Ico.mp hr
      have hp : 0 < Y.rowLen (r+1) := by
        have hm : (r+1,j) ∈ Y := YoungDiagram.mem_iff_lt_colLen.mpr (by dsimp [k] at hr'; omega)
        have := YoungDiagram.mem_iff_lt_rowLen.mp hm
        omega
      have hval : cutLen Y i j r = Y.rowLen (r+1)-1 := by
        change (if r < i then Y.rowLen r else if r < k then Y.rowLen (r+1)-1 else if r=k then j else Y.rowLen r) = _
        rw [if_neg (not_lt.mpr hr'.1),if_pos hr'.2]
      rw [hval, Nat.cast_sub (by omega)]
      push_cast
      ring
    rw [hh,row_telescoping _ _ _ hik]
    have hcut : cutLen Y i j k = j := by
      change (if k < i then Y.rowLen k else if k < k then _ else if k=k then j else _) = j
      simp [not_lt.mpr hik]
    rw [hcut]
    unfold hookLength
    dsimp [k]
    omega
  · intro r hr hn
    have hr' := Finset.mem_range.mp hr
    have hnot : ¬ (i ≤ r ∧ r < k+1) := fun hh => hn (Finset.mem_Ico.mpr hh)
    have hzero : cutLen Y i j r = Y.rowLen r := by
      change (if r < i then Y.rowLen r else if r < k then _ else if r=k then j else _) = _
      split_ifs <;> omega
    rw [hzero,sub_self]
-- Every nonempty removed row is exactly the consecutive interval from cutLen
-- to the old rightmost box, and adjacent affected rows meet in one column.
theorem removed_mem (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) (r s : ℕ) :
    (r,s) ∈ Y.cells \ (removeRim Y i j h).cells ↔ cutLen Y i j r ≤ s ∧ s < Y.rowLen r := by
  rw [Finset.mem_sdiff]
  change ((r,s) ∈ Y ∧ ¬ (r,s) ∈ removeRim Y i j h) ↔ _
  rw [YoungDiagram.mem_iff_lt_rowLen,removeRim_mem]
  omega
theorem adjacent_removed_rows_unique_column (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y)
    (r s : ℕ) (hr : i ≤ r) (hk : r+1 < Y.colLen j) :
    ((r,s) ∈ Y.cells \ (removeRim Y i j h).cells ∧
      (r+1,s) ∈ Y.cells \ (removeRim Y i j h).cells) ↔ s = Y.rowLen (r+1)-1 := by
  rw [removed_mem,removed_mem]
  let k := Y.colLen j-1
  have hkr : r < k := by dsimp [k]; omega
  have hks : r+1 ≤ k := by dsimp [k]; omega
  have hpos : j < Y.rowLen (r+1) :=
    YoungDiagram.mem_iff_lt_rowLen.mp (YoungDiagram.mem_iff_lt_colLen.mpr hk)
  have hold := Y.rowLen_anti r (r+1) (by omega)
  have hcut : cutLen Y i j r = Y.rowLen (r+1)-1 := by
    unfold cutLen
    dsimp only
    rw [if_neg (not_lt.mpr hr),if_pos (by dsimp [k] at hkr; exact hkr)]
  have hcut' : cutLen Y i j (r+1) ≤ Y.rowLen (r+1)-1 := by
    have hs := Y.rowLen_anti (r+1) ((r+1)+1) (by omega)
    change (if r+1 < i then Y.rowLen (r+1) else if r+1 < k then _ else if r+1=k then j else _) ≤ _
    split_ifs <;> omega
  rw [hcut]
  omega


def RowRimStrip (Y Z : YoungDiagram) : Prop :=
  Z ≤ Y ∧ ∃ i k : ℕ, i ≤ k ∧
    (∀ r, Z.rowLen r < Y.rowLen r ↔ i ≤ r ∧ r ≤ k) ∧
    ∀ r, i ≤ r → r < k →
      ∃! s : ℕ, (r,s) ∈ Y.cells \ Z.cells ∧ (r+1,s) ∈ Y.cells \ Z.cells
theorem removeRim_is_rowRimStrip (Y : YoungDiagram) (i j : ℕ) (h : (i,j) ∈ Y) :
    RowRimStrip Y (removeRim Y i j h) := by
  let k := Y.colLen j - 1
  have hc := YoungDiagram.mem_iff_lt_colLen.mp h
  have hik : i ≤ k := by dsimp [k]; omega
  refine ⟨removeRim_le Y i j h,i,k,hik,?_,?_⟩
  · intro r
    rw [removeRim_rowLen]
    have hmon := Y.rowLen_anti r (r+1) (by omega)
    have hkr : r+1 ≤ k → 0 < Y.rowLen (r+1) := by
      intro hh
      have hm : (r+1,j) ∈ Y := YoungDiagram.mem_iff_lt_colLen.mpr (by dsimp [k] at hh; omega)
      have := YoungDiagram.mem_iff_lt_rowLen.mp hm
      omega
    have he : r = k → j < Y.rowLen r := by
      intro hh
      have hm : (r,j) ∈ Y := YoungDiagram.mem_iff_lt_colLen.mpr (by dsimp [k] at hh; omega)
      exact YoungDiagram.mem_iff_lt_rowLen.mp hm
    change (if r < i then Y.rowLen r else if r < k then _ else if r=k then j else _) < _ ↔ _
    split_ifs <;> omega
  · intro r hr hk
    have hc' : r+1 < Y.colLen j := by dsimp [k] at hk; omega
    exact ⟨Y.rowLen (r+1)-1,
      (adjacent_removed_rows_unique_column Y i j h r _ hr hc').mpr rfl,
      fun s hs => (adjacent_removed_rows_unique_column Y i j h r s hr hc').mp hs⟩
theorem rowRimStrip_from_cell (Y Z : YoungDiagram) (h : RowRimStrip Y Z) :
    ∃ (i j : ℕ) (hc : (i,j) ∈ Y), Z = removeRim Y i j hc := by
  rcases h with ⟨hle,i,k,hik,hrows,huniq⟩
  let j := Z.rowLen k
  have hlens (r : ℕ) : Z.rowLen r ≤ Y.rowLen r := by
    by_contra hn
    have hm : (r,Y.rowLen r) ∈ Z := YoungDiagram.mem_iff_lt_rowLen.mpr (by omega)
    have hh := YoungDiagram.mem_iff_lt_rowLen.mp (hle hm)
    omega
  have hj : j < Y.rowLen k := (hrows k).mpr ⟨hik,le_refl _⟩
  have hout : Y.rowLen (k+1) = Z.rowLen (k+1) := by
    have hh := hlens (k+1)
    have hn : ¬ Z.rowLen (k+1) < Y.rowLen (k+1) := by rw [hrows]; omega
    omega
  have hj' : Y.rowLen (k+1) ≤ j := by
    rw [hout]
    exact Z.rowLen_anti k (k+1) (by omega)
  have hcol : Y.colLen j = k+1 := by
    have hlo := YoungDiagram.mem_iff_lt_colLen.mp (YoungDiagram.mem_iff_lt_rowLen.mpr hj)
    have hhi : ¬ (k+1,j) ∈ Y := fun hm => by
      have hh := YoungDiagram.mem_iff_lt_rowLen.mp hm
      omega
    have hhi' : ¬ k+1 < Y.colLen j := fun hh => hhi (YoungDiagram.mem_iff_lt_colLen.mpr hh)
    omega
  have hc : (i,j) ∈ Y := YoungDiagram.mem_iff_lt_colLen.mpr (by omega)
  have hinter (r : ℕ) (hr : i ≤ r) (hrk : r < k) : Z.rowLen r = Y.rowLen (r+1)-1 := by
    have hz := Z.rowLen_anti r (r+1) (by omega)
    have hy := Y.rowLen_anti r (r+1) (by omega)
    rcases huniq r hr hrk with ⟨s,hs,hu⟩
    have hmem (z : ℕ) : ((r,z) ∈ Y.cells \ Z.cells ∧ (r+1,z) ∈ Y.cells \ Z.cells) ↔
        Z.rowLen r ≤ z ∧ z < Y.rowLen (r+1) := by
      simp only [Finset.mem_sdiff, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
      omega
    have hs' := (hmem s).mp hs
    have hh := hu (Z.rowLen r) ((hmem _).mpr (by omega))
    have hh' := hu (Y.rowLen (r+1)-1) ((hmem _).mpr (by omega))
    omega
  refine ⟨i,j,hc,?_⟩
  ext c
  rcases c with ⟨r,s⟩
  change (r,s) ∈ Z ↔ (r,s) ∈ removeRim Y i j hc
  rw [YoungDiagram.mem_iff_lt_rowLen,removeRim_mem]
  have hcut : cutLen Y i j r = Z.rowLen r := by
    unfold cutLen
    dsimp only
    rw [hcol]
    simp only [Nat.add_sub_cancel]
    split_ifs with hri hrk he
    · have hnot : ¬ Z.rowLen r < Y.rowLen r := by rw [hrows]; omega
      have hle' := hlens r
      omega
    · exact (hinter r (by omega) hrk).symm
    · subst r
      rfl
    · have hnot : ¬ Z.rowLen r < Y.rowLen r := by rw [hrows]; omega
      have hle' := hlens r
      omega
  rw [hcut]
theorem rimStrip_exists_iff_hook (Y : YoungDiagram) (t : ℤ) :
    (∃ Z, RowRimStrip Y Z ∧ (Y.card : ℤ) - Z.card = t) ↔ (hookCells Y t).Nonempty := by
  constructor
  · rintro ⟨Z,h,hsize⟩
    rcases rowRimStrip_from_cell Y Z h with ⟨i,j,hc,rfl⟩
    rw [removeRim_card] at hsize
    exact ⟨(i,j),Finset.mem_filter.mpr ⟨hc,hsize⟩⟩
  · rintro ⟨⟨i,j⟩,hh⟩
    rcases Finset.mem_filter.mp hh with ⟨hc,hh⟩
    exact ⟨removeRim Y i j hc,removeRim_is_rowRimStrip Y i j hc,(removeRim_card Y i j hc).trans hh⟩
end YoungHook

#print axioms YoungHook.bead
#print axioms YoungHook.hole
#print axioms YoungHook.hookLength
#print axioms YoungHook.occupied
#print axioms YoungHook.vacant
#print axioms YoungHook.bead_hole_diff
#print axioms YoungHook.bead_strictAnti
#print axioms YoungHook.hole_strictMono
#print axioms YoungHook.hook_pos_iff
#print axioms YoungHook.hook_nonzero
#print axioms YoungHook.bead_hole_disjoint
#print axioms YoungHook.bead_eventual
#print axioms YoungHook.bead_or_hole
#print axioms YoungHook.vacant_iff_not_occupied
#print axioms YoungHook.hookCells
#print axioms YoungHook.hookBeads
#print axioms YoungHook.hook_beads_mem
#print axioms YoungHook.hook_beads_card
#print axioms YoungHook.no_hook_iff_bead_closed
#print axioms YoungHook.bead_closed_multiple
#print axioms YoungHook.no_exact_hook_implies_no_multiple
#print axioms YoungHook.cutLen
#print axioms YoungHook.cutLen_le
#print axioms YoungHook.cutLen_anti
#print axioms YoungHook.removeRim
#print axioms YoungHook.removeRim_mem
#print axioms YoungHook.removeRim_rowLen
#print axioms YoungHook.removeRim_le
#print axioms YoungHook.card_rows
#print axioms YoungHook.row_telescoping
#print axioms YoungHook.removeRim_card
#print axioms YoungHook.removed_mem
#print axioms YoungHook.adjacent_removed_rows_unique_column
#print axioms YoungHook.RowRimStrip
#print axioms YoungHook.removeRim_is_rowRimStrip
#print axioms YoungHook.rowRimStrip_from_cell
#print axioms YoungHook.rimStrip_exists_iff_hook
