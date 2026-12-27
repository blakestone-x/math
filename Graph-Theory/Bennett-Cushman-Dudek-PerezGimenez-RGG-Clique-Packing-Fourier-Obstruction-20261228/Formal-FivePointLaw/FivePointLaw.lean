import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

open MeasureTheory Set Finset BigOperators
open scoped ENNReal
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace FivePointLaw

def cdf (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  (volume (Set.Icc (0:ℝ) 1 ∩ {u : ℝ | f u≤t})).toReal

def clamp (x : ℝ) : ℝ := max 0 (min 1 x)

theorem cdf_congr (f g : ℝ → ℝ) (t : ℝ) (h : ∀ u ∈ Set.Icc (0:ℝ) 1, f u=g u) :
    cdf f t=cdf g t := by
  unfold cdf
  congr 2
  ext u
  simp only [Set.mem_inter_iff,Set.mem_setOf_eq]
  constructor
  · rintro ⟨hu,ht⟩; exact ⟨hu,h u hu ▸ ht⟩
  · rintro ⟨hu,ht⟩; exact ⟨hu,(h u hu).symm ▸ ht⟩

theorem cdf_increasing (l h t : ℝ) (hlh : l<h) :
    cdf (fun u => l+(h-l)*u) t = clamp ((t-l)/(h-l)) := by
  have hd : 0<h-l := sub_pos.mpr hlh
  let q := (t-l)/(h-l)
  have hq : q*(h-l)=t-l := div_mul_cancel₀ _ (ne_of_gt hd)
  have heq : Set.Icc (0:ℝ) 1 ∩ {u : ℝ | l+(h-l)*u≤t} =
      Set.Icc 0 (min 1 q) := by
    ext u
    simp only [Set.mem_inter_iff,Set.mem_Icc,Set.mem_setOf_eq,le_min_iff]
    have hh : l+(h-l)*u≤t ↔ u≤q := by
      change l+(h-l)*u≤t ↔ u≤(t-l)/(h-l)
      rw [le_div_iff₀ hd]
      constructor <;> intro he <;> linarith [mul_comm (h-l) u]
    rw [hh]
    tauto
  rw [cdf,heq,Real.volume_Icc,ENNReal.toReal_ofReal']
  simp [clamp,max_comm,q]

theorem cdf_decreasing (l h t : ℝ) (hlh : l<h) :
    cdf (fun u => h-(h-l)*u) t = clamp ((t-l)/(h-l)) := by
  have hd : 0<h-l := sub_pos.mpr hlh
  let q := (h-t)/(h-l)
  have hq : q*(h-l)=h-t := div_mul_cancel₀ _ (ne_of_gt hd)
  have heq : Set.Icc (0:ℝ) 1 ∩ {u : ℝ | h-(h-l)*u≤t} =
    Set.Icc (max 0 q) 1 := by
    ext u
    simp only [Set.mem_inter_iff,Set.mem_Icc,Set.mem_setOf_eq,max_le_iff]
    have hh : h-(h-l)*u≤t ↔ q≤u := by
      change h-(h-l)*u≤t ↔ (h-t)/(h-l)≤u
      rw [div_le_iff₀ hd]
      constructor <;> intro he <;> linarith [mul_comm (h-l) u]
    rw [hh]
    tauto
  rw [cdf,heq,Real.volume_Icc,ENNReal.toReal_ofReal']
  have hh : (t-l)/(h-l)=1-q := by
    dsimp [q]
    field_simp [ne_of_gt hd]
    ring
  rw [hh]
  unfold clamp
  by_cases hq0 : q≤0
  · rw [max_eq_left hq0,min_eq_left (by linarith : 1≤1-q)]
    norm_num
  · rw [max_eq_right (le_of_not_ge hq0),min_eq_right (by linarith : 1-q≤1),max_comm]

theorem cdf_fold (k t : ℝ) (hk : 0<k) :
    cdf (fun u => |2*k*u-k|) t = clamp (t/k) := by
  let q := (k-t)/(2*k)
  have hd : 0<2*k := by positivity
  have hq : q*(2*k)=k-t := div_mul_cancel₀ _ (ne_of_gt hd)
  have hh : (k+t)/(2*k)=1-q := by
    dsimp [q]
    field_simp [ne_of_gt hk]
    ring
  have heq : Set.Icc (0:ℝ) 1 ∩ {u : ℝ | |2*k*u-k|≤t} =
    Set.Icc (max 0 q) (min 1 (1-q)) := by
    ext u
    simp only [Set.mem_inter_iff,Set.mem_Icc,Set.mem_setOf_eq,max_le_iff,le_min_iff,abs_le]
    have h1 : -t≤2*k*u-k ↔ q≤u := by
      change -t≤2*k*u-k ↔ (k-t)/(2*k)≤u
      rw [div_le_iff₀ hd]
      constructor <;> intro he <;> linarith [mul_comm (2*k) u]
    have h2 : 2*k*u-k≤t ↔ u≤1-q := by
      rw [← hh,le_div_iff₀ hd]
      constructor <;> intro he <;> linarith [mul_comm (2*k) u]
    rw [h1,h2]
    tauto
  rw [cdf,heq,Real.volume_Icc,ENNReal.toReal_ofReal']
  have hr : t/k=1-2*q := by dsimp [q]; field_simp [ne_of_gt hk]; ring
  rw [hr]
  unfold clamp
  by_cases hq0 : q≤0
  · rw [max_eq_left hq0,min_eq_left (by linarith : 1≤1-q),min_eq_left (by linarith : 1≤1-2*q)]
    norm_num
  · rw [max_eq_right (le_of_not_ge hq0),min_eq_right (by linarith : 1-q≤1),
      min_eq_right (by linarith : 1-2*q≤1)]
    rw [show 1-q-q=1-2*q by ring,max_comm]

def gridPoint (i : Fin 5) (u : ℝ) : ℝ := ![0,3*u,3-3*u,3+u,4-u] i

def gridDistance (i j : Fin 5) (u : ℝ) := |gridPoint j u-gridPoint i u|

def pos (i : Fin 5) (u : ℝ) := gridPoint i u/4

def distance (i j : Fin 5) (u : ℝ) := |pos j u-pos i u|

theorem pos_mem (i : Fin 5) (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : pos i u ∈ Set.Icc (0:ℝ) 1 := by
  fin_cases i <;> simp [pos,gridPoint,Set.mem_Icc] <;> constructor <;> linarith [hu.1,hu.2]

theorem distance_mem (i j : Fin 5) (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) :
    distance i j u ∈ Set.Icc (0:ℝ) 1 := by
  have hi := pos_mem i u hu
  have hj := pos_mem j u hu
  exact ⟨abs_nonneg _,abs_le.mpr ⟨by linarith [hi.1,hj.1,hi.2,hj.2],by linarith [hi.1,hj.1,hi.2,hj.2]⟩⟩

theorem distance_scale (i j : Fin 5) (u : ℝ) : distance i j u=gridDistance i j u/4 := by
  unfold distance pos gridDistance
  rw [← sub_div,abs_div]
  norm_num

theorem cdf_scale (i j : Fin 5) (t : ℝ) : cdf (distance i j) t=cdf (gridDistance i j) (4*t) := by
  unfold cdf
  congr 2
  ext u
  simp only [Set.mem_inter_iff,Set.mem_setOf_eq,distance_scale]
  rw [div_le_iff₀ (by norm_num : (0:ℝ)<4),mul_comm t 4]

theorem dist01 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 0 1 u = (0:ℝ)+(3-0)*u := by
  change |(3*u)-((0:ℝ))| = (0:ℝ)+(3-0)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf01 (t : ℝ) : cdf (gridDistance 0 1) t = clamp ((t-0)/(3-0)) := by
  rw [cdf_congr _ (fun u => (0:ℝ)+(3-0)*u) t dist01,cdf_increasing 0 3 t (by norm_num)]
  

theorem dist02 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 0 2 u = (3:ℝ)-(3-0)*u := by
  change |(3-3*u)-((0:ℝ))| = (3:ℝ)-(3-0)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf02 (t : ℝ) : cdf (gridDistance 0 2) t = clamp ((t-0)/(3-0)) := by
  rw [cdf_congr _ (fun u => (3:ℝ)-(3-0)*u) t dist02,cdf_decreasing 0 3 t (by norm_num)]
  

theorem dist12 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 1 2 u = |2*(3:ℝ)*u-3| := by
  change |(3-3*u)-(3*u)| = |2*(3:ℝ)*u-3|
  rw [show (3-3*u)-(3*u) = -(2*(3:ℝ)*u-3) by ring,abs_neg]

theorem cdf12 (t : ℝ) : cdf (gridDistance 1 2) t = clamp ((t-0)/(3-0)) := by
  rw [cdf_congr _ (fun u => |2*(3:ℝ)*u-3|) t dist12,cdf_fold 3 t (by norm_num)]
  norm_num

theorem dist03 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 0 3 u = (3:ℝ)+(4-3)*u := by
  change |(3+u)-((0:ℝ))| = (3:ℝ)+(4-3)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf03 (t : ℝ) : cdf (gridDistance 0 3) t = clamp ((t-3)/(4-3)) := by
  rw [cdf_congr _ (fun u => (3:ℝ)+(4-3)*u) t dist03,cdf_increasing 3 4 t (by norm_num)]
  

theorem dist04 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 0 4 u = (4:ℝ)-(4-3)*u := by
  change |(4-u)-((0:ℝ))| = (4:ℝ)-(4-3)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf04 (t : ℝ) : cdf (gridDistance 0 4) t = clamp ((t-3)/(4-3)) := by
  rw [cdf_congr _ (fun u => (4:ℝ)-(4-3)*u) t dist04,cdf_decreasing 3 4 t (by norm_num)]
  

theorem dist13 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 1 3 u = (3:ℝ)-(3-1)*u := by
  change |(3+u)-(3*u)| = (3:ℝ)-(3-1)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf13 (t : ℝ) : cdf (gridDistance 1 3) t = clamp ((t-1)/(3-1)) := by
  rw [cdf_congr _ (fun u => (3:ℝ)-(3-1)*u) t dist13,cdf_decreasing 1 3 t (by norm_num)]
  

theorem dist24 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 2 4 u = (1:ℝ)+(3-1)*u := by
  change |(4-u)-(3-3*u)| = (1:ℝ)+(3-1)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf24 (t : ℝ) : cdf (gridDistance 2 4) t = clamp ((t-1)/(3-1)) := by
  rw [cdf_congr _ (fun u => (1:ℝ)+(3-1)*u) t dist24,cdf_increasing 1 3 t (by norm_num)]
  

theorem dist14 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 1 4 u = (4:ℝ)-(4-0)*u := by
  change |(4-u)-(3*u)| = (4:ℝ)-(4-0)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf14 (t : ℝ) : cdf (gridDistance 1 4) t = clamp ((t-0)/(4-0)) := by
  rw [cdf_congr _ (fun u => (4:ℝ)-(4-0)*u) t dist14,cdf_decreasing 0 4 t (by norm_num)]
  

theorem dist23 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 2 3 u = (0:ℝ)+(4-0)*u := by
  change |(3+u)-(3-3*u)| = (0:ℝ)+(4-0)*u
  rw [abs_of_nonneg (by linarith [hu.1,hu.2])]
  ring

theorem cdf23 (t : ℝ) : cdf (gridDistance 2 3) t = clamp ((t-0)/(4-0)) := by
  rw [cdf_congr _ (fun u => (0:ℝ)+(4-0)*u) t dist23,cdf_increasing 0 4 t (by norm_num)]
  

theorem dist34 (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : gridDistance 3 4 u = |2*(1:ℝ)*u-1| := by
  change |(4-u)-(3+u)| = |2*(1:ℝ)*u-1|
  rw [show (4-u)-(3+u) = -(2*(1:ℝ)*u-1) by ring,abs_neg]

theorem cdf34 (t : ℝ) : cdf (gridDistance 3 4) t = clamp ((t-0)/(1-0)) := by
  rw [cdf_congr _ (fun u => |2*(1:ℝ)*u-1|) t dist34,cdf_fold 1 t (by norm_num)]
  norm_num

def pairs : Finset (Fin 5 × Fin 5) := univ.filter (fun p => p.1<p.2)

theorem pairs_eq : pairs = {(0,1),(0,2),(1,2),(0,3),(0,4),(1,3),(2,4),(1,4),(2,3),(3,4)} := by decide

theorem pair_count : pairs.card=10 := by decide

def pooledCDF (t : ℝ) : ℝ := (1/10)*∑ p ∈ pairs,cdf (distance p.1 p.2) t

def pooledGridCDF (t : ℝ) : ℝ := (1/10)*∑ p ∈ pairs,cdf (gridDistance p.1 p.2) t

theorem pooled_scale (t : ℝ) : pooledCDF t=pooledGridCDF (4*t) := by
  unfold pooledCDF pooledGridCDF
  simp_rw [cdf_scale]

theorem pooled_grid_formula (t : ℝ) : pooledGridCDF t =
   (1/10)*(3*clamp (t/3)+2*clamp (t-3)+2*clamp ((t-1)/2)+2*clamp (t/4)+clamp t) := by
  unfold pooledGridCDF
  rw [pairs_eq]
  simp [cdf01,cdf02,cdf12,cdf03,cdf04,cdf13,cdf24,cdf14,cdf23,cdf34]
  ring

theorem pooled_grid_uniform (t : ℝ) (ht0 : 0≤t) (ht4 : t≤4) :
    pooledGridCDF t=t/4 := by
  rw [pooled_grid_formula]
  unfold clamp
  by_cases h1 : t≤1
  · rw [min_eq_right (by linarith : t/3≤1), max_eq_right (by positivity : 0≤t/3),
      min_eq_right (by linarith : t-3≤1),max_eq_left (by linarith : t-3≤0),
      min_eq_right (by linarith : (t-1)/2≤1),max_eq_left (by linarith : (t-1)/2≤0),
      min_eq_right (by linarith : t/4≤1),max_eq_right (by positivity : 0≤t/4),
      min_eq_right h1,max_eq_right ht0]
    ring
  · by_cases h3 : t≤3
    · rw [min_eq_right (by linarith : t/3≤1),max_eq_right (by positivity : 0≤t/3),
        min_eq_right (by linarith : t-3≤1),max_eq_left (by linarith : t-3≤0),
        min_eq_right (by linarith : (t-1)/2≤1),max_eq_right (by linarith : 0≤(t-1)/2),
        min_eq_right (by linarith : t/4≤1),max_eq_right (by positivity : 0≤t/4),
        min_eq_left (by linarith : 1≤t),max_eq_right (by norm_num : (0:ℝ)≤1)]
      ring
    · rw [min_eq_left (by linarith : 1≤t/3),max_eq_right (by norm_num : (0:ℝ)≤1),
        min_eq_right (by linarith : t-3≤1),max_eq_right (by linarith : 0≤t-3),
        min_eq_left (by linarith : 1≤(t-1)/2),
        min_eq_right (by linarith : t/4≤1),max_eq_right (by positivity : 0≤t/4),
        min_eq_left (by linarith : 1≤t)]
      norm_num
      ring

theorem pooled_uniform (t : ℝ) (ht : t∈Set.Icc (0:ℝ) 1) : pooledCDF t=t := by
  rw [pooled_scale,pooled_grid_uniform (4*t) (by linarith [ht.1]) (by linarith [ht.2])]
  ring

theorem distance_cdf_below (i j : Fin 5) (t : ℝ) (ht : t<0) : cdf (distance i j) t=0 := by
  have he : Set.Icc (0:ℝ) 1 ∩ {u : ℝ | distance i j u≤t} = ∅ := by
    ext u
    simp only [Set.mem_inter_iff,Set.mem_empty_iff_false,Set.mem_setOf_eq,iff_false]
    rintro ⟨hu,hd⟩
    have h := (distance_mem i j u hu).1
    linarith
  simp [cdf,he]

theorem distance_cdf_above (i j : Fin 5) (t : ℝ) (ht : 1≤t) : cdf (distance i j) t=1 := by
  have he : Set.Icc (0:ℝ) 1 ∩ {u : ℝ | distance i j u≤t} = Set.Icc (0:ℝ) 1 := by
    ext u
    simp only [Set.mem_inter_iff,Set.mem_setOf_eq]
    exact ⟨And.left,fun hu => ⟨hu,(distance_mem i j u hu).2.trans ht⟩⟩
  simp [cdf,he,Real.volume_Icc]

theorem pooled_uniform_all (t : ℝ) : pooledCDF t=clamp t := by
  by_cases h0 : t<0
  · simp [pooledCDF,distance_cdf_below _ _ t h0,clamp,min_eq_right (by linarith : t≤1),
      max_eq_left h0.le]
  · by_cases h1 : 1≤t
    · simp [pooledCDF,distance_cdf_above _ _ t h1,pair_count,clamp,min_eq_left h1]
    · have ht : t∈Set.Icc (0:ℝ) 1 := ⟨le_of_not_gt h0,le_of_not_ge h1⟩
      rw [pooled_uniform t ht]
      simp [clamp,min_eq_right ht.2,max_eq_right ht.1]

def unitLaw : Measure ℝ := volume.restrict (Set.Icc (0:ℝ) 1)

theorem pos_continuous (i : Fin 5) : Continuous (pos i) := by
  change Continuous (fun u => pos i u)
  fin_cases i <;> simp [pos,gridPoint] <;> fun_prop

theorem distance_continuous (i j : Fin 5) : Continuous (distance i j) :=
  ( (pos_continuous j).sub (pos_continuous i)).abs

def edgeLaw (i j : Fin 5) : Measure ℝ := Measure.map (distance i j) unitLaw

def averageLaw : Measure ℝ := (1/10:ℝ≥0∞) • ∑ p ∈ pairs, edgeLaw p.1 p.2

theorem unitLaw_finite : IsFiniteMeasure unitLaw := by unfold unitLaw; infer_instance

theorem edgeLaw_finite (i j : Fin 5) : IsFiniteMeasure (edgeLaw i j) := by
  letI := unitLaw_finite
  unfold edgeLaw
  infer_instance

theorem edgeLaw_cdf (i j : Fin 5) (t : ℝ) : (edgeLaw i j (Set.Iic t)).toReal = cdf (distance i j) t := by
  unfold edgeLaw unitLaw cdf
  rw [Measure.map_apply (distance_continuous i j).measurable measurableSet_Iic,
    Measure.restrict_apply ((distance_continuous i j).measurable measurableSet_Iic),Set.inter_comm]
  rfl

theorem unitLaw_cdf (t : ℝ) : (unitLaw (Set.Iic t)).toReal=clamp t := by
  have hh := cdf_increasing 0 1 t (by norm_num)
  simp only [sub_zero,one_mul,zero_add,div_one] at hh
  unfold unitLaw
  rw [Measure.restrict_apply measurableSet_Iic,Set.inter_comm]
  exact hh

theorem averageLaw_cdf (t : ℝ) : (averageLaw (Set.Iic t)).toReal=pooledCDF t := by
  unfold averageLaw pooledCDF
  rw [Measure.smul_apply,Measure.finset_sum_apply,smul_eq_mul,ENNReal.toReal_mul,ENNReal.toReal_sum]
  · norm_num [edgeLaw_cdf]
  · intro p _
    letI := edgeLaw_finite p.1 p.2
    exact measure_ne_top _ _

theorem averageLaw_finite : IsFiniteMeasure averageLaw := by
  constructor
  unfold averageLaw
  rw [Measure.smul_apply,Measure.finset_sum_apply]
  apply ENNReal.mul_lt_top (by norm_num)
  exact ENNReal.sum_lt_top.mpr (fun p _ => by
    letI := edgeLaw_finite p.1 p.2
    exact measure_lt_top _ _)

theorem exact_uniform_measure : averageLaw=unitLaw := by
  letI := averageLaw_finite
  letI := unitLaw_finite
  apply Measure.ext_of_Iic
  intro t
  apply (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).1
  rw [averageLaw_cdf,unitLaw_cdf,pooled_uniform_all]

theorem integral_identity (f : ℝ → ℝ) (hf : Continuous f) :
    (1/10)*(∑ p ∈ pairs, ∫ u, f (distance p.1 p.2 u) ∂unitLaw) =
      ∫ u, f u ∂unitLaw := by
  have hInt (p : Fin 5 × Fin 5) : Integrable f (edgeLaw p.1 p.2) := by
    unfold edgeLaw
    apply (integrable_map_measure hf.aestronglyMeasurable (distance_continuous p.1 p.2).measurable.aemeasurable).2
    exact (hf.comp (distance_continuous p.1 p.2)).continuousOn.integrableOn_compact isCompact_Icc
  calc
    _ = (1/10)*(∑ p ∈ pairs, ∫ u, f u ∂edgeLaw p.1 p.2) := by
      congr 1
      apply sum_congr rfl
      intro p _
      unfold edgeLaw
      rw [integral_map (distance_continuous p.1 p.2).measurable.aemeasurable hf.aestronglyMeasurable]
    _ = ∫ u, f u ∂averageLaw := by
      unfold averageLaw
      rw [integral_smul_measure,integral_finset_sum_measure (fun p _ => hInt p)]
      norm_num [smul_eq_mul]
    _ = _ := by rw [exact_uniform_measure]

theorem interval_integral_identity (f : ℝ → ℝ) (hf : Continuous f) :
    (1/10)*(∑ p ∈ pairs, ∫ u in (0:ℝ)..1, f (distance p.1 p.2 u)) =
      ∫ u in (0:ℝ)..1, f u := by
  simp only [intervalIntegral.integral_of_le (by norm_num : (0:ℝ)≤1),← integral_Icc_eq_integral_Ioc]
  exact integral_identity f hf

theorem unitLaw_mass : unitLaw Set.univ=1 := by
  simp [unitLaw,Real.volume_Icc]

theorem averageLaw_mass : averageLaw Set.univ=1 := by rw [exact_uniform_measure,unitLaw_mass]

end FivePointLaw

#print axioms FivePointLaw.cdf
#print axioms FivePointLaw.clamp
#print axioms FivePointLaw.cdf_congr
#print axioms FivePointLaw.cdf_increasing
#print axioms FivePointLaw.cdf_decreasing
#print axioms FivePointLaw.cdf_fold
#print axioms FivePointLaw.gridPoint
#print axioms FivePointLaw.gridDistance
#print axioms FivePointLaw.pos
#print axioms FivePointLaw.distance
#print axioms FivePointLaw.pos_mem
#print axioms FivePointLaw.distance_mem
#print axioms FivePointLaw.distance_scale
#print axioms FivePointLaw.cdf_scale
#print axioms FivePointLaw.dist01
#print axioms FivePointLaw.cdf01
#print axioms FivePointLaw.dist02
#print axioms FivePointLaw.cdf02
#print axioms FivePointLaw.dist12
#print axioms FivePointLaw.cdf12
#print axioms FivePointLaw.dist03
#print axioms FivePointLaw.cdf03
#print axioms FivePointLaw.dist04
#print axioms FivePointLaw.cdf04
#print axioms FivePointLaw.dist13
#print axioms FivePointLaw.cdf13
#print axioms FivePointLaw.dist24
#print axioms FivePointLaw.cdf24
#print axioms FivePointLaw.dist14
#print axioms FivePointLaw.cdf14
#print axioms FivePointLaw.dist23
#print axioms FivePointLaw.cdf23
#print axioms FivePointLaw.dist34
#print axioms FivePointLaw.cdf34
#print axioms FivePointLaw.pairs
#print axioms FivePointLaw.pairs_eq
#print axioms FivePointLaw.pair_count
#print axioms FivePointLaw.pooledCDF
#print axioms FivePointLaw.pooledGridCDF
#print axioms FivePointLaw.pooled_scale
#print axioms FivePointLaw.pooled_grid_formula
#print axioms FivePointLaw.pooled_grid_uniform
#print axioms FivePointLaw.pooled_uniform
#print axioms FivePointLaw.distance_cdf_below
#print axioms FivePointLaw.distance_cdf_above
#print axioms FivePointLaw.pooled_uniform_all
#print axioms FivePointLaw.unitLaw
#print axioms FivePointLaw.pos_continuous
#print axioms FivePointLaw.distance_continuous
#print axioms FivePointLaw.edgeLaw
#print axioms FivePointLaw.averageLaw
#print axioms FivePointLaw.unitLaw_finite
#print axioms FivePointLaw.edgeLaw_finite
#print axioms FivePointLaw.edgeLaw_cdf
#print axioms FivePointLaw.unitLaw_cdf
#print axioms FivePointLaw.averageLaw_cdf
#print axioms FivePointLaw.averageLaw_finite
#print axioms FivePointLaw.exact_uniform_measure
#print axioms FivePointLaw.integral_identity
#print axioms FivePointLaw.interval_integral_identity
#print axioms FivePointLaw.unitLaw_mass
#print axioms FivePointLaw.averageLaw_mass
