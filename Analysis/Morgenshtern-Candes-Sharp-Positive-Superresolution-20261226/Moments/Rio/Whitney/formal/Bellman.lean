import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Abel

/-!
The scalar discounted Bellman construction, using all finite binary
decision trees. The same scalar output works for every reference function
and weight satisfying the explicit hypotheses below. There is no
cardinality restriction on the direction set.
-/

noncomputable section
namespace WhitneyBellman
set_option maxHeartbeats 1000000

/-- Every decision either stops or takes a step with two continuations. -/
inductive Tree (I : Type) : Type where
  | stop
  | branch (i : I) (left right : Tree I)

instance {I : Type} : Nonempty (Tree I) := ⟨.stop⟩

/-- Stop option, step displacement, discount, squared step size, price. -/
structure Data (G I : Type) where
  U : G → ℝ
  v : I → G
  t : I → ℝ
  q : I → ℝ
  H : I → G → ℝ

variable {G I : Type} [AddCommGroup G]

def avg (v : G) (f : G → ℝ) (x : G) : ℝ := (f (x + v) + f (x - v)) / 2
def gap (v : G) (f : G → ℝ) (x : G) : ℝ := avg v f x - f x

variable (D : Data G I)

def value : Tree I → G → ℝ
  | .stop => D.U
  | .branch i l r => fun x => D.t i * D.U x + (1 - D.t i) *
      ((value l (x + D.v i) + value r (x - D.v i)) / 2 + D.H i x)

def output (x : G) : ℝ := sInf (Set.range fun T => value D T x)

variable (P w : G → ℝ) (K : ℝ)

def obstacle : G → ℝ := fun x => D.U x - P x
def corr (i : I) : G → ℝ := fun x => D.H i x + gap (D.v i) P x
def residual (T : Tree I) : G → ℝ := fun x => value D T x - P x
def error : G → ℝ := fun x => output D x - P x

/-- Hypotheses after subtracting the reference function.
In the application t = λq, q = squared step norm. -/
structure Control : Prop where
  Kpos : 0 ≤ K
  weight : ∀ x, 0 ≤ w x
  size : ∀ i, 0 ≤ D.q i
  discount : ∀ i, 0 ≤ D.t i
  half : ∀ i, D.t i ≤ 1 / 2
  shift : ∀ i x, avg (D.v i) w x ≤ (1 + D.t i / 4) * w x
  stop : ∀ x, |obstacle D P x| ≤ K * w x
  upper : ∀ z x, gap (D.v z) (obstacle D P) x ≤ K * D.q z * w x
  price : ∀ i x, |corr D P i x| ≤ K * D.t i * w x
  priceUpper : ∀ i z x, gap (D.v z) (corr D P i) x ≤
    K * D.q z * D.t i * w x

