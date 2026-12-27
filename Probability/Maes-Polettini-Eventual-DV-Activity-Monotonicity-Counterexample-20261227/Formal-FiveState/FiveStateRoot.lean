import FiveStateActivity
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Topology.Order.IntermediateValue

open FiveStateActivity
open scoped NNReal
namespace FiveStateRoot
noncomputable section

def radius : ℝ := 1/10^6
def p1 : ℂ := 4*center^3+66*center^2+332*center+520
def p2 : ℂ := 6*center^2+66*center+166
def p3 : ℂ := 4*center+22

theorem radius_pos : 0<radius := by norm_num [radius]
theorem radius_le_one : radius≤1 := by norm_num [radius]

theorem center_norm_bounds :
    ‖P center‖<3/10^5 ∧ 77<‖p1‖ ∧ ‖p2‖<48 ∧ ‖p3‖<13 := by
  obtain ⟨h0,h1,h2,h3⟩ := actual_center_bounds
  rw [← Complex.sq_norm] at h0 h1 h2 h3
  unfold p1 p2 p3
  refine ⟨?_,?_,?_,?_⟩
  · nlinarith [norm_nonneg (P center)]
  · nlinarith [norm_nonneg (4*center^3+66*center^2+332*center+520)]
  · nlinarith [norm_nonneg (6*center^2+66*center+166)]
  · nlinarith [norm_nonneg (4*center+22)]

theorem p1_ne_zero : p1≠0 := by
  intro h
  have hh := center_norm_bounds.2.1
  rw [h,norm_zero] at hh
  linarith

def fixedMap (w : ℂ) := -(P center+p2*w^2+p3*w^3+w^4)/p1

theorem fixed_iff_root (w : ℂ) : fixedMap w=w ↔ P (center+w)=0 := by
  unfold fixedMap P p1 p2 p3
  constructor
  · intro h
    have hh := (div_eq_iff p1_ne_zero).mp h
    unfold p1 at hh
    linear_combination -hh
  · intro h
    apply (div_eq_iff p1_ne_zero).mpr
    unfold p1
    linear_combination -h

def slopeBound (x y : ℂ) := p2*(x+y)+p3*(x^2+x*y+y^2)+(x^3+x^2*y+x*y^2+y^3)

theorem slope_diff (x y : ℂ) :
    fixedMap x-fixedMap y= -( (x-y)*slopeBound x y)/p1 := by
  unfold fixedMap slopeBound
  rw [← sub_div]
  congr 1
  ring

