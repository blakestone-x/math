import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic
open scoped BigOperators
namespace MeshCDI
noncomputable section

def H (x : ℝ) := Real.exp (-x)-1+x
def Psi (x y : ℝ) := (y-x)*(Real.log y-Real.log x)

theorem H_nonneg (x:ℝ) : 0 ≤ H x := by
  unfold H
  linarith [Real.add_one_le_exp (-x)]

theorem H_tangent (x z:ℝ) :
    H z+(1-Real.exp (-z))*(x-z) ≤ H x := by
  have h := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (z-x)) (Real.exp_nonneg (-z))
  rw [←Real.exp_add,show -z+(z-x)= -x by ring] at h
  unfold H
  nlinarith

theorem H_jensen {ι:Type*} (s:Finset ι) (f d:ι→ℝ)
    (hf:∀i∈s,0≤ f i) (hM:0<∑i∈s,f i) :
    (∑i∈s,f i)*H ((∑i∈s,f i *d i)/(∑i∈s,f i)) ≤ ∑i∈s,f i *H (d i) := by
  let M:=∑i∈s,f i
  let z:=(∑i∈s,f i *d i)/M
  have hz : M*z=∑i∈s,f i *d i := by
    dsimp [M,z]
    field_simp
  have h:= Finset.sum_le_sum (s:=s) (fun i hi=>mul_le_mul_of_nonneg_left (H_tangent (d i) z) (hf i hi))
  have he : (∑ i∈s, f i *(H z+(1-Real.exp (-z))*(d i-z)))=M*H z := by
    calc
      _ = (∑ i∈s, f i *H z)+(1-Real.exp (-z))*((∑ i∈s,f i *d i)-(∑ i∈s,f i)*z) := by
        simp only [Finset.sum_mul, mul_sub, Finset.mul_sum]
        simp only [←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = M*H z := by
        rw [←Finset.sum_mul,←hz]
        change M*H z+(1-Real.exp (-z))*(M*z-M*z)=M*H z
        ring
  rw [he] at h
  exact h

theorem H_quadratic {x b:ℝ} (hb:0≤b) (hx:x≤b) :
    Real.exp (-b)*x^2/2 ≤ H x := by
  let F := fun z:ℝ=>H z-Real.exp (-b)*z^2/2
  have hd (z:ℝ) : HasDerivAt F (1-Real.exp (-z)-Real.exp (-b)*z) z := by
    have he := (Real.hasDerivAt_exp (-z)).comp z ((hasDerivAt_id z).neg)
    have h:= (((he.sub_const 1).add (hasDerivAt_id z)).sub
      ((((hasDerivAt_id z).pow 2).const_mul (Real.exp (-b))).div_const 2))
    convert h using 1
    simp only [id_eq]
    ring
  have hc : Continuous F := continuous_iff_continuousAt.mpr (fun z=>(hd z).continuousAt)
  have hdiff : Differentiable ℝ F := fun z=>(hd z).differentiableAt
  have hzero : F 0=0 := by simp [F,H]
  by_cases hp : 0≤ x
  · have hm:=monotoneOn_of_deriv_nonneg (convex_Icc 0 x) hc.continuousOn hdiff.differentiableOn (by
      intro z hz
      rw [interior_Icc] at hz
      rw [(hd z).deriv]
      have he := mul_le_mul_of_nonneg_left (Real.add_one_le_exp z) (Real.exp_nonneg (-z))
      rw [mul_add, mul_one, ←Real.exp_add,neg_add_cancel,Real.exp_zero] at he
      have he2 := mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (neg_le_neg (hz.2.le.trans hx))) hz.1.le
      linarith)
    have hh:=hm (show (0:ℝ)∈Set.Icc 0 x from ⟨le_rfl,hp⟩) (show x∈Set.Icc 0 x from ⟨hp,le_rfl⟩) hp
    rw [hzero] at hh
    change 0≤H x-Real.exp (-b)*x^2/2 at hh
    linarith
  · have hn : x≤0 := le_of_not_ge hp
    have hm:=antitoneOn_of_deriv_nonpos (convex_Icc x 0) hc.continuousOn hdiff.differentiableOn (by
      intro z hz
      rw [interior_Icc] at hz
      rw [(hd z).deriv]
      have he := Real.add_one_le_exp (-z)
      have hb1 : Real.exp (-b)≤1 := Real.exp_le_one_iff.mpr (by linarith)
      have he2:=mul_le_mul_of_nonpos_right hb1 hz.2.le
      linarith)
    have hh:=hm (show x∈Set.Icc x 0 from ⟨le_rfl,hn⟩) (show (0:ℝ)∈Set.Icc x 0 from ⟨hn,le_rfl⟩) hn
    rw [hzero] at hh
    change 0≤H x-Real.exp (-b)*x^2/2 at hh
    linarith

