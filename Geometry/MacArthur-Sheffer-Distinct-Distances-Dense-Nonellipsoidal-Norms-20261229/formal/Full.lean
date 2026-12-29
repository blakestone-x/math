import Mathlib.Tactic
namespace RationalEllipseMax
abbrev P := ℝ × ℝ
noncomputable def sq (z : P) : ℝ := z.1^2+z.2^2
noncomputable def shear (z : P) : P := (z.1+z.2,z.2)
noncomputable def exampleQ (z : P) : ℝ := max (sq z) (sq (shear z))
theorem midpoint_identity (u v : P) :
  sq ((u.1+v.1)/2,(u.2+v.2)/2) =
  (sq u+sq v)/2 - ((u.1-v.1)^2+(u.2-v.2)^2)/4 := by
  unfold sq
  ring
theorem midpoint_strict (u v : P) (hu : sq u≤1) (hv : sq v≤1) (h : u≠v) :
  sq ((u.1+v.1)/2,(u.2+v.2)/2)<1 := by
  have hn : 0 < (u.1-v.1)^2+(u.2-v.2)^2 := by
    by_contra! hc
    have h1 : u.1=v.1 := by nlinarith [sq_nonneg (u.1-v.1),sq_nonneg (u.2-v.2)]
    have h2 : u.2=v.2 := by nlinarith [sq_nonneg (u.1-v.1),sq_nonneg (u.2-v.2)]
    exact h (Prod.ext h1 h2)
  rw [midpoint_identity]
  linarith
theorem example_strict_midpoint (u v : P) (hu : exampleQ u≤1) (hv : exampleQ v≤1) (hne : u≠v) :
  exampleQ ((u.1+v.1)/2,(u.2+v.2)/2)<1 := by
  unfold exampleQ at *
  rw [max_lt_iff]
  rw [max_le_iff] at hu hv
  refine ⟨midpoint_strict u v hu.1 hv.1 hne,?_⟩
  have hs : shear u ≠ shear v := by
    intro h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    dsimp [shear] at h1 h2
    exact hne (Prod.ext (by linarith) h2)
  have h := midpoint_strict (shear u) (shear v) hu.2 hv.2 hs
  have he : shear ((u.1+v.1)/2,(u.2+v.2)/2) =
      (((shear u).1+(shear v).1)/2,((shear u).2+(shear v).2)/2) := by
    apply Prod.ext
    · dsimp [shear]; ring
    · rfl
  rw [he]
  exact h
theorem example_nonquadratic :
 ¬ ∃ a b c : ℝ, ∀ z : P, exampleQ z=a*z.1^2+b*z.1*z.2+c*z.2^2 := by
  rintro ⟨a,b,c,h⟩
  have h1 := h (1,0)
  have h2 := h (0,1)
  have h3 := h (1,1)
  have h4 := h (-1,1)
  norm_num [exampleQ,sq,shear,max_def] at h1 h2 h3 h4
  linarith
theorem shear_difference (x y η : ℝ) :
 (x+η*y)^2+y^2-(x^2+y^2)=2*η*x*y+η^2*y^2 := by ring
theorem shear_indefinite (η : ℝ) (h : η≠0) :
  (∃ x y : ℝ, 0<(x+η*y)^2+y^2-(x^2+y^2)) ∧
  (∃ x y : ℝ, (x+η*y)^2+y^2-(x^2+y^2)<0) := by
  constructor
  · refine ⟨0,1,?_⟩
    rw [shear_difference]
    nlinarith [sq_pos_of_ne_zero h]
  · refine ⟨-η,1,?_⟩
    rw [shear_difference]
    nlinarith [sq_pos_of_ne_zero h]
noncomputable def linImage (a b c d : ℝ) (z : P) : P :=
 (a*z.1+b*z.2,c*z.1+d*z.2)
theorem lin_injective (a b c d : ℝ) (h : a*d-b*c≠0) :
 Function.Injective (linImage a b c d) := by
  intro u v huv
  have h1 := congrArg Prod.fst huv
  have h2 := congrArg Prod.snd huv
  dsimp [linImage] at h1 h2
  have hm1 : (a*d-b*c)*(u.1-v.1)=0 := by linear_combination d*h1-b*h2
  have hm2 : (a*d-b*c)*(u.2-v.2)=0 := by linear_combination a*h2-c*h1
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp hm1).resolve_left h))
    (sub_eq_zero.mp ((mul_eq_zero.mp hm2).resolve_left h))
theorem lin_midpoint (a b c d : ℝ) (u v : P) :
 linImage a b c d ((u.1+v.1)/2,(u.2+v.2)/2) =
 (((linImage a b c d u).1+(linImage a b c d v).1)/2,
  ((linImage a b c d u).2+(linImage a b c d v).2)/2) := by
  apply Prod.ext
  · dsimp [linImage]; ring
  · dsimp [linImage]; ring
