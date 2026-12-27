import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-! A separated diagonal and an alternating matrix test in every dimension 2^n. -/
noncomputable section
namespace Separated

def Leaf : ℕ → Type
  | 0 => Unit
  | n + 1 => Bool × Leaf n

def av : (n : ℕ) → (Leaf n → ℝ) → ℝ
  | 0, f => f ()
  | n + 1, f =>
    (av n (fun x => f (false, x)) + av n (fun x => f (true, x))) / 2

theorem av_add (n : ℕ) (f g : Leaf n → ℝ) :
    av n (fun x => f x + g x) = av n f + av n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [av, ih]; ring

theorem av_mul (n : ℕ) (a : ℝ) (f : Leaf n → ℝ) :
    av n (fun x => a * f x) = a * av n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [av, ih]; ring

theorem av_const (n : ℕ) (a : ℝ) : av n (fun _ => a) = a := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [av, ih]; ring

theorem av_lower (n : ℕ) (f : Leaf n → ℝ) (a : ℝ)
    (h : ∀ x, a ≤ f x) : a ≤ av n f := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    rw [av]
    linarith [ih (fun x => f (false,x)) (fun x => h (false,x)),
      ih (fun x => f (true,x)) (fun x => h (true,x))]

def K : (n : ℕ) → Leaf n → Leaf n → ℝ
  | 0, _, _ => 0
  | n+1, (b,x), (c,y) => if b = c then -2 * K n x y - 1 else 1

theorem symm (n : ℕ) (x y : Leaf n) : K n x y = K n y x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨c,y⟩ := y
    cases b <;> cases c <;> simp [K, ih x y]

def T (n : ℕ) (f : Leaf n → ℝ) (x : Leaf n) :=
  av n fun y => K n x y * f y

def half (n : ℕ) (f : Leaf (n+1) → ℝ) (b : Bool) : Leaf n → ℝ :=
  fun x => f (b,x)

theorem split_T (n : ℕ) (f : Leaf (n+1) → ℝ) (b : Bool) (x : Leaf n) :
    T (n+1) f (b,x) =
      -T n (half n f b) x + (av n (half n f (!b)) - av n (half n f b))/2 := by
  have aux (g : Leaf n → ℝ) :
      av n (fun y => (-2 * K n x y - 1) * g y) =
         -2 * T n g x + (-1) * av n g := by
    have he : (fun y => (-2 * K n x y - 1) * g y) =
        fun y => (-2) * (K n x y * g y) + (-1) * g y := by funext y; ring
    rw [he, av_add, av_mul, av_mul n (-1)]
    rfl
  cases b <;> simp only [T, av, K, half, Bool.not_false, Bool.not_true,
    ite_true, Bool.true_eq_false, Bool.false_eq_true, ite_false, one_mul, aux] <;> ring!

theorem acmean (n : ℕ) (g : Leaf n → ℝ) (c : ℝ) :
    av n (fun x => -g x + c) = -av n g + c := by
  have he : (fun x => -g x + c) = fun x => (-1 : ℝ) * g x + c := by funext; ring
  rw [he, av_add, av_mul, av_const]
  ring

theorem acsq (n : ℕ) (g : Leaf n → ℝ) (c : ℝ) :
    av n (fun x => (-g x + c)^2) = av n (fun x => g x ^ 2) - 2*c*av n g + c^2 := by
  have he : (fun x => (-g x + c)^2) =
      fun x => g x^2 + (-2*c)*g x + c^2 := by funext; ring
  rw [he, av_add, av_add, av_mul, av_const]
  ring

theorem energy (n : ℕ) (f : Leaf n → ℝ) :
    av n (T n f) = 0 ∧
    av n (fun x => (T n f x)^2) = av n (fun x => f x ^ 2) - (av n f)^2 := by
  induction n with
  | zero => simp [av,T,K]
  | succ n ih =>
    obtain ⟨h₁,h₂⟩ := ih (half n f false)
    obtain ⟨h₃,h₄⟩ := ih (half n f true)
    constructor
    · rw [av]
      simp only [split_T, Bool.not_false, Bool.not_true, acmean, h₁,h₃]
      ring
    · simp only [av, split_T, Bool.not_false, Bool.not_true, acsq, h₁,h₂,h₃,h₄]
      ring!

theorem contraction (n : ℕ) (f : Leaf n → ℝ) :
    av n (fun x => (T n f x)^2) ≤ av n (fun x => f x^2) := by
  rw [(energy n f).2]
  exact sub_le_self _ (sq_nonneg _)

def bit (b : Bool) : ℝ := if b then 1 else 0

def loc : (n : ℕ) → Leaf n → ℝ
  | 0, _ => 0
  | n+1, (b,x) => (bit b + loc n x)/32

def val : (n : ℕ) → Leaf n → ℝ
  | 0, _ => 0
  | n+1, (b,x) => (bit b - val n x)/32

theorem size (n : ℕ) (x : Leaf n) :
    |loc n x| ≤ 1/31 ∧ |val n x| ≤ 1/31 := by
  induction n with
  | zero => norm_num [loc,val]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨h₁,h₂⟩ := ih x
    rw [abs_le] at h₁ h₂
    cases b <;> simp only [abs_le, loc, val, bit] <;> norm_num <;> constructor <;>
      constructor <;> linarith

def slope (n : ℕ) (x y : Leaf n) := (val n x - val n y) / (loc n x - loc n y)

theorem same (n : ℕ) (b : Bool) (x y : Leaf n) :
    slope (n+1) (b,x) (b,y) = -slope n x y := by
  simp only [slope,loc,val]
  rw [show (bit b - val n x) / 32 - (bit b - val n y) / 32 =
          -(val n x - val n y) / 32 by ring,
      show (bit b + loc n x) / 32 - (bit b + loc n y) / 32 =
          (loc n x - loc n y) / 32 by ring]
  rw [div_div_div_cancel_right₀ (by norm_num : (32 : ℝ) ≠ 0), neg_div]

