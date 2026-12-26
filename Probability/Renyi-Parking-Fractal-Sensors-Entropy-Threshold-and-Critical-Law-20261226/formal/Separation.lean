import DifferenceWords

/-!
# Quantitative separation after a first differing digit

Take a rational base A/B > 3. With n symbols the represented vector is
(B/A^n) times the pair of integer numerators defined below. All bounds
are cleared of denominators. The two coordinates need not be independent.
-/

namespace Fractal

def coord (axis : Bool) (d : Symbol) : Int :=
  if axis then (vector d).2 else (vector d).1

theorem coord_bounds (axis : Bool) (d : Symbol) :
    -1 ≤ coord axis d ∧ coord axis d ≤ 1 := by
  cases axis <;> cases d <;> decide

theorem differing_axis {d e : Symbol} (h : d ≠ e) :
    ∃ axis, coord axis d ≠ coord axis e := by
  by_cases h₁ : coord false d = coord false e
  · exact ⟨true, fun h₂ => h (vector_injective (Prod.ext h₁ h₂))⟩
  · exact ⟨false, h₁⟩

def numerator (A B : Int) (axis : Bool) : List Symbol → Int
  | [] => 0
  | d :: w => A^w.length * coord axis d + B * numerator A B axis w

def signedGap (A B : Int) (axis : Bool) (x y : List Symbol) : Int :=
  (A-B) * (numerator A B axis x - numerator A B axis y)

variable {A B : Int} {d e : Symbol} {x y : List Symbol}

theorem gap_cons (A B : Int) (axis : Bool) (d e : Symbol) (eq : y.length = x.length) :
    signedGap A B axis (d::x) (e::y) =
      (A-B)*A^x.length * (coord axis d - coord axis e) + B*signedGap A B axis x y := by
  unfold signedGap
  rw [numerator, numerator, eq]
  rw [show A^x.length * coord axis d + B*numerator A B axis x -
        (A^x.length * coord axis e + B*numerator A B axis y) =
      A^x.length * (coord axis d - coord axis e) +
        B*(numerator A B axis x - numerator A B axis y) by
        rw [Int.mul_sub, Int.mul_sub]; omega]
  rw [Int.mul_add, Int.mul_assoc, Int.mul_left_comm (A-B) B]

