import WalshSpectratope
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Tactic

namespace WalshSpectratope
noncomputable section
open Set MeasureTheory
open scoped Pointwise ENNReal
def localSet (a : ℝ) : Set (Fin 3→ℝ) := {z | localOK a z}

theorem local_zero (z : Fin 3→ℝ) (h : localOK 0 z) : z=0 := by
  rcases h with ⟨h0,h1,h2,h3⟩
  have hz0 : z 0=0 := by linarith
  have hz1 : z 1=0 := by linarith
  have hz2 : z 2=0 := by linarith
  funext i
  fin_cases i <;> simp [hz0,hz1,hz2]

theorem local_monotone {a b : ℝ} (h : a≤b) : localSet a⊆localSet b := by
  intro z hz
  change localOK a z at hz
  change localOK b z
  rcases hz with ⟨h0,h1,h2,h3⟩
  unfold localOK
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem local_scaling {a : ℝ} (ha : 0≤a) : localSet a=a • localSet 1 := by
  ext z
  constructor
  · intro hz
    change localOK a z at hz
    by_cases h : a=0
    · subst a
      have he := local_zero z hz
      refine ⟨0,?_,?_⟩
      · norm_num [localSet,localOK]
      · simpa using he.symm
    · have hp : 0<a := lt_of_le_of_ne ha (Ne.symm h)
      let y := fun i=>z i/a
      have hy : a • y=z := by
        funext i
        simp only [y,Pi.smul_apply,smul_eq_mul]
        field_simp [h]
      refine ⟨y,?_,hy⟩
      change localOK 1 y
      rcases hz with ⟨h0,h1,h2,h3⟩
      unfold localOK y
      refine ⟨?_,?_,?_,?_⟩
      all_goals field_simp [h] <;> try linarith
  · rintro ⟨y,hy,rfl⟩
    change localOK 1 y at hy
    change localOK a (a • y)
    rcases hy with ⟨h0,h1,h2,h3⟩
    unfold localOK
    simp only [Pi.smul_apply,smul_eq_mul]
    exact ⟨by nlinarith [mul_nonneg ha h0],by nlinarith [mul_nonneg ha h1],
      by nlinarith [mul_nonneg ha h2],by nlinarith [mul_nonneg ha h3]⟩

theorem local_volume_scaling {a : ℝ} (ha : 0≤a) :
    volume (localSet a)=ENNReal.ofReal (a^3)*volume (localSet 1) := by
  rw [local_scaling ha,Measure.addHaar_smul_of_nonneg volume ha]
  simp

def spectralSet : Set (ℝ×((Fin 3→ℝ)×(Fin 3→ℝ))) :=
  {p | coords p.1 p.2.1 p.2.2}

def slab (l u a : ℝ) : Set (ℝ×((Fin 3→ℝ)×(Fin 3→ℝ))) :=
  Set.Ioc l u ×ˢ (localSet a ×ˢ localSet a)

def coordMeasure : Measure (ℝ×((Fin 3→ℝ)×(Fin 3→ℝ))) :=
  volume.prod (volume.prod volume)

theorem slab_subset {l u a : ℝ} (hl : -1≤l) (hu : u≤1) (ha : a≤(1+l)/2) :
    slab l u a⊆spectralSet := by
  rintro ⟨t,z,w⟩ hp
  rcases hp with ⟨ht,hz,hw⟩
  change coords t z w
  exact ⟨by linarith [ht.1],ht.2.trans hu,
    local_monotone (by linarith [ht.1]) hz,local_monotone (by linarith [ht.1]) hw⟩

theorem localSet_closed (a : ℝ) : IsClosed (localSet a) := by
  change IsClosed ({z : Fin 3→ℝ | 0≤a+z 0+z 1+z 2} ∩
    ({z | 0≤a-z 0+z 1-z 2} ∩ ({z | 0≤a+z 0-z 1-z 2} ∩ {z | 0≤a-z 0-z 1+z 2})))
  apply IsClosed.inter (isClosed_le continuous_const (by fun_prop))
  apply IsClosed.inter (isClosed_le continuous_const (by fun_prop))
  apply IsClosed.inter (isClosed_le continuous_const (by fun_prop))
  exact isClosed_le continuous_const (by fun_prop)

theorem slab_measurable (l u a : ℝ) : MeasurableSet (slab l u a) :=
  measurableSet_Ioc.prod ((localSet_closed a).measurableSet.prod (localSet_closed a).measurableSet)

