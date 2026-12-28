import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Topology.Order.Compact
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic
open scoped BigOperators Topology
open MeasureTheory Filter Set
namespace PowerBiasFinite
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false

variable {ι:Type*} [Fintype ι] [Nonempty ι] [DecidableEq ι]

def kernel (w:ℝ) (k u:ι→ℝ) (y:ℝ) :=
  Real.exp (w*y-w*∑i:ι,Real.exp (u i+k i*y)/k i)
def Z (w:ℝ) (k u:ι→ℝ) := ∫ y:ℝ,kernel w k u y
def moment (w:ℝ) (k u:ι→ℝ) (i:ι) :=
  (∫y:ℝ,Real.exp (k i*y)*kernel w k u y)/Z w k u
def singleKernel (w c k y:ℝ) := Real.exp (w*y-c*Real.exp (k*y))

theorem singleKernel_integrable {w c k:ℝ} (hw:0<w) (hc:0<c) (hk:0<k) :
    Integrable (singleKernel w c k) := by
  let R:=Real.log ((w+1)/(c*k))/k
  have hR : c*Real.exp (k*R)=(w+1)/k := by
    unfold R
    rw [show k*(Real.log ((w+1)/(c*k))/k)=Real.log ((w+1)/(c*k)) by field_simp,
        Real.exp_log (by positivity)]
    field_simp
  let C:ℝ:=(w+1)*R-(w+1)/k
  have hneg (y:ℝ):singleKernel w c k y≤Real.exp (-y+C):=by
    have h:=mul_le_mul_of_nonneg_left (Real.add_one_le_exp (k*y-k*R)) (show 0≤c*Real.exp (k*R) by positivity)
    have h1:c*Real.exp (k*R)*Real.exp (k*y-k*R)=c*Real.exp (k*y):=by
      rw [mul_assoc,←Real.exp_add,show k*R+(k*y-k*R)=k*y by ring]
    rw [h1,hR] at h
    have h2 : (w+1)/k*(k*y-k*R+1)=(w+1)*y-(w+1)*R+(w+1)/k:=by field_simp
    rw [h2] at h
    unfold singleKernel C
    exact Real.exp_le_exp.mpr (by linarith)
  have hpos (y:ℝ):singleKernel w c k y≤Real.exp (w*y):=by
    unfold singleKernel
    apply Real.exp_le_exp.mpr
    exact sub_le_self _ (by positivity)
  have hm:Measurable (singleKernel w c k):=by unfold singleKernel;fun_prop
  have hI1:IntegrableOn (singleKernel w c k) (Iic 0):=
    (integrableOn_exp_mul_Iic hw 0).mono' hm.aestronglyMeasurable
      (Eventually.of_forall (fun y=>by rw [Real.norm_eq_abs,abs_of_pos (show 0<singleKernel w c k y from Real.exp_pos _)];exact hpos y))
  have hI2:IntegrableOn (singleKernel w c k) (Ioi 0):=by
    have hI:IntegrableOn (fun y:ℝ=>Real.exp (-y+C)) (Ioi 0):=by
      simp_rw [Real.exp_add]
      exact (integrableOn_exp_neg_Ioi 0).mul_const (Real.exp C)
    exact hI.mono' hm.aestronglyMeasurable
      (Eventually.of_forall (fun y=>by rw [Real.norm_eq_abs,abs_of_pos (show 0<singleKernel w c k y from Real.exp_pos _)];exact hneg y))
  have h:=hI1.union hI2
  rw [Iic_union_Ioi,integrableOn_univ] at h
  exact h

theorem kernel_positive (w:ℝ) (k u:ι→ℝ) (y:ℝ) : 0<kernel w k u y:=Real.exp_pos _
theorem kernel_continuous_y (w:ℝ) (k u:ι→ℝ) : Continuous (kernel w k u) := by unfold kernel;fun_prop
theorem kernel_continuous_u (w:ℝ) (k:ι→ℝ) (y:ℝ) : Continuous (fun u:ι→ℝ=>kernel w k u y) := by unfold kernel;fun_prop

