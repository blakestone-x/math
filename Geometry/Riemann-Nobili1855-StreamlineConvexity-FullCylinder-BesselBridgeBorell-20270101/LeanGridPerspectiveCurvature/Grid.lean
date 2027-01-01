import Mathlib.Analysis.Normed.Lp.ProdLp
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
open Set MeasureTheory
namespace Nobili
noncomputable section
abbrev Point := ℝ × ℝ
abbrev Four := EuclideanSpace ℝ (Fin 4)
abbrev Grid (ι κ : Type*) := (ι → ℝ) × (κ → Four)
def cylinder (c : Option ℝ) (β : ℝ) : Set Point :=
  {x | 0<x.1 ∧ |x.2|<β ∧ ∀ C ∈ c, x.1<C}
def gridEvent {ι κ : Type*} (c : Option ℝ) (β α : ℝ) (last : ι) (offset : κ → Four)
    (x : Point) : Set (Grid ι κ) :=
  {y | (∀ i, |x.2+x.1*y.1 i|<β) ∧ |x.2+x.1*y.1 last|<α ∧
    ∀ C ∈ c, ∀ j, ‖x.1 • (offset j+y.2 j)‖<C}
theorem cylinder_convex (c : Option ℝ) (β : ℝ) : Convex ℝ (cylinder c β) := by
  intro x hx y hy a b ha hb hab
  change 0<x.1 ∧ |x.2|<β ∧ _ at hx
  change 0<y.1 ∧ |y.2|<β ∧ _ at hy
  change 0<a*x.1+b*y.1 ∧ |a*x.2+b*y.2|<β ∧ ∀ C∈c,a*x.1+b*y.1<C
  have hm : ∀ u v W : ℝ, u<W → v<W → a*u+b*v<W := by
    intro u v W hu hv
    rcases lt_or_eq_of_le ha with H|H
    · calc
        a*u+b*v < a*W+b*W := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hu H) (mul_le_mul_of_nonneg_left hv.le hb)
        _ = W := by rw [←add_mul,hab,one_mul]
    · subst a
      have : b=1 := by linarith
      simpa [this] using hv
  refine ⟨?_,?_,?_⟩
  · rcases lt_or_eq_of_le ha with H|H
    · exact add_pos_of_pos_of_nonneg (mul_pos H hx.1) (mul_nonneg hb hy.1.le)
    · subst a
      have : b=1 := by linarith
      simpa [this] using hy.1
  · calc
      |a*x.2+b*y.2| ≤ |a*x.2|+|b*y.2| := abs_add_le _ _
      _ = a*|x.2|+b*|y.2| := by rw [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb]
      _ < β := hm _ _ _ hx.2.1 hy.2.1
  · intro C hC; exact hm _ _ _ (hx.2.2 C hC) (hy.2.2 C hC)
