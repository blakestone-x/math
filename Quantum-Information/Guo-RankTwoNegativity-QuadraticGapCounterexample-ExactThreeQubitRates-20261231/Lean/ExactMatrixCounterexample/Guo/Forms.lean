import Guo.Quadratic
namespace Guo
open scoped BigOperators Matrix
variable {n : ℕ}

noncomputable def bilinear (M : Mat n) (u v : Vec n) : ℝ := dot u (M.mulVec v)
def symmetric (M : Mat n) : Prop := ∀ i j,M i j=M j i

theorem dot_symm (u v : Vec n) : dot u v=dot v u := by
  unfold dot
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem dot_smul_right (a : ℝ) (u v : Vec n) : dot u (a • v)=a*dot u v := by
  unfold dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp [Pi.smul_apply]; ring

theorem dot_sub_right (u v w : Vec n) : dot u (v-w)=dot u v-dot u w := by
  unfold dot
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  simp [Pi.sub_apply]; ring

theorem dot_smul_left (a : ℝ) (u v : Vec n) : dot (a • u) v=a*dot u v := by
  rw [dot_symm,dot_smul_right,dot_symm]
theorem dot_sub_left (u v w : Vec n) : dot (u-v) w=dot u w-dot v w := by
  rw [dot_symm,dot_sub_right,dot_symm w u,dot_symm w v]

theorem normSq_nonneg (u : Vec n) : 0≤normSq u := by
  unfold normSq dot
  exact Finset.sum_nonneg (fun i _=>mul_self_nonneg _)

theorem bilinear_smul_right (M : Mat n) (a : ℝ) (u v : Vec n) :
    bilinear M u (a • v)=a*bilinear M u v := by
  unfold bilinear
  rw [Matrix.mulVec_smul,dot_smul_right]

theorem bilinear_sub_right (M : Mat n) (u v w : Vec n) :
    bilinear M u (v-w)=bilinear M u v-bilinear M u w := by
  unfold bilinear
  rw [Matrix.mulVec_sub,dot_sub_right]

theorem bilinear_smul_left (M : Mat n) (a : ℝ) (u v : Vec n) :
    bilinear M (a • u) v=a*bilinear M u v := by unfold bilinear; rw [dot_smul_left]
theorem bilinear_sub_left (M : Mat n) (u v w : Vec n) :
    bilinear M (u-v) w=bilinear M u w-bilinear M v w := by unfold bilinear; rw [dot_sub_left]

theorem bilinear_symm (M : Mat n) (hM : symmetric M) (u v : Vec n) :
    bilinear M u v=bilinear M v u := by
  unfold bilinear dot Matrix.mulVec dotProduct
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [hM j i]
  ring

theorem bilinear_eigen (M : Mat n) (w u : Vec n) (q : ℝ)
    (h : M.mulVec w=(-q) • w) :
    bilinear M u w=(-q)*dot u w := by unfold bilinear; rw [h,dot_smul_right]

theorem quadratic_sub_scale (M : Mat n) (hM : symmetric M) (u w : Vec n) (a : ℝ) :
    quadratic M (u-a • w)=quadratic M u-2*a*bilinear M u w+a^2*quadratic M w := by
  change bilinear M (u-a • w) (u-a • w)=bilinear M u u-2*a*bilinear M u w+a^2*bilinear M w w
  rw [bilinear_sub_left,bilinear_sub_right,bilinear_sub_right,bilinear_smul_right,bilinear_smul_left,
    bilinear_smul_left,bilinear_smul_right,bilinear_symm M hM w u]
  ring

theorem normSq_sub_scale (u w : Vec n) (a : ℝ) :
    normSq (u-a • w)=normSq u-2*a*dot u w+a^2*normSq w := by
  unfold normSq
  rw [dot_sub_left,dot_sub_right,dot_sub_right,dot_smul_right,dot_smul_left,
    dot_smul_left,dot_smul_right,dot_symm w u]
  ring

