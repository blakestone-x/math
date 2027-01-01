import EntGame.Bellman
import Mathlib.Topology.MetricSpace.Contracting
open scoped BigOperators NNReal
namespace EntGame
noncomputable section
open Classical
variable {D T P : Type*} [Fintype D]
def clip (R a : ℝ) : ℝ := max (-R) (min 0 a)
theorem clip_bounds {R : ℝ} (hR : 0≤R) (a : ℝ) : -R≤clip R a ∧ clip R a≤0 := by
  unfold clip
  exact ⟨le_max_left _ _,max_le (by linarith) (min_le_left _ _)⟩
theorem clip_mono (R : ℝ) {a b : ℝ} (h : a≤b) : clip R a≤clip R b :=
  max_le_max le_rfl (min_le_min le_rfl h)
theorem clip_of_mem {R a : ℝ} (h1 : -R≤a) (h2 : a≤0) : clip R a=a := by
  simp [clip,min_eq_right h2,max_eq_right h1]
theorem clip_shift_le (R a d : ℝ) (hd : 0≤d) :
    clip R (a+d)≤clip R a+d := by
  unfold clip
  rw [← max_add_add_right]
  apply max_le_max (by linarith)
  rw [← min_add_add_right]
  exact min_le_min (by linarith) le_rfl
def clipped (g : Game D T P) (R alpha mu : ℝ) (x : D→ℝ) (i : D) : ℝ :=
  clip R (bellman g (fun j=>(1-alpha)*x j) i-mu)
theorem clipped_mono (g : Game D T P) (R alpha mu : ℝ) (ha : alpha≤1)
    {x y : D→ℝ} (h : ∀ j,x j≤y j) (i : D) :
    clipped g R alpha mu x i≤clipped g R alpha mu y i := by
  apply clip_mono
  exact sub_le_sub_right (bellman_mono g (fun j => mul_le_mul_of_nonneg_left (h j) (by linarith)) i) _
theorem clipped_one_sided (g : Game D T P) (R alpha mu : ℝ) (ha : alpha≤1)
    {x y : D→ℝ} {d : ℝ} (hd : 0≤d) (h : ∀ j,x j≤y j+d) (i : D) :
    clipped g R alpha mu x i≤clipped g R alpha mu y i+(1-alpha)*d := by
  have hb := bellman_one_sided g (x:=fun j => (1-alpha)*x j)
    (y:=fun j => (1-alpha)*y j) (a:=(1-alpha)*d)
    (fun j => by rw [← mul_add]; exact mul_le_mul_of_nonneg_left (h j) (by linarith)) i
  unfold clipped
  have := clip_mono R (show bellman g (fun j=>(1-alpha)*x j) i-mu ≤
      bellman g (fun j=>(1-alpha)*y j) i-mu+(1-alpha)*d by linarith)
  exact this.trans (clip_shift_le R _ _ (mul_nonneg (by linarith) hd))
theorem clipped_abs_le (g : Game D T P) (R alpha mu : ℝ) (ha : alpha≤1)
    {x y : D→ℝ} {d : ℝ} (hd : 0≤d) (h : ∀ j,|x j-y j|≤d) (i : D) :
    |clipped g R alpha mu x i-clipped g R alpha mu y i|≤(1-alpha)*d := by
  rw [abs_le]
  constructor
  · have h' := clipped_one_sided g R alpha mu ha (x:=y) (y:=x) hd
      (fun j => by have := (abs_le.mp (h j)).1; linarith) i
    linarith
  · have h' := clipped_one_sided g R alpha mu ha (x:=x) (y:=y) hd
      (fun j => by have := (abs_le.mp (h j)).2; linarith) i
    linarith
theorem clipped_contracting (g : Game D T P) (R alpha mu : ℝ)
    (ha : 0<alpha) (ha1 : alpha≤1) :
    ContractingWith (⟨1-alpha,by linarith⟩:ℝ≥0) (clipped g R alpha mu) := by
  refine ⟨?_, LipschitzWith.of_dist_le_mul ?_⟩
  · change 1-alpha<1; linarith
  · intro x y
    change dist (clipped g R alpha mu x) (clipped g R alpha mu y)≤(1-alpha)*dist x y
    apply (dist_pi_le_iff (mul_nonneg (by linarith) dist_nonneg)).2
    intro i
    rw [Real.dist_eq]
    exact clipped_abs_le g R alpha mu ha1 dist_nonneg (fun j => by
      rw [← Real.dist_eq]; exact (dist_pi_le_iff dist_nonneg).1 le_rfl j) i
theorem clipped_unique_fixed (g : Game D T P) (R alpha mu : ℝ)
    (ha : 0<alpha) (ha1 : alpha≤1) :
    ∃! x : D→ℝ, clipped g R alpha mu x=x := by
  let h := clipped_contracting g R alpha mu ha ha1
  exact ⟨h.fixedPoint _,h.fixedPoint_isFixedPt.eq,fun y hy => h.fixedPoint_unique hy⟩
/-- The finite monotone barrier comparison, independent of a convergence rate. -/
theorem compare_barriers (g : Game D T P) (R alpha mu : ℝ)
    (ha : 0<alpha) (ha1 : alpha≤1) {x y : D→ℝ}
    (hx : ∀ i,x i≤clipped g R alpha mu x i)
    (hy : ∀ i,clipped g R alpha mu y i≤y i) : ∀ i,x i≤y i := by
  intro i
  by_contra! hi
  let S := (Finset.univ : Finset D)
  have hne : S.Nonempty := ⟨i,Finset.mem_univ i⟩
  let d := S.sup' hne (fun j=>x j-y j)
  have hd : 0<d := (sub_pos.mpr hi).trans_le (Finset.le_sup' (fun j => x j-y j) (Finset.mem_univ i))
  obtain ⟨j,_,hj⟩ := Finset.exists_mem_eq_sup' hne (fun j=>x j-y j)
  have hj' : d=x j-y j := hj
  have hxy : ∀ k,x k≤y k+d := by
    intro k
    have h : x k-y k≤d := Finset.le_sup' (fun j => x j-y j) (Finset.mem_univ k)
    linarith
  have hb := clipped_one_sided g R alpha mu ha1 hd.le hxy j
  have hmul : 0<alpha*d := mul_pos ha hd
  linarith [hx j,hy j]
end
end EntGame

#print axioms EntGame.clip
#print axioms EntGame.clip_bounds
#print axioms EntGame.clip_mono
#print axioms EntGame.clip_of_mem
#print axioms EntGame.clip_shift_le
#print axioms EntGame.clipped
#print axioms EntGame.clipped_mono
#print axioms EntGame.clipped_one_sided
#print axioms EntGame.clipped_abs_le
#print axioms EntGame.clipped_contracting
#print axioms EntGame.clipped_unique_fixed
#print axioms EntGame.compare_barriers
