import FlatTorus.Basic
namespace FlatTorus

theorem horizontal_int (x : ℝ) (hx : |x| ≤ 1/2) (m : ℤ) :
    x^2 ≤ (x+(m:ℝ))^2 := by
  rcases eq_or_ne m 0 with rfl|hm
  · simp
  have h : 1 ≤ |(m:ℝ)| := by
    have hh : (1:ℤ) ≤ |m| := by rcases le_or_gt 0 m with h|h <;> simp [abs_of_nonneg, abs_of_neg, h] <;> omega
    exact_mod_cast hh
  have hxm : 0 ≤ |(m:ℝ)| - 2*|x| := by linarith
  have hprod := mul_nonneg (abs_nonneg (m:ℝ)) hxm
  have hb : -(|x| * |(m:ℝ)|) ≤ x*(m:ℝ) := by
    rw [← abs_mul]; exact neg_abs_le _
  nlinarith [sq_abs (m:ℝ)]

theorem horizontal_strict (x : ℝ) (hx : |x| < 1/2) (m : ℤ) (hm : m ≠ 0) :
    x^2 < (x+(m:ℝ))^2 := by
  have h : 1 ≤ |(m:ℝ)| := by
    have hh : (1:ℤ) ≤ |m| := by rcases le_or_gt 0 m with h|h <;> simp [abs_of_nonneg, abs_of_neg, h] <;> omega
    exact_mod_cast hh
  have hxm : 0 < |(m:ℝ)| - 2*|x| := by linarith
  have hprod := mul_pos (lt_of_lt_of_le zero_lt_one h) hxm
  have hb : -(|x| * |(m:ℝ)|) ≤ x*(m:ℝ) := by
    rw [← abs_mul]; exact neg_abs_le _
  nlinarith [sq_abs (m:ℝ)]

theorem half_shift (x k : ℝ) (hx : |x| ≤ 1/2) (hk : 1/2 ≤ |k|) :
    (x+k)^2-x^2 ≥ 1/4-|x| := by
  have hp := mul_nonneg (show 0 ≤ |k|-1/2 by linarith)
    (show 0 ≤ |k|+1/2-2*|x| by linarith)
  have hb : -(|x| * |k|) ≤ x*k := by rw [← abs_mul]; exact neg_abs_le _
  nlinarith [sq_abs k]