theorem kernel_bound (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (i:ι) (d:ℝ)
    (hd:d≤u i) (y:ℝ) :
    kernel w k u y≤singleKernel w (w*Real.exp d/k i) (k i) y := by
  have hsum:Real.exp (u i+k i*y)/k i≤∑j:ι,Real.exp (u j+k j*y)/k j:=
    Finset.single_le_sum (f:=fun j=>Real.exp (u j+k j*y)/k j) (fun j hj=>div_nonneg (Real.exp_nonneg _) (hk j).le) (Finset.mem_univ i)
  have he:Real.exp (d+k i*y)≤Real.exp (u i+k i*y):=Real.exp_le_exp.mpr (by linarith)
  have hp:=div_le_div_of_nonneg_right he (hk i).le
  have hm:=mul_le_mul_of_nonneg_left (hp.trans hsum) hw.le
  unfold kernel singleKernel
  rw [Real.exp_add] at hm
  apply Real.exp_le_exp.mpr
  linarith [show w*(Real.exp d*Real.exp (k i*y)/k i)=w*Real.exp d/k i*Real.exp (k i*y) by ring]

theorem kernel_integrable (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) :
    Integrable (kernel w k u) := by
  let i:ι:=Classical.choice (inferInstance:Nonempty ι)
  have hc:0<w*Real.exp (u i)/k i:=div_pos (mul_pos hw (Real.exp_pos _)) (hk i)
  exact (singleKernel_integrable hw hc (hk i)).mono' (kernel_continuous_y w k u).aestronglyMeasurable
    (Eventually.of_forall (fun y=>by
      rw [Real.norm_eq_abs,abs_of_pos (kernel_positive w k u y)]
      exact kernel_bound w k u hw hk i (u i) le_rfl y))

theorem Z_positive (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) : 0<Z w k u := by
  unfold Z
  exact integral_pos_of_integrable_nonneg_nonzero (kernel_continuous_y w k u)
    (kernel_integrable w k u hw hk) (fun y=>(kernel_positive w k u y).le)
    (show kernel w k u 0≠0 from (kernel_positive w k u 0).ne')

theorem Z_continuous (w:ℝ) (k:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) :
    Continuous (Z w k) := by
  rw [continuous_iff_continuousAt]
  intro u
  let i:ι:=Classical.choice (inferInstance:Nonempty ι)
  let d:=u i-1
  have hc:0<w*Real.exp d/k i:=div_pos (mul_pos hw (Real.exp_pos _)) (hk i)
  unfold Z
  apply continuousAt_of_dominated (bound:=singleKernel w (w*Real.exp d/k i) (k i))
  · exact Eventually.of_forall (fun v=>(kernel_continuous_y w k v).aestronglyMeasurable)
  · have hU : ∀ᶠ v in 𝓝 u,d≤v i:=by
      have hc:ContinuousAt (fun v:ι→ℝ=>v i) u:=(continuous_apply i).continuousAt
      exact hc.tendsto.eventually (eventually_ge_nhds (by dsimp [d];linarith : d<u i))
    filter_upwards [hU] with v hv
    exact Eventually.of_forall (fun y=>by
      rw [Real.norm_eq_abs,abs_of_pos (kernel_positive w k v y)]
      exact kernel_bound w k v hw hk i d hv y)
  · exact singleKernel_integrable hw hc (hk i)
  · exact Eventually.of_forall (fun y=>(kernel_continuous_u w k y).continuousAt)

def linearTerm (w:ℝ) (k psi u:ι→ℝ):ℝ := w*∑i:ι,psi i*u i/k i
def objective (w:ℝ) (k psi u:ι→ℝ):ℝ := Real.log (Z w k u)+linearTerm w k psi u

theorem objective_continuous (w:ℝ) (k psi:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) :
    Continuous (objective w k psi) := by
  unfold objective linearTerm
  exact ((Z_continuous w k hw hk).log (fun u=>(Z_positive w k u hw hk).ne')).add (by fun_prop)

def shifted (k u:ι→ℝ) (c:ℝ) (i:ι):ℝ := u i+c*k i

theorem kernel_shift (w:ℝ) (k u:ι→ℝ) (c y:ℝ) :
    kernel w k (shifted k u c) y=Real.exp (-w*c)*kernel w k u (y+c) := by
  unfold kernel shifted
  rw [←Real.exp_add]
  congr 1
  have hsum : (∑i:ι,Real.exp (u i+c*k i+k i*y)/k i)=
      ∑i:ι,Real.exp (u i+k i*(y+c))/k i := by
    apply Finset.sum_congr rfl
    intro i hi
    congr 2
    ring
  rw [hsum]
  ring

theorem Z_shift (w:ℝ) (k u:ι→ℝ) (c:ℝ) :
    Z w k (shifted k u c)=Real.exp (-w*c)*Z w k u := by
  unfold Z
  simp_rw [kernel_shift]
  rw [integral_const_mul,integral_add_right_eq_self]

theorem objective_shift (w:ℝ) (k psi u:ι→ℝ) (c:ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hpsi:∑i:ι,psi i=1) :
    objective w k psi (shifted k u c)=objective w k psi u := by
  unfold objective linearTerm shifted
  rw [show (fun i=>u i+c*k i)=shifted k u c from rfl,Z_shift,
    Real.log_mul (Real.exp_pos _).ne' (Z_positive w k u hw hk).ne',Real.log_exp]
  have hsum : (∑i:ι,psi i*(u i+c*k i)/k i)=
      (∑i:ι,psi i*u i/k i)+c*(∑i:ι,psi i) := by
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    field_simp [(hk i).ne']
  rw [hsum,hpsi]
  ring

def gauge : Set (ι→ℝ) := {u | (∀i,u i≤0) ∧ ∃i,u i=0}

theorem gauge_zero : (0:ι→ℝ)∈(gauge (ι:=ι)) := by
  exact ⟨fun i=>le_rfl,Classical.choice (inferInstance:Nonempty ι),rfl⟩

theorem gauge_closed : IsClosed (gauge (ι:=ι)) := by
  have he : (gauge (ι:=ι))=(⋂i:ι,{u:ι→ℝ|u i≤0})∩(⋃i:ι,{u:ι→ℝ|u i=0}):=by
    ext u
    simp [gauge]
  rw [he]
  apply IsClosed.inter
  · exact isClosed_iInter (fun i=>isClosed_le (continuous_apply i) continuous_const)
  · exact isClosed_iUnion_of_finite (fun i=>isClosed_eq (continuous_apply i) continuous_const)

theorem exists_gauge_shift (k u:ι→ℝ) (hk:∀i,0<k i) :
    ∃c:ℝ,shifted k u c∈(gauge (ι:=ι)) := by
  obtain ⟨j,hj,hmax⟩:=Finset.exists_max_image (Finset.univ:Finset ι) (fun i=>u i/k i) Finset.univ_nonempty
  refine ⟨-(u j/k j),?_⟩
  constructor
  · intro i
    have h:=hmax i (Finset.mem_univ i)
    have hh: u i≤u j/k j*k i:=(div_le_iff₀ (hk i)).mp h
    unfold shifted
    linarith
  · refine ⟨j,?_⟩
    unfold shifted
    field_simp [(hk j).ne']
    ring

def gaugeCap (w:ℝ) (k:ι→ℝ) :=
  ∑i:ι,∫ y:ℝ,singleKernel w (w/k i) (k i) y

theorem single_integral_positive (w c k:ℝ) (hw:0<w) (hc:0<c) (hk:0<k) :
    0<∫ y:ℝ,singleKernel w c k y := by
  apply integral_pos_of_integrable_nonneg_nonzero (f:=singleKernel w c k) (x:=0)
  · unfold singleKernel
    fun_prop
  · exact singleKernel_integrable hw hc hk
  · intro y
    exact (Real.exp_pos _).le
  · exact (Real.exp_pos _).ne'

theorem gaugeCap_positive (w:ℝ) (k:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) :
    0<gaugeCap w k := by
  unfold gaugeCap
  exact Finset.sum_pos (fun i hi=>single_integral_positive w (w/k i) (k i) hw (div_pos hw (hk i)) (hk i)) Finset.univ_nonempty

theorem gaugeCap_bound (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i)
    (hu:u∈(gauge (ι:=ι))) : Z w k u≤gaugeCap w k := by
  obtain ⟨i,hi⟩:=hu.2
  have hb (y:ℝ):kernel w k u y≤singleKernel w (w/k i) (k i) y:=by
    have h:=kernel_bound w k u hw hk i 0 (by rw [hi]) y
    simpa using h
  have h:=integral_mono (kernel_integrable w k u hw hk)
    (singleKernel_integrable hw (div_pos hw (hk i)) (hk i)) hb
  exact h.trans (Finset.single_le_sum (f:=fun i=>∫ y:ℝ,singleKernel w (w/k i) (k i) y)
    (fun j hj=>(single_integral_positive w (w/k j) (k j) hw (div_pos hw (hk j)) (hk j)).le) (Finset.mem_univ i))

theorem gauge_linear_bound (w:ℝ) (k psi u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i)
    (hu:u∈(gauge (ι:=ι))) (i:ι) :
    linearTerm w k psi u≤(w*psi i/k i)*u i := by
  have hsum: (∑j:ι,psi j*u j/k j)≤psi i*u i/k i:=by
    have h:=Finset.single_le_sum (f:=fun j=> -(psi j*u j/k j))
      (fun j hj=>neg_nonneg.mpr (div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (hp j).le (hu.1 j)) (hk j).le)) (Finset.mem_univ i)
    rw [Finset.sum_neg_distrib] at h
    linarith
  unfold linearTerm
  have h:=mul_le_mul_of_nonneg_left hsum hw.le
  convert h using 1;ring

theorem gauge_superlevel_bound (w:ℝ) (k psi u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i)
    (hu:u∈(gauge (ι:=ι))) (hlev:objective w k psi 0≤objective w k psi u) (i:ι) :
    (objective w k psi 0-Real.log (gaugeCap w k))/(w*psi i/k i)≤u i := by
  have hZ:=Real.strictMonoOn_log.monotoneOn (Z_positive w k u hw hk) (gaugeCap_positive w k hw hk) (gaugeCap_bound w k u hw hk hu)
  have hL:=gauge_linear_bound w k psi u hw hk hp hu i
  have hcoef:0<w*psi i/k i:=div_pos (mul_pos hw (hp i)) (hk i)
  apply (div_le_iff₀ hcoef).mpr
  unfold objective at hlev ⊢
  linarith

theorem actual_objective_maximum (w:ℝ) (k psi:ι→ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i) (hpsi:∑i:ι,psi i=1) :
    ∃u:ι→ℝ,∀v:ι→ℝ,objective w k psi v≤objective w k psi u := by
  let lower:ι→ℝ:=fun i=>min 0 ((objective w k psi 0-Real.log (gaugeCap w k))/(w*psi i/k i))
  let K:Set (ι→ℝ):=Icc lower 0∩gauge
  have hK:IsCompact K:=isCompact_Icc.inter_right gauge_closed
  have hzero:(0:ι→ℝ)∈K:=⟨⟨fun i=>min_le_left _ _,le_rfl⟩,gauge_zero⟩
  obtain ⟨u,hu,hm⟩:=hK.exists_isMaxOn ⟨0,hzero⟩ (objective_continuous w k psi hw hk).continuousOn
  refine ⟨u,?_⟩
  intro v
  obtain ⟨c,hg⟩:=exists_gauge_shift k v hk
  have hshift:=objective_shift w k psi v c hw hk hpsi
  by_cases hlev:objective w k psi 0≤objective w k psi (shifted k v c)
  · have hv:shifted k v c∈K:=by
      refine ⟨⟨?_,?_⟩,hg⟩
      · intro i
        exact (min_le_right _ _).trans (gauge_superlevel_bound w k psi _ hw hk hp hg hlev i)
      · exact hg.1
    rw [←hshift]
    exact hm hv
  · rw [←hshift]
    exact (le_of_not_ge hlev).trans (hm hzero)

def perturb (u:ι→ℝ) (i:ι) (t:ℝ) (j:ι) :=
  if j=i then u j+t else u j

theorem perturb_zero (u:ι→ℝ) (i:ι) : perturb u i 0=u := by
  funext j
  simp [perturb]

theorem kernel_perturb_derivative (w:ℝ) (k u:ι→ℝ) (i:ι) (t y:ℝ) (_hk:∀i,0<k i) :
    HasDerivAt (fun t=>kernel w k (perturb u i t) y)
      ((-w/k i)*Real.exp (u i+t+k i*y)*kernel w k (perturb u i t) y) t := by
  let C:=∑j∈Finset.univ.erase i,Real.exp (u j+k j*y)/k j
  have hsum (z:ℝ):(∑j:ι,Real.exp (perturb u i z j+k j*y)/k j)=
      C+Real.exp (u i+z+k i*y)/k i := by
    rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i)]
    congr 1
    · unfold C
      apply Finset.sum_congr rfl
      intro j hj
      rw [show perturb u i z j=u j by simp [perturb,(Finset.mem_erase.mp hj).1]]
    · simp [perturb]
  have he:HasDerivAt (fun z:ℝ=>Real.exp (u i+z+k i*y)) (Real.exp (u i+t+k i*y)) t := by
    have h1:=((hasDerivAt_id t).const_add (u i)).add_const (k i*y)
    simpa using (Real.hasDerivAt_exp (u i+t+k i*y)).comp t h1
  have hd:=(((he.div_const (k i)).const_add C).const_mul w).const_sub (w*y)
  have h:= (Real.hasDerivAt_exp (w*y-w*(C+Real.exp (u i+t+k i*y)/k i))).comp t hd
  convert h using 1
  · funext z
    unfold kernel
    rw [hsum]
    simp [Function.comp_apply]
  · unfold kernel
    rw [hsum]
    ring

theorem kernel_perturb_bound (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (i:ι)
    (t y:ℝ) (ht:t∈Ioo (-1:ℝ) 1) :
    ‖(-w/k i)*Real.exp (u i+t+k i*y)*kernel w k (perturb u i t) y‖ ≤
    (w/k i)*Real.exp (u i+1)*singleKernel (w+k i) (w*Real.exp (u i-1)/k i) (k i) y := by
  have h1 : Real.exp (u i+t+k i*y)≤Real.exp (u i+1)*Real.exp (k i*y):=by
    rw [←Real.exp_add]
    exact Real.exp_le_exp.mpr (by linarith [ht.2])
  have h2:=kernel_bound w k (perturb u i t) hw hk i (u i-1)
    (by simp [perturb];linarith [ht.1]) y
  have hp:0<w/k i:=div_pos hw (hk i)
  have hp2:=kernel_positive w k (perturb u i t) y
  have hneg:(-w/k i)*Real.exp (u i+t+k i*y)*kernel w k (perturb u i t) y≤0:=by
    exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg (by rw [neg_div];exact neg_nonpos.mpr hp.le) (Real.exp_nonneg _)) hp2.le
  rw [Real.norm_eq_abs,abs_of_nonpos hneg]
  have hm:=mul_le_mul h1 h2 hp2.le (mul_nonneg (Real.exp_nonneg _) (Real.exp_nonneg _))
  have hm2:=mul_le_mul_of_nonneg_left hm hp.le
  have he:Real.exp (k i*y)*singleKernel w (w*Real.exp (u i-1)/k i) (k i) y=
      singleKernel (w+k i) (w*Real.exp (u i-1)/k i) (k i) y:=by
    unfold singleKernel
    rw [←Real.exp_add]
    congr 1
    ring
  calc
    _ = (w/k i)*(Real.exp (u i+t+k i*y)*kernel w k (perturb u i t) y):=by ring
    _ ≤ _:= by
      convert hm2 using 1
      rw [←he]
      ring

theorem Z_coordinate_derivative (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (i:ι) :
    HasDerivAt (fun t=>Z w k (perturb u i t))
      ((-w/k i)*Real.exp (u i)*(∫ y:ℝ,Real.exp (k i*y)*kernel w k u y)) 0 := by
  let F:=fun t y=>kernel w k (perturb u i t) y
  let F':=fun t y=>(-w/k i)*Real.exp (u i+t+k i*y)*kernel w k (perturb u i t) y
  let bound:ℝ→ℝ:=fun y=>(w/k i)*Real.exp (u i+1)*singleKernel (w+k i) (w*Real.exp (u i-1)/k i) (k i) y
  have hb:Integrable bound:=by
    unfold bound
    exact (singleKernel_integrable (by linarith [hk i] : 0<w+k i)
      (div_pos (mul_pos hw (Real.exp_pos _)) (hk i)) (hk i)).const_mul _
  have hF : ∀ᶠ t in 𝓝 (0:ℝ), AEStronglyMeasurable (F t) volume := Eventually.of_forall
    (fun t=>(kernel_continuous_y w k (perturb u i t)).aestronglyMeasurable)
  have hF0:Integrable (F 0):=kernel_integrable w k (perturb u i 0) hw hk
  have hF'0:AEStronglyMeasurable (F' 0) volume:=by
    have hc:Continuous (F' 0):=by unfold F' kernel;fun_prop
    exact hc.aestronglyMeasurable
  have hh:=hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F:=F) (F':=F') (bound:=bound) (Ioo_mem_nhds (by norm_num : (-1:ℝ)<0) (by norm_num : (0:ℝ)<1))
    hF hF0 hF'0
    (Eventually.of_forall (fun y t ht=>kernel_perturb_bound w k u hw hk i t y ht)) hb
    (Eventually.of_forall (fun y t ht=>kernel_perturb_derivative w k u i t y hk))
  convert hh.2 using 1
  unfold F'
  rw [perturb_zero]
  have he : (fun y:ℝ=>(-w/k i)*Real.exp (u i+0+k i*y)*kernel w k u y)=
      (fun y:ℝ=>((-w/k i)*Real.exp (u i))*(Real.exp (k i*y)*kernel w k u y)):=by
    funext y
    rw [add_zero,Real.exp_add]
    ring
  rw [he,integral_const_mul]

theorem linearTerm_perturb (w:ℝ) (k psi u:ι→ℝ) (i:ι) (t:ℝ) (_hk:∀i,0<k i) :
    linearTerm w k psi (perturb u i t)=linearTerm w k psi u+(w*psi i/k i)*t := by
  unfold linearTerm
  have he : (∑j:ι,psi j*perturb u i t j/k j)=
      (∑j:ι,psi j*u j/k j)+psi i*t/k i := by
    rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i)]
    conv_rhs => rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i)]
    have hsum : (∑j∈Finset.univ.erase i,psi j*perturb u i t j/k j)=
      ∑j∈Finset.univ.erase i,psi j*u j/k j:=by
      apply Finset.sum_congr rfl
      intro j hj
      simp [perturb,(Finset.mem_erase.mp hj).1]
    rw [hsum]
    simp [perturb]
    ring
  rw [he]
  ring

