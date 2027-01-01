import DGKFlattening
namespace DGK
open Set Metric Classical
open scoped BigOperators
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type*} [Fintype ι]

def interpolate (α : ι→ℝ) (x : ι→E) : E := ∑ i,α i • x i

theorem interpolate_sub (α : ι→ℝ) (x : ι→E) (y : E) (hs : ∑ i,α i=1) :
    interpolate α x-y = ∑ i,α i • (x i-y) := by
  simp only [interpolate,smul_sub,Finset.sum_sub_distrib,← Finset.sum_smul,hs,one_smul]

theorem interpolate_close (α : ι→ℝ) (x : ι→E) (y : E) {δ : ℝ}
    (ha : ∀ i,0≤α i) (hs : ∑ i,α i=1)
    (h : ∀ i,α i≠0 → ‖x i-y‖≤δ) : ‖interpolate α x-y‖≤δ := by
  rw [interpolate_sub α x y hs]
  calc
    ‖∑ i,α i • (x i-y)‖ ≤ ∑ i,‖α i • (x i-y)‖ := norm_sum_le _ _
    _ ≤ ∑ i,α i*δ := Finset.sum_le_sum (fun i _ => by
      rw [norm_smul,Real.norm_of_nonneg (ha i)]
      by_cases hi:α i=0
      · simp [hi]
      · exact mul_le_mul_of_nonneg_left (h i hi) (ha i))
    _ = δ := by rw [← Finset.sum_mul,hs,one_mul]

theorem interpolate_nonzero (α : ι→ℝ) (x : ι→E) (center : E) {δ l : ℝ}
    (ha : ∀ i,0≤α i) (hs : ∑ i,α i=1)
    (hpair : ∀ i j,α i≠0 → α j≠0 → ‖x i-x j‖≤δ)
    (hrad : ∀ i,l≤‖x i-center‖) (_hδ : δ<l) :
    l-δ≤‖interpolate α x-center‖ := by
  have hex : ∃ i,α i≠0 := by
    by_contra h
    push Not at h
    simp [h] at hs
  obtain ⟨i,hi⟩ := hex
  have hclose := interpolate_close α x (x i) ha hs (fun j hj => hpair j i hj hi)
  have htri : ‖x i-center‖≤‖interpolate α x-center‖+‖interpolate α x-x i‖ := by
    calc
      ‖x i-center‖=‖(x i-interpolate α x)+(interpolate α x-center)‖ := by congr 1; abel
      _ ≤ ‖x i-interpolate α x‖+‖interpolate α x-center‖ := norm_add_le _ _
      _ = ‖interpolate α x-center‖+‖interpolate α x-x i‖ := by rw [norm_sub_rev,add_comm]
  linarith [hrad i]

abbrev Sphere (E : Type*) [NormedAddCommGroup E] := sphere (0:E) 1

omit [NormedSpace ℝ E] in
theorem sphere_norm (u : Sphere E) : ‖(u:E)‖=1 := mem_sphere_zero_iff_norm.mp u.property

def tent (ε : ℝ) (v : ι→Sphere E) (u : Sphere E) (i : ι) : ℝ := max 0 (ε-dist (u:E) (v i:E))
def weight (ε : ℝ) (v : ι→Sphere E) (u : Sphere E) (i : ι) : ℝ := tent ε v u i/(∑ j,tent ε v u j)

omit [NormedSpace ℝ E] [Fintype ι] in
theorem tent_nonneg (ε : ℝ) (v : ι→Sphere E) (u : Sphere E) (i : ι) : 0≤tent ε v u i := le_max_left _ _

omit [NormedSpace ℝ E] in
theorem tent_sum_pos {ε : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε) (u : Sphere E) :
    0<∑ i,tent ε v u i := by
  obtain ⟨i,hi⟩ := hnet u
  have H : 0<tent ε v u i := (sub_pos.mpr hi).trans_le (le_max_right _ _)
  exact H.trans_le (Finset.single_le_sum (fun j _ => tent_nonneg ε v u j) (Finset.mem_univ i))

