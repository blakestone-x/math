module
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Abel

@[expose] public section
namespace QubitTangent

open scoped InnerProductSpace
open Set

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Supporting inequality of a unit ball, and its strict equality case. -/
theorem unit_support (u x : E) (hu : ‖u‖ = 1) (hx : ‖x‖ ≤ 1) :
    ⟪u, x⟫_ℝ ≤ 1 := by
  calc
    _ ≤ ‖u‖ * ‖x‖ := real_inner_le_norm _ _
    _ ≤ 1 := by simpa [hu] using hx

theorem unit_support_eq (u x : E) (hu : ‖u‖ = 1) (hx : ‖x‖ ≤ 1)
    (h : ⟪u, x⟫_ℝ = 1) : x = u := by
  have heq := norm_sub_sq_real u x
  have hnorm : ‖x‖^2 ≤ 1 := by nlinarith [norm_nonneg x]
  rw [hu, h] at heq
  have hz : ‖u - x‖ = 0 := by nlinarith [norm_nonneg (u-x)]
  exact (sub_eq_zero.mp (norm_eq_zero.mp hz)).symm

/-- A fixed finite collection of ball vertices has a common supporting slope. -/
theorem finite_support_slope (u q : E) (hu : ‖u‖ = 1) (P : Finset E)
    (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ P,
      ⟪q, x⟫_ℝ - ⟪q, u⟫_ℝ ≤ C * (1 - ⟪u, x⟫_ℝ) := by
  classical
  induction P using Finset.induction_on with
  | empty => exact ⟨0, le_rfl, by simp⟩
  | @insert x P hx ih =>
    obtain ⟨C, hC, hCP⟩ := ih (fun y hy => hP y (Finset.mem_insert_of_mem hy))
    have hxnorm := hP x (Finset.mem_insert_self x P)
    have hgap : 0 ≤ 1 - ⟪u, x⟫_ℝ := sub_nonneg.mpr (unit_support u x hu hxnorm)
    by_cases hz : 1 - ⟪u, x⟫_ℝ = 0
    · have hxu : x = u := unit_support_eq u x hu hxnorm (by linarith)
      refine ⟨C, hC, ?_⟩
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | h
      · simp [hxu, hu]
      · exact hCP y h
    · have hp : 0 < 1 - ⟪u, x⟫_ℝ := lt_of_le_of_ne hgap (Ne.symm hz)
      let D : ℝ := max C (|⟪q, x⟫_ℝ - ⟪q, u⟫_ℝ| / (1 - ⟪u, x⟫_ℝ))
      have hCD : C ≤ D := le_max_left _ _
      have hd : 0 ≤ D := hC.trans hCD
      refine ⟨D, hd, ?_⟩
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | h
      · apply (div_le_iff₀ hp).mp
        exact (div_le_div_of_nonneg_right (le_abs_self _) hgap).trans (le_max_right _ _)
      · exact (hCP y h).trans (mul_le_mul_of_nonneg_right hCD
          (sub_nonneg.mpr (unit_support u y hu (hP y (Finset.mem_insert_of_mem h)))))

/-- Affine supporting-slope inequality persists over the actual convex hull. -/
theorem convexHull_support_slope (u q : E) (hu : ‖u‖ = 1) (P : Finset E)
    (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ convexHull ℝ (P : Set E),
      ⟪q, x⟫_ℝ - ⟪q, u⟫_ℝ ≤ C * (1 - ⟪u, x⟫_ℝ) := by
  obtain ⟨C, hC, hCP⟩ := finite_support_slope u q hu P hP
  let H : Set E := {x | ⟪q, x⟫_ℝ - ⟪q, u⟫_ℝ ≤ C * (1 - ⟪u, x⟫_ℝ)}
  have hs : (P : Set E) ⊆ H := fun x hx => hCP x hx
  have hc : Convex ℝ H := by
    intro x hx y hy a b ha hb hab
    change ⟪q,x⟫_ℝ - ⟪q,u⟫_ℝ ≤ C*(1-⟪u,x⟫_ℝ) at hx
    change ⟪q,y⟫_ℝ - ⟪q,u⟫_ℝ ≤ C*(1-⟪u,y⟫_ℝ) at hy
    change ⟪q,a • x + b • y⟫_ℝ - ⟪q,u⟫_ℝ ≤ C*(1-⟪u,a • x + b • y⟫_ℝ)
    simp only [inner_add_right, real_inner_smul_right]
    have hax := mul_le_mul_of_nonneg_left hx ha
    have hby := mul_le_mul_of_nonneg_left hy hb
    have habq := congrArg (fun r : ℝ => r*⟪q,u⟫_ℝ) hab
    have habC := congrArg (fun r : ℝ => r*C) hab
    nlinarith
  exact ⟨C, hC, fun x hx => convexHull_min hs hc hx⟩

/-- If a linear coefficient is dominated by a quadratic for every real parameter,
it must vanish. This algebraic version avoids analytic differentiability assumptions. -/
theorem linear_of_quadratic (a b : ℝ)
    (h : ∀ t : ℝ, 2*t/(1+t^2)*b ≤ 2*t^2/(1+t^2)*a) : b = 0 := by
  by_contra hb
  let k : ℝ := |a| + 1
  have hk : 0 < k := by dsimp [k]; positivity
  have hka : 0 < k-a := by dsimp [k]; linarith [le_abs_self a]
  let t : ℝ := b/k
  have hd : 0 < 1+t^2 := by positivity
  have ht := h t
  have hh : (2*t*b)/(1+t^2) ≤ (2*t^2*a)/(1+t^2) := by
    simpa only [div_mul_eq_mul_div] using ht
  have hquad := (div_le_div_iff_of_pos_right hd).mp hh
  change 2*(b/k)*b ≤ 2*(b/k)^2*a at hquad
  field_simp [ne_of_gt hk] at hquad
  nlinarith [mul_pos (sq_pos_of_ne_zero hb) hka]

/-- Rational unit circle image through the contact direction. -/
noncomputable def contactPath (u p q : E) (t : ℝ) : E :=
  u - (2*t^2/(1+t^2)) • p + (2*t/(1+t^2)) • q

/-- An actual finite convex hull of unit-ball points cannot contain the whole
nonzero rational tangent path at a unit-sphere contact point. -/
theorem no_finite_tangent_hull (u p q : E) (hu : ‖u‖ = 1) (hq : q ≠ 0)
    (P : Finset E) (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ¬ ∀ t : ℝ, contactPath u p q t ∈ convexHull ℝ (P : Set E) := by
  intro h
  have huu : ⟪u,u⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq,hu]; norm_num
  have hball : Convex ℝ {x : E | ‖x‖ ≤ 1} := by
    intro x hx y hy a b ha hb hab
    change ‖x‖ ≤ 1 at hx
    change ‖y‖ ≤ 1 at hy
    change ‖a • x + b • y‖ ≤ 1
    calc
      _ ≤ ‖a • x‖ + ‖b • y‖ := norm_add_le _ _
      _ = a*‖x‖ + b*‖y‖ := by rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg ha,abs_of_nonneg hb]
      _ ≤ a*1+b*1 := add_le_add (mul_le_mul_of_nonneg_left hx ha) (mul_le_mul_of_nonneg_left hy hb)
      _ = 1 := by linarith
  have hsub : (P : Set E) ⊆ {x : E | ‖x‖ ≤ 1} := fun x hx => hP x hx
  have htang : ⟪u,q⟫_ℝ = 0 := by
    apply linear_of_quadratic ⟪u,p⟫_ℝ
    intro t
    have hlim := unit_support u (contactPath u p q t) hu
      (show ‖contactPath u p q t‖ ≤ 1 from convexHull_min hsub hball (h t))
    simp only [contactPath,inner_add_right,inner_sub_right,real_inner_smul_right,huu] at hlim
    linarith
  obtain ⟨C,hC,hbound⟩ := convexHull_support_slope u q hu P hP
  have hzero : ⟪q,q⟫_ℝ = 0 := by
    apply linear_of_quadratic (⟪q,p⟫_ℝ+C*⟪u,p⟫_ℝ)
    intro t
    have hh := hbound (contactPath u p q t) (h t)
    simp only [contactPath,inner_add_right,inner_sub_right,real_inner_smul_right,huu,htang,mul_zero] at hh
    nlinarith
  exact (ne_of_gt (real_inner_self_pos.mpr hq)) hzero

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- Actual rational circle points in the plane spanned by two orthonormal vectors. -/
theorem rational_circle_norm_one (w v : F) (hw : ‖w‖ = 1) (hv : ‖v‖ = 1)
    (horth : ⟪w,v⟫_ℝ = 0) (t : ℝ) :
    ‖((1-t^2)/(1+t^2)) • w + (2*t/(1+t^2)) • v‖ = 1 := by
  have hd : 0 < 1+t^2 := by positivity
  have hs : ((1-t^2)/(1+t^2))^2 + (2*t/(1+t^2))^2 = 1 := by
    field_simp [ne_of_gt hd]
    ring
  have heq := norm_add_sq_real (((1-t^2)/(1+t^2)) • w) ((2*t/(1+t^2)) • v)
  rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,hw,hv] at heq
  simp only [mul_one,real_inner_smul_left,real_inner_smul_right,horth,mul_zero,add_zero,sq_abs] at heq
  nlinarith [norm_nonneg (((1-t^2)/(1+t^2)) • w + (2*t/(1+t^2)) • v)]