theorem slab_volume (l u a : ℝ) (ha : 0≤a) :
    coordMeasure (slab l u a)=ENNReal.ofReal (u-l)*((ENNReal.ofReal (a^3)*volume (localSet 1))^2) := by
  unfold coordMeasure slab
  rw [Measure.prod_prod,Measure.prod_prod,Real.volume_Ioc,local_volume_scaling ha,pow_two]

theorem strict_large_volume (hbase : volume (localSet 1)=ENNReal.ofReal (8/3)) :
    ENNReal.ofReal (256/315)<coordMeasure spectralSet := by
  let A := slab (1/2) (3/4) (3/4)
  let B := slab (3/4) 1 (7/8)
  have hA : A⊆spectralSet := slab_subset (by norm_num) (by norm_num) (by norm_num)
  have hB : B⊆spectralSet := slab_subset (by norm_num) (by norm_num) (by norm_num)
  have hd : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro ⟨t,z,w⟩ ha hb
    have hta : t≤3/4 := ha.1.2
    have htb : 3/4<t := hb.1.1
    linarith
  have hvolA := slab_volume (1/2) (3/4) (3/4) (by norm_num)
  have hvolB := slab_volume (3/4) 1 (7/8) (by norm_num)
  rw [hbase] at hvolA hvolB
  calc
    _ < coordMeasure A+coordMeasure B := by
      change ENNReal.ofReal (256/315) < coordMeasure (slab (1/2) (3/4) (3/4)) + coordMeasure (slab (3/4) 1 (7/8))
      rw [hvolA,hvolB]
      norm_num [← ENNReal.ofReal_mul,← ENNReal.ofReal_pow,← ENNReal.ofReal_add]
    _ = coordMeasure (A∪B) := (measure_union hd (slab_measurable _ _ _)).symm
    _ ≤ _ := measure_mono (Set.union_subset hA hB)

theorem spectralSet_closed : IsClosed spectralSet := by
  have he : spectralSet =
      {p : ℝ×((Fin 3→ℝ)×(Fin 3→ℝ)) | -1≤p.1} ∩ {p | p.1≤1} ∩
      {p | 0≤(1+p.1)/2+p.2.1 0+p.2.1 1+p.2.1 2} ∩
      {p | 0≤(1+p.1)/2-p.2.1 0+p.2.1 1-p.2.1 2} ∩
      {p | 0≤(1+p.1)/2+p.2.1 0-p.2.1 1-p.2.1 2} ∩
      {p | 0≤(1+p.1)/2-p.2.1 0-p.2.1 1+p.2.1 2} ∩
      {p | 0≤(1+p.1)/2+p.2.2 0+p.2.2 1+p.2.2 2} ∩
      {p | 0≤(1+p.1)/2-p.2.2 0+p.2.2 1-p.2.2 2} ∩
      {p | 0≤(1+p.1)/2+p.2.2 0-p.2.2 1-p.2.2 2} ∩
      {p | 0≤(1+p.1)/2-p.2.2 0-p.2.2 1+p.2.2 2} := by
    ext p
    simp only [spectralSet,Set.mem_setOf_eq,coords,localOK,Set.mem_inter_iff]
    tauto
  rw [he]
  repeat' apply IsClosed.inter
  all_goals exact isClosed_le (by fun_prop) (by fun_prop)

theorem slice_measure (t : ℝ) (hbase : volume (localSet 1)=ENNReal.ofReal (8/3)) :
    (volume.prod volume) (Prod.mk t ⁻¹' spectralSet) =
      (Set.Icc (-1:ℝ) 1).indicator (fun x=>ENNReal.ofReal (((1+x)/2)^6*(8/3)^2)) t := by
  by_cases ht : t∈Set.Icc (-1:ℝ) 1
  · have hs : Prod.mk t ⁻¹' spectralSet = localSet ((1+t)/2) ×ˢ localSet ((1+t)/2) := by
      ext p
      change coords t p.1 p.2 ↔ localOK ((1+t)/2) p.1 ∧ localOK ((1+t)/2) p.2
      simp [coords,ht.1,ht.2]
    have ha : 0≤(1+t)/2 := by linarith [ht.1]
    rw [hs,Measure.prod_prod,local_volume_scaling ha,hbase,Set.indicator_of_mem ht]
    rw [← ENNReal.ofReal_mul (by positivity : 0≤((1+t)/2)^3),
        ← ENNReal.ofReal_mul (by positivity : 0≤((1+t)/2)^3*(8/3))]
    congr 1
    ring
  · have hs : Prod.mk t ⁻¹' spectralSet = ∅ := by
      ext p
      simp only [Set.mem_preimage,Set.mem_empty_iff_false,spectralSet,Set.mem_setOf_eq,coords]
      tauto
    rw [hs,measure_empty,Set.indicator_of_notMem ht]

theorem volume_exact (hbase : volume (localSet 1)=ENNReal.ofReal (8/3)) :
    coordMeasure spectralSet=ENNReal.ofReal (128/63) := by
  unfold coordMeasure
  rw [Measure.prod_apply spectralSet_closed.measurableSet]
  simp_rw [slice_measure _ hbase]
  rw [lintegral_indicator measurableSet_Icc]
  have hc : Continuous (fun t:ℝ=>((1+t)/2)^6*(8/3)^2) := by fun_prop
  have hi : IntegrableOn (fun t:ℝ=>((1+t)/2)^6*(8/3)^2) (Set.Icc (-1) 1) :=
    hc.continuousOn.integrableOn_compact isCompact_Icc
  rw [← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ (fun t=>by positivity))]
  rw [integral_Icc_eq_integral_Ioc,← intervalIntegral.integral_of_le (by norm_num : (-1:ℝ)≤1)]
  congr 1
  have he : (fun t:ℝ=>((1+t)/2)^6*(8/3)^2) =
      (fun t:ℝ=>(8/3)^2*((1/2)*t+1/2)^6) := by funext t; ring
  rw [he,intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_comp_mul_add (f := fun x : ℝ=>x^6) (by norm_num : (1/2:ℝ)≠0)]
  norm_num [integral_pow,smul_eq_mul]