theorem H_boundary (d:ℝ) :
    H d ≤ d*(1-Real.exp (-d)) := by
  have h:=mul_le_mul_of_nonneg_right (Real.add_one_le_exp d) (Real.exp_nonneg (-d))
  rw [←Real.exp_add,add_neg_cancel,Real.exp_zero] at h
  unfold H
  nlinarith

theorem H_large {z N:ℝ} (hN:1≤N) (hz:1/N^2≤z) :
    z/(1458*N^2)≤H z := by
  have hn : 0<N := by linarith
  have hn2:0<N^2:=by positivity
  have hzp : 0<z := lt_of_lt_of_le (by positivity) hz
  have he : (1/3:ℝ) ≤ Real.exp (-1) := by
    rw [Real.exp_neg,←one_div]
    exact one_div_le_one_div_of_le (Real.exp_pos 1) Real.exp_one_lt_three.le
  by_cases h : z≤1
  · have hh:=H_quadratic (b:=1) (by norm_num) h
    have hp:=mul_le_mul_of_nonneg_right he (sq_nonneg z)
    have hz2:=mul_le_mul_of_nonneg_right hz hzp.le
    have h0 : z/N^2 ≤ z^2 := by
      convert hz2 using 1 <;> ring
    have hh2 : z/(1458*N^2) ≤ z^2/6 := by
      have h0p : 0≤z/N^2 := by positivity
      calc
        _ = (z/N^2)/1458 := by ring
        _ ≤ z^2/6 := by linarith
    linarith
  · have h1 : 1≤z := le_of_not_ge h
    have ht:=H_tangent z 1
    have hupper : Real.exp (-1)≤1/2 := by
      rw [Real.exp_neg,←one_div]
      exact one_div_le_one_div_of_le (by norm_num) Real.exp_one_gt_two.le
    have ht' : Real.exp (-1)*z ≤ H z := by
      unfold H at ht ⊢
      nlinarith [mul_nonneg (show 0≤1-2*Real.exp (-1) by linarith) (show 0≤z-1 by linarith)]
    have hh:=mul_le_mul_of_nonneg_right he hzp.le
    have hN':1≤N^2:=by nlinarith
    have hfrac : z/(1458*N^2)≤z/3 := by
      apply (div_le_div_iff₀ (by positivity) (by norm_num)).mpr
      nlinarith [mul_nonneg (show 0≤N^2-1 by linarith) hzp.le]
    linarith

theorem summation_by_parts (n:ℕ) (f s:ℕ→ℝ) :
    (∑ j ∈ Finset.range (n+1), f j *(s j-s (j+1))) =
      (∑ j ∈ Finset.range n,(f (j+1)-f j)*s (j+1))+f 0*s 0-f n*s (n+1) := by
  induction n with
  | zero => simp; ring
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,Finset.sum_range_succ]
    ring

def slope (n:ℕ) (f:ℕ→ℝ) (j:ℕ) :=
  if 0<j ∧ j≤ n then Real.log (f j)-Real.log (f (j-1)) else 0
def diff (n:ℕ) (f:ℕ→ℝ) (j:ℕ) := slope n f j-slope n f (j+1)
def info (n:ℕ) (f:ℕ→ℝ) := ∑j∈Finset.range n,Psi (f j) (f (j+1))
def mass (n:ℕ) (f:ℕ→ℝ) := ∑j∈Finset.range (n+1),f j
def residual (n:ℕ) (f:ℕ→ℝ) := ∑j∈Finset.range (n+1),f j *H (diff n f j)

theorem actual_weighted_log_telescope (n:ℕ) (f:ℕ→ℝ) :
    (∑j∈Finset.range (n+1), f j *diff n f j)=info n f := by
  unfold diff
  rw [summation_by_parts]
  have h0:slope n f 0=0:=by simp [slope]
  have hN:slope n f (n+1)=0 := by simp [slope]
  rw [h0,hN,mul_zero,mul_zero,add_zero,sub_zero]
  unfold info
  apply Finset.sum_congr rfl
  intro j hj
  have hjn:=Finset.mem_range.mp hj
  simp [slope,show 0<j+1 by omega,show j+1≤ n by omega,Psi]

theorem mass_pos (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤ n,0<f j) : 0< mass n f := by
  unfold mass
  exact Finset.sum_pos (fun i hi=>hf i (by have:=Finset.mem_range.mp hi; omega)) ⟨0,by simp⟩

theorem actual_Jensen (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤ n,0<f j) :
    mass n f*H (info n f/mass n f)≤ residual n f := by
  have h:=H_jensen (Finset.range (n+1)) f (diff n f) (fun i hi=>(hf i (by have:=Finset.mem_range.mp hi; omega)).le) (mass_pos n f hf)
  rw [actual_weighted_log_telescope] at h
  exact h

