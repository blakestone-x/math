import FinalRay

namespace Polyharmonic
open Classical Complex Real Polynomial
noncomputable section
theorem radial_offset_positive_nonzero {m j:ℕ} (hj:0<j) :
    1≤radialOffset m (4*m) 0 j := by
  unfold radialOffset
  push_cast
  have hj':(1:ℝ)≤j:=by exact_mod_cast (show 1≤j by omega)
  nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) m) (Nat.cast_nonneg (α:=ℝ) j)]
theorem phase_small_critical_height {m:ℕ} (hm:0<m) {y:ℝ} (hy:0<y)
    (hsmall:4*(m:ℝ)^2*y≤1) :
    phase (originalFactors m (integerOffsets m (4*m) 0) y)<π := by
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  rw [phase_channel_sum]
  have hm0:0∈Finset.range m := Finset.mem_range.mpr hm
  have H:=Finset.sum_erase_add (Finset.range m)
    (fun j=>Complex.arg (originalFactor m (integerOffset m (4*m) 0 j) y)) hm0
  have hfirst:Complex.arg (originalFactor m (integerOffset m (4*m) 0 0) y)<π/2 := by
    apply Complex.arg_lt_pi_div_two_iff.mpr
    refine Or.inl ?_
    rw [originalFactor_re_eq,offset_relate]
    unfold radialOffset
    push_cast
    nlinarith [sq_pos_of_pos hy]
  have Hrest:(∑ j∈(Finset.range m).erase 0,Complex.arg (originalFactor m (integerOffset m (4*m) 0 j) y))≤1/2 := by
    calc _≤ ∑ j∈(Finset.range m).erase 0, (1/(2*(m:ℝ))) := by
          apply Finset.sum_le_sum
          intro j hj
          have hj0:0<j := Nat.pos_of_ne_zero (Finset.ne_of_mem_erase hj)
          have hdJ:=radial_offset_positive_nonzero (m:=m) hj0
          have hD:0 ≤ integerOffset m (4*m) 0 j := by
            have HH:0≤(integerOffset m (4*m) 0 j:ℝ) := by rw [← offset_relate] at hdJ; linarith
            exact_mod_cast HH
          rw [originalFactor_arg_ratio hm hD hy]
          have hden:0<y^2+(integerOffset m (4*m) 0 j:ℝ)/4:=by positivity
          refine (arctan_le_self_nonneg (by positivity)).trans ?_
          rw [div_le_div_iff₀ hden (show 0<2*(m:ℝ) by positivity),offset_relate]
          nlinarith [sq_nonneg y]
      _≤∑ j∈Finset.range m, (1/(2*(m:ℝ))) :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) (fun _ _ _=>by positivity)
      _=1/2 := by simp [hm'.ne']
  linarith [Real.pi_gt_three]

theorem zeroRadius_nonnegative_channel {m n ell:ℕ} (hn:4*m≤n) :
    zeroRadius (integerOffsets m n ell)=channelZeroProduct m n ell := by
  change |offsetProduct (integerOffsets m n ell)|=_
  rw [offsetProduct_eq_channel,abs_of_nonneg]
  unfold channelZeroProduct
  exact Finset.prod_nonneg (fun _ _=>radialOffset_nonneg hn)
theorem critical_nonradial_radius_pos {m:ℕ} (_hm:0<m) : 0<zeroRadius (integerOffsets m (4*m) 1) := by
  rw [zeroRadius_nonnegative_channel le_rfl]
  unfold channelZeroProduct
  apply Finset.prod_pos
  intro j hj
  have h:=angular_offset_ge_square (j:=j) (ell:=1) (n:=4*m) (m:=m) le_rfl
  norm_num at h
  linarith