theorem source_complement_psd (M : Mat n) (hM : symmetric M) (w : Vec n) (q : ℝ)
    (hq : 0<q) (hw : 0<normSq w) (he : M.mulVec w=(-q) • w)
    (ell : Vec n→ₗ[ℝ] ℝ) (hneg : ∀ u,0≤2*quadratic M u+(ell u)^2)
    (u : Vec n) (hu : dot u w=0) : 0≤quadratic M u := by
  have hqw : quadratic M w=(-q)*normSq w := bilinear_eigen _ _ _ _ he
  have hℓ : ell w≠0 := by
    intro hz
    have hh := hneg w
    rw [hqw,hz] at hh
    nlinarith
  let a := ell u/ell w
  have hz : ell (u-a • w)=0 := by
    rw [map_sub,map_smul,smul_eq_mul]
    dsimp [a]; field_simp; ring
  have hh := hneg (u-a • w)
  rw [hz,quadratic_sub_scale _ hM, bilinear_eigen _ _ _ _ he,hu,hqw] at hh
  have hp : 0≤a^2*q*normSq w := by positivity
  nlinarith

noncomputable def oddLinear (p : Amp) : Vec 4→ₗ[ℝ] ℝ where
  toFun := oddNeg p
  map_add' u v := by simp [oddNeg,Pi.add_apply]; ring
  map_smul' a u := by simp [oddNeg,Pi.smul_apply]; ring

noncomputable def evenLinear (p : Amp) : Vec 4→ₗ[ℝ] ℝ where
  toFun := evenNeg p
  map_add' u v := by simp [evenNeg,Pi.add_apply]; ring
  map_smul' a u := by simp [evenNeg,Pi.smul_apply]; ring

theorem source_y_odd_symmetric (p : Amp) (t : ℝ) : symmetric (yOdd p t) := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [yOdd,oddBlock,proj2,Fin.ext_iff]

theorem source_even_symmetric (p : Amp) : symmetric (evenBlock p) := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [evenBlock]

theorem source_y_odd_complement (L : ℝ) (hL : 0<L) (u : Vec 4)
    (hu : dot u (w (r L))=0) : 0≤quadratic (yOdd (amp L) (t L)) u :=
  source_complement_psd _ (source_y_odd_symmetric _ _) _ _ (source_q_positive L hL).1
    (by rw [norm_w]; positivity) (source_odd_eigen L hL) (oddLinear _)
    (source_odd_one_negative_square _ _ (source_q_positive L hL).2.2) u hu

theorem source_even_complement (L : ℝ) (hL : 0<L) (u : Vec 4)
    (hu : dot u (w (r L))=0) : 0≤quadratic (evenBlock (amp L)) u :=
  source_complement_psd _ (source_even_symmetric _) _ _ (source_q_positive L hL).2.1
    (by rw [norm_w]; positivity) (source_even_eigen L hL) (evenLinear _)
    (source_even_one_negative_square _) u hu

end Guo

#print axioms Guo.dot_symm
#print axioms Guo.dot_smul_right
#print axioms Guo.dot_sub_right
#print axioms Guo.dot_smul_left
#print axioms Guo.dot_sub_left
#print axioms Guo.normSq_nonneg
#print axioms Guo.bilinear_smul_right
#print axioms Guo.bilinear_sub_right
#print axioms Guo.bilinear_smul_left
#print axioms Guo.bilinear_sub_left
#print axioms Guo.bilinear_symm
#print axioms Guo.bilinear_eigen
#print axioms Guo.quadratic_sub_scale
#print axioms Guo.normSq_sub_scale
#print axioms Guo.source_complement_psd
#print axioms Guo.source_y_odd_symmetric
#print axioms Guo.source_even_symmetric
#print axioms Guo.source_y_odd_complement
#print axioms Guo.source_even_complement