theorem actual_large_energy (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤ n,0<f j)
    (hI:mass n f/(n+1:ℝ)^2≤ info n f) :
    info n f/(1458*(n+1:ℝ)^2)≤ residual n f := by
  have hm:=mass_pos n f hf
  have hn:0<(n+1:ℝ):=by positivity
  have hz:1/(n+1:ℝ)^2≤ info n f/mass n f := by
    apply (le_div_iff₀ hm).mpr
    convert hI using 1
    ring
  have hh:=H_large (show 1≤(n+1:ℝ) by linarith [Nat.cast_nonneg (α:=ℝ) n]) hz
  have hhh:=mul_le_mul_of_nonneg_left hh hm.le
  have hj:=actual_Jensen n f hf
  calc
    _ = mass n f*((info n f/mass n f)/(1458*(n+1:ℝ)^2)) := by field_simp
    _ ≤ _ := hhh.trans hj

theorem log_lower {t:ℝ} (ht:1≤t) : 2*(t-1)/(t+1)≤Real.log t := by
  let F:=fun z:ℝ=>Real.log z-2*(z-1)/(z+1)
  have hd (z:ℝ) (hz:1≤z) : HasDerivAt F ((z-1)^2/(z*(z+1)^2)) z := by
    have h0:z≠0:=by linarith
    have h1:z+1≠0:=by linarith
    have hdq:=(((hasDerivAt_id z).sub_const 1).const_mul 2).div ((hasDerivAt_id z).add_const 1) (by simpa using h1)
    convert (Real.hasDerivAt_log h0).sub hdq using 1
    simp only [id_eq]
    field_simp
    ring
  have hc : ContinuousOn F (Set.Icc 1 t) := fun z hz=>(hd z hz.1).continuousAt.continuousWithinAt
  have hf : DifferentiableOn ℝ F (interior (Set.Icc 1 t)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hd z hz.1.le).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Icc 1 t) hc hf (by
    intro z hz
    rw [interior_Icc] at hz
    rw [(hd z hz.1.le).deriv]
    have hz0:0<z:=by linarith [hz.1]
    positivity)
  have h:=hm (show (1:ℝ)∈Set.Icc 1 t from ⟨le_rfl,ht⟩) (show t∈Set.Icc 1 t from ⟨ht,le_rfl⟩) ht
  have h0:F 1=0:=by simp [F]
  rw [h0] at h
  change 0≤Real.log t-2*(t-1)/(t+1) at h
  linarith

theorem Psi_swap (x y:ℝ) : Psi x y=Psi y x := by unfold Psi;ring

theorem Psi_sqrt_order {x y:ℝ} (hx:0<x) (hy:0<y) (hxy:x≤ y) :
    4*(Real.sqrt y-Real.sqrt x)^2≤Psi x y := by
  let a:=Real.sqrt x
  let b:=Real.sqrt y
  have ha : 0<a:=Real.sqrt_pos.2 hx
  have hb : 0<b:=Real.sqrt_pos.2 hy
  have hab:a≤b:=Real.sqrt_le_sqrt hxy
  have hsq1:a^2=x:=Real.sq_sqrt hx.le
  have hsq2:b^2=y:=Real.sq_sqrt hy.le
  have ht:1≤b/a:=(le_div_iff₀ ha).mpr (by simpa)
  have hl:=log_lower ht
  rw [Real.log_div hb.ne' ha.ne'] at hl
  have ht1:0<b/a+1:=by positivity
  have hh:2*(b/a-1)≤(Real.log b-Real.log a)*(b/a+1):=(div_le_iff₀ ht1).mp hl
  have hha:=mul_le_mul_of_nonneg_right hh ha.le
  have h0:2*(b-a)≤(Real.log b-Real.log a)*(b+a):=by
    convert hha using 1 <;> field_simp
  have h1:=mul_le_mul_of_nonneg_right h0 (sub_nonneg.mpr hab)
  have hla : Real.log a=Real.log x/2:=Real.log_sqrt hx.le
  have hlb : Real.log b=Real.log y/2:=Real.log_sqrt hy.le
  rw [hla,hlb] at h1
  change 4*(b-a)^2≤(y-x)*(Real.log y-Real.log x)
  have hxy2:y-x=b^2-a^2:=by rw [hsq1,hsq2]
  rw [hxy2]
  nlinarith

theorem Psi_sqrt {x y:ℝ} (hx:0<x) (hy:0<y) :
    4*(Real.sqrt y-Real.sqrt x)^2≤Psi x y := by
  rcases le_total x y with h|h
  · exact Psi_sqrt_order hx hy h
  · rw [Psi_swap]
    convert Psi_sqrt_order hy hx h using 1; ring

