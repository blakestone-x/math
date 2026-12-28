import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace Rhombus
abbrev Pt := ℝ × ℝ

def sq (x : Pt) := x.1^2 + x.2^2

def dot (x y : Pt) := x.1*y.1 + x.2*y.2

def d2 (x y : Pt) := sq (x-y)

noncomputable def mid (x y : Pt) : Pt := ((x.1+y.1)/2,(x.2+y.2)/2)

def negAt (a x : Pt) : Pt := (2*a.1-x.1,2*a.2-x.2)

theorem sq_pos {x : Pt} (h : x ≠ 0) : 0 < sq x := by
  unfold sq
  by_cases h1 : x.1 = 0
  · have h2 : x.2 ≠ 0 := fun e => h (Prod.ext h1 e)
    nlinarith [sq_pos_of_ne_zero h2]
  · nlinarith [sq_pos_of_ne_zero h1, sq_nonneg x.2]

theorem d2_symm (x y : Pt) : d2 x y = d2 y x := by
  unfold d2 sq
  simp only [Prod.fst_sub, Prod.snd_sub]
  ring

theorem dot_sq_identity (z x : Pt) : (dot z x)^2 + (z.1*x.2-z.2*x.1)^2 = sq z * sq x := by
  unfold dot sq; ring

theorem dot_cross_injective {z x y : Pt} (hz : z ≠ 0) (hd : dot z x = dot z y)
    (hc : z.1*x.2-z.2*x.1 = z.1*y.2-z.2*y.1) : x = y := by
  have hpos := sq_pos hz
  have h1 : sq z * (x.1-y.1) = 0 := by
    unfold sq dot at *
    linear_combination z.1 * hd - z.2 * hc
  have h2 : sq z * (x.2-y.2) = 0 := by
    unfold sq dot at *
    linear_combination z.2 * hd + z.1 * hc
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left (ne_of_gt hpos)))
    (sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left (ne_of_gt hpos)))

theorem perp_same_sq {z x y : Pt} (hz : z ≠ 0) (hx : dot z x = 0) (hy : dot z y = 0) (h : sq x = sq y) : x = y ∨ x = -y := by
  have hcx := dot_sq_identity z x
  have hcy := dot_sq_identity z y
  rw [hx, zero_pow (by decide), zero_add, h] at hcx
  rw [hy, zero_pow (by decide), zero_add] at hcy
  have he : (z.1*x.2-z.2*x.1)^2 = (z.1*y.2-z.2*y.1)^2 := hcx.trans hcy.symm
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with he' | he'
  · exact Or.inl (dot_cross_injective hz (hx.trans hy.symm) he')
  · right
    apply dot_cross_injective hz
    · unfold dot at *; simp only [Prod.fst_neg, Prod.snd_neg]; linarith [hx,hy]
    · simp only [Prod.fst_neg, Prod.snd_neg]; linarith

-- Points on a fixed perpendicular bisector having the same distance to its midpoint.
theorem bisector_rigid {a b x y : Pt} (hab : a ≠ b)
    (hx : d2 x a = d2 x b) (hy : d2 y a = d2 y b)
    (hxy : d2 x a = d2 y a) : x = y ∨ x = negAt (mid a b) y := by
  have hz : a-b ≠ 0 := fun h => hab (sub_eq_zero.mp h)
  have hx' : dot (a-b) (x-mid a b) = 0 := by
    unfold d2 sq dot mid at *; simp only [Prod.fst_sub, Prod.snd_sub] at *; nlinarith
  have hy' : dot (a-b) (y-mid a b) = 0 := by
    unfold d2 sq dot mid at *; simp only [Prod.fst_sub, Prod.snd_sub] at *; nlinarith
  have hs : sq (x-mid a b) = sq (y-mid a b) := by
    unfold d2 sq dot mid at *; simp only [Prod.fst_sub, Prod.snd_sub] at *; nlinarith
  rcases perp_same_sq hz hx' hy' hs with e|e
  · exact Or.inl (sub_left_injective e)
  · right
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg] at e1 e2
    exact Prod.ext (by simp [negAt]; linarith) (by simp [negAt]; linarith)

-- Actual four equal cyclic squared distances imply the parallelogram completion.
def Cyclic (a b c d : Pt) : Prop := a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
  d2 a b = d2 b c ∧ d2 b c = d2 c d ∧ d2 c d = d2 d a

theorem cyclic_parallelogram {a b c d : Pt} (h : Cyclic a b c d) : d = a+c-b := by
  rcases h with ⟨_,hac,_,_,hbd,_,h1,h2,h3⟩
  have hba : d2 b a = d2 b c := (d2_symm b a).trans h1
  have hda : d2 d a = d2 d c := h3.symm.trans (d2_symm c d)
  have hdb : d2 d a = d2 b a := h3.symm.trans (h2.symm.trans hba.symm)
  rcases bisector_rigid hac hda hba hdb with e | e
  · exact (hbd e.symm).elim
  · apply Prod.ext
    · have ee := congrArg Prod.fst e; simp [negAt,mid] at ee; simp; linarith
    · have ee := congrArg Prod.snd e; simp [negAt,mid] at ee; simp; linarith
end Rhombus

#print axioms Rhombus.Pt
#print axioms Rhombus.sq
#print axioms Rhombus.dot
#print axioms Rhombus.d2
#print axioms Rhombus.mid
#print axioms Rhombus.negAt
#print axioms Rhombus.sq_pos
#print axioms Rhombus.d2_symm
#print axioms Rhombus.dot_sq_identity
#print axioms Rhombus.dot_cross_injective
#print axioms Rhombus.perp_same_sq
#print axioms Rhombus.bisector_rigid
#print axioms Rhombus.Cyclic
#print axioms Rhombus.cyclic_parallelogram