/-- Finite-polytope obstruction for an actual affine image of a unit ball.
The hypotheses express a boundary contact and one noncollapsed tangent direction.
The proof is dimension-independent. -/
theorem affine_ball_tangent_contact_obstruction
    (L : F →ₗ[ℝ] E) (c : E) (w v : F)
    (hw : ‖w‖ = 1) (hv : ‖v‖ = 1) (horth : ⟪w,v⟫_ℝ = 0)
    (hcontact : ‖c + L w‖ = 1) (hnoncollapse : L v ≠ 0)
    (P : Finset E) (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ¬ ∀ z : F, ‖z‖ ≤ 1 → c + L z ∈ convexHull ℝ (P : Set E) := by
  intro h
  apply no_finite_tangent_hull (c+L w) (L w) (L v) hcontact hnoncollapse P hP
  intro t
  let a : ℝ := (1-t^2)/(1+t^2)
  let b : ℝ := 2*t/(1+t^2)
  let d : ℝ := 2*t^2/(1+t^2)
  have ha : a = 1-d := by
    dsimp [a,d]
    have hd : 0 < 1+t^2 := by positivity
    field_simp [ne_of_gt hd]
    ring
  have hnorm : ‖a • w + b • v‖ = 1 := rational_circle_norm_one w v hw hv horth t
  have hh := h (a • w + b • v) hnorm.le
  have heq : c + L (a • w + b • v) = contactPath (c+L w) (L w) (L v) t := by
    change c + L (a • w + b • v) = c + L w - d • L w + b • L v
    rw [map_add,map_smul,map_smul,ha,sub_smul,one_smul]
    abel
  exact heq ▸ hh

/-- A nonconstant affine ball image in the unit ball can meet the unit sphere
only at an original boundary point. -/
theorem contact_preimage_on_sphere
    (L : F →ₗ[ℝ] E) (c : E) (w y : F) (hw : ‖w‖ ≤ 1)
    (hy : L y ≠ 0) (hcontact : ‖c + L w‖ = 1)
    (hball : ∀ z : F, ‖z‖ ≤ 1 → ‖c+L z‖ ≤ 1) :
    ‖w‖ = 1 := by
  by_contra hn
  have hwl : ‖w‖ < 1 := lt_of_le_of_ne hw hn
  let t : ℝ := (1-‖w‖)/(‖y‖+1)
  have ht : 0 < t := div_pos (sub_pos.mpr hwl) (by positivity)
  have htn : t*‖y‖ ≤ 1-‖w‖ := by
    have he : t*(‖y‖+1)=1-‖w‖ := by
      dsimp [t]
      field_simp [(show ‖y‖+1 ≠ 0 by positivity)]
    nlinarith
  have htp : ‖w+t • y‖ ≤ 1 := by
    calc
      _ ≤ ‖w‖+‖t • y‖ := norm_add_le _ _
      _ = ‖w‖+t*‖y‖ := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ht]
      _ ≤ 1 := by linarith
  have htm : ‖w-t • y‖ ≤ 1 := by
    calc
      _ ≤ ‖w‖+‖t • y‖ := norm_sub_le _ _
      _ = ‖w‖+t*‖y‖ := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ht]
      _ ≤ 1 := by linarith
  let u := c+L w
  have hu : ‖u‖ = 1 := hcontact
  have huu : ⟪u,u⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq,hu]; norm_num
  have hplus : ‖u+t • L y‖ ≤ 1 := by
    have hh := hball (w+t • y) htp
    simpa [u,map_add,map_smul,add_assoc] using hh
  have hminus : ‖u-t • L y‖ ≤ 1 := by
    have hh := hball (w-t • y) htm
    rw [map_sub,map_smul] at hh
    simpa [u,add_sub_assoc] using hh
  have h1 := unit_support u (u+t • L y) hu hplus
  have h2 := unit_support u (u-t • L y) hu hminus
  simp only [inner_add_right,inner_sub_right,real_inner_smul_right,huu] at h1 h2
  have he : ⟪u,u+t • L y⟫_ℝ = 1 := by
    rw [inner_add_right,real_inner_smul_right,huu]
    linarith
  have hzero := unit_support_eq u (u+t • L y) hu hplus he
  have hsmul : t • L y = 0 := by
    exact add_left_cancel (show u + t • L y = u + 0 by simpa using hzero)
  rcases smul_eq_zero.mp hsmul with hz | hz
  · exact (ne_of_gt ht) hz
  · exact hy hz