theorem angular_product_monotone {m n ell ell':ℕ} (hn:4*m≤n) (he:ell≤ell') :
    channelZeroProduct m n ell≤channelZeroProduct m n ell' := by
  unfold channelZeroProduct
  apply Finset.prod_le_prod (fun _ _=>radialOffset_nonneg hn)
  intro j _
  unfold radialOffset
  have Hn:(4*m:ℝ)≤n:=by exact_mod_cast hn
  have He:(ell:ℝ)≤ell':=by exact_mod_cast he
  have hbase:0≤(n:ℝ)/2+ell-m+2*j:=by linarith [Nat.cast_nonneg (α:=ℝ) m,Nat.cast_nonneg (α:=ℝ) ell,Nat.cast_nonneg (α:=ℝ) j]
  nlinarith [mul_nonneg (sub_nonneg.mpr He) hbase,sq_nonneg ((ell':ℝ)-ell)]
theorem original_product_continuous (m:ℕ) (Ds:List ℤ) :
    Continuous (fun y:ℝ=>(originalFactors m Ds y).prod) := by
  induction Ds with
  | nil=>exact continuous_const
  | cons D Ds ih=>
    have H:Continuous (originalFactor m D):=by unfold originalFactor; fun_prop
    exact H.mul ih
theorem critical_small_positive_ray {m:ℕ} (hm:0<m) :
    ∃ c0:ℝ,0<c0∧∀ c:ℝ,0≤c→c≤c0→∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) c := by
  let Ds:=integerOffsets m (4*m) 0
  let A1:=zeroRadius (integerOffsets m (4*m) 1)
  have hA1:0<A1:=critical_nonradial_radius_pos hm
  have hne:Ds≠[]:=integerOffsets_nonempty hm (4*m) 0
  have hD:offsetBound m Ds:=integerOffsets_bound m (4*m) 0
  have hzero:‖(originalFactors m Ds 0).prod‖=0 := by rw [original_zero_product,Complex.norm_real]; exact zeroRadius_critical hm
  have hcont:Continuous (fun y=>‖(originalFactors m Ds y).prod‖):=(original_product_continuous m Ds).norm
  have hopen : IsOpen {y:ℝ | ‖(originalFactors m Ds y).prod‖<A1} := isOpen_lt hcont continuous_const
  have hmemb:(0:ℝ)∈{y:ℝ | ‖(originalFactors m Ds y).prod‖<A1}:=by rw [Set.mem_setOf_eq,hzero]; exact hA1
  obtain ⟨δ,hδ,hball⟩:=Metric.isOpen_iff.mp hopen 0 hmemb
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  let y0:=min δ (1/(4*(m:ℝ)^2))/2
  have hy0:0<y0:=div_pos (lt_min hδ (by positivity)) (by norm_num)
  have hyδ:y0<δ:=by dsimp [y0]; have H:=min_le_left δ (1/(4*(m:ℝ)^2)); linarith
  have hybound:4*(m:ℝ)^2*y0≤1 := by
    have H:y0≤1/(4*(m:ℝ)^2):=by dsimp [y0]; have H:=min_le_right δ (1/(4*(m:ℝ)^2)); linarith [show 0<1/(4*(m:ℝ)^2) by positivity]
    have H':= (le_div_iff₀ (show 0<4*(m:ℝ)^2 by positivity)).mp H
    nlinarith
  let c0:=‖(originalFactors m Ds y0).prod‖
  have hc0:0<c0:=product_norm_pos (originalFactors_positive hm Ds hy0)
  have hA:c0<A1 := hball (by rw [Metric.mem_ball,Real.dist_eq,sub_zero,abs_of_pos hy0]; exact hyδ)
  refine ⟨c0,hc0,?_⟩
  intro c hc hcc ell
  by_cases hc0':c=0
  · subst c
    exact (scalar_nonpositive_all_dimensions hm (by omega) 0 (by norm_num)).mpr (by rw [Dproduct_boundary m hm]; exact ⟨le_rfl,by norm_num⟩) ell
  have hcpos:0<c:=lt_of_le_of_ne hc (Ne.symm hc0')
  apply (scalar_criteria_equivalent hm (integerOffsets_nonempty hm _ _) (integerOffsets_bound _ _ _) c).mp
  by_cases he:ell=0
  · subst ell
    have houter:zeroRadius Ds<c:=by rw [zeroRadius_critical hm]; exact hcpos
    obtain ⟨y,⟨hy,hyc⟩,_⟩:=unique_positive_height hm hne hD houter
    have hyy:y≤y0 := by
      by_contra hn
      have hlt:y0<y:=lt_of_not_ge hn
      have hmod:=modulusVal_strict hm hne hD (X:=4*y0^2) (Y:=4*y^2) (by positivity)
        (by nlinarith [sq_nonneg (y-y0),mul_pos hy0 (sub_pos.mpr hlt)])
      rw [modulus_scaled_original m Ds hy0.le,modulus_scaled_original m Ds hy.le,hyc] at hmod
      have H:0≤(4:ℝ)^Ds.length*c := by positivity
      have H':0≤(4:ℝ)^Ds.length*c0 := by positivity
      have HH:(4:ℝ)^Ds.length*c≤(4:ℝ)^Ds.length*c0 := mul_le_mul_of_nonneg_left hcc (by positivity)
      change ((4:ℝ)^Ds.length*c0)^2<((4:ℝ)^Ds.length*c)^2 at hmod
      nlinarith
    exact Or.inr ⟨houter,y,hy,hyc,(phase_small_critical_height hm hy (by nlinarith [mul_nonneg (show 0≤4*(m:ℝ)^2 by positivity) (sub_nonneg.mpr hyy),hybound])).le⟩
  · have H:zeroRadius (integerOffsets m (4*m) 1)≤zeroRadius (integerOffsets m (4*m) ell) := by
      rw [zeroRadius_nonnegative_channel le_rfl,zeroRadius_nonnegative_channel le_rfl]
      exact angular_product_monotone le_rfl (by omega)
    exact high_channel_small_positive le_rfl hcpos (hcc.trans (hA.le.trans H))
end
end Polyharmonic

#print axioms Polyharmonic.radial_offset_positive_nonzero
#print axioms Polyharmonic.phase_small_critical_height
#print axioms Polyharmonic.zeroRadius_nonnegative_channel
#print axioms Polyharmonic.critical_nonradial_radius_pos
#print axioms Polyharmonic.angular_product_monotone
#print axioms Polyharmonic.original_product_continuous
#print axioms Polyharmonic.critical_small_positive_ray