/-- A scalar estimate used for values, negative values and second differences. -/
theorem budget {k u a b j t w₀ w₁ w₂ : ℝ}
    (hk : 0 ≤ k) (ht : 0 ≤ t) (hh : t ≤ 1 / 2) (hw : 0 ≤ w₀)
    (hm : (w₁ + w₂) / 2 ≤ (1 + t / 4) * w₀)
    (hu : u ≤ k * w₀) (ha : a ≤ 4 * k * w₁) (hb : b ≤ 4 * k * w₂)
    (hj : j ≤ k * t * w₀) :
    t * u + (1 - t) * ((a + b) / 2 + j) ≤ 4 * k * w₀ := by
  have ht' : 0 ≤ 1 - t := by linarith
  have hm' : (a + b) / 2 ≤ 4 * k * ((1 + t / 4) * w₀) := by
    have h := mul_le_mul_of_nonneg_left hm (show 0 ≤ 4 * k by positivity)
    linarith only [ha, hb, h]
  refine (add_le_add (mul_le_mul_of_nonneg_left hu ht)
    (mul_le_mul_of_nonneg_left (add_le_add hm' hj) ht')).trans ?_
  have h : 0 ≤ k * t * w₀ * (1 + 2 * t) := by positivity
  linarith only [h]

theorem subtract (i : I) (l r : Tree I) (x : G) :
    residual D P (.branch i l r) x =
    D.t i * obstacle D P x + (1 - D.t i) *
       ((residual D P l (x + D.v i) + residual D P r (x - D.v i)) / 2
         + corr D P i x) := by
  simp only [residual, value, obstacle, corr, gap, avg]
  ring

theorem commute (i z : I) (l r : Tree I) (x : G) :
    gap (D.v z) (residual D P (.branch i l r)) x =
    D.t i * gap (D.v z) (obstacle D P) x + (1 - D.t i) *
       ((gap (D.v z) (residual D P l) (x + D.v i) +
         gap (D.v z) (residual D P r) (x - D.v i)) / 2
         + gap (D.v z) (corr D P i) x) := by
  simp only [gap, avg, subtract]
  rw [show x + D.v z + D.v i = x + D.v i + D.v z by abel,
      show x + D.v z - D.v i = x - D.v i + D.v z by abel,
      show x - D.v z + D.v i = x + D.v i - D.v z by abel,
      show x - D.v z - D.v i = x - D.v i - D.v z by abel]
  ring

variable {D P w K}

/-- Uniform invariant on a complete finite decision tree. -/
theorem invariant (C : Control D P w K) (T : Tree I) :
    (∀ x, |residual D P T x| ≤ 4 * K * w x) ∧
    (∀ z x, gap (D.v z) (residual D P T) x ≤ 4 * (K * D.q z) * w x) := by
  induction T with
  | stop =>
    constructor
    · intro x
      have h : 0 ≤ K * w x := mul_nonneg C.Kpos (C.weight x)
      change |obstacle D P x| ≤ _
      linarith only [h, C.stop x]
    · intro z x
      have h := mul_nonneg (mul_nonneg C.Kpos (C.size z)) (C.weight x)
      change gap _ (obstacle D P) _ ≤ _
      linarith only [h, C.upper z x]
  | branch i l r ihl ihr =>
    constructor
    · intro x
      rw [subtract, abs_le']
      have hu := abs_le'.mp (C.stop x)
      have hl := abs_le'.mp (ihl.1 (x + D.v i))
      have hr := abs_le'.mp (ihr.1 (x - D.v i))
      have hj := abs_le'.mp (C.price i x)
      constructor
      · exact budget C.Kpos (C.discount i) (C.half i) (C.weight x)
          (C.shift i x) hu.1 hl.1 hr.1 hj.1
      · have h := budget C.Kpos (C.discount i) (C.half i) (C.weight x)
          (C.shift i x) hu.2 hl.2 hr.2 hj.2
        linarith only [h]
    · intro z x
      rw [commute]
      exact budget (mul_nonneg C.Kpos (C.size z)) (C.discount i) (C.half i)
        (C.weight x) (C.shift i x) (C.upper z x) (ihl.2 z _) (ihr.2 z _)
        (C.priceUpper i z x)

/-- Any common lower bound on tree residuals bounds the output residual. -/
theorem common {x : G} {a : ℝ} (h : ∀ T, a ≤ residual D P T x) :
    a ≤ error D P x := by
  have h' : a + P x ≤ output D x := by
    apply le_csInf (Set.range_nonempty _)
    rintro _ ⟨T, rfl⟩
    exact (le_sub_iff_add_le.mp (h T))
  exact le_sub_iff_add_le.mpr h'

theorem candidate (C : Control D P w K) (T : Tree I) (x : G) :
    error D P x ≤ residual D P T x := by
  have hb : BddBelow (Set.range fun R => value D R x) := by
    refine ⟨-(4 * K * w x) + P x, ?_⟩
    rintro _ ⟨R, rfl⟩
    exact le_sub_iff_add_le.mp (abs_le.mp ((invariant C R).1 x)).1
  have h : output D x ≤ value D T x := csInf_le hb ⟨T, rfl⟩
  unfold error residual
  linarith only [h]

theorem bounded (C : Control D P w K) (x : G) :
    |error D P x| ≤ 4 * K * w x := by
  rw [abs_le]
  constructor
  · exact common fun T => (abs_le.mp ((invariant C T).1 x)).1
  · exact (candidate C .stop x).trans (abs_le.mp ((invariant C .stop).1 x)).2

/-- The infimum inherits the upper second difference, without attainment. -/
theorem upperGap (C : Control D P w K) (z : I) (x : G) :
    gap (D.v z) (error D P) x ≤ 4 * (K * D.q z) * w x := by
  have h : avg (D.v z) (error D P) x - 4 * (K * D.q z) * w x ≤ error D P x := by
    apply common
    intro T
    have hu := (invariant C T).2 z x
    unfold gap avg at hu
    unfold avg
    linarith only [hu, candidate C T (x + D.v z), candidate C T (x - D.v z)]
  unfold gap
  linarith only [h]

/-- Both subtrees may be chosen independently; push each infimum separately. -/
theorem oneStep (C : Control D P w K) (i : I) (x : G) :
    error D P x ≤ D.t i * obstacle D P x + (1 - D.t i) *
      (avg (D.v i) (error D P) x + corr D P i x) := by
  have ht : 0 < 1 - D.t i := by linarith only [C.half i]
  let b := (error D P x - D.t i * obstacle D P x) / (1 - D.t i) - corr D P i x
  have h : ∀ l r, 2 * b ≤ residual D P l (x + D.v i) + residual D P r (x - D.v i) := by
    intro l r
    have h1 := candidate C (.branch i l r) x
    rw [subtract] at h1
    have h2 : (error D P x - D.t i * obstacle D P x) / (1 - D.t i) ≤
        (residual D P l (x + D.v i) + residual D P r (x - D.v i)) / 2 +
          corr D P i x := by
      rw [div_le_iff₀ ht]
      linarith only [h1]
    unfold b
    linarith only [h2]
  have h' : ∀ r, 2 * b - residual D P r (x - D.v i) ≤ error D P (x + D.v i) := by
    intro r
    apply common
    intro l
    linarith only [h l r]
  have h'' : 2 * b - error D P (x + D.v i) ≤ error D P (x - D.v i) := by
    apply common
    intro r
    linarith only [h' r]
  have h3 : (error D P x - D.t i * obstacle D P x) / (1 - D.t i) ≤
      avg (D.v i) (error D P) x + corr D P i x := by
    unfold avg
    unfold b at h''
    linarith only [h'']
  rw [div_le_iff₀ ht] at h3
  linarith only [h3]

theorem lowerGap (C : Control D P w K) (i : I) (x : G) :
    -(11 * K * D.t i * w x) ≤ gap (D.v i) (error D P) x := by
  have ht : 0 < 1 - D.t i := by linarith only [C.half i]
  have h1 := mul_le_mul_of_nonneg_left (abs_le.mp (C.stop x)).2 (C.discount i)
  have h2 := mul_le_mul_of_nonneg_left (abs_le.mp (bounded C x)).1 (C.discount i)
  have h3 := mul_le_mul_of_nonneg_left (abs_le.mp (C.price i x)).2 ht.le
  have h4 : 0 ≤ (5 - 10 * D.t i) * K * D.t i * w x :=
    mul_nonneg (mul_nonneg (mul_nonneg (by linarith only [C.half i]) C.Kpos)
      (C.discount i)) (C.weight x)
  rw [← mul_le_mul_iff_right₀ ht]
  unfold gap
  linarith only [h1, h2, h3, h4, oneStep C i x]

/-- One scalar function for every choice of reference P and weight w. -/
theorem bellman (D : Data G I) :
    ∃ F : G → ℝ, ∀ (P w : G → ℝ) (K : ℝ), Control D P w K →
       (∀ x, |F x - P x| ≤ 4 * K * w x) ∧
       (∀ i x, -(11 * K * D.t i * w x) ≤ gap (D.v i) (fun y => F y - P y) x ∧
          gap (D.v i) (fun y => F y - P y) x ≤ 4 * (K * D.q i) * w x) := by
  refine ⟨output D, ?_⟩
  intro P w K C
  exact ⟨bounded C, fun i x => ⟨lowerGap C i x, upperGap C i x⟩⟩

#print axioms budget
#print axioms subtract
#print axioms commute
#print axioms invariant
#print axioms common
#print axioms candidate
#print axioms bounded
#print axioms upperGap
#print axioms oneStep
#print axioms lowerGap
#print axioms bellman
end WhitneyBellman