theorem Psi_upper_order {x y U:ℝ} (hx:0<x) (hy:0<y) (hxy:x≤ y) (hU:y≤U) :
    Psi x y≤U*(Real.log y-Real.log x)^2 := by
  have hh:=Real.log_le_sub_one_of_pos (div_pos hx hy)
  rw [Real.log_div hx.ne' hy.ne'] at hh
  have hhm:=mul_le_mul_of_nonneg_right hh hy.le
  have h1 : y-x≤ y*(Real.log y-Real.log x) := by
    have he:(x/y-1)*y=x-y:=by field_simp
    rw [he] at hhm
    nlinarith
  have hl:0≤Real.log y-Real.log x:=sub_nonneg.mpr (Real.strictMonoOn_log.monotoneOn hx hy hxy)
  have h2:=mul_le_mul_of_nonneg_right h1 hl
  have h3:=mul_le_mul_of_nonneg_right hU (sq_nonneg (Real.log y-Real.log x))
  unfold Psi
  nlinarith

theorem Psi_upper {x y U:ℝ} (hx:0<x) (hy:0<y) (h1:x≤U) (h2:y≤U) :
    Psi x y≤U*(Real.log y-Real.log x)^2 := by
  rcases le_total x y with h|h
  · exact Psi_upper_order hx hy h h2
  · rw [Psi_swap]
    convert Psi_upper_order hy hx h h1 using 1; ring

theorem prefix_abs_bound (g:ℕ→ℝ) (j i:ℕ) (hij:i≤j) :
    |g j-g i|≤∑k∈Finset.range j,|g (k+1)-g k| := by
  induction j generalizing i with
  | zero =>
    have hi0 : i=0:=by omega
    subst i
    simp
  | succ j ih =>
    by_cases he:i=j+1
    · subst i
      simp only [sub_self,abs_zero]
      exact Finset.sum_nonneg (fun k hk=>abs_nonneg _)
    · have hle:i≤j:=by omega
      rw [Finset.sum_range_succ]
      calc
        |g (j+1)-g i|=|(g j-g i)+(g (j+1)-g j)| := by congr 1;ring
        _ ≤ |g j-g i|+|g (j+1)-g j|:=abs_add_le _ _
        _ ≤ _:=add_le_add_left (ih i hle) _

theorem pair_abs_bound (g:ℕ→ℝ) (n i j:ℕ) (hi:i≤ n) (hj:j≤ n) :
    |g j-g i|≤∑k∈Finset.range n,|g (k+1)-g k| := by
  rcases le_total i j with h|h
  · exact (prefix_abs_bound g j i h).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hj) (fun k hk hnk=>abs_nonneg _))
  · rw [abs_sub_comm]
    exact (prefix_abs_bound g i j h).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hi) (fun k hk hnk=>abs_nonneg _))

theorem actual_sqrt_energy (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤ n,0<f j) (i j:ℕ) (hi:i≤ n) (hj:j≤ n) :
    (Real.sqrt (f j)-Real.sqrt (f i))^2 ≤ (n:ℝ)*info n f/4 := by
  let g:=fun k=>Real.sqrt (f k)
  let S:=∑k∈Finset.range n,|g (k+1)-g k|
  have h1:|g j-g i|≤ S:=pair_abs_bound g n i j hi hj
  have h2:0≤ S:=Finset.sum_nonneg (fun k hk=>abs_nonneg _)
  have hh:=sq_sum_le_card_mul_sum_sq (s:=Finset.range n) (f:=fun k=>|g (k+1)-g k|)
  simp only [Finset.card_range,sq_abs] at hh
  have hh2 : (∑k∈Finset.range n,4*(g (k+1)-g k)^2)≤ info n f := by
    unfold info
    apply Finset.sum_le_sum
    intro k hk
    have hkn:=Finset.mem_range.mp hk
    exact Psi_sqrt (hf k hkn.le) (hf (k+1) (by omega))
  rw [←Finset.mul_sum] at hh2
  have hsq:=sq_le_sq' (by linarith [abs_nonneg (g j-g i)] : -S≤|g j-g i|) h1
  rw [sq_abs] at hsq
  change (g j-g i)^2≤(n:ℝ)*info n f/4
  have hmul:=mul_le_mul_of_nonneg_left hh2 (Nat.cast_nonneg (α:=ℝ) n)
  change S^2≤(n:ℝ)*∑k∈Finset.range n,(g (k+1)-g k)^2 at hh
  nlinarith

