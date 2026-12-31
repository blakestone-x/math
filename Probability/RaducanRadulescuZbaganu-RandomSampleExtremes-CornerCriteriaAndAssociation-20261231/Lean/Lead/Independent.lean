import Lead.TopAtomic
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J] [DecidableEq J]

def vector (x : J→ℝ) : J→ℝ := x

noncomputable def productLaw (ν : J→Measure ℝ) : Measure (J→ℝ) := Measure.pi ν

instance productLaw_prob (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] : IsProbabilityMeasure (productLaw ν) := by unfold productLaw; infer_instance

theorem coordinate_measure (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (i : J) (A : Set ℝ) (hA : MeasurableSet A) :
    productLaw ν {x | x i ∈ A} = ν i A := by
  have h := Measure.pi_map_eval ν i
  simp only [measure_univ,Finset.prod_const_one,one_smul] at h
  rw [←h,Measure.map_apply (measurable_pi_apply i) hA]
  rfl

theorem coordinate_quantile (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (p : ℝ) (i : J) :
    quantile (productLaw ν) (fun x => x i) p = quantile (ν i) id p := by
  unfold quantile
  congr 1
  ext r
  simp only [quantileSet,mem_setOf_eq,id_eq]
  rw [show {x : J→ℝ | x i≤r} = {x | x i∈Iic r} by rfl,coordinate_measure ν i _ measurableSet_Iic]
  rfl

theorem corner_product (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (u : J→ℝ) :
    (productLaw ν).real (upper vector u) = ∏ j, (ν j).real (Ici (u j)) := by
  rw [show upper vector u = Set.univ.pi (fun j => Ici (u j)) by ext x; simp [upper,vector,Pi.le_def],measureReal_def,productLaw,Measure.pi_pi,ENNReal.toReal_prod]
  rfl

theorem marginal_corner_lower (ν : Measure ℝ) [IsProbabilityMeasure ν] (t : ℝ) (ht : 0<t) (ht2 : t<1/2) :
    t≤ν.real (Ici (quantile ν id (1-t))) := by
  have H := quantile_lt_left ν id measurable_id (1-t) (by linarith) (by linarith)
  have hr := (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top ν _) (by linarith)).mp H
  rw [show Ici (quantile ν id (1-t)) = (Iio (quantile ν id (1-t)))ᶜ by ext x; simp,measureReal_compl measurableSet_Iio,probReal_univ]
  exact le_sub_comm.mp hr

theorem top_atomic_corner (ν : Measure ℝ) [IsProbabilityMeasure ν] (a : ℝ) (ha : ν (Ioi a)=0)
    (t : ℝ) (ht : 0<t) (ht2 : t<1/2) : ν.real {a}≤ν.real (Ici (quantile ν id (1-t))) := by
  apply measureReal_mono _ (measure_ne_top ν _)
  intro x hx
  have hq : quantile ν id (1-t)≤a := by
    apply csInf_le (quantileSet_bddBelow ν id measurable_id (1-t) (by linarith))
    have H : ν (Iic a)=1 := by
      have H := measure_compl (μ:=ν) (s:=Ioi a) measurableSet_Ioi (measure_ne_top ν _)
      simpa [ha,measure_univ] using H
    change ENNReal.ofReal (1-t) ≤ ν (Iic a)
    rw [H,←ENNReal.ofReal_one]
    exact ENNReal.ofReal_le_ofReal (by linarith)
  simpa only [Set.mem_Ici,Set.mem_singleton_iff.mp hx] using hq

theorem topAtomic_sufficient (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)]
    (h : ∀ i j, ¬topAtomic (ν i) → ¬topAtomic (ν j) → i=j) : leaderProperty (productLaw ν) vector := by
  classical
  have hz : ∀ j : J, Measurable (fun x : J→ℝ => vector x j) := fun j => measurable_pi_apply j
  apply (quantile_leader_iff (productLaw ν) vector hz).mpr
  by_cases hJ : Nonempty J
  · obtain ⟨j₀,hj₀⟩ : ∃ j₀ : J, ∀ j ≠ j₀, topAtomic (ν j) := by
      by_cases hnon : ∃ j, ¬topAtomic (ν j)
      · obtain ⟨j,hj⟩ := hnon
        exact ⟨j,fun k hk => by by_contra hkn; exact hk (h k j hkn hj)⟩
      · push Not at hnon
        exact ⟨Classical.choice hJ,fun j _ => hnon j⟩
    let a : J→ℝ := fun j => if hj : j ≠ j₀ then Classical.choose (hj₀ j hj) else 0
    have ha (j : J) (hj : j≠j₀) : ν j (Ioi (a j))=0 ∧ 0<ν j {a j} := by
      simpa [a,hj] using Classical.choose_spec (hj₀ j hj)
    let c := ∏ j ∈ (Finset.univ : Finset J).erase j₀, (ν j).real {a j}
    have hc : 0<c := by
      apply Finset.prod_pos
      intro j hj
      exact ENNReal.toReal_pos (ne_of_gt (ha j (Finset.ne_of_mem_erase hj)).2) (measure_ne_top _ _)
    refine ⟨c,hc,1/2,by norm_num,fun t ht ht2 => ?_⟩
    rw [corner_product,←Finset.prod_erase_mul _ _ (Finset.mem_univ j₀)]
    have hquant (j : J) : upperQ (productLaw ν) vector t j = quantile (ν j) id (1-t) := coordinate_quantile ν _ j
    simp_rw [hquant]
    apply mul_le_mul
    · apply Finset.prod_le_prod (fun _ _ => measureReal_nonneg)
      intro j hj
      exact top_atomic_corner (ν j) (a j) (ha j (Finset.ne_of_mem_erase hj)).1 t ht ht2
    · exact marginal_corner_lower (ν j₀) t ht ht2
    · exact ht.le
    · exact Finset.prod_nonneg (fun _ _ => measureReal_nonneg)
  · letI : IsEmpty J := not_nonempty_iff.mp hJ
    refine ⟨1,by norm_num,1/2,by norm_num,fun t ht ht2 => ?_⟩
    rw [corner_product]
    simp; linarith

end Lead

#print axioms Lead.vector
#print axioms Lead.productLaw
#print axioms Lead.productLaw_prob
#print axioms Lead.coordinate_measure
#print axioms Lead.coordinate_quantile
#print axioms Lead.corner_product
#print axioms Lead.marginal_corner_lower
#print axioms Lead.top_atomic_corner
#print axioms Lead.topAtomic_sufficient