theorem perspective_weights (r s a b : ℝ) (hr : 0<r) (hs : 0<s)
    (ha : 0≤a) (hb : 0≤b) (hab : a+b=1) :
    let R := a*r+b*s
    0<R ∧ 0≤a*r/R ∧ 0≤b*s/R ∧ a*r/R+b*s/R=1 ∧ R*(a*r/R)=a*r ∧ R*(b*s/R)=b*s := by
  dsimp
  have hR : 0<a*r+b*s := by
    rcases lt_or_eq_of_le ha with h|h
    · exact add_pos_of_pos_of_nonneg (mul_pos h hr) (mul_nonneg hb hs.le)
    · subst a
      have : b=1 := by linarith
      simpa [this] using hs
  refine ⟨hR,by positivity,by positivity,?_,?_,?_⟩
  · rw [←add_div,div_self hR.ne']
  · field_simp
  · field_simp
theorem grid_perspective_inclusion {ι κ : Type*} (c : Option ℝ) (β α : ℝ) (last : ι)
    (offset : κ → Four) (x y : Point) (hx : x ∈ cylinder c β) (hy : y ∈ cylinder c β)
    (a b : ℝ) (ha : 0≤a) (hb : 0≤b) (hab : a+b=1)
    (u v : Grid ι κ) (hu : u ∈ gridEvent c β α last offset x) (hv : v ∈ gridEvent c β α last offset y) :
    let R := a*x.1+b*y.1
    let η := a*x.1/R
    let θ := b*y.1/R
    η • u+θ • v ∈ gridEvent c β α last offset (a • x+b • y) := by
  dsimp
  have hW := perspective_weights x.1 y.1 a b hx.1 hy.1 ha hb hab
  dsimp at hW
  let R := a*x.1+b*y.1
  let η := a*x.1/R
  let θ := b*y.1/R
  change (η • u+θ • v) ∈ gridEvent c β α last offset (a • x+b • y)
  have hη : R*η=a*x.1 := hW.2.2.2.2.1
  have hθ : R*θ=b*y.1 := hW.2.2.2.2.2
  have hscalar : ∀ t w : ℝ, a*x.2+b*y.2+R*(η*t+θ*w)=a*(x.2+x.1*t)+b*(y.2+y.1*w) := by
    intro t w
    calc
      _ = a*x.2+b*y.2+(R*η)*t+(R*θ)*w := by ring
      _ = _ := by rw [hη,hθ]; ring
  have hm : ∀ t w M : ℝ, t<M → w<M → a*t+b*w<M := by
    intro t w M ht hw
    rcases lt_or_eq_of_le ha with H|H
    · calc
        a*t+b*w < a*M+b*M := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left ht H) (mul_le_mul_of_nonneg_left hw.le hb)
        _ = M := by rw [←add_mul,hab,one_mul]
    · subst a
      have : b=1 := by linarith
      simpa [this] using hw
  have habs : ∀ t w M : ℝ, |t|<M → |w|<M → |a*t+b*w|<M := by
    intro t w M ht hw
    calc
      |a*t+b*w|≤|a*t|+|b*w|:=abs_add_le _ _
      _ = a*|t|+b*|w| := by rw [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb]
      _<M := hm _ _ _ ht hw
  have hvec : ∀ (o U V : Four), R • (o+η • U+θ • V) = a • (x.1 • (o+U))+b • (y.1 • (o+V)) := by
    intro o U V
    simp only [smul_add,smul_smul]
    rw [hη,hθ]
    dsimp [R]
    module
  change (∀ i, |a*x.2+b*y.2+R*(η*u.1 i+θ*v.1 i)|<β) ∧
    |a*x.2+b*y.2+R*(η*u.1 last+θ*v.1 last)|<α ∧
    ∀ C∈c,∀ j, ‖R • (offset j+(η • u.2 j+θ • v.2 j))‖<C
  refine ⟨?_,?_,?_⟩
  · intro i
    rw [hscalar]
    exact habs _ _ _ (hu.1 i) (hv.1 i)
  · rw [hscalar]
    exact habs _ _ _ hu.2.1 hv.2.1
  · intro C hC j
    rw [←add_assoc,hvec]
    calc
      _ ≤ ‖a • (x.1 • (offset j+u.2 j))‖+‖b • (y.1 • (offset j+v.2 j))‖ := norm_add_le _ _
      _ = a*‖x.1 • (offset j+u.2 j)‖+b*‖y.1 • (offset j+v.2 j)‖ := by simp only [norm_smul,Real.norm_eq_abs,abs_of_nonneg ha,abs_of_nonneg hb]
      _ < C := hm _ _ _ (hu.2.2 C hC j) (hv.2.2 C hC j)
end
end Nobili

#print axioms Nobili.Point
#print axioms Nobili.Four
#print axioms Nobili.Grid
#print axioms Nobili.cylinder
#print axioms Nobili.gridEvent
#print axioms Nobili.cylinder_convex
#print axioms Nobili.perspective_weights
#print axioms Nobili.grid_perspective_inclusion