omit [NormedSpace ℝ E] in
theorem weight_nonneg {ε : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε) (u : Sphere E) (i : ι) :
    0≤weight ε v u i := div_nonneg (tent_nonneg ε v u i) (tent_sum_pos hnet u).le

omit [NormedSpace ℝ E] in
theorem weight_sum {ε : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε) (u : Sphere E) :
    ∑ i,weight ε v u i=1 := by
  simp only [weight,← Finset.sum_div,div_self (tent_sum_pos hnet u).ne']

omit [NormedSpace ℝ E] in
theorem weight_support {ε : ℝ} {v : ι→Sphere E} {u : Sphere E} {i : ι} (h : weight ε v u i≠0) :
    dist (u:E) (v i:E)<ε := by
  by_contra hn
  have h0 : tent ε v u i=0 := max_eq_left (sub_nonpos.mpr (le_of_not_gt hn))
  exact h (by simp [weight,h0])

omit [NormedSpace ℝ E] in
theorem weight_cont {ε : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε) (i : ι) :
    Continuous (fun u => weight ε v u i) := by
  have ht : ∀ j,Continuous (fun u : Sphere E => tent ε v u j) := by intro j; unfold tent; fun_prop
  exact (ht i).div (continuous_finset_sum _ (fun j _ => ht j)) (fun u => (tent_sum_pos hnet u).ne')

omit [NormedSpace ℝ E] in
theorem finite_net [ProperSpace E] {ε : ℝ} (he : 0<ε) :
    ∃ V : Finset (Sphere E), ∀ u : Sphere E,∃ v∈V,dist (u:E) (v:E)<ε := by
  obtain ⟨V,hV⟩ := (isCompact_sphere (0:E) 1).elim_finite_subcover (fun v : Sphere E => ball (v:E) ε)
    (fun _ => isOpen_ball) (fun x hx => mem_iUnion.mpr ⟨⟨x,hx⟩,by simpa using he⟩)
  refine ⟨V,fun u => ?_⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hV u.property)
  obtain ⟨hiv,hd⟩ := mem_iUnion.mp hi
  exact ⟨i,hiv,hd⟩

theorem mesh_bound {ε l : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε)
    (x : ι→E) (center : E) (hpair : ∀ i j,‖x i-x j‖≤dist (v i:E) (v j:E))
    (hrad : ∀ i,l≤‖x i-center‖) (hε : 2*ε<l) (u : Sphere E) :
    l-2*ε≤‖interpolate (weight ε v u) x-center‖ := by
  apply interpolate_nonzero (weight ε v u) x center (weight_nonneg hnet u) (weight_sum hnet u) _ hrad hε
  intro i j hi hj
  have H := dist_triangle (v i:E) (u:E) (v j:E)
  rw [dist_comm (v i:E) (u:E)] at H
  exact (hpair i j).trans (H.trans (by linarith [weight_support hi,weight_support hj]))

theorem mesh_approx {ε : ℝ} {v : ι→Sphere E} (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε) (u : Sphere E) :
    ‖interpolate (weight ε v u) (fun i => (v i:E))-(u:E)‖≤ε := by
  apply interpolate_close _ _ _ (weight_nonneg hnet u) (weight_sum hnet u)
  intro i hi
  rw [← dist_eq_norm,dist_comm]
  exact (weight_support hi).le
end
end DGK

#print axioms DGK.interpolate
#print axioms DGK.interpolate_sub
#print axioms DGK.interpolate_close
#print axioms DGK.interpolate_nonzero
#print axioms DGK.Sphere
#print axioms DGK.sphere_norm
#print axioms DGK.tent
#print axioms DGK.weight
#print axioms DGK.tent_nonneg
#print axioms DGK.tent_sum_pos
#print axioms DGK.weight_nonneg
#print axioms DGK.weight_sum
#print axioms DGK.weight_support
#print axioms DGK.weight_cont
#print axioms DGK.finite_net
#print axioms DGK.mesh_bound
#print axioms DGK.mesh_approx
