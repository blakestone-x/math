import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Affine coordinates for descent by the rational point (0,0).
The point-map composition includes infinity. Induced homomorphisms on Sha require further work. -/
namespace AffineTwoIsogeny

variable {K : Type*} [Field K]

def OnCurve (a b x y : K) : Prop := y ^ 2 = x * (x ^ 2 + a * x + b)

def InAffineImage (a b X Y : K) : Prop :=
  ∃ x y : K, x ≠ 0 ∧ OnCurve a b x y ∧ X = (y / x) ^ 2 ∧ Y = (y / x) * (x - b / x)

theorem maps_to_dual {a b x y : K} (hx : x ≠ 0) (h : OnCurve a b x y) :
    OnCurve (-2 * a) (a ^ 2 - 4 * b) ((y / x) ^ 2) ((y / x) * (x - b / x)) := by
  unfold OnCurve at *
  field_simp [hx]
  linear_combination (-(y ^ 2) * (y ^ 2 + x * (x ^ 2 - a * x + b))) * h

private theorem quadratic_root (s t b : K) (h2 : (2 : K) ≠ 0)
    (h : t ^ 2 = s ^ 2 - 4 * b) :
    ((s + t) / 2) ^ 2 - s * ((s + t) / 2) + b = 0 := by
  field_simp [h2]
  linear_combination h

theorem nonzero_fiber {a b X Y : K} (h2 : (2 : K) ≠ 0) (hb : b ≠ 0) (hX : X ≠ 0)
    (h : OnCurve (-2 * a) (a ^ 2 - 4 * b) X Y) :
    InAffineImage a b X Y ↔ ∃ z : K, X = z ^ 2 := by
  constructor
  · rintro ⟨x,y,_,_,hxy,_⟩
    exact ⟨y / x, hxy⟩
  · rintro ⟨z, rfl⟩
    have hz : z ≠ 0 := fun he => hX (by simp [he])
    have hs : (Y / z) ^ 2 = (z ^ 2 - a) ^ 2 - 4 * b := by
      unfold OnCurve at h
      field_simp [hz]
      linear_combination h
    let x := (z ^ 2 - a + Y / z) / 2
    have hquad : x ^ 2 + (a - z ^ 2) * x + b = 0 := by
      dsimp [x]
      linear_combination quadratic_root (z ^ 2 - a) (Y / z) b h2 hs
    have hx : x ≠ 0 := by
      intro he
      exact hb (by simpa [he] using hquad)
    have hlin : 2 * x + a - z ^ 2 = Y / z := by
      dsimp [x]
      field_simp [h2]
      ring
    refine ⟨x, z * x, hx, ?_, ?_, ?_⟩
    · unfold OnCurve
      linear_combination -x * hquad
    · simp [hx]
    · have hquot : x - b / x = 2 * x + a - z ^ 2 := by
        field_simp [hx]
        linear_combination -hquad
      rw [mul_div_cancel_right₀ _ hx, hquot, hlin]
      field_simp [hz]

theorem zero_fiber {a b : K} (h2 : (2 : K) ≠ 0) (hb : b ≠ 0) :
    InAffineImage a b 0 0 ↔ ∃ z : K, a ^ 2 - 4 * b = z ^ 2 := by
  constructor
  · rintro ⟨x,y,hx,h,hzero,_⟩
    have hy : y = 0 := by
      have hdiv : y / x = 0 := (sq_eq_zero_iff).mp hzero.symm
      exact (div_eq_zero_iff.mp hdiv).resolve_right hx
    rw [hy] at h
    have hq : x ^ 2 + a * x + b = 0 := by
      exact (mul_eq_zero.mp (by simpa [OnCurve] using h.symm)).resolve_left hx
    refine ⟨2 * x + a, ?_⟩
    linear_combination -4 * hq
  · rintro ⟨z, hz⟩
    let x := (z - a) / 2
    have hq : x ^ 2 + a * x + b = 0 := by
      dsimp [x]
      have hs : z ^ 2 = (-a) ^ 2 - 4 * b := by simpa using hz.symm
      linear_combination quadratic_root (-a) z b h2 hs
    have hx : x ≠ 0 := by
      intro he
      exact hb (by simpa [he] using hq)
    exact ⟨x, 0, hx, by simp [OnCurve, hq], by simp, by simp⟩

/-- The two axes are retained so the squareclasses of infinity and (0,0) survive. -/
def CoverPoint (a b d : K) : Prop :=
  ∃ u v w : K, (u ≠ 0 ∨ v ≠ 0) ∧
    w ^ 2 = d * u ^ 4 + a * u ^ 2 * v ^ 2 + (b / d) * v ^ 4