theorem slope_bound (x y : ℂ) (hx : ‖x‖≤radius) (hy : ‖y‖≤radius) :
    ‖slopeBound x y‖≤139*radius := by
  have hx0 := norm_nonneg x
  have hy0 := norm_nonneg y
  have hr := radius_pos
  have hr1 := radius_le_one
  have hxy : ‖x‖*‖y‖≤radius^2 := by
    exact (mul_le_mul hx hy hy0 hr.le).trans_eq (by ring)
  have hx2 : ‖x‖^2≤radius^2 := pow_le_pow_left₀ hx0 hx 2
  have hy2 : ‖y‖^2≤radius^2 := pow_le_pow_left₀ hy0 hy 2
  have hx3 : ‖x‖^3≤radius^3 := pow_le_pow_left₀ hx0 hx 3
  have hy3 : ‖y‖^3≤radius^3 := pow_le_pow_left₀ hy0 hy 3
  have hx2y : ‖x‖^2*‖y‖≤radius^3 := by
    calc _ ≤ radius^2*radius := mul_le_mul hx2 hy hy0 (sq_nonneg _)
      _ = _ := by ring
  have hxy2 : ‖x‖*‖y‖^2≤radius^3 := by
    calc _ ≤ radius*radius^2 := mul_le_mul hx hy2 (sq_nonneg _) hr.le
      _ = _ := by ring
  have hs1 : ‖x+y‖≤2*radius := (norm_add_le _ _).trans (by linarith)
  have hs2 : ‖x^2+x*y+y^2‖≤3*radius^2 := by
    calc _ ≤ ‖x^2+x*y‖+‖y^2‖ := norm_add_le _ _
      _ ≤ ‖x^2‖+‖x*y‖+‖y^2‖ := by linarith [norm_add_le (x^2) (x*y)]
      _ ≤ _ := by rw [norm_pow,norm_mul,norm_pow]; linarith
  have hs3 : ‖x^3+x^2*y+x*y^2+y^3‖≤4*radius^3 := by
    calc _ ≤ ‖x^3+x^2*y+x*y^2‖+‖y^3‖ := norm_add_le _ _
      _ ≤ ‖x^3+x^2*y‖+‖x*y^2‖+‖y^3‖ := by linarith [norm_add_le (x^3+x^2*y) (x*y^2)]
      _ ≤ ‖x^3‖+‖x^2*y‖+‖x*y^2‖+‖y^3‖ := by
        linarith [norm_add_le (x^3) (x^2*y)]
      _ ≤ _ := by rw [norm_pow,norm_mul,norm_pow,norm_mul,norm_pow,norm_pow]; linarith
  have hp2 := center_norm_bounds.2.2.1.le
  have hp3 := center_norm_bounds.2.2.2.le
  have hs1' := mul_le_mul hp2 hs1 (norm_nonneg _) (by norm_num : 0≤(48:ℝ))
  have hs2' := mul_le_mul hp3 hs2 (norm_nonneg _) (by norm_num : 0≤(13:ℝ))
  unfold slopeBound
  calc _ ≤ ‖p2*(x+y)+p3*(x^2+x*y+y^2)‖+‖x^3+x^2*y+x*y^2+y^3‖ := norm_add_le _ _
    _ ≤ ‖p2*(x+y)‖+‖p3*(x^2+x*y+y^2)‖+‖x^3+x^2*y+x*y^2+y^3‖ := by linarith [norm_add_le (p2*(x+y)) (p3*(x^2+x*y+y^2))]
    _ ≤ 48*(2*radius)+13*(3*radius^2)+4*radius^3 := by rw [norm_mul,norm_mul]; linarith
    _ ≤ _ := by norm_num [radius]