noncomputable def maxSq {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (a b c d : I→ℝ) (z : P) : ℝ :=
    s.sup' hs (fun i => sq (linImage (a i) (b i) (c i) (d i) z))
theorem finite_max_strict {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (a b c d : I→ℝ) (hdet : ∀ i∈s, a i*d i-b i*c i≠0)
    (u v : P) (hu : maxSq s hs a b c d u≤1) (hv : maxSq s hs a b c d v≤1) (hne : u≠v) :
    maxSq s hs a b c d ((u.1+v.1)/2,(u.2+v.2)/2)<1 := by
  unfold maxSq at *
  rw [Finset.sup'_le_iff] at hu hv
  rw [Finset.sup'_lt_iff]
  intro i hi
  rw [lin_midpoint]
  exact midpoint_strict _ _ (hu i hi) (hv i hi)
    (fun he => hne (lin_injective _ _ _ _ (hdet i hi) he))
def intBranch (a b c d : ℤ) (x y : ℤ) : ℤ :=
 (a*x+b*y)^2+(c*x+d*y)^2
def intMax {I : Type*} (s : Finset I) (hs : s.Nonempty) (a b c d : I→ℤ) (x y : ℤ) : ℤ :=
 s.sup' hs (fun i => intBranch (a i) (b i) (c i) (d i) x y)
theorem intMax_sum_squares {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (a b c d : I→ℤ) (x y : ℤ) :
    ∃ u v : ℤ, intMax s hs a b c d x y = u^2+v^2 := by
  unfold intMax
  obtain ⟨i,hi,h⟩ := Finset.exists_mem_eq_sup' hs (fun i => intBranch (a i) (b i) (c i) (d i) x y)
  exact ⟨a i*x+b i*y,c i*x+d i*y,h⟩
theorem branch_scale (a b c d x y : ℤ) (D : ℝ) (hD : D≠0) :
 D^2*sq (linImage ((a:ℝ)/D) ((b:ℝ)/D) ((c:ℝ)/D) ((d:ℝ)/D) (x,y)) =
 (intBranch a b c d x y : ℤ) := by
  unfold sq linImage intBranch
  push_cast
  field_simp
theorem max_scale {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (a b c d : I→ℤ) (x y : ℤ) (D : ℝ) (hD : 0<D) :
    D^2*maxSq s hs (fun i => (a i:ℝ)/D) (fun i => (b i:ℝ)/D)
      (fun i => (c i:ℝ)/D) (fun i => (d i:ℝ)/D) (x,y) = (intMax s hs a b c d x y : ℤ) := by
  unfold maxSq intMax
  have hD2 : 0<D^2 := by positivity
  obtain ⟨i,hi,he⟩ := Finset.exists_mem_eq_sup' hs
    (fun i => sq (linImage ((a i:ℝ)/D) ((b i:ℝ)/D) ((c i:ℝ)/D) ((d i:ℝ)/D) (x,y)))
  rw [he,branch_scale _ _ _ _ _ _ _ (ne_of_gt hD)]
  apply le_antisymm
  · exact_mod_cast Finset.le_sup' (fun i => intBranch (a i) (b i) (c i) (d i) x y) hi
  · obtain ⟨j,hj,hje⟩ := Finset.exists_mem_eq_sup' hs
      (fun i => intBranch (a i) (b i) (c i) (d i) x y)
    rw [hje]
    have hji := Finset.le_sup' (fun i => sq (linImage ((a i:ℝ)/D) ((b i:ℝ)/D) ((c i:ℝ)/D) ((d i:ℝ)/D) (x,y))) hj
    rw [he] at hji
    have H := mul_le_mul_of_nonneg_left hji (le_of_lt hD2)
    rwa [branch_scale _ _ _ _ _ _ _ (ne_of_gt hD),branch_scale _ _ _ _ _ _ _ (ne_of_gt hD)] at H
theorem finite_rational_distance_sum_squares {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (a b c d : I→ℤ) (x y : ℤ) (D : ℝ) (hD : 0<D) :
    ∃ u v : ℤ, D^2*maxSq s hs (fun i => (a i:ℝ)/D) (fun i => (b i:ℝ)/D)
      (fun i => (c i:ℝ)/D) (fun i => (d i:ℝ)/D) (x,y) = (u^2+v^2:ℤ) := by
  obtain ⟨u,v,h⟩ := intMax_sum_squares s hs a b c d x y
  exact ⟨u,v,by rw [max_scale s hs a b c d x y D hD,h]⟩
end RationalEllipseMax

#print axioms RationalEllipseMax.midpoint_identity
#print axioms RationalEllipseMax.midpoint_strict
#print axioms RationalEllipseMax.example_strict_midpoint
#print axioms RationalEllipseMax.example_nonquadratic
#print axioms RationalEllipseMax.shear_difference
#print axioms RationalEllipseMax.shear_indefinite
#print axioms RationalEllipseMax.lin_injective
#print axioms RationalEllipseMax.lin_midpoint
#print axioms RationalEllipseMax.finite_max_strict
#print axioms RationalEllipseMax.intMax_sum_squares
#print axioms RationalEllipseMax.branch_scale
#print axioms RationalEllipseMax.max_scale
#print axioms RationalEllipseMax.finite_rational_distance_sum_squares