theorem offaxis_gap (x y : ℝ) (hx : |x| ≤ 1/2) (hy : |y| ≤ 3/8)
    (m n : ℤ) (hn : n ≠ 0) :
    x^2+y^2 ≤ (x+(m:ℝ)+(n:ℝ)/2)^2+(y+(n:ℝ))^2 ∧
    ((|x| < 1/2 ∨ |y| < 3/8) →
      x^2+y^2 < (x+(m:ℝ)+(n:ℝ)/2)^2+(y+(n:ℝ))^2) := by
  have hxb := abs_le.mp hx
  have hyb := abs_le.mp hy
  by_cases hsmall : n = 1 ∨ n = -1
  · have hk : 1/2 ≤ |(m:ℝ)+(n:ℝ)/2| := by
      have hi : 1 ≤ |2*m+n| := by rcases hsmall with h|h <;> rw [h] <;> rcases le_or_gt 0 (2*m+1) with hh|hh <;> rcases le_or_gt 0 (2*m+ -1) with hhh|hhh <;> simp [abs_of_nonneg, abs_of_neg, hh, hhh] <;> omega
      have hir : (1:ℝ) ≤ |2*(m:ℝ)+(n:ℝ)| := by exact_mod_cast hi
      rw [show 2*(m:ℝ)+(n:ℝ)=2*((m:ℝ)+(n:ℝ)/2) by ring, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)] at hir
      linarith
    have h := half_shift x ((m:ℝ)+(n:ℝ)/2) hx hk
    have hny : (y+(n:ℝ))^2-y^2 ≥ 1-2*|y| := by
      rcases hsmall with rfl|rfl <;> push_cast <;>
        nlinarith [le_abs_self y, neg_abs_le y]
    have he : (x+(m:ℝ)+(n:ℝ)/2)^2+(y+(n:ℝ))^2 - (x^2+y^2) ≥
      5/4 - |x| - 2*|y| := by nlinarith [h,hny]
    constructor
    · linarith
    · intro hlt; rcases hlt with hlt|hlt <;> linarith
  · have hn2 : (2:ℤ) ≤ |n| := by rcases le_or_gt 0 n with h|h <;> simp [abs_of_nonneg, abs_of_neg, h] <;> omega
    have hnr : (2:ℝ) ≤ |(n:ℝ)| := by exact_mod_cast hn2
    have hvert := abs_sub_abs_le_abs_sub (n:ℝ) (-y)
    rw [abs_neg, sub_neg_eq_add] at hvert
    have hbig : 13/8 ≤ |y+(n:ℝ)| := by rw [add_comm y]; linarith
    have hysq : (13/8:ℝ)^2 ≤ (y+(n:ℝ))^2 := by
      nlinarith [sq_abs (y+(n:ℝ))]
    have hxsq : x^2 ≤ (1/2:ℝ)^2 := by nlinarith [sq_abs x,abs_nonneg x]
    have hy2 : y^2 ≤ (3/8:ℝ)^2 := by nlinarith [sq_abs y,abs_nonneg y]
    have hlt : x^2+y^2 < (x+(m:ℝ)+(n:ℝ)/2)^2+(y+(n:ℝ))^2 := by
      nlinarith [sq_nonneg (x+(m:ℝ)+(n:ℝ)/2)]
    exact ⟨hlt.le,fun _ => hlt⟩

theorem nearest_normal (p q : E) (hx : |q.1-p.1| ≤ 1/2)
    (hy : |q.2-p.2| ≤ 3/8) : Nearest p q := by
  intro m n
  by_cases hn : n = 0
  · subst n
    have h := horizontal_int (q.1-p.1) hx m
    simp [sqDist,shift,deck] at *
    nlinarith
  · have h := (offaxis_gap (q.1-p.1) (q.2-p.2) hx hy m n hn).1
    simp [sqDist,shift,deck]; nlinarith

theorem strict_normal (p q : E) (hx : |q.1-p.1| < 1/2)
    (hy : |q.2-p.2| ≤ 3/8) (m n : ℤ) (hne : m ≠ 0 ∨ n ≠ 0) :
    sqDist p q < sqDist p (shift q m n) := by
  by_cases hn : n = 0
  · subst n
    have h := horizontal_strict (q.1-p.1) hx m (hne.resolve_right (by simp))
    simp [sqDist,shift,deck] at *; nlinarith
  · have h := (offaxis_gap (q.1-p.1) (q.2-p.2) hx.le hy m n hn).2 (Or.inl hx)
    simp [sqDist,shift,deck]; nlinarith

theorem strict_offaxis (p q : E) (hx : |q.1-p.1| ≤ 1/2)
    (hy : |q.2-p.2| ≤ 3/8) (hlt : |q.1-p.1| < 1/2 ∨ |q.2-p.2| < 3/8)
    (m n : ℤ) (hn : n ≠ 0) :
    sqDist p q < sqDist p (shift q m n) := by
  have h := (offaxis_gap (q.1-p.1) (q.2-p.2) hx hy m n hn).2 hlt
  simp [sqDist,shift,deck]; nlinarith

end FlatTorus

#print axioms FlatTorus.horizontal_int
#print axioms FlatTorus.horizontal_strict
#print axioms FlatTorus.half_shift
#print axioms FlatTorus.offaxis_gap
#print axioms FlatTorus.nearest_normal
#print axioms FlatTorus.strict_normal
#print axioms FlatTorus.strict_offaxis