theorem gap_prefix (A B : Int) (axis : Bool) (pre : List Symbol)
    (eq : y.length = x.length) :
    signedGap A B axis (pre ++ x) (pre ++ y) =
      B^pre.length * signedGap A B axis x y := by
  induction pre with
  | nil => simp
  | cons d pre ih =>
    rw [List.cons_append, List.cons_append, gap_cons A B axis d d
      (show (pre++y).length = (pre++x).length by simp [eq]), ih,
      List.length_cons, Int.pow_succ', Int.mul_assoc B]
    simp

/-- Any two equal-length tails have coordinate difference bounded
    by the full geometric diameter. -/
theorem gap_upper (hA : 3*B < A) (hB : 0 < B) (axis : Bool)
    (eq : y.length = x.length) :
    signedGap A B axis x y ≤ 2 * (A^x.length - B^x.length) := by
  induction x generalizing y with
  | nil =>
    have := List.eq_nil_of_length_eq_zero eq
    subst y
    simp [signedGap]
  | cons d x ih =>
    cases y with
    | nil => simp at eq
    | cons e y =>
      have same := Nat.succ.inj eq
      rw [gap_cons A B axis d e same, List.length_cons, Int.pow_succ' A, Int.pow_succ' B]
      have t := Int.mul_le_mul_of_nonneg_left (ih same) (Int.le_of_lt hB)
      rw [Int.mul_left_comm B 2, Int.mul_sub B] at t
      have nonneg : 0 ≤ (A-B)*A^x.length :=
        Int.mul_nonneg (by omega) (Int.pow_nonneg (by omega))
      have c : coord axis d - coord axis e ≤ 2 := by
        have := coord_bounds axis d
        have := coord_bounds axis e
        omega
      have q := Int.mul_le_mul_of_nonneg_left c nonneg
      rw [Int.mul_comm _ 2, Int.sub_mul] at q
      rw [Int.sub_mul]
      omega

theorem gap_lower (hA : 3*B < A) (hB : 0 < B) {axis : Bool}
    (ord : coord axis e < coord axis d) (eq : y.length = x.length) :
    (A-3*B)*A^x.length + 2*B^(x.length+1) ≤ signedGap A B axis (d::x) (e::y) := by
  rw [gap_cons A B axis d e eq]
  have t := Int.mul_le_mul_of_nonneg_left (gap_upper hA hB axis eq.symm) (Int.le_of_lt hB)
  rw [eq, Int.mul_left_comm B 2, Int.mul_sub B] at t
  have neg : signedGap A B axis x y = -signedGap A B axis y x := by
    unfold signedGap
    rw [Int.mul_sub, Int.mul_sub]
    omega
  have nonneg : 0 ≤ (A-B)*A^x.length :=
    Int.mul_nonneg (by omega) (Int.pow_nonneg (by omega))
  have q := Int.mul_le_mul_of_nonneg_left
    (show 1 ≤ coord axis d - coord axis e by omega) nonneg
  rw [Int.mul_one, Int.sub_mul] at q
  rw [neg, Int.mul_neg, Int.sub_mul A (3*B), Int.mul_assoc 3 B, Int.pow_succ' B,
    Int.sub_mul]
  omega

/-- The lower bound is strictly positive for all prefixes and tails.
    A sign disjunction avoids taking absolute values of integer products. -/
theorem first_difference (hA : 3*B < A) (hB : 0 < B) (pre : List Symbol)
    (ne : d ≠ e) (eq : y.length = x.length) :
    let L := B^pre.length * ((A-3*B)*A^x.length + 2*B^(x.length+1))
    0 < L ∧ ∃ axis,
      L ≤ signedGap A B axis (pre ++ d::x) (pre ++ e::y) ∨
      L ≤ signedGap A B axis (pre ++ e::y) (pre ++ d::x) := by
  intro L
  have bp : 0 < B^pre.length := Int.pow_pos hB
  refine ⟨Int.mul_pos bp (Int.add_pos
    (Int.mul_pos (by omega) (Int.pow_pos (by omega)))
    (Int.mul_pos (by decide) (Int.pow_pos hB))), ?_⟩
  obtain ⟨axis, neq⟩ := differing_axis ne
  refine ⟨axis, ?_⟩
  rw [gap_prefix A B axis pre (show (e::y).length = (d::x).length by simp [eq]),
      gap_prefix A B axis pre (show (d::x).length = (e::y).length by simp [eq])]
  rcases Int.lt_or_gt_of_ne neq with lt | gt
  · right
    have h := gap_lower hA hB lt eq.symm
    rw [eq] at h
    exact Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt bp)
  · exact Or.inl (Int.mul_le_mul_of_nonneg_left (gap_lower hA hB gt eq) (Int.le_of_lt bp))

theorem equal_prefixes (hA : 3*B < A) (hB : 0 < B)
    (eq : y.length = x.length)
    (same : ∀ axis, numerator A B axis x = numerator A B axis y) : x = y := by
  induction x generalizing y with
  | nil => exact (List.eq_nil_of_length_eq_zero eq).symm
  | cons d x ih =>
    cases y with
    | nil => simp at eq
    | cons e y =>
      have len := Nat.succ.inj eq
      by_cases ne : d ≠ e
      · obtain ⟨pos, axis, disj⟩ := first_difference hA hB [] ne len
        simp only [List.nil_append, signedGap, same, Int.sub_self, Int.mul_zero] at disj
        omega
      · have de : d=e := by exact Classical.byContradiction ne
        subst e
        have tails : ∀ axis, numerator A B axis x = numerator A B axis y := by
          intro axis
          have he := same axis
          rw [numerator, numerator, len] at he
          exact Int.eq_of_mul_eq_mul_left (by omega : B ≠ 0) (by omega)
        rw [ih len tails]

end Fractal