theorem actual_small_density (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤ n,0<f j)
    (hI:info n f< mass n f/(n+1:ℝ)^2) (i:ℕ) (hi:i≤ n) :
    mass n f/(4*(n+1:ℝ))≤ f i ∧ f i ≤9*mass n f/(4*(n+1:ℝ)) := by
  let N:ℝ:=n+1
  let m:=mass n f/N
  let r:=Real.sqrt m
  have hN:0<N:=by dsimp [N];positivity
  have hm:0<m:=div_pos (mass_pos n f hf) hN
  have hr:0<r:=Real.sqrt_pos.2 hm
  have hr2:r^2=m:=Real.sq_sqrt hm.le
  have hmass:0< mass n f:=mass_pos n f hf
  have hsum:(∑j∈Finset.range (n+1),m)=mass n f:=by
    simp [m,N,mass]
    field_simp
  have hlow : ∃j≤ n, f j≤ m := by
    have hh : (∑j∈Finset.range (n+1),f j)≤∑j∈Finset.range (n+1),m := by rw [hsum];rfl
    obtain ⟨j,hj,hjl⟩:=Finset.exists_le_of_sum_le (by simp : (Finset.range (n+1)).Nonempty) hh
    exact ⟨j,by have:=Finset.mem_range.mp hj;omega,hjl⟩
  have hhigh : ∃j≤ n, m≤ f j := by
    have hh : (∑j∈Finset.range (n+1),m)≤∑j∈Finset.range (n+1),f j := by rw [hsum];rfl
    obtain ⟨j,hj,hjl⟩:=Finset.exists_le_of_sum_le (by simp : (Finset.range (n+1)).Nonempty) hh
    exact ⟨j,by have:=Finset.mem_range.mp hj;omega,hjl⟩
  have hp (j:ℕ) (hj:j≤ n) : (Real.sqrt (f j)-Real.sqrt (f i))^2≤ r^2/4 := by
    have he:=actual_sqrt_energy n f hf i j hi hj
    have hNn:(n:ℝ)≤N:=by dsimp [N];linarith
    have hI0:info n f≤ mass n f/N^2 := hI.le
    have hh:=mul_le_mul_of_nonneg_left hI0 (Nat.cast_nonneg (α:=ℝ) n)
    have hh2:=mul_le_mul_of_nonneg_right hNn (show 0≤ mass n f/N^2 by positivity)
    have hNN : N*(mass n f/N^2)=m := by dsimp [m];field_simp
    rw [hNN] at hh2
    rw [hr2]
    linarith
  obtain ⟨a,ha,hal⟩:=hlow
  obtain ⟨b,hb,hbh⟩:=hhigh
  have ha' : Real.sqrt (f a)≤ r :=Real.sqrt_le_sqrt hal
  have hb' : r≤Real.sqrt (f b) :=Real.sqrt_le_sqrt hbh
  have hua:=hp a ha
  have hub:=hp b hb
  have hi0:=Real.sqrt_nonneg (f i)
  have hia:Real.sqrt (f i)≤3*r/2:=by
    by_contra! hh
    have hdiff:r/2< Real.sqrt (f i)-Real.sqrt (f a):=by linarith
    nlinarith [mul_pos (sub_pos.mpr hdiff) (show 0<Real.sqrt (f i)-Real.sqrt (f a)+r/2 by linarith)]
  have hib:r/2≤Real.sqrt (f i):=by
    by_contra! hh
    have hdiff:r/2< Real.sqrt (f b)-Real.sqrt (f i):=by linarith
    nlinarith [mul_pos (sub_pos.mpr hdiff) (show 0<Real.sqrt (f b)-Real.sqrt (f i)+r/2 by linarith)]
  have hsq:=Real.sq_sqrt (hf i hi).le
  have h1:m/4≤ f i:=by nlinarith [mul_nonneg (sub_nonneg.mpr hib) (show 0≤Real.sqrt (f i)+r/2 by positivity)]
  have h2:f i ≤9*m/4:=by nlinarith [mul_nonneg (sub_nonneg.mpr hia) (show 0≤3*r/2+Real.sqrt (f i) by positivity)]
  constructor
  · convert h1 using 1
    dsimp [m,N]
    field_simp
  · convert h2 using 1
    dsimp [m,N]
    field_simp

