import Mathlib.Tactic
import Mathlib.Analysis.Normed.Group.Basic

namespace FibrationFormal
variable {V : Type*} [NormedAddCommGroup V]

def defect (F : V→ℝ) : Prop :=
  ∀ u v, |F u+F v-F (u+v)|≤‖u‖+‖v‖-‖u+v‖

theorem defect_iff (F : V→ℝ) :
    defect F ↔ (∀ u v, ‖u+v‖+F (u+v)≤(‖u‖+F u)+(‖v‖+F v)) ∧
    (∀ u v, ‖u+v‖-F (u+v)≤(‖u‖-F u)+(‖v‖-F v)) := by
  constructor
  · intro h
    constructor <;> intro u v <;> have hh:=abs_le.mp (h u v) <;> linarith
  · rintro ⟨hp,hm⟩ u v
    exact abs_le.mpr ⟨by linarith [hp u v],by linarith [hm u v]⟩

def liftDist (F : V→ℝ) (x y : V×ℝ) :=
  ‖y.1-x.1‖+|y.2-x.2-F (y.1-x.1)|

def lift (F : V→ℝ) (x : V×ℝ) (y : V) : V×ℝ := (y,x.2+F (y-x.1))

theorem liftDist_nonneg (F : V→ℝ) (x y : V×ℝ) : 0≤liftDist F x y := by
  unfold liftDist; positivity

theorem liftDist_symm (F : V→ℝ) (h : ∀ x,F (-x)= -F x) (x y : V×ℝ) :
    liftDist F x y=liftDist F y x := by
  unfold liftDist
  rw [norm_sub_rev]
  have hs : x.1-y.1= -(y.1-x.1) := by abel
  rw [hs,h]
  have ht : x.2-y.2- -F (y.1-x.1)= -(y.2-x.2-F (y.1-x.1)) := by ring
  -- both norm terms are equal by symmetry
  rw [ht,abs_neg]

theorem liftDist_zero (F : V→ℝ) (h0 : F 0=0) (x y : V×ℝ) :
    liftDist F x y=0 ↔ x=y := by
  constructor
  · intro h
    have h1 : ‖y.1-x.1‖=0 := by unfold liftDist at h; linarith [norm_nonneg (y.1-x.1),abs_nonneg (y.2-x.2-F (y.1-x.1))]
    have hx : y.1=x.1 := sub_eq_zero.mp (norm_eq_zero.mp h1)
    have hy : y.2=x.2 := by
      unfold liftDist at h
      rw [hx,sub_self,h0,norm_zero,sub_zero,zero_add,abs_eq_zero] at h
      exact sub_eq_zero.mp h
    exact Prod.ext hx.symm hy.symm
  · rintro rfl
    simp [liftDist,h0]

theorem liftDist_triangle (F : V→ℝ) (h : defect F) (x y z : V×ℝ) :
    liftDist F x z≤liftDist F x y+liftDist F y z := by
  unfold liftDist
  let u := y.1-x.1
  let v := z.1-y.1
  have hz : z.1-x.1=u+v := by dsimp [u,v]; abel
  rw [hz]
  change ‖u+v‖+|z.2-x.2-F (u+v)|≤(‖u‖+|y.2-x.2-F u|)+(‖v‖+|z.2-y.2-F v|)
  have ht : z.2-x.2-F (u+v)=(y.2-x.2-F u)+(z.2-y.2-F v)+(F u+F v-F (u+v)) := by ring
  rw [ht]
  linarith [abs_add_le ((y.2-x.2-F u)+(z.2-y.2-F v)) (F u+F v-F (u+v)),abs_add_le (y.2-x.2-F u) (z.2-y.2-F v), h u v]

theorem projection (F : V→ℝ) (x y : V×ℝ) : ‖y.1-x.1‖≤liftDist F x y := by
  unfold liftDist; linarith [abs_nonneg (y.2-x.2-F (y.1-x.1))]