theorem across (n : ℕ) (x y : Leaf n) :
    1 / 64 ≤ loc (n+1) (true,x) - loc (n+1) (false,y) ∧
    1 / 2 ≤ slope (n+1) (true,x) (false,y) ∧
    slope (n+1) (true,x) (false,y) ≤ 2 := by
  obtain ⟨a,b⟩ := size n x
  obtain ⟨c,d⟩ := size n y
  rw [abs_le] at a b c d
  have hl : 1 / 64 ≤ loc (n+1) (true,x) - loc (n+1) (false,y) := by
    norm_num [loc, bit]; linarith
  have hp := lt_of_lt_of_le (by norm_num : (0:ℝ) < 1 / 64) hl
  refine ⟨hl, ?_⟩
  unfold slope
  rw [le_div_iff₀ hp, div_le_iff₀ hp]
  norm_num [loc,val,bit]
  constructor <;> linarith

theorem slope_comm (n : ℕ) (x y : Leaf n) : slope n x y = slope n y x := by
  unfold slope
  rw [← neg_sub (val n y), ← neg_sub (loc n y), neg_div_neg_eq]

theorem sep (n : ℕ) (x y : Leaf n) (hne : x ≠ y) :
    (1/32:ℝ)^n / 2 ≤ |loc n x - loc n y| := by
  induction n with
  | zero =>
    change Unit at x y
    exact (hne (show (x : Unit) = y from Subsingleton.elim _ _)).elim
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨c,y⟩ := y
    by_cases he : b = c
    · subst c
      have hd : x ≠ y := fun e => hne (congrArg (fun z => (b,z)) e)
      rw [loc, loc, show (bit b + loc n x)/32 - (bit b + loc n y)/32 =
            (loc n x - loc n y)/32 by ring, abs_div, abs_of_pos (by norm_num : (0:ℝ)<32), pow_succ]
      linarith [ih x y hd]
    · have hs : (1/32:ℝ)^(n+1) / 2 ≤ 1 / 64 := by
        rw [pow_succ]
        linarith [pow_le_one₀ (by norm_num : (0:ℝ) ≤ 1/32) (by norm_num : (1/32:ℝ) ≤ 1) (n:=n)]
      apply hs.trans
      cases b <;> cases c
      · exact (he rfl).elim
      · rw [abs_sub_comm]
        exact (across n y x).1.trans (le_abs_self _)
      · exact (across n x y).1.trans (le_abs_self _)
      · exact (he rfl).elim

theorem lip (n : ℕ) (x y : Leaf n) : |slope n x y| ≤ 2 := by
  induction n with
  | zero => norm_num [slope, val]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨c,y⟩ := y
    cases b <;> cases c
    · rw [same, abs_neg]; exact ih x y
    · rw [slope_comm (n+1) (false, x) (true,y), abs_le]
      exact ⟨by linarith [(across n y x).2.1], (across n y x).2.2⟩
    · rw [abs_le]
      exact ⟨by linarith [(across n x y).2.1], (across n x y).2.2⟩
    · rw [same, abs_neg]; exact ih x y

def row (n : ℕ) (x : Leaf n) (a : ℝ) :=
  av n (fun y => (K n x y + a) * slope n x y)

theorem inner (n : ℕ) (x : Leaf n) (b : Bool) (a : ℝ) :
    av n (fun y => (K (n+1) (b,x) (b,y) + a) * slope (n+1) (b,x) (b,y)) =
      2 * row n x ((1-a)/2) := by
  unfold row
  rw [← av_mul]
  congr 1
  funext y
  simp only [K, ite_true, same]
  ring

theorem outer (n : ℕ) (x : Leaf n) (b : Bool) (a : ℝ) (ha : 0 ≤ a) :
    1/2 ≤ av n (fun y => (K (n+1) (b,x) (!b,y) + a) * slope (n+1) (b,x) (!b,y)) := by
  apply av_lower
  intro y
  have h : 1/2 ≤ slope (n+1) (b,x) (!b,y) := by
    cases b
    · rw [Bool.not_false, slope_comm (n+1) (false,x) (true,y)]; exact (across n y x).2.1
    · exact (across n x y).2.1
  simp only [K, show (b = !b) = False by cases b <;> decide, ite_false]
  nlinarith

theorem row_lower (n : ℕ) (x : Leaf n) (a : ℝ) (ha : 0 ≤ a) (hb : a ≤ 1) :
    n / (4:ℝ) ≤ row n x a := by
  induction n generalizing a with
  | zero => norm_num [row, av, K, slope, val]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    have hx := ih x ((1-a)/2) (by linarith) (by linarith)
    have ho := outer n x b a ha
    unfold row
    rw [av, Nat.cast_succ]
    cases b <;> rw [inner] <;> norm_num only [Bool.not_false, Bool.not_true] at ho <;>
      linarith

theorem binary_test (n : ℕ) :
    (∀ f : Leaf n → ℝ, av n (fun x => (T n f x)^2) ≤ av n (fun x => f x^2)) ∧
    (∀ x : Leaf n, n/(4:ℝ) ≤ av n (fun y => K n x y * slope n x y)) := by
  refine ⟨contraction n, fun x => ?_⟩
  simpa only [row, add_zero] using row_lower n x 0 le_rfl (by norm_num)

#print axioms symm
#print axioms energy
#print axioms contraction
#print axioms size
#print axioms across
#print axioms sep
#print axioms lip
#print axioms row_lower
#print axioms binary_test
end Separated