theorem quartic_classes {a b d : K} (hd : d ≠ 0) :
    CoverPoint a b d ↔ (∃ s : K, d = s ^ 2) ∨ (∃ s : K, b / d = s ^ 2) ∨
      ∃ t y : K, t ≠ 0 ∧ OnCurve a b (d * t ^ 2) y := by
  constructor
  · rintro ⟨u,v,w,hn,h⟩
    by_cases hv : v = 0
    · obtain hu := hn.resolve_right (by simpa using hv)
      left
      refine ⟨w / u ^ 2, ?_⟩
      simp [hv] at h
      field_simp [hu]
      linear_combination -h
    by_cases hu : u = 0
    · right; left
      refine ⟨w / v ^ 2, ?_⟩
      simp [hu] at h
      field_simp [hv, hd] at h ⊢
      linear_combination -h
    · right; right
      refine ⟨u / v, d * u * w / v ^ 3, div_ne_zero hu hv, ?_⟩
      unfold OnCurve
      field_simp [hd] at h
      field_simp [hv]
      linear_combination h
  · rintro (⟨s,hs⟩ | ⟨s,hs⟩ | ⟨t,y,ht,h⟩)
    · exact ⟨1, 0, s, Or.inl one_ne_zero, by simp [hs]⟩
    · exact ⟨0, 1, s, Or.inr one_ne_zero, by simp [hs]⟩
    · refine ⟨t, 1, y / (d * t), Or.inr one_ne_zero, ?_⟩
      unfold OnCurve at h
      field_simp [hd, ht]
      linear_combination h

/-- Away from 2-torsion, both coordinates of the second isogeny give tangent doubling
after the change of variables (X,Y) ↦ (X/4,Y/8). -/
theorem composition_doubles {a b x y : K} (h2 : (2 : K) ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : OnCurve a b x y) :
    let X := (y / x) ^ 2
    let Y := (y / x) * (x - b / x)
    let slope := (3 * x ^ 2 + 2 * a * x + b) / (2 * y)
    let xd := slope ^ 2 - a - 2 * x
    (Y / X) ^ 2 / 4 = xd ∧ (Y / X) * (X - (a ^ 2 - 4 * b) / X) / 8 = slope * (x - xd) - y := by
  unfold OnCurve at h
  have hb : b = y ^ 2 / x - x ^ 2 - a * x := by
    field_simp [hx]
    linear_combination -h
  rw [hb]
  dsimp only
  have h4 : (4 : K) ≠ 0 := by
    simpa only [show (2 : K) * 2 = 4 by ring] using mul_ne_zero h2 h2
  have h8 : (8 : K) ≠ 0 := by
    simpa only [show (2 : K) * 4 = 8 by ring] using mul_ne_zero h2 h4
  constructor <;> field_simp [hx, hy, h2, h4, h8] <;> ring

abbrev Point (K : Type*) := Option (K × K)

def IsPoint (a b : K) : Point K → Prop
  | none => True
  | some (x, y) => OnCurve a b x y

noncomputable def twoMap (b : K) : Point K → Point K := by
  classical
  exact fun
    | none => none
    | some (x, y) => if x = 0 then none else some ((y / x) ^ 2, (y / x) * (x - b / x))

noncomputable def tangentDouble (a b : K) : Point K → Point K := by
  classical
  exact fun
    | none => none
    | some (x, y) => if y = 0 then none else
        let slope := (3 * x ^ 2 + 2 * a * x + b) / (2 * y)
        let xd := slope ^ 2 - a - 2 * x
        some (xd, slope * (x - xd) - y)

/-- Equality of point maps, including infinity, the kernel and all other 2-torsion. -/
theorem dual_composition (a b : K) (h2 : (2 : K) ≠ 0) (P : Point K) (hp : IsPoint a b P) :
    (twoMap (a ^ 2 - 4*b) (twoMap b P)).map (fun q => (q.1 / 4, q.2 / 8)) =
      tangentDouble a b P := by
  classical
  rcases P with _ | ⟨x, y⟩
  · rfl
  change OnCurve a b x y at hp
  by_cases hx : x = 0
  · subst x
    have hy : y = 0 := by simpa [OnCurve] using hp
    simp [twoMap, tangentDouble, hy]
  by_cases hy : y = 0
  · simp [twoMap, tangentDouble, hx, hy]
  · have hX : (y / x) ^ 2 ≠ 0 := pow_ne_zero _ (div_ne_zero hy hx)
    obtain ⟨hleft, hright⟩ := composition_doubles h2 hx hy hp
    simp [twoMap, tangentDouble, hx, hy, hX, hleft, hright]

end AffineTwoIsogeny

#print axioms AffineTwoIsogeny.maps_to_dual
#print axioms AffineTwoIsogeny.nonzero_fiber
#print axioms AffineTwoIsogeny.zero_fiber

#print axioms AffineTwoIsogeny.quartic_classes

#print axioms AffineTwoIsogeny.composition_doubles

#print axioms AffineTwoIsogeny.dual_composition