theorem fibration_identity (F : V→ℝ) (h0 : F 0=0) (x : V×ℝ) (y : V) (b : ℝ) :
    liftDist F x (y,b)=‖y-x.1‖+liftDist F (lift F x y) (y,b) := by
  simp [liftDist,lift,h0]
  ring_nf

theorem transport_associativity (F : V→ℝ) :
    (∀ x : V×ℝ, ∀ y z : V, lift F (lift F x y) z=lift F x z) ↔
    ∀ u v, F (u+v)=F u+F v := by
  constructor
  · intro h u v
    have H := congrArg Prod.snd (h (0,0) u (u+v))
    simp [lift] at H
    exact H.symm
  · intro h x y z
    have E : z-x.1=(y-x.1)+(z-y) := by abel
    apply Prod.ext
    · rfl
    · change (x.2+F (y-x.1))+F (z-y)=x.2+F (z-x.1)
      rw [E,h]
      ring

theorem triangle_converse (F : V→ℝ)
    (h : ∀ x y z, liftDist F x z≤liftDist F x y+liftDist F y z) : defect F := by
  intro u v
  have H := h (0,0) (u,F u) (u+v,F u+F v)
  have E : u+v-u=v := by abel
  simp [liftDist,E] at H
  exact (le_sub_iff_add_le).2 (by linarith)

theorem gauge_equivalence (F A : V→ℝ) (h : ∀ u v,A (u+v)=A u+A v)
    (x y : V×ℝ) :
    liftDist (fun t=>F t-A t) (x.1,x.2-A x.1) (y.1,y.2-A y.1)=liftDist F x y := by
  have E : y.1=(y.1-x.1)+x.1 := by abel
  have HA : A y.1=A (y.1-x.1)+A x.1 := by conv_lhs => rw [E,h]
  simp only [liftDist]
  congr 2
  linarith

section Medians
variable {X : Type*} [MetricSpace X] {W : X → Type*} [∀ x, MetricSpace (W x)]

def Delta (x y z : X) := dist x y+dist y z-dist x z

theorem approximate_median_bound (T : ∀ x y : X, W x → W y)
    (hi : ∀ (x y : X) (a b : W x), dist (T x y a) (T x y b)=dist a b)
    (hinv : ∀ (x y : X) (a : W x), T y x (T x y a)=a)
    (hdef : ∀ (x y z : X) (a : W x), dist (T y z (T x y a)) (T x z a)≤Delta x y z)
    (x y z m : X) (a : W x) :
    dist (T y z (T x y a)) (T x z a)≤Delta x m y+Delta y m z+Delta x m z := by
  have h1 : dist (T y z (T x y a)) (T y z (T m y (T x m a)))≤Delta x m y := by
    rw [hi,dist_comm]; exact hdef x m y a
  have h2 : dist (T y z (T m y (T x m a))) (T m z (T y m (T m y (T x m a))))≤Delta y m z := by
    rw [dist_comm]; exact hdef y m z (T m y (T x m a))
  rw [hinv] at h2
  have h3 := hdef x m z a
  have h4 := dist_triangle (T y z (T x y a)) (T y z (T m y (T x m a))) (T m z (T x m a))
  have h5 := dist_triangle (T y z (T x y a)) (T m z (T x m a)) (T x z a)
  linarith

theorem approximate_median_composition (T : ∀ x y : X, W x → W y)
    (hi : ∀ (x y : X) (a b : W x), dist (T x y a) (T x y b)=dist a b)
    (hinv : ∀ (x y : X) (a : W x), T y x (T x y a)=a)
    (hdef : ∀ (x y z : X) (a : W x), dist (T y z (T x y a)) (T x z a)≤Delta x y z)
    (hmed : ∀ x y z : X, ∀ ε : ℝ, 0<ε →
      ∃ m, Delta x m y+Delta y m z+Delta x m z<ε)
    (x y z : X) (a : W x) : T y z (T x y a)=T x z a := by
  apply dist_eq_zero.mp
  by_contra h
  have hp : 0<dist (T y z (T x y a)) (T x z a) := lt_of_le_of_ne dist_nonneg (Ne.symm h)
  obtain ⟨m,hm⟩ := hmed x y z _ hp
  exact (not_lt_of_ge (approximate_median_bound T hi hinv hdef x y z m a)) hm

