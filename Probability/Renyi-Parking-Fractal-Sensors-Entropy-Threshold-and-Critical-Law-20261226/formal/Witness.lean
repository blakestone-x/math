import GoodSteps

/-!
# Exact lexicographic criterion for a block witness

A witness beats the observed block strictly in each coordinate.
The two coordinates can first differ at distinct positions.
-/

namespace Fractal

open Symbol

def LexLower (axis : Bool) : List Symbol → List Symbol → Prop
  | e::v, d::w => coord axis e < coord axis d ∨
      (coord axis e = coord axis d ∧ LexLower axis v w)
  | _, _ => False

def Witness (w : List Symbol) : Prop :=
  ∃ v, v.length = w.length ∧ LexLower false v w ∧ LexLower true v w

/-- Every digit has value -1 in the specified coordinate. -/
def atFloor (axis : Bool) : List Symbol → Bool
  | [] => true
  | d::w => decide (coord axis d = -1) && atFloor axis w

theorem off_floor_of_smaller {a : Bool} {v w : List Symbol} (lo : LexLower a v w) :
    atFloor a w = false := by
  induction w generalizing v with
  | nil => cases v <;> simp [LexLower] at lo
  | cons d w ih =>
    cases v with
    | nil => simp [LexLower] at lo
    | cons e v =>
      rw [LexLower] at lo
      rcases lo with h | ⟨_,tail⟩
      · have := (coord_bounds a e).1
        simp [atFloor, show coord a d ≠ -1 by omega]
      · simp [atFloor, ih tail]

theorem smaller_exists {a : Bool} {w : List Symbol} (off : atFloor a w = false) :
    ∃ v, v.length = w.length ∧ LexLower a v w := by
  induction w with
  | nil => simp [atFloor] at off
  | cons d w ih =>
    by_cases hd : coord a d = -1
    · simp [atFloor, hd] at off
      obtain ⟨v,len,lo⟩ := ih off
      exact ⟨d::v, by simp [len], by rw [LexLower]; exact Or.inr ⟨rfl,lo⟩⟩
    · let e := if a then downRight else downLeft
      have he : coord a e = -1 := by cases a <;> rfl
      have := (coord_bounds a d).1
      exact ⟨e::w,rfl,by rw [LexLower]; exact Or.inl (by omega)⟩

theorem witness_off_floor {w : List Symbol} (witness : Witness w) (a : Bool) :
    atFloor a w = false := by
  obtain ⟨_,_,x,y⟩ := witness
  cases a
  · exact off_floor_of_smaller x
  · exact off_floor_of_smaller y

/-- First digit change giving a witness. A strict gain in just one
    coordinate leaves exactly one strict comparison for the tail. -/
def Switch (d e : Symbol) (x y : Bool) : Prop :=
  (coord false e < coord false d ∧ coord true e < coord true d) ∨
  (coord false e = coord false d ∧ coord true e < coord true d ∧ x = false) ∨
  (coord false e < coord false d ∧ coord true e = coord true d ∧ y = false)