/-- Actual geometric contact obstruction without assuming the preimage is on
the sphere or giving a tangent direction. The condition says the linear image
is not contained in the line generated by the contact preimage. -/
theorem affine_ball_nonlinear_contact_obstruction
    (L : F →ₗ[ℝ] E) (c : E) (w : F)
    (hw : ‖w‖ ≤ 1) (hcontact : ‖c+L w‖ = 1)
    (hnonline : ∃ y : F, ∀ a : ℝ, L y ≠ a • L w)
    (P : Finset E) (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ¬ ∀ z : F, ‖z‖ ≤ 1 → c+L z ∈ convexHull ℝ (P : Set E) := by
  intro h
  obtain ⟨y,hy⟩ := hnonline
  have hLy : L y ≠ 0 := by simpa using hy 0
  have hball : Convex ℝ {x : E | ‖x‖ ≤ 1} := by
    intro x hx y hy a b ha hb hab
    change ‖x‖ ≤ 1 at hx
    change ‖y‖ ≤ 1 at hy
    change ‖a • x + b • y‖ ≤ 1
    calc
      _ ≤ ‖a • x‖ + ‖b • y‖ := norm_add_le _ _
      _ = a*‖x‖ + b*‖y‖ := by rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg ha,abs_of_nonneg hb]
      _ ≤ a*1+b*1 := add_le_add (mul_le_mul_of_nonneg_left hx ha) (mul_le_mul_of_nonneg_left hy hb)
      _ = 1 := by linarith
  have hsub : (P : Set E) ⊆ {x : E | ‖x‖ ≤ 1} := fun x hx => hP x hx
  have hw1 := contact_preimage_on_sphere L c w y hw hLy hcontact
    (fun x hx => convexHull_min hsub hball (h x hx))
  let v0 := y - ⟪w,y⟫_ℝ • w
  have hv0L : L v0 ≠ 0 := by
    intro hz
    change L (y - ⟪w,y⟫_ℝ • w) = 0 at hz
    rw [map_sub,map_smul,sub_eq_zero] at hz
    exact hy _ hz
  have hv0 : v0 ≠ 0 := by
    intro hz
    exact hv0L (by rw [hz,map_zero])
  have hp : 0 < ‖v0‖ := norm_pos_iff.mpr hv0
  let v := ‖v0‖⁻¹ • v0
  have hv1 : ‖v‖ = 1 := by
    change ‖‖v0‖⁻¹ • v0‖ = 1
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hp),inv_mul_cancel₀ (ne_of_gt hp)]
  have horth : ⟪w,v⟫_ℝ = 0 := by
    have hww : ⟪w,w⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq,hw1]; norm_num
    simp only [v,v0,real_inner_smul_right,hww,inner_sub_right,mul_one,sub_self,mul_zero]
  have hvL : L v ≠ 0 := by
    change L (‖v0‖⁻¹ • v0) ≠ 0
    rw [map_smul]
    exact smul_ne_zero (inv_ne_zero (ne_of_gt hp)) hv0L
  exact affine_ball_tangent_contact_obstruction L c w v hw1 hv1 horth hcontact hvL P hP h