theorem three_ball_median (x y z m : X)
    (hx : dist x m≤(dist x y+dist x z-dist y z)/2)
    (hy : dist y m≤(dist x y+dist y z-dist x z)/2)
    (hz : dist z m≤(dist x z+dist y z-dist x y)/2) :
    Delta x m y=0 ∧ Delta y m z=0 ∧ Delta x m z=0 := by
  unfold Delta
  have hxy := dist_triangle x m y
  have hyz := dist_triangle y m z
  have hxz := dist_triangle x m z
  rw [dist_comm m y] at hxy ⊢
  rw [dist_comm m z] at hyz hxz ⊢
  exact ⟨by linarith,by linarith,by linarith⟩

end Medians
theorem chebyshev_bound (σ : ℝ) (hσ : |σ|≤1) : |6*σ-8*σ^3|≤2 := by
  rw [abs_le] at hσ ⊢
  constructor
  · nlinarith [mul_nonneg (sub_nonneg.mpr hσ.2) (sq_nonneg (2*σ+1))]
  · nlinarith [mul_nonneg (show 0≤σ+1 by linarith [hσ.1]) (sq_nonneg (2*σ-1))]

theorem cubic_tangent_bound (σ h b : ℝ) (hσ : |σ|≤1)
    (hh : 0≤h) (hb : 0≤b) (hbound : h≤(1-σ^2)*b) :
    |6*σ*h-2*σ^3*b|≤2*b := by
  have hc := chebyshev_bound σ hσ
  have hs := abs_le.mp hσ
  have hc' := abs_le.mp hc
  have hs3 : -1≤σ^3 ∧ σ^3≤1 := by
    constructor <;> nlinarith [mul_nonneg (show 0≤σ+1 by linarith) (show 0≤σ^2-σ+1 by nlinarith [sq_nonneg (σ-1/2)]),mul_nonneg (show 0≤1-σ by linarith) (show 0≤σ^2+σ+1 by nlinarith [sq_nonneg (σ+1/2)])]
  rw [abs_le]
  rcases le_total 0 σ with hs0|hs0
  · constructor
    · nlinarith [mul_nonneg hs0 hh,mul_nonneg (show 0≤1-σ^3 by linarith [hs3.2]) hb]
    · nlinarith [mul_nonneg hs0 (sub_nonneg.mpr hbound),mul_nonneg (show 0≤2-(6*σ-8*σ^3) by linarith [hc'.2]) hb]
  · constructor
    · nlinarith [mul_nonneg (neg_nonneg.mpr hs0) (sub_nonneg.mpr hbound),mul_nonneg (show 0≤2+(6*σ-8*σ^3) by linarith [hc'.1]) hb]
    · nlinarith [mul_nonpos_of_nonpos_of_nonneg hs0 hh,mul_nonneg (show 0≤1+σ^3 by linarith [hs3.1]) hb]

end FibrationFormal
#print axioms FibrationFormal.defect_iff
#print axioms FibrationFormal.liftDist_nonneg
#print axioms FibrationFormal.liftDist_symm
#print axioms FibrationFormal.liftDist_zero
#print axioms FibrationFormal.liftDist_triangle
#print axioms FibrationFormal.projection
#print axioms FibrationFormal.fibration_identity
#print axioms FibrationFormal.transport_associativity
#print axioms FibrationFormal.triangle_converse
#print axioms FibrationFormal.gauge_equivalence
#print axioms FibrationFormal.approximate_median_bound
#print axioms FibrationFormal.approximate_median_composition
#print axioms FibrationFormal.three_ball_median
#print axioms FibrationFormal.chebyshev_bound
#print axioms FibrationFormal.cubic_tangent_bound