theorem exact_ratio (hbase : volume (localSet 1)=ENNReal.ofReal (8/3)) :
    coordMeasure spectralSet=ENNReal.ofReal (5/2)*ENNReal.ofReal (256/315) := by
  rw [volume_exact hbase,← ENNReal.ofReal_mul (by norm_num : (0:ℝ)≤5/2)]
  norm_num

open scoped Matrix
def splitLocal : Set (ℝ×(Fin 2→ℝ)) := {p | localOK 1 ![p.1,p.2 0,p.2 1]}

def rect (t : ℝ) : Set (Fin 2→ℝ) :=
  Set.Icc ![-(1+t),-(1-t)] ![1+t,1-t]

def halfHadamard : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1/2,1/2;1/2,-1/2]

theorem halfHadamard_apply (v : Fin 2→ℝ) :
    Matrix.toLin' halfHadamard v= ![(v 0+v 1)/2,(v 0-v 1)/2] := by
  funext i
  fin_cases i <;> norm_num [halfHadamard,Matrix.toLin'_apply,Matrix.mulVec, dotProduct,Fin.sum_univ_succ] <;> ring

theorem split_slice {t : ℝ} (ht : t∈Set.Icc (-1:ℝ) 1) :
    Prod.mk t ⁻¹' splitLocal = (Matrix.toLin' halfHadamard) '' rect t := by
  ext z
  constructor
  · intro hz
    change localOK 1 ![t,z 0,z 1] at hz
    rcases hz with ⟨h0,h1,h2,h3⟩
    change 0≤1+t+z 0+z 1 at h0
    change 0≤1-t+z 0-z 1 at h1
    change 0≤1+t-z 0-z 1 at h2
    change 0≤1-t-z 0+z 1 at h3
    refine ⟨![z 0+z 1,z 0-z 1],?_,?_⟩
    · change ((∀ i, ![-(1+t),-(1-t)] i≤![z 0+z 1,z 0-z 1] i) ∧
          (∀ i, ![z 0+z 1,z 0-z 1] i≤![1+t,1-t] i))
      constructor <;> intro i <;> fin_cases i <;> norm_num <;> linarith
    · rw [halfHadamard_apply]
      funext i
      fin_cases i <;> norm_num <;> ring
  · rintro ⟨v,hv,rfl⟩
    change localOK 1 ![t,(Matrix.toLin' halfHadamard v) 0,(Matrix.toLin' halfHadamard v) 1]
    rw [halfHadamard_apply]
    have hl0 := hv.1 0
    have hl1 := hv.1 1
    have hu0 := hv.2 0
    have hu1 := hv.2 1
    change -(1+t)≤v 0 at hl0
    change -(1-t)≤v 1 at hl1
    change v 0≤1+t at hu0
    change v 1≤1-t at hu1
    change 0≤1+t+(v 0+v 1)/2+(v 0-v 1)/2 ∧
      0≤1-t+(v 0+v 1)/2-(v 0-v 1)/2 ∧
      0≤1+t-(v 0+v 1)/2-(v 0-v 1)/2 ∧
      0≤1-t-(v 0+v 1)/2+(v 0-v 1)/2
    exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem split_slice_empty {t : ℝ} (ht : t∉Set.Icc (-1:ℝ) 1) :
    Prod.mk t ⁻¹' splitLocal=∅ := by
  ext z
  constructor
  · intro hz
    change localOK 1 ![t,z 0,z 1] at hz
    rcases hz with ⟨h0,h1,h2,h3⟩
    change 0≤1+t+z 0+z 1 at h0
    change 0≤1-t+z 0-z 1 at h1
    change 0≤1+t-z 0-z 1 at h2
    change 0≤1-t-z 0+z 1 at h3
    exact (ht ⟨by linarith,by linarith⟩).elim
  · simp