theorem actual_diff_poincare (n:ℕ) (f:ℕ→ℝ) :
    (∑j∈Finset.range n, (slope n f (j+1))^2)≤(n+1:ℝ)^2*∑j∈Finset.range (n+1),(diff n f j)^2 := by
  let S:=∑j∈Finset.range (n+1),(diff n f j)^2
  have htel (k:ℕ) : (∑j∈Finset.range k,diff n f j)= -slope n f k := by
    induction k with
    | zero => simp [slope]
    | succ k ih => rw [Finset.sum_range_succ,ih];unfold diff;ring
  have hbound (j:ℕ) (hj:j<n) : (slope n f (j+1))^2≤(n+1:ℝ)*S:=by
    have h:=sq_sum_le_card_mul_sum_sq (s:=Finset.range (j+1)) (f:=diff n f)
    rw [htel,Finset.card_range] at h
    simp only [neg_sq] at h
    have hsum : (∑i∈Finset.range (j+1),(diff n f i)^2)≤ S:=Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.range_mono (by omega)) (fun i hi hni=>sq_nonneg _)
    have hs:0≤ S:=Finset.sum_nonneg (fun i hi=>sq_nonneg _)
    have hcast : ((j+1:ℕ):ℝ)≤ n+1:=by exact_mod_cast (show j+1≤ n+1 by omega)
    calc
      _ ≤ ((j+1:ℕ):ℝ)*∑i∈Finset.range (j+1),(diff n f i)^2:=h
      _ ≤ (n+1:ℝ)*S:=mul_le_mul hcast hsum (Finset.sum_nonneg (fun i hi=>sq_nonneg _)) (by positivity)
  have h:=Finset.sum_le_sum (s:=Finset.range n) (fun j hj=>hbound j (Finset.mem_range.mp hj))
  simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at h
  have hS:0≤ S:=Finset.sum_nonneg (fun j hj=>sq_nonneg _)
  nlinarith [mul_nonneg (show 0≤(n+1:ℝ)*S by positivity) (by norm_num : (0:ℝ)≤1)]

theorem log_ratio_bound {m x y:ℝ} (hm:0<m)
    (hx1:m/4≤ x) (hx2:x≤9*m/4) (hy1:m/4≤ y) (hy2:y≤9*m/4) :
    |Real.log y-Real.log x|≤Real.log 9 := by
  have hx:0<x:=by linarith
  have hy:0<y:=by linarith
  have h1:y/x≤9:=(div_le_iff₀ hx).mpr (by linarith)
  have h2:x/y≤9:=(div_le_iff₀ hy).mpr (by linarith)
  have ha:=Real.strictMonoOn_log.monotoneOn (show y/x∈Set.Ioi 0 from div_pos hy hx) (by norm_num : (9:ℝ)∈Set.Ioi 0) h1
  have hb:=Real.strictMonoOn_log.monotoneOn (show x/y∈Set.Ioi 0 from div_pos hx hy) (by norm_num : (9:ℝ)∈Set.Ioi 0) h2
  rw [Real.log_div hy.ne' hx.ne'] at ha
  rw [Real.log_div hx.ne' hy.ne'] at hb
  exact abs_le.mpr ⟨by linarith,ha⟩

theorem exp_log9_exact : Real.exp (-(2*Real.log 9))=1/81 := by
  rw [show -(2*Real.log 9)=-(Real.log 9+Real.log 9) by ring,Real.exp_neg,Real.exp_add,Real.exp_log (by norm_num)]
  norm_num

