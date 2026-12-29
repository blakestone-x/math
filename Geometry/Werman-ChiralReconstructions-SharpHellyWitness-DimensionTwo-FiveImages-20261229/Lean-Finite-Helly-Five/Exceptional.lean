import D2Data
namespace Werman2

def inside (x y : ℝ) : Prop := 0<x ∧ x<1 ∧ 0<y ∧ y<1

noncomputable def exceptional (r x y : ℝ) : Prop :=
  x+y+2*Real.sqrt (r*x*y)<1-r

theorem exceptional_nested (r s x y : ℝ) (h : r≤s) (hx : 0≤x) (hy : 0≤y) :
    exceptional s x y → exceptional r x y := by
  unfold exceptional
  have hm := Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right h hx) hy)
  intro hlarge
  linarith

theorem opposite_disjoint (r s x y : ℝ) (hr : 0<r) (hs : 0<s) :
    ¬(exceptional r x y ∧ exceptional s (1-x) (1-y)) := by
  unfold exceptional
  rintro ⟨h1,h2⟩
  linarith [Real.sqrt_nonneg (r*x*y),Real.sqrt_nonneg (s*(1-x)*(1-y))]

theorem adjacent_necessary (r s x y : ℝ) (hx : 0≤x)
    (h1 : exceptional r x y) (h2 : exceptional s x (1-y)) : r+s<1 := by
  unfold exceptional at h1 h2
  linarith [Real.sqrt_nonneg (r*x*y),Real.sqrt_nonneg (s*x*(1-y))]

theorem exceptional_nonempty (r : ℝ) (hr : 0<r) (hr1 : r<1) :
    ∃ x y,inside x y ∧ exceptional r x y := by
  let x := (1-r)/8
  have hx0 : 0<x := by dsimp [x]; linarith
  have hx1 : x<1 := by dsimp [x]; linarith
  have hmul : r*x*x≤x^2 := by
    have hh := mul_le_mul_of_nonneg_right hr1.le (sq_nonneg x)
    nlinarith
  have hs : Real.sqrt (r*x*x)≤x := Real.sqrt_le_iff.mpr ⟨hx0.le,hmul⟩
  refine ⟨x,x,⟨hx0,hx1,hx0,hx1⟩,?_⟩
  unfold exceptional
  dsimp [x] at *
  linarith

theorem adjacent_sufficient (r s : ℝ) (hr : 0<r) (hs : 0<s) (hrs : r+s<1) :
    ∃ x y,inside x y ∧ exceptional r x y ∧ exceptional s x (1-y) := by
  let δ := (1-r-s)/2
  let x := δ^2/16
  let y := s+δ
  have hd0 : 0<δ := by dsimp [δ]; linarith
  have hd1 : δ<1 := by dsimp [δ]; linarith
  have hx0 : 0<x := by dsimp [x]; positivity
  have hxδ : x≤δ/16 := by
    dsimp [x]
    nlinarith [mul_le_mul_of_nonneg_right hd1.le hd0.le]
  have hx1 : x<1 := by linarith
  have hy0 : 0<y := by dsimp [y]; linarith
  have hy1 : y<1 := by dsimp [y,δ]; linarith
  have hr1 : r≤1 := by linarith
  have hs1 : s≤1 := by linarith
  have hm1 : r*x*y≤x := calc
    _ ≤ 1*x*y := by gcongr
    _ ≤ x := by simpa using mul_le_mul_of_nonneg_left hy1.le hx0.le
  have hm2 : s*x*(1-y)≤x := calc
    _ ≤ 1*x*(1-y) := by gcongr; linarith
    _ ≤ x := by
      simp only [one_mul]
      simpa using mul_le_mul_of_nonneg_left (show 1-y≤1 by linarith) hx0.le
  have hsqrt : Real.sqrt x=δ/4 := by
    have he : x=(δ/4)^2 := by dsimp [x]; ring
    rw [he,Real.sqrt_sq (by positivity)]
  have hb1 : Real.sqrt (r*x*y)≤δ/4 := by rw [←hsqrt]; exact Real.sqrt_le_sqrt hm1
  have hb2 : Real.sqrt (s*x*(1-y))≤δ/4 := by rw [←hsqrt]; exact Real.sqrt_le_sqrt hm2
  refine ⟨x,y,⟨hx0,hx1,hy0,hy1⟩,?_,?_⟩
  · unfold exceptional
    have he : y+δ=1-r := by dsimp [y,δ]; ring
    linarith
  · unfold exceptional
    have he : 1-y+δ=1-s := by dsimp [y]; ring
    linarith

theorem adjacent_iff (r s : ℝ) (hr : 0<r) (hs : 0<s) :
    (∃ x y,inside x y ∧ exceptional r x y ∧ exceptional s x (1-y)) ↔ r+s<1 := by
  constructor
  · rintro ⟨x,y,hxy,h1,h2⟩
    exact adjacent_necessary r s x y hxy.1.le h1 h2
  · exact adjacent_sufficient r s hr hs

end Werman2

#print axioms Werman2.exceptional_nested
#print axioms Werman2.opposite_disjoint
#print axioms Werman2.adjacent_necessary
#print axioms Werman2.exceptional_nonempty
#print axioms Werman2.adjacent_sufficient
#print axioms Werman2.adjacent_iff