theorem objective_coordinate_derivative (w:ℝ) (k psi u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (i:ι) :
    HasDerivAt (fun t=>objective w k psi (perturb u i t))
      (w/k i*(psi i-Real.exp (u i)*moment w k u i)) 0 := by
  have hZ:=Z_coordinate_derivative w k u hw hk i
  have h0:Z w k (perturb u i 0)≠0:=(Z_positive w k _ hw hk).ne'
  have hl:=(Real.hasDerivAt_log h0).comp 0 hZ
  have hlin:HasDerivAt (fun t=>linearTerm w k psi u+(w*psi i/k i)*t) (w*psi i/k i) 0:=by
    simpa using ((hasDerivAt_id (0:ℝ)).const_mul (w*psi i/k i)).const_add (linearTerm w k psi u)
  convert hl.add hlin using 1
  · funext t
    unfold objective
    rw [linearTerm_perturb w k psi u i t hk]
    rfl
  · unfold moment
    rw [perturb_zero]
    ring

theorem actual_finite_power_mixture_existence (w:ℝ) (k psi:ι→ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i) (hpsi:∑i:ι,psi i=1) :
    ∃u:ι→ℝ,∀i,Real.exp (u i)*moment w k u i=psi i := by
  obtain ⟨u,hu⟩:=actual_objective_maximum w k psi hw hk hp hpsi
  refine ⟨u,?_⟩
  intro i
  have hmax : IsLocalMax (fun t=>objective w k psi (perturb u i t)) 0 := by
    unfold IsLocalMax IsMaxFilter
    exact Eventually.of_forall (fun t=>by
      change objective w k psi (perturb u i t)≤objective w k psi (perturb u i 0)
      rw [perturb_zero]
      exact hu _)
  have hz:=hmax.hasDerivAt_eq_zero (objective_coordinate_derivative w k psi u hw hk i)
  have hcoef:0<w/k i:=div_pos hw (hk i)
  have h:= (mul_eq_zero.mp hz).resolve_left hcoef.ne'
  linarith

def score (k u:ι→ℝ) (y:ℝ):ℝ := ∑i:ι,Real.exp (u i+k i*y)
def tailKernel (w:ℝ) (k u:ι→ℝ) (y:ℝ):ℝ :=
  Real.exp (-w*∑i:ι,Real.exp (u i+k i*y)/k i)
def logDensity (w:ℝ) (k u:ι→ℝ) (y:ℝ):ℝ:=kernel w k u y/Z w k u
def biasedLogDensity (w:ℝ) (k u:ι→ℝ) (y:ℝ):ℝ:=score k u y*logDensity w k u y

theorem moment_integrable (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (i:ι):
    Integrable (fun y:ℝ=>Real.exp (k i*y)*kernel w k u y) := by
  have hpos:0<w*Real.exp (u i)/k i:=div_pos (mul_pos hw (Real.exp_pos _)) (hk i)
  have hc:Continuous (fun y:ℝ=>Real.exp (k i*y)*kernel w k u y):=by unfold kernel;fun_prop
  apply (singleKernel_integrable (by linarith [hk i]:0<w+k i) hpos (hk i)).mono' hc.aestronglyMeasurable
  exact Eventually.of_forall (fun y=>by
    rw [Real.norm_eq_abs,abs_of_pos (mul_pos (Real.exp_pos _) (kernel_positive w k u y))]
    calc
      _ ≤ Real.exp (k i*y)*singleKernel w (w*Real.exp (u i)/k i) (k i) y :=
        mul_le_mul_of_nonneg_left (kernel_bound w k u hw hk i (u i) le_rfl y) (Real.exp_nonneg _)
      _ = _:=by unfold singleKernel;rw [←Real.exp_add];congr 1;ring)

theorem normalized_density_integrable (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i):
    Integrable (logDensity w k u) :=
  (kernel_integrable w k u hw hk).div_const _

theorem actual_density_normalized (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i):
    (∫ y:ℝ,logDensity w k u y)=1 := by
  unfold logDensity
  rw [integral_div,Z]
  exact div_self ((Z_positive w k u hw hk).ne')

theorem biased_density_integrable (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i):
    Integrable (biasedLogDensity w k u) := by
  unfold biasedLogDensity score logDensity
  simp_rw [Finset.sum_mul,Real.exp_add]
  apply integrable_finset_sum
  intro i hi
  have h:Integrable (fun y:ℝ=>Real.exp (u i)*(Real.exp (k i*y)*kernel w k u y)/Z w k u) :=
    ((moment_integrable w k u hw hk i).const_mul _).div_const _
  convert h using 1
  funext y
  ring

theorem actual_biased_density_normalized (w:ℝ) (k u psi:ι→ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hpsi:∑i:ι,psi i=1)
    (hm:∀i,Real.exp (u i)*moment w k u i=psi i):
    (∫y:ℝ,biasedLogDensity w k u y)=1 := by
  have he : (∫ y:ℝ,biasedLogDensity w k u y)=∑i:ι,Real.exp (u i)*moment w k u i:=by
    unfold biasedLogDensity score logDensity moment
    simp_rw [Finset.sum_mul,Real.exp_add]
    rw [integral_finset_sum]
    · apply Finset.sum_congr rfl
      intro i hi
      rw [←integral_div,←integral_const_mul]
      apply integral_congr_ae
      exact Eventually.of_forall (fun y=>by ring)
    · intro i hi
      have h:Integrable (fun y:ℝ=>Real.exp (u i)*(Real.exp (k i*y)*kernel w k u y)/Z w k u) :=
        ((moment_integrable w k u hw hk i).const_mul _).div_const _
      convert h using 1
      funext y
      ring
  rw [he]
  simp_rw [hm,hpsi]

theorem tail_derivative (w:ℝ) (k u:ι→ℝ) (hk:∀i,0<k i) (y:ℝ) :
    HasDerivAt (tailKernel w k u) (-w*score k u y*tailKernel w k u y) y := by
  have h (i:ι):HasDerivAt (fun x:ℝ=>Real.exp (u i+k i*x)/k i) (Real.exp (u i+k i*y)) y:=by
    have h0:=((hasDerivAt_id y).const_mul (k i)).const_add (u i)
    have h1:=((Real.hasDerivAt_exp (u i+k i*y)).comp y h0).div_const (k i)
    convert h1 using 1
    field_simp [(hk i).ne']
  have hs:=HasDerivAt.sum (u:=Finset.univ) (fun i (_:i∈Finset.univ)=>h i)
  have hh:=hs.const_mul (-w)
  simp only [Finset.sum_apply] at hh
  have he := (Real.hasDerivAt_exp (-w*∑i:ι,Real.exp (u i+k i*y)/k i)).comp y hh
  convert he using 1
  unfold score tailKernel
  ring

theorem tail_tendsto_zero (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) :
    Tendsto (tailKernel w k u) atTop (𝓝 0) := by
  let i:ι:=Classical.choice (inferInstance:Nonempty ι)
  have ht:Tendsto (fun y:ℝ=>u i+k i*y) atTop atTop :=
    tendsto_atTop_add_const_left _ _ (tendsto_id.const_mul_atTop (hk i))
  have he:=Real.tendsto_exp_atTop.comp ht
  have hc:=he.const_mul_atTop (div_pos hw (hk i))
  have hneg:Tendsto (fun y:ℝ=> -(w/k i)*Real.exp (u i+k i*y)) atTop atBot:=by
    have hh:=tendsto_neg_atTop_atBot.comp hc
    convert hh using 1
    funext y
    simp only [Function.comp_apply]
    ring
  have hb:=Real.tendsto_exp_atBot.comp hneg
  apply squeeze_zero (fun y=>Real.exp_nonneg _) _ hb
  intro y
  have hs:Real.exp (u i+k i*y)/k i≤∑j:ι,Real.exp (u j+k j*y)/k j:=
    Finset.single_le_sum (f:=fun j=>Real.exp (u j+k j*y)/k j)
      (fun j hj=>div_nonneg (Real.exp_nonneg _) (hk j).le) (Finset.mem_univ i)
  have hh:=mul_le_mul_of_nonneg_left hs hw.le
  change Real.exp (-w*∑j:ι,Real.exp (u j+k j*y)/k j)≤Real.exp (-(w/k i)*Real.exp (u i+k i*y))
  apply Real.exp_le_exp.mpr
  nlinarith [show -(w/k i)*Real.exp (u i+k i*y)= -w*(Real.exp (u i+k i*y)/k i) by ring]

theorem actual_tail_integral (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (y:ℝ) :
    (∫t in Ioi y,w*score k u t*tailKernel w k u t)=tailKernel w k u y := by
  have h:=integral_Ioi_of_hasDerivAt_of_nonpos'
    (g:=tailKernel w k u) (g':=fun t=> -w*score k u t*tailKernel w k u t) (a:=y)
    (fun x hx=>tail_derivative w k u hk x)
    (fun x hx=>by
      have hs:0≤score k u x:=Finset.sum_nonneg (fun i hi=>Real.exp_nonneg _)
      exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg (by linarith) hs) (Real.exp_nonneg _))
    (tail_tendsto_zero w k u hw hk)
  rw [show (fun t=> -w*score k u t*tailKernel w k u t)=(fun t=> -(w*score k u t*tailKernel w k u t)) by funext t;ring,
      integral_neg,zero_sub] at h
  linarith

theorem actual_log_density_fixedpoint (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (y:ℝ) :
    logDensity w k u y=
      ∫t in Ioi y,w*Real.exp (w*(y-t))*biasedLogDensity w k u t := by
  have he (t:ℝ):w*Real.exp (w*(y-t))*biasedLogDensity w k u t=
      (Real.exp (w*y)/Z w k u)*(w*score k u t*tailKernel w k u t) := by
    unfold biasedLogDensity logDensity kernel tailKernel
    have h1:Real.exp (w*(y-t))*Real.exp (w*t-w*∑i:ι,Real.exp (u i+k i*t)/k i)=
      Real.exp (w*y)*Real.exp (-w*∑i:ι,Real.exp (u i+k i*t)/k i):=by
      rw [←Real.exp_add,←Real.exp_add]
      congr 1
      ring
    calc
      _ = w*score k u t/Z w k u*(Real.exp (w*(y-t))*Real.exp (w*t-w*∑i:ι,Real.exp (u i+k i*t)/k i)):=by ring
      _ = _:=by rw [h1];ring
  simp_rw [he]
  rw [integral_const_mul,actual_tail_integral w k u hw hk y]
  unfold logDensity kernel tailKernel
  rw [Real.exp_sub]
  rw [show -w*∑i:ι,Real.exp (u i+k i*y)/k i= -(w*∑i:ι,Real.exp (u i+k i*y)/k i) by ring,Real.exp_neg]
  ring

theorem actual_finite_mixture_normalized_log_fixedpoint (w:ℝ) (k psi:ι→ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i) (hpsi:∑i:ι,psi i=1) :
    ∃u:ι→ℝ,(∀i,Real.exp (u i)*moment w k u i=psi i) ∧
      (∫y:ℝ,logDensity w k u y)=1 ∧
      (∫y:ℝ,biasedLogDensity w k u y)=1 ∧
      (∀y:ℝ,logDensity w k u y=∫t in Ioi y,w*Real.exp (w*(y-t))*biasedLogDensity w k u t) := by
  obtain ⟨u,hu⟩:=actual_finite_power_mixture_existence w k psi hw hk hp hpsi
  exact ⟨u,hu,actual_density_normalized w k u hw hk,actual_biased_density_normalized w k u psi hw hk hpsi hu,
    actual_log_density_fixedpoint w k u hw hk⟩

theorem moment_positive (w:ℝ) (k u:ι→ℝ) (i:ι) (hw:0<w) (hk:∀i,0<k i) :
    0<moment w k u i := by
  unfold moment
  apply div_pos _ (Z_positive w k u hw hk)
  apply integral_pos_of_integrable_nonneg_nonzero (f:=fun y=>Real.exp (k i*y)*kernel w k u y) (x:=0)
  · unfold kernel
    fun_prop
  · exact moment_integrable w k u hw hk i
  · intro y
    exact (mul_pos (Real.exp_pos _) (kernel_positive w k u y)).le
  · exact (mul_pos (Real.exp_pos _) (kernel_positive w k u 0)).ne'

theorem logDensity_positive (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (y:ℝ) :
    0<logDensity w k u y :=
  div_pos (kernel_positive w k u y) (Z_positive w k u hw hk)

theorem biasedLogDensity_positive (w:ℝ) (k u:ι→ℝ) (hw:0<w) (hk:∀i,0<k i) (y:ℝ) :
    0<biasedLogDensity w k u y := by
  unfold biasedLogDensity score
  exact mul_pos (Finset.sum_pos (fun i hi=>Real.exp_pos _) Finset.univ_nonempty)
    (logDensity_positive w k u hw hk y)

theorem moment_as_density_integral (w:ℝ) (k u:ι→ℝ) (i:ι) :
    moment w k u i=∫y:ℝ,Real.exp (k i*y)*logDensity w k u y := by
  unfold moment logDensity
  rw [←integral_div]
  apply integral_congr_ae
  exact Eventually.of_forall (fun y=>by ring)

theorem actual_power_bias_density_formula (w:ℝ) (k u psi:ι→ℝ) (hw:0<w) (hk:∀i,0<k i)
    (hm:∀i,Real.exp (u i)*moment w k u i=psi i) (y:ℝ) :
    biasedLogDensity w k u y=∑i:ι,psi i*(Real.exp (k i*y)*logDensity w k u y/moment w k u i) := by
  unfold biasedLogDensity score
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [←hm i,Real.exp_add]
  have hp:0<moment w k u i:=moment_positive w k u i hw hk
  field_simp

theorem actual_finite_positive_power_bias_fixedpoint (w:ℝ) (k psi:ι→ℝ)
    (hw:0<w) (hk:∀i,0<k i) (hp:∀i,0<psi i) (hpsi:∑i:ι,psi i=1) :
    ∃u:ι→ℝ,(∀y:ℝ,0<logDensity w k u y) ∧
      Integrable (logDensity w k u) ∧ (∫y:ℝ,logDensity w k u y)=1 ∧
      (∀i,Real.exp (u i)*moment w k u i=psi i) ∧
      Integrable (biasedLogDensity w k u) ∧ (∫y:ℝ,biasedLogDensity w k u y)=1 ∧
      (∀y:ℝ,biasedLogDensity w k u y=∑i:ι,psi i*(Real.exp (k i*y)*logDensity w k u y/moment w k u i)) ∧
      (∀y:ℝ,logDensity w k u y=∫t in Ioi y,w*Real.exp (w*(y-t))*biasedLogDensity w k u t) := by
  obtain ⟨u,hu⟩:=actual_finite_power_mixture_existence w k psi hw hk hp hpsi
  exact ⟨u,logDensity_positive w k u hw hk,normalized_density_integrable w k u hw hk,
    actual_density_normalized w k u hw hk,hu,biased_density_integrable w k u hw hk,
    actual_biased_density_normalized w k u psi hw hk hpsi hu,
    actual_power_bias_density_formula w k u psi hw hk hu,actual_log_density_fixedpoint w k u hw hk⟩

#print axioms singleKernel_integrable
#print axioms kernel_positive
#print axioms kernel_continuous_y
#print axioms kernel_continuous_u
#print axioms kernel_bound
#print axioms kernel_integrable
#print axioms Z_positive
#print axioms Z_continuous
#print axioms objective_continuous
#print axioms kernel_shift
#print axioms Z_shift
#print axioms objective_shift
#print axioms gauge_zero
#print axioms gauge_closed
#print axioms exists_gauge_shift
#print axioms single_integral_positive
#print axioms gaugeCap_positive
#print axioms gaugeCap_bound
#print axioms gauge_linear_bound
#print axioms gauge_superlevel_bound
#print axioms actual_objective_maximum
#print axioms perturb_zero
#print axioms kernel_perturb_derivative
#print axioms kernel_perturb_bound
#print axioms Z_coordinate_derivative
#print axioms linearTerm_perturb
#print axioms objective_coordinate_derivative
#print axioms actual_finite_power_mixture_existence
#print axioms moment_integrable
#print axioms normalized_density_integrable
#print axioms actual_density_normalized
#print axioms biased_density_integrable
#print axioms actual_biased_density_normalized
#print axioms tail_derivative
#print axioms tail_tendsto_zero
#print axioms actual_tail_integral
#print axioms actual_log_density_fixedpoint
#print axioms actual_finite_mixture_normalized_log_fixedpoint
#print axioms moment_positive
#print axioms logDensity_positive
#print axioms biasedLogDensity_positive
#print axioms moment_as_density_integral
#print axioms actual_power_bias_density_formula
#print axioms actual_finite_positive_power_bias_fixedpoint

end
end PowerBiasFinite