theorem half_contraction (x y : ℂ) (hx : ‖x‖≤radius) (hy : ‖y‖≤radius) :
    ‖fixedMap x-fixedMap y‖≤(1/2)*‖x-y‖ := by
  rw [slope_diff,norm_div,norm_neg,norm_mul]
  have hp := center_norm_bounds.2.1
  apply (div_le_iff₀ (by linarith : 0<‖p1‖)).mpr
  have hs := slope_bound x y hx hy
  have hs' : ‖slopeBound x y‖≤(1/2)*‖p1‖ := by
    have he : 139*radius<77/2 := by norm_num [radius]
    linarith
  nlinarith only [mul_le_mul_of_nonneg_left hs' (norm_nonneg (x-y))]

theorem map_zero_small : ‖fixedMap 0‖<radius/2 := by
  unfold fixedMap
  simp
  have hp := center_norm_bounds.2.1
  apply (div_lt_iff₀ (by linarith : 0<‖p1‖)).mpr
  have hb := center_norm_bounds.1
  norm_num [radius] at *
  linarith

theorem fixedMap_closed (w : ℂ) (hw : ‖w‖≤radius) : ‖fixedMap w‖≤radius := by
  have hd := half_contraction w 0 hw (by simpa using radius_pos.le)
  rw [sub_zero] at hd
  have hh := norm_add_le (fixedMap w-fixedMap 0) (fixedMap 0)
  rw [sub_add_cancel] at hh
  linarith [map_zero_small]

abbrev Disk := ↥(Metric.closedBall (0:ℂ) radius)

instance : Nonempty Disk := ⟨⟨0,Metric.mem_closedBall_self radius_pos.le⟩⟩
instance : CompleteSpace Disk := Metric.isClosed_closedBall.isComplete.completeSpace_coe

theorem disk_norm (w : Disk) : ‖w.val‖≤radius := by
  have hw := w.prop
  change dist w.val 0 ≤ radius at hw
  simpa only [dist_eq_norm,sub_zero] using hw

def diskMap (w : Disk) : Disk := ⟨fixedMap w.val,by
  have hw := disk_norm w
  simpa [Metric.mem_closedBall,dist_eq_norm] using fixedMap_closed w.val hw⟩

theorem disk_contracts : ContractingWith (1/2:ℝ≥0) diskMap := by
  refine ⟨by norm_num,LipschitzWith.of_dist_le_mul ?_⟩
  intro x y
  change dist (fixedMap x.val) (fixedMap y.val)≤((1/2:ℝ≥0):ℝ)*dist x.val y.val
  rw [dist_eq_norm,dist_eq_norm]
  have hx := disk_norm x
  have hy := disk_norm y
  simpa using half_contraction x.val y.val hx hy

def root : ℂ := center+(ContractingWith.fixedPoint diskMap disk_contracts).val

theorem root_is_zero : P root=0 := by
  unfold root
  apply (fixed_iff_root _).mp
  have hh := disk_contracts.fixedPoint_isFixedPt
  exact congrArg Subtype.val hh

theorem root_in_disk : ‖root-center‖≤radius := by
  unfold root
  rw [add_sub_cancel_left]
  exact disk_norm _

theorem root_isolated : ∀ z : ℂ, ‖z-center‖≤radius → P z=0 → z=root := by
  intro z hz hp
  let w : Disk := ⟨z-center,by simpa [Metric.mem_closedBall,dist_eq_norm] using hz⟩
  have hf : Function.IsFixedPt diskMap w := by
    apply Subtype.ext
    change fixedMap (z-center)=z-center
    apply (fixed_iff_root _).mpr
    rwa [add_sub_cancel]
  have h := disk_contracts.fixedPoint_unique hf
  have hh := congrArg Subtype.val h
  unfold root
  change z-center=(ContractingWith.fixedPoint diskMap disk_contracts).val at hh
  rw [← hh,add_sub_cancel]

theorem root_in_box : bcontains rootBox root := by
  have h := root_in_disk
  have hr := Complex.abs_re_le_norm (root-center)
  have hi := Complex.abs_im_le_norm (root-center)
  rw [Complex.sub_re] at hr
  rw [Complex.sub_im] at hi
  have hr' := abs_le.mp (hr.trans h)
  have hi' := abs_le.mp (hi.trans h)
  norm_num [radius,center] at hr' hi'
  norm_num [rootBox,bcontains,contains]
  exact ⟨⟨by linarith [hr'.1],by linarith [hr'.2]⟩,
    ⟨by linarith [hi'.1],by linarith [hi'.2]⟩⟩

open Polynomial Finset

theorem root_im_pos : 0<root.im := by
  have h := root_in_box.2.1
  norm_num [rootBox] at h
  -- contains expanded by projection
  change (1362157/1000000:ℝ)≤root.im at h
  linarith

theorem root_re_bounds : (-2799856/1000000:ℝ)≤root.re ∧ root.re≤ -2799854/1000000 := by
  have h := root_in_box.1
  norm_num [contains,rootBox] at h ⊢
  exact h

theorem conj_root_zero : P (starRingEnd ℂ root)=0 := by
  have h := congrArg (starRingEnd ℂ) root_is_zero
  simpa [P,map_add,map_mul,map_pow,map_ofNat] using h

theorem real_roots_exist :
    ∃ x y : ℝ, x∈Set.Icc (-6535/1000) (-6534/1000) ∧ PR x=0 ∧
      y∈Set.Icc (-9866/1000) (-9865/1000) ∧ PR y=0 := by
  have hc : Continuous PR := by unfold PR; fun_prop
  obtain ⟨h1,h2,h3,h4⟩ := real_root_brackets
  have hL : (0:ℝ) ∈ Set.Icc (PR (-6535/1000)) (PR (-6534/1000)) := ⟨h1.le,h2.le⟩
  have hR : (0:ℝ) ∈ Set.Icc (PR (-9865/1000)) (PR (-9866/1000)) := ⟨h4.le,h3.le⟩
  obtain ⟨x,hx,hx0⟩ := intermediate_value_Icc (by norm_num : (-6535/1000:ℝ)≤ -6534/1000) hc.continuousOn hL
  obtain ⟨y,hy,hy0⟩ := intermediate_value_Icc' (by norm_num : (-9866/1000:ℝ)≤ -9865/1000) hc.continuousOn hR
  exact ⟨x,y,hx,hx0,hy,hy0⟩

def ppoly : ℂ[X] := X^4+C 22*X^3+C 166*X^2+C 520*X+C 625

theorem ppoly_eval (z : ℂ) : ppoly.eval z=P z := by simp [ppoly,P]

theorem ppoly_nonzero : ppoly≠0 := by
  intro h
  have hh := congrArg (fun p : ℂ[X] => p.coeff 4) h
  norm_num [ppoly,coeff_add,coeff_C_mul,coeff_X_pow,coeff_C] at hh

theorem ppoly_degree : ppoly.natDegree ≤4 := by
  unfold ppoly
  apply (natDegree_add_le_of_le (m:=4) (n:=4))
  · apply (natDegree_add_le_of_le (m:=4) (n:=4))
    · apply (natDegree_add_le_of_le (m:=4) (n:=4))
      · apply (natDegree_add_le_of_le (m:=4) (n:=4)) <;> norm_num [natDegree_C_mul]
      · rw [natDegree_C_mul (by norm_num)]
        norm_num
    · rw [natDegree_C_mul (by norm_num)]
      simp
  · simp

theorem quartic_all_roots :
    ∃ x y : ℝ, x∈Set.Icc (-6535/1000) (-6534/1000) ∧
    y∈Set.Icc (-9866/1000) (-9865/1000) ∧
    P (x:ℂ)=0 ∧ P (y:ℂ)=0 ∧
    (∀ z : ℂ, P z=0 → z=root ∨ z=starRingEnd ℂ root ∨ z=(x:ℂ) ∨ z=(y:ℂ)) ∧
    ppoly.roots.Nodup := by
  classical
  obtain ⟨x,y,hx,hx0,hy,hy0⟩ := real_roots_exist
  have hxC : P (x:ℂ)=0 := by unfold P; unfold PR at hx0; exact_mod_cast hx0
  have hyC : P (y:ℂ)=0 := by unfold P; unfold PR at hy0; exact_mod_cast hy0
  have him := root_im_pos
  have hr_c : root≠starRingEnd ℂ root := by
    intro h
    have hh := congrArg Complex.im h
    simp at hh
    linarith
  have hr_x : root≠(x:ℂ) := by
    intro h; have hh := congrArg Complex.im h; simp at hh; linarith
  have hr_y : root≠(y:ℂ) := by
    intro h; have hh := congrArg Complex.im h; simp at hh; linarith
  have hc_x : starRingEnd ℂ root≠(x:ℂ) := by
    intro h; have hh := congrArg Complex.im h; simp at hh; linarith
  have hc_y : starRingEnd ℂ root≠(y:ℂ) := by
    intro h; have hh := congrArg Complex.im h; simp at hh; linarith
  have hx_y : (x:ℂ)≠(y:ℂ) := by
    intro h
    have hh := congrArg Complex.re h
    simp at hh
    linarith [hx.1,hy.2]
  let S : Finset ℂ := {root,starRingEnd ℂ root,(x:ℂ),(y:ℂ)}
  have hcard : S.card=4 := by
    simp [S,Finset.card_insert_of_notMem,hr_c,hr_x,hr_y,hc_x,hc_y,hx_y]
  have hs : S ⊆ ppoly.roots.toFinset := by
    intro z hz
    rw [Multiset.mem_toFinset,mem_roots ppoly_nonzero]
    change ppoly.eval z=0
    rw [ppoly_eval]
    simp only [S,mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl|rfl|rfl
    · exact root_is_zero
    · exact conj_root_zero
    · exact hxC
    · exact hyC
  have hle : ppoly.roots.toFinset.card≤4 :=
    (Multiset.toFinset_card_le _).trans ((card_roots' _).trans ppoly_degree)
  have hEq : S=ppoly.roots.toFinset := eq_of_subset_of_card_le hs (by omega)
  have hnd : ppoly.roots.Nodup := by
    apply Multiset.toFinset_card_eq_card_iff_nodup.mp
    have hh := (card_roots' ppoly).trans ppoly_degree
    have hhh := Multiset.toFinset_card_le ppoly.roots
    rw [← hEq,hcard] at hhh
    rw [← hEq,hcard]
    omega
  refine ⟨x,y,hx,hy,hxC,hyC,?_,hnd⟩
  intro z hz
  have hh : z ∈ ppoly.roots.toFinset := by
    rw [Multiset.mem_toFinset,mem_roots ppoly_nonzero]
    exact (ppoly_eval z).trans hz
  rw [← hEq] at hh
  simpa [S] using hh

theorem root_nonzero : root≠0 := by
  intro h
  have hi := root_im_pos
  rw [h,Complex.zero_im] at hi
  linarith

theorem root_decay : -2800856/1000000≤(root-(eta:ℂ)).re ∧
    (root-(eta:ℂ)).re≤ -2800854/1000000 := by
  have h := root_re_bounds
  norm_num [Complex.sub_re,FiveStateActivity.eta] at *
  exact ⟨by linarith [h.1],by linarith [h.2]⟩

theorem stationary_kernel_constant (f : State→ℂ) (hf : A0C.mulVec f=0) :
    ∀ j : State, f j=f 0 := by
  have he : A0C.mulVec f=fun j=>0*f j := by simpa
  have h₁ := eigenfunction_recurrence 0 f he 0
  have h₂ := eigenfunction_recurrence 0 f he 1
  have h₃ := eigenfunction_recurrence 0 f he 2
  have h₄ := eigenfunction_recurrence 0 f he 3
  change f 1=(1+0/(r 0:ℂ))*f 0 at h₁
  change f 2=(1+0/(r 1:ℂ))*f 1 at h₂
  change f 3=(1+0/(r 2:ℂ))*f 2 at h₃
  change f 4=(1+0/(r 3:ℂ))*f 3 at h₄
  simp at h₁ h₂ h₃ h₄
  intro j
  fin_cases j <;> simp [h₁,h₂,h₃,h₄]

theorem centered_refreshed_spectrum (lam : ℂ) (f : State→ℂ) (hf : f≠0)
    (hc : ∑ j : State, (pi j:ℂ)*f j=0) (he : AC.mulVec f=fun j=>lam*f j) :
    P (lam+(eta:ℂ))=0 := by
  have hh : A0C.mulVec f=fun j=>(lam+(eta:ℂ))*f j := by
    funext j
    have hj := congrFun he j
    rw [A_action,hc] at hj
    rw [A0_action]
    linear_combination hj
  have hz : lam+(eta:ℂ)≠0 := by
    intro hz
    rw [hz] at hh
    simp at hh
    have hf₀ := stationary_kernel_constant f hh
    simp_rw [hf₀] at hc
    rw [← sum_mul] at hc
    have hp : (∑ j : State, (pi j:ℂ))=1 := by exact_mod_cast pi_total
    rw [hp,one_mul] at hc
    apply hf
    funext j
    rw [hf₀ j,hc]
    rfl
  exact actual_nonzero_eigen_quartic (lam+(eta:ℂ)) f hf hz hh

def eigenPlus := root-(eta:ℂ)
def eigenMinus := starRingEnd ℂ root-(eta:ℂ)

theorem actual_pair_dominance :
    (∃ f : State→ℂ, f≠0 ∧ (∑ j : State,(pi j:ℂ)*f j)=0 ∧ AC.mulVec f=fun j=>eigenPlus*f j) ∧
    (∃ f : State→ℂ, f≠0 ∧ (∑ j : State,(pi j:ℂ)*f j)=0 ∧ AC.mulVec f=fun j=>eigenMinus*f j) ∧
    (-281/100:ℝ)<eigenPlus.re ∧ eigenPlus.im>0 ∧ eigenMinus.im<0 ∧ eigenMinus.re=eigenPlus.re ∧
    (∀ lam : ℂ, ∀ f : State→ℂ, f≠0 → (∑ j : State, (pi j:ℂ)*f j)=0 →
      AC.mulVec f=(fun j=>lam*f j) → lam≠eigenPlus → lam≠eigenMinus → lam.re< -653/100) := by
  have hn : starRingEnd ℂ root≠0 := by
    intro h
    apply root_nonzero
    exact map_eq_zero_iff (starRingEnd ℂ) (starRingEnd ℂ).injective |>.mp h
  have hrd := root_decay.1
  have hri := root_im_pos
  refine ⟨⟨fVec root,fVec_nonzero root,centered_eigenvector root root_is_zero root_nonzero,
    refreshed_eigenvector root root_is_zero root_nonzero⟩,
    ⟨fVec (starRingEnd ℂ root),fVec_nonzero _,centered_eigenvector _ conj_root_zero hn,
      refreshed_eigenvector _ conj_root_zero hn⟩,?_,?_,?_,?_,?_⟩
  · unfold eigenPlus
    linarith
  · simp [eigenPlus,hri]
  · simp [eigenMinus,hri]
  · simp [eigenMinus,eigenPlus]
  · intro lam f hf hc he hp hm
    have hz := centered_refreshed_spectrum lam f hf hc he
    obtain ⟨x,y,hx,hy,hx0,hy0,hall,_⟩ := quartic_all_roots
    rcases hall _ hz with hr|hr|hr|hr
    · exfalso
      exact hp (by unfold eigenPlus; linear_combination hr)
    · exfalso
      exact hm (by unfold eigenMinus; linear_combination hr)
    · have hh := congrArg Complex.re hr
      norm_num [FiveStateActivity.eta] at hh
      linarith [hx.2]
    · have hh := congrArg Complex.re hr
      norm_num [FiveStateActivity.eta] at hh
      linarith [hy.2]

theorem actual_fixture_sign_margins :
    P root=0 ∧ bcontains rootBox root ∧
    BC.mulVec (gEta root)=fVec root ∧
    (∑ j : State, (pi j:ℂ)*gEta root j)=0 ∧
    (0<(∑ j : State, Complex.normSq (fVec root j)/(r j:ℝ)) ∧
      (82/100:ℝ)^2*(∑ j : State, Complex.normSq (fVec root j)/(r j:ℝ))^2 <
        Complex.normSq (∑ j : State, (fVec root j)^2/(r j:ℂ))) ∧
    (0<(∑ j : State, starRingEnd ℂ (fVec root j)*gEta root j/(r j:ℂ)).re ∧
      (9/10:ℝ)^2*(∑ j : State, starRingEnd ℂ (fVec root j)*gEta root j/(r j:ℂ)).re^2 <
        Complex.normSq (∑ j : State, fVec root j*gEta root j/(r j:ℂ))) ∧
    19*(-root.re+1/1000)^2<81*root.im^2 :=
  ⟨root_is_zero,root_in_box,actual_refreshed_inverse root root_is_zero root_nonzero,centered_refreshed_inverse root,
    actual_entropy_anisotropy root root_in_box,actual_refreshed_anisotropy root root_in_box,
    actual_shifted_threshold root root_in_box⟩

end
end FiveStateRoot

#print axioms FiveStateRoot.radius_pos
#print axioms FiveStateRoot.radius_le_one
#print axioms FiveStateRoot.center_norm_bounds
#print axioms FiveStateRoot.p1_ne_zero
#print axioms FiveStateRoot.fixed_iff_root
#print axioms FiveStateRoot.slope_diff
#print axioms FiveStateRoot.slope_bound
#print axioms FiveStateRoot.half_contraction
#print axioms FiveStateRoot.map_zero_small
#print axioms FiveStateRoot.fixedMap_closed
#print axioms FiveStateRoot.disk_norm
#print axioms FiveStateRoot.disk_contracts
#print axioms FiveStateRoot.root_is_zero
#print axioms FiveStateRoot.root_in_disk
#print axioms FiveStateRoot.root_isolated
#print axioms FiveStateRoot.root_in_box
#print axioms FiveStateRoot.root_im_pos
#print axioms FiveStateRoot.root_re_bounds
#print axioms FiveStateRoot.conj_root_zero
#print axioms FiveStateRoot.real_roots_exist
#print axioms FiveStateRoot.ppoly_eval
#print axioms FiveStateRoot.ppoly_nonzero
#print axioms FiveStateRoot.ppoly_degree
#print axioms FiveStateRoot.quartic_all_roots
#print axioms FiveStateRoot.root_nonzero
#print axioms FiveStateRoot.root_decay
#print axioms FiveStateRoot.stationary_kernel_constant
#print axioms FiveStateRoot.centered_refreshed_spectrum
#print axioms FiveStateRoot.actual_pair_dominance
#print axioms FiveStateRoot.actual_fixture_sign_margins