theorem actual_small_energy (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j)
    (hI:info n f < mass n f/(n+1:ℝ)^2) :
    info n f/(1458*(n+1:ℝ)^2)≤residual n f := by
  let N:ℝ:=n+1
  let m:=mass n f/N
  have hN:0<N:=by dsimp [N];positivity
  have hm:0<m:=div_pos (mass_pos n f hf) hN
  have hsmall (j:ℕ) (hj:j≤n) : m/4≤ f j ∧ f j≤9*m/4 := by
    have h:=actual_small_density n f hf hI j hj
    constructor
    · convert h.1 using 1
      dsimp [m,N]
      field_simp
    · convert h.2 using 1
      dsimp [m,N]
      field_simp
  have hlog9:0≤Real.log 9:=Real.log_nonneg (by norm_num)
  have hs (j:ℕ) : |slope n f j|≤Real.log 9 := by
    by_cases h:0<j ∧ j≤n
    · unfold slope
      rw [if_pos h]
      have h1:=hsmall (j-1) (by omega)
      have h2:=hsmall j h.2
      exact log_ratio_bound hm h1.1 h1.2 h2.1 h2.2
    · simp [slope,h,hlog9]
  have hd (j:ℕ) : diff n f j≤2*Real.log 9 := by
    unfold diff
    have h1:=abs_le.mp (hs j)
    have h2:=abs_le.mp (hs (j+1))
    linarith
  have hquad (j:ℕ) : (diff n f j)^2/162≤H (diff n f j) := by
    have h:=H_quadratic (show 0≤2*Real.log 9 by positivity) (hd j)
    rw [exp_log9_exact] at h
    linarith
  let S:=∑j∈Finset.range (n+1),(diff n f j)^2
  have hS:0≤S:=Finset.sum_nonneg (fun j hj=>sq_nonneg _)
  have hsum:=Finset.sum_le_sum (s:=Finset.range (n+1)) (fun j hj=>
    mul_le_mul (hsmall j (by have:=Finset.mem_range.mp hj;omega)).1
      (hquad j) (by positivity) (hf j (by have:=Finset.mem_range.mp hj;omega)).le)
  have hR:m*S/648≤residual n f:=by
    unfold residual
    calc
      _ = ∑j∈Finset.range (n+1),m/4*((diff n f j)^2/162) := by
        dsimp [S]
        simp only [div_eq_mul_inv,Finset.mul_sum,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ ≤ _ := hsum
  have hIupper:info n f≤9*m/4*∑j∈Finset.range n,(slope n f (j+1))^2:=by
    unfold info
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j hj
    have hjn:=Finset.mem_range.mp hj
    have h:=Psi_upper (hf j hjn.le) (hf (j+1) (by omega))
      (hsmall j hjn.le).2 (hsmall (j+1) (by omega)).2
    simpa [slope,show j+1≤n by omega,show 0<j+1 by omega] using h
  have hP:=actual_diff_poincare n f
  have hIp:=hIupper.trans (mul_le_mul_of_nonneg_left hP (by positivity : 0≤9*m/4))
  change info n f≤9*m/4*(N^2*S) at hIp
  change info n f/(1458*N^2)≤residual n f
  apply (div_le_iff₀ (by positivity)).mpr
  have hRp:=mul_le_mul_of_nonneg_right hR (show 0≤1458*N^2 by positivity)
  nlinarith

theorem actual_weighted_log_coercivity (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) :
    info n f/(1458*(n+1:ℝ)^2)≤residual n f := by
  by_cases h:mass n f/(n+1:ℝ)^2≤ info n f
  · exact actual_large_energy n f hf h
  · exact actual_small_energy n f hf (lt_of_not_ge h)

def Bregman (x y a b:ℝ) :=
  Psi x y-Psi a b-
  (Real.log a-Real.log b+(a-b)/a)*(x-a)-
  (Real.log b-Real.log a+(b-a)/b)*(y-b)

def scalarB (r R:ℝ) :=
  (r-1)*Real.log r-(R-1)*Real.log R-(Real.log R+1-1/R)*(r-R)

theorem perspective_B (x y a b:ℝ) (hx:0<x) (hy:0<y) (ha:0<a) (hb:0<b) :
    Bregman x y a b=y*scalarB (x/y) (a/b) := by
  unfold Bregman scalarB Psi
  rw [Real.log_div hx.ne' hy.ne',Real.log_div ha.ne' hb.ne']
  field_simp
  ring

theorem scalar_B_lower (r R:ℝ) (hr:0<r) (hR:0<R) :
    H (Real.log R-Real.log r)≤scalarB r R := by
  have hh:=Real.log_le_sub_one_of_pos (div_pos hR hr)
  rw [Real.log_div hR.ne' hr.ne'] at hh
  have he:=mul_le_mul_of_nonneg_right hh hr.le
  have h0 : r*(R/r-1)=R-r:=by field_simp
  rw [←mul_comm r (R/r-1),h0] at he
  have hex : Real.exp (-(Real.log R-Real.log r))=r/R := by
    rw [show -(Real.log R-Real.log r)=Real.log r-Real.log R by ring,Real.exp_sub,
      Real.exp_log hr,Real.exp_log hR]
  unfold H scalarB
  rw [hex]
  have hdiff : (r-1)*Real.log r-(R-1)*Real.log R-(Real.log R+1-1/R)*(r-R)-
      (r/R-1+(Real.log R-Real.log r))=r*(Real.log r-Real.log R)-r+R := by
    field_simp
    ring
  linarith

theorem Bregman_lower (x y a b:ℝ) (hx:0<x) (hy:0<y) (ha:0<a) (hb:0<b) :
    y*H (Real.log (a/b)-Real.log (x/y)) ≤ Bregman x y a b := by
  rw [perspective_B x y a b hx hy ha hb]
  exact mul_le_mul_of_nonneg_left (scalar_B_lower _ _ (div_pos hx hy) (div_pos ha hb)) hy.le

theorem Bregman_nonnegative (x y a b:ℝ) (hx:0<x) (hy:0<y) (ha:0<a) (hb:0<b) :
    0≤Bregman x y a b :=
  (mul_nonneg hy.le (H_nonneg _)).trans (Bregman_lower x y a b hx hy ha hb)

theorem actual_interior_B (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (j:ℕ) (hj:j+2≤n) :
    f (j+1)*H (diff n f (j+1))≤Bregman (f j) (f (j+1)) (f (j+1)) (f (j+2)) := by
  have h0:=hf j (by omega)
  have h1:=hf (j+1) (by omega)
  have h2:=hf (j+2) hj
  have h:=Bregman_lower _ _ _ _ h0 h1 h1 h2
  rw [Real.log_div h1.ne' h2.ne',Real.log_div h0.ne' h1.ne'] at h
  have he : diff n f (j+1)=Real.log (f (j+1))-Real.log (f (j+2))-(Real.log (f j)-Real.log (f (j+1))) := by
    unfold diff slope
    rw [if_pos (by omega : 0<j+1 ∧ j+1≤n),
        if_pos (by omega : 0<j+1+1 ∧ j+1+1≤n)]
    rw [show j+1-1=j by omega,show j+1+1-1=j+1 by omega,show j+1+1=j+2 by omega]
    ring
  rw [he]
  exact h

theorem boundary_log_form (x y:ℝ) (hx:0<x) (hy:0<y) :
    x*H (Real.log x-Real.log y)≤Psi x y := by
  have h:=mul_le_mul_of_nonneg_left (H_boundary (Real.log x-Real.log y)) hx.le
  have he : Real.exp (-(Real.log x-Real.log y))=y/x := by
    rw [show -(Real.log x-Real.log y)=Real.log y-Real.log x by ring,
        Real.exp_sub,Real.exp_log hx,Real.exp_log hy]
  rw [he] at h
  unfold Psi
  have hh : x*((Real.log x-Real.log y)*(1-y/x))=(y-x)*(Real.log y-Real.log x) := by
    field_simp
    ring
  rw [hh] at h
  exact h

theorem actual_boundary_left (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (hn:1≤n) :
    f 0*H (diff n f 0)≤Psi (f 0) (f 1) := by
  unfold diff slope
  simp [hn]
  exact boundary_log_form (f 0) (f 1) (hf 0 (by omega)) (hf 1 hn)

theorem actual_boundary_right (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (hn:1≤n) :
    f n*H (diff n f n)≤Psi (f (n-1)) (f n) := by
  unfold diff slope
  rw [if_pos (by omega:0<n ∧ n≤n),if_neg (by omega:¬(0<n+1 ∧ n+1≤n)),sub_zero]
  rw [Psi_swap]
  exact boundary_log_form (f n) (f (n-1)) (hf n le_rfl) (hf (n-1) (by omega))

def fullResidual (n:ℕ) (f:ℕ→ℝ) :=
  (∑j∈Finset.range (n-1),
      (Bregman (f j) (f (j+1)) (f (j+1)) (f (j+2))+
      Bregman (f (j+1)) (f (j+2)) (f j) (f (j+1))))+
    Psi (f 0) (f 1)+Psi (f (n-1)) (f n)

theorem actual_residual_compare (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (hn:1≤n) :
    residual n f≤ fullResidual n f := by
  have h:=Finset.sum_le_sum (s:=Finset.range (n-1)) (fun j hj=>
    (actual_interior_B n f hf j (by have:=Finset.mem_range.mp hj;omega)).trans
      (le_add_of_nonneg_right (Bregman_nonnegative _ _ _ _
        (hf (j+1) (by have:=Finset.mem_range.mp hj;omega))
        (hf (j+2) (by have:=Finset.mem_range.mp hj;omega))
        (hf j (by have:=Finset.mem_range.mp hj;omega))
        (hf (j+1) (by have:=Finset.mem_range.mp hj;omega)))))
  have h1:=actual_boundary_left n f hf hn
  have h2:=actual_boundary_right n f hf hn
  unfold residual fullResidual
  rw [Finset.sum_range_succ,show n=(n-1)+1 by omega,Finset.sum_range_succ']
  -- The rewritten endpoint indices simplify by arithmetic; avoid modifying f itself.
  simp only [Nat.sub_add_cancel hn] at *
  linarith

theorem actual_all_positive_path_coercivity (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (hn:1≤n) :
    info n f/(1458*(n+1:ℝ)^2)≤ fullResidual n f :=
  (actual_weighted_log_coercivity n f hf).trans (actual_residual_compare n f hf hn)

#print axioms H_nonneg
#print axioms H_tangent
#print axioms H_jensen
#print axioms H_quadratic
#print axioms H_boundary
#print axioms H_large
#print axioms summation_by_parts
#print axioms actual_weighted_log_telescope
#print axioms mass_pos
#print axioms actual_Jensen
#print axioms actual_large_energy
#print axioms log_lower
#print axioms Psi_swap
#print axioms Psi_sqrt_order
#print axioms Psi_sqrt
#print axioms Psi_upper_order
#print axioms Psi_upper
#print axioms prefix_abs_bound
#print axioms pair_abs_bound
#print axioms actual_sqrt_energy
#print axioms actual_small_density
#print axioms actual_diff_poincare
#print axioms log_ratio_bound
#print axioms exp_log9_exact
#print axioms actual_small_energy
#print axioms actual_weighted_log_coercivity
#print axioms perspective_B
#print axioms scalar_B_lower
#print axioms Bregman_lower
#print axioms Bregman_nonnegative
#print axioms actual_interior_B
#print axioms boundary_log_form
#print axioms actual_boundary_left
#print axioms actual_boundary_right
#print axioms actual_residual_compare
#print axioms actual_all_positive_path_coercivity

end
end MeshCDI