theorem rect_volume {t : ℝ} (ht : t∈Set.Icc (-1:ℝ) 1) :
    volume (rect t)=ENNReal.ofReal (4*(1-t^2)) := by
  unfold rect
  rw [Real.volume_Icc_pi,Fin.prod_univ_two]
  change ENNReal.ofReal (1+t-(-(1+t)))*ENNReal.ofReal (1-t-(-(1-t))) = ENNReal.ofReal (4*(1-t^2))
  rw [← ENNReal.ofReal_mul (by linarith [ht.1] : 0≤1+t-(-(1+t)))]
  congr 1
  ring

theorem split_slice_volume (t : ℝ) :
    volume (Prod.mk t ⁻¹' splitLocal) =
      (Set.Icc (-1:ℝ) 1).indicator (fun x=>ENNReal.ofReal (2*(1-x^2))) t := by
  by_cases ht : t∈Set.Icc (-1:ℝ) 1
  · rw [split_slice ht,Measure.addHaar_image_linearMap,LinearMap.det_toLin',rect_volume ht,
      Set.indicator_of_mem ht]
    have hdet : Matrix.det halfHadamard= -(1/2:ℝ) := by norm_num [halfHadamard,Matrix.det_fin_two]
    rw [hdet,abs_neg,abs_of_nonneg (by norm_num : 0≤(1/2:ℝ)),← ENNReal.ofReal_mul (by norm_num)]
    congr 1
    ring
  · rw [split_slice_empty ht,measure_empty,Set.indicator_of_notMem ht]

theorem splitLocal_closed : IsClosed splitLocal := by
  have he : splitLocal = (fun p : ℝ×(Fin 2→ℝ) => ![p.1,p.2 0,p.2 1]) ⁻¹' localSet 1 := rfl
  rw [he]
  apply (localSet_closed 1).preimage
  apply continuous_pi
  intro i
  fin_cases i <;> simp <;> fun_prop

theorem local_volume_exact : volume (localSet 1)=ENNReal.ofReal (8/3) := by
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3=>ℝ) (0:Fin 3)
  have hmp := volume_preserving_piFinSuccAbove (fun _ : Fin 3=>ℝ) (0:Fin 3)
  have he : e ⁻¹' splitLocal=localSet 1 := by
    ext z
    change localOK 1 ![(e z).1,(e z).2 0,(e z).2 1] ↔ localOK 1 z
    rfl
  have hvol : volume (localSet 1)=(volume : Measure (ℝ×(Fin 2→ℝ))) splitLocal := by
    rw [←he,←hmp.map_eq,Measure.map_apply e.measurable splitLocal_closed.measurableSet]
  rw [hvol]
  change (volume.prod volume) splitLocal=_
  rw [Measure.prod_apply splitLocal_closed.measurableSet]
  simp_rw [split_slice_volume]
  rw [lintegral_indicator measurableSet_Icc]
  have hc : Continuous (fun t:ℝ=>2*(1-t^2)) := by fun_prop
  have hi : IntegrableOn (fun t:ℝ=>2*(1-t^2)) (Set.Icc (-1) 1) :=
    hc.continuousOn.integrableOn_compact isCompact_Icc
  have hnn : 0≤ᵐ[volume.restrict (Set.Icc (-1:ℝ) 1)] (fun t=>2*(1-t^2)) := by
    apply (ae_restrict_iff' measurableSet_Icc).2
    apply ae_of_all
    intro t ht
    have h := mul_nonneg (show 0≤1-t by linarith [ht.2]) (show 0≤1+t by linarith [ht.1])
    change 0≤2*(1-t^2)
    nlinarith
  rw [← ofReal_integral_eq_lintegral_ofReal hi hnn,
    integral_Icc_eq_integral_Ioc,← intervalIntegral.integral_of_le (by norm_num : (-1:ℝ)≤1)]
  congr 1
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_sub intervalIntegrable_const ((by fun_prop : Continuous (fun t:ℝ=>t^2)).intervalIntegrable _ _)]
  norm_num [intervalIntegral.integral_const,integral_pow,smul_eq_mul]