theorem witness_step (d : Symbol) (w : List Symbol) :
    Witness (d::w) ↔ Witness w ∨ ∃ e, Switch d e (atFloor false w) (atFloor true w) := by
  constructor
  · rintro ⟨v,len,hx,hy⟩
    cases v with
    | nil => simp at len
    | cons e v =>
      rw [LexLower] at hx hy
      rcases hx with lt | ⟨eq,sx⟩ <;> rcases hy with lt' | ⟨eq',sy⟩
      · exact Or.inr ⟨e, Or.inl ⟨lt,lt'⟩⟩
      · exact Or.inr ⟨e, Or.inr (Or.inr ⟨lt,eq',off_floor_of_smaller sy⟩)⟩
      · exact Or.inr ⟨e, Or.inr (Or.inl ⟨eq,lt',off_floor_of_smaller sx⟩)⟩
      · exact Or.inl ⟨v,Nat.succ.inj len,sx,sy⟩
  · rintro (⟨v,len,hx,hy⟩ | ⟨e,h⟩)
    · exact ⟨d::v,by simp [len],by rw [LexLower]; exact Or.inr ⟨rfl,hx⟩,
        by rw [LexLower]; exact Or.inr ⟨rfl,hy⟩⟩
    · rcases h with ⟨x,y⟩ | ⟨x,y,sx⟩ | ⟨x,y,sy⟩
      · exact ⟨e::w,rfl,by rw [LexLower]; exact Or.inl x,by rw [LexLower]; exact Or.inl y⟩
      · obtain ⟨v,len,lo⟩ := smaller_exists sx
        exact ⟨e::v,by simp [len],by rw [LexLower]; exact Or.inr ⟨x,lo⟩,
          by rw [LexLower]; exact Or.inl y⟩
      · obtain ⟨v,len,lo⟩ := smaller_exists sy
        exact ⟨e::v,by simp [len],by rw [LexLower]; exact Or.inl x,
          by rw [LexLower]; exact Or.inr ⟨y,lo⟩⟩

def blocked : Symbol → Bool → Bool → Bool
  | downLeft | downRight => fun _ _ => true
  | upLeft | upRight => fun _ _ => false
  | bendDown => fun x _ => x
  | bendUp => fun _ y => y
  | flat => fun x y => x && y

theorem blocked_iff (d : Symbol) (x y : Bool) :
    blocked d x y = true ↔ ¬ ∃ e, Switch d e x y := by
  have split : (∃ e, Switch d e x y) ↔
      Switch d flat x y ∨ Switch d upRight x y ∨ Switch d bendUp x y ∨
      Switch d upLeft x y ∨ Switch d downLeft x y ∨ Switch d bendDown x y ∨
      Switch d downRight x y := by
    classical
    constructor
    · rintro ⟨e,h⟩
      cases e <;> simp_all
    · intro any
      apply Classical.byContradiction
      intro h
      simp only [not_exists] at h
      simp [h] at any
  rw [split]
  unfold Switch
  cases d <;> cases x <;> cases y <;> decide

def free : List Symbol → Bool
  | [] => true
  | downLeft::w | downRight::w => free w
  | upLeft::_ | upRight::_ => false
  | bendDown::w => atFloor false w
  | bendUp::w => atFloor true w
  | flat::w => w.isEmpty

theorem free_iff (w : List Symbol) : free w = true ↔ ¬ Witness w := by
  induction w with
  | nil =>
    simp only [free, true_iff, Witness]
    rintro ⟨v,len,x,_⟩
    cases v <;> simp [LexLower] at x
  | cons d w ih =>
    rw [witness_step, not_or, ← blocked_iff]
    have off (a : Bool) (h : atFloor a w = true) : ¬ Witness w := by
      intro test
      rw [witness_off_floor test] at h
      contradiction
    have eq : (atFloor false w && atFloor true w) = w.isEmpty := by
      cases w with
      | nil => rfl
      | cons e v => cases e <;> simp [atFloor, coord, vector]
    cases d
    · simp only [free,blocked,eq]
      exact ⟨fun h => ⟨off false (Bool.and_eq_true_iff.mp (eq.trans h)).1,h⟩,And.right⟩
    · simp [free, blocked]
    · rw [free, blocked]
      exact ⟨fun h => ⟨off true h,h⟩, And.right⟩
    · simp [free, blocked]
    · simp [free, blocked, ih]
    · rw [free, blocked]
      exact ⟨fun h => ⟨off false h,h⟩, And.right⟩
    · simp [free, blocked, ih]

def minimal (d : Symbol) : Bool := d == downLeft || d == downRight

theorem minimal_no_witness {w : List Symbol} (h : w.all minimal = true) : ¬ Witness w := by
  rw [← free_iff]
  induction w with
  | nil => rfl
  | cons d w ih =>
    have ⟨hd,hw⟩ := Bool.and_eq_true_iff.mp h
    specialize ih hw
    cases d <;> first | exact ih | contradiction

/-- The competitor first changes a minimal digit. Regardless of
    both continuations, it is larger in at least one coordinate. -/
theorem minimal_separation {A B : Int} (hA : 3*B < A) (hB : 0 < B)
    {d e : Symbol} (hd : minimal d = true) (ne : e ≠ d)
    {x y : List Symbol} (eq : y.length = x.length) :
    ∃ a, (A-3*B)*A^x.length + 2*B^(x.length+1) ≤ signedGap A B a (e::x) (d::y) := by
  have ord : ∃ a, coord a d < coord a e := by
    cases d <;> cases e <;> first | contradiction | decide
  obtain ⟨a,ha⟩ := ord
  exact ⟨a, gap_lower hA hB ha eq⟩

/-- A lexicographic strict inequality survives arbitrary equal-length
    continuations of the two blocks at any rational base above three. -/
theorem lex_separation {A B : Int} (hA : 3*B < A) (hB : 0 < B)
    {v w : List Symbol} {a : Bool} (lo : LexLower a v w) (len : v.length = w.length)
    {x y : List Symbol} (eq : y.length = x.length) :
    0 < signedGap A B a (w++x) (v++y) := by
  induction w generalizing v with
  | nil => cases v <;> simp [LexLower] at lo
  | cons d w ih =>
    cases v with
    | nil => simp [LexLower] at lo
    | cons e v =>
      have lw := Nat.succ.inj len
      have lv : (v++y).length = (w++x).length := by simp [eq,lw]
      rw [List.cons_append, List.cons_append]
      rw [LexLower] at lo
      rcases lo with lt | ⟨tie,tail⟩
      · apply Int.lt_of_lt_of_le _ (gap_lower hA hB lt lv)
        exact Int.add_pos (Int.mul_pos (by omega) (Int.pow_pos (by omega)))
          (Int.mul_pos (by decide) (Int.pow_pos hB))
      · rw [gap_cons A B a d e lv,tie,Int.sub_self,Int.mul_zero,Int.zero_add]
        exact Int.mul_pos hB (ih tail lw)

theorem witness_separation {A B : Int} (hA : 3*B < A) (hB : 0 < B)
    {w : List Symbol} (test : Witness w) :
    ∃ v : List Symbol, v.length = w.length ∧
      ∀ (x y : List Symbol), y.length = x.length →
      ∀ a, 0 < signedGap A B a (w++x) (v++y) := by
  obtain ⟨v,len,lo,hi⟩ := test
  refine ⟨v,len,?_⟩
  intro x y eq a
  cases a
  · exact lex_separation hA hB lo len eq
  · exact lex_separation hA hB hi len eq

end Fractal
