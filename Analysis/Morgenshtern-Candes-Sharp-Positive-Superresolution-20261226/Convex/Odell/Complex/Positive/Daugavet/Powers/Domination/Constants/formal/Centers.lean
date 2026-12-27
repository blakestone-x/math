import Cost

noncomputable section
open Filter Set Topology
open scoped InnerProductSpace
namespace Farthest
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def centers (K : Set H) (r : ℝ) : Set H :=
  {z | ∃ y ∈ K, ∃ a : ℝ, 0 < a ∧
    ∀ x ∈ K, cost z y ≤ cost z x + a → dist x y < r}

variable {K : Set H} {r : ℝ}

theorem centers_open (hb : ∀ x ∈ K, ‖x‖ ≤ 1) : IsOpen (centers K r) := by
  rw [Metric.isOpen_iff]
  rintro z ⟨y,hy,a,ha,h⟩
  refine ⟨a/10, by positivity, ?_⟩
  intro w hw
  change dist w z < a/10 at hw
  refine ⟨y,hy,a/2, by positivity, ?_⟩
  intro x hx hm
  apply h x hx
  have h1 := move_cost z w y (hb y hy)
  rw [dist_comm z w] at h1
  linarith [move_cost w z x (hb x hx)]

theorem centers_dense (hk : K.Nonempty) (hb : ∀ x ∈ K, ‖x‖ ≤ 1) (hr : 0 < r) :
    Dense (centers K r) := by
  rw [Metric.dense_iff]
  intro z ε he
  let t := ε / (2 * (‖z‖+1))
  have ht : 0 < t := by unfold t; positivity
  let a := t*r^2 / (2*(2+t))
  have ha : 0 < a := by unfold a; positivity
  have ha' : a * (2*(2+t)) = t*r^2 := div_mul_cancel₀ _ (by positivity)
  have bd : BddAbove (cost z '' K) := by
    refine ⟨1 + 2*‖z‖, ?_⟩
    rintro _ ⟨x,hx,rfl⟩
    exact cost_bound z x (hb x hx)
  obtain ⟨_,⟨y,hy,rfl⟩,hnear,_⟩ :=
    (isLUB_csSup (hk.image (cost z)) bd).exists_between (sub_lt_self _ ha)
  refine ⟨z+t • (z-y), ?_, y,hy,a,ha,?_⟩
  · rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg ht.le]
    have e : t * (2*(‖z‖+1)) = ε := div_mul_cancel₀ _ (by positivity)
    have i := mul_le_mul_of_nonneg_left
      ((norm_sub_le z y).trans (add_le_add_right (hb y hy) ‖z‖)) ht.le
    linarith
  · intro x hx h
    have ux := le_csSup bd (mem_image_of_mem (cost z) hx)
    have v := mul_lt_mul_of_pos_left
      (show cost z x - a < cost z y by linarith) (show 0 < 1+t by positivity)
    rw [dist_eq_norm]
    by_contra! bad
    have c := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr.le bad 2) ht.le
    linarith [tilt z x y t, mul_pos ht ha]

end Farthest
#print axioms Farthest.centers_open
#print axioms Farthest.centers_dense