theorem spectralSet_actual :
    spectralSet = {p : ℝ×((Fin 3→ℝ)×(Fin 3→ℝ)) | positive (realize p.1 p.2.1 p.2.2)} := by
  ext p
  exact (realize_nonneg_iff p.1 p.2.1 p.2.2).symm

theorem actual_coord_volume :
    volume {p : ℝ×((Fin 3→ℝ)×(Fin 3→ℝ)) | positive (realize p.1 p.2.1 p.2.2)} =
      ENNReal.ofReal (128/63) := by
  rw [← spectralSet_actual]
  exact volume_exact local_volume_exact

theorem actual_volume_ratio :
    volume {p : ℝ×((Fin 3→ℝ)×(Fin 3→ℝ)) | positive (realize p.1 p.2.1 p.2.2)} =
      ENNReal.ofReal (5/2)*ENNReal.ofReal (256/315) := by
  rw [← spectralSet_actual]
  exact exact_ratio local_volume_exact

theorem actual_volume_strict :
    ENNReal.ofReal (256/315) <
      volume {p : ℝ×((Fin 3→ℝ)×(Fin 3→ℝ)) | positive (realize p.1 p.2.1 p.2.2)} := by
  rw [actual_coord_volume]
  norm_num

theorem strictlyPositive_realization :
    ∀ i j : Fin 8, realize 0 0 0 i j=1/8 := by
  intro i j
  rw [entry_form]
  have hx : xvec 0 0 0=(fun l : Fin 8 => if l=0 then 1 else 0) := by
    funext l
    fin_cases l <;> norm_num [xvec]
  unfold form
  rw [hx]
  simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  have hc : ∀ c : Fin 9, coeff c 0=1/8 := by decide +kernel
  rw [hc]
  norm_num

theorem nonconstant_column_zero_sum (j : Fin 8) (hj : j≠0) :
    ∑ i,Q i j=0 := by
  have h := congrArg (fun A : Matrix (Fin 8) (Fin 8) ℝ=>A 0 j) RQ
  change (R*Q) 0 j=(1:Matrix (Fin 8) (Fin 8) ℝ) 0 j at h
  rw [Matrix.mul_apply] at h
  have he : (1:Matrix (Fin 8) (Fin 8) ℝ) 0 j=0 := by simp [Matrix.one_apply,Ne.symm hj]
  rw [he] at h
  simp only [R_first,← Finset.mul_sum] at h
  linarith

theorem no_other_positive_column (j : Fin 8) (hj : j≠0) :
    ¬∀ i,0<Q i j := by
  intro hp
  have hs : 0<∑ i,Q i j := Finset.sum_pos (fun i _=>hp i) ⟨0,Finset.mem_univ _⟩
  rw [nonconstant_column_zero_sum j hj] at hs
  linarith

end
end WalshSpectratope

#print axioms WalshSpectratope.localSet
#print axioms WalshSpectratope.local_zero
#print axioms WalshSpectratope.local_monotone
#print axioms WalshSpectratope.local_scaling
#print axioms WalshSpectratope.local_volume_scaling
#print axioms WalshSpectratope.spectralSet
#print axioms WalshSpectratope.slab
#print axioms WalshSpectratope.coordMeasure
#print axioms WalshSpectratope.slab_subset
#print axioms WalshSpectratope.localSet_closed
#print axioms WalshSpectratope.slab_measurable
#print axioms WalshSpectratope.slab_volume
#print axioms WalshSpectratope.strict_large_volume
#print axioms WalshSpectratope.spectralSet_closed
#print axioms WalshSpectratope.slice_measure
#print axioms WalshSpectratope.volume_exact
#print axioms WalshSpectratope.exact_ratio
#print axioms WalshSpectratope.splitLocal
#print axioms WalshSpectratope.rect
#print axioms WalshSpectratope.halfHadamard
#print axioms WalshSpectratope.halfHadamard_apply
#print axioms WalshSpectratope.split_slice
#print axioms WalshSpectratope.split_slice_empty
#print axioms WalshSpectratope.rect_volume
#print axioms WalshSpectratope.split_slice_volume
#print axioms WalshSpectratope.splitLocal_closed
#print axioms WalshSpectratope.local_volume_exact
#print axioms WalshSpectratope.spectralSet_actual
#print axioms WalshSpectratope.actual_coord_volume
#print axioms WalshSpectratope.actual_volume_ratio
#print axioms WalshSpectratope.actual_volume_strict
#print axioms WalshSpectratope.strictlyPositive_realization
#print axioms WalshSpectratope.nonconstant_column_zero_sum
#print axioms WalshSpectratope.no_other_positive_column