/-- The exact rank-two-or-higher geometric obstruction: no finite polytope
inside the real unit ball can contain an affine unit-ball image of linear
rank at least two which contains a unit-sphere point. -/
theorem affine_ball_rank_two_pure_contact
    [FiniteDimensional ℝ E] (L : F →ₗ[ℝ] E) (c : E)
    (hrank : 2 ≤ Module.finrank ℝ (LinearMap.range L))
    (w : F) (hw : ‖w‖ ≤ 1) (hcontact : ‖c+L w‖ = 1)
    (P : Finset E) (hP : ∀ x ∈ P, ‖x‖ ≤ 1) :
    ¬ ∀ z : F, ‖z‖ ≤ 1 → c+L z ∈ convexHull ℝ (P : Set E) := by
  apply affine_ball_nonlinear_contact_obstruction L c w hw hcontact _ P hP
  by_contra hn
  push Not at hn
  have hrange : LinearMap.range L ≤ Submodule.span ℝ {L w} := by
    intro x hx
    obtain ⟨y,rfl⟩ := hx
    obtain ⟨a,ha⟩ := hn y
    exact Submodule.mem_span_singleton.mpr ⟨a,ha.symm⟩
  have hdim := Submodule.finrank_mono hrange
  by_cases hz : L w = 0
  · rw [hz] at hdim
    have hbot : Submodule.span ℝ ({(0 : E)} : Set E) = ⊥ := Submodule.span_singleton_eq_bot.mpr rfl
    rw [hbot,finrank_bot] at hdim
    omega
  · rw [finrank_span_singleton hz] at hdim
    omega

#print axioms affine_ball_rank_two_pure_contact
#print axioms contact_preimage_on_sphere
#print axioms affine_ball_nonlinear_contact_obstruction
#print axioms rational_circle_norm_one
#print axioms affine_ball_tangent_contact_obstruction
#print axioms unit_support_eq
#print axioms finite_support_slope
#print axioms convexHull_support_slope
#print axioms linear_of_quadratic
#print axioms no_finite_tangent_hull
end QubitTangent
