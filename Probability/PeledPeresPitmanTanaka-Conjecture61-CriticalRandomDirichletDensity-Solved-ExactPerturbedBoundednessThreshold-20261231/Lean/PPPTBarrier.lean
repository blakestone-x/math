import Mathlib.Tactic
import Mathlib.MeasureTheory.Measure.Typeclasses.Finite
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
open scoped BigOperators
open Set
namespace PPPTBarrier
noncomputable section

theorem compact_barrier_max {I : Type*} (w b : I→ℝ) (h : ℝ) (K : ℝ)
    (hh : 0<h) (hK : 0≤K) (hw : ∀ i,0<w i) (hb : ∀ i,0≤b i) (hs : Summable b)
    (G : ℝ→ℝ) (hn : ∀ x,0≤G x) (hu : UpperSemicontinuous G)
    (B : ℝ→ℝ) (hB : ∀ x,0<B x) (hm : Monotone B)
    (C : ℝ) (hC : 0≤C) (hinit : ∀ x≤K*h,G x≤C)
    (hzero : ∀ x< -h,G x=0)
    (hrec : ∀ x>K*h,
      x*G x≤∑' i, (if w i≤x+h then b i*(B (x-w i)/B x) else 0)*G (x-w i))
    (hstrict : ∀ x>K*h,
      (∑' i, (if w i≤x+h then b i*(B (x-w i)/B x) else 0))<x) :
    ∀ x,G x≤C := by
  classical
  intro x
  by_cases hx : x≤K*h
  · exact hinit _ hx
  by_contra! hbad
  have hkh : 0≤K*h := mul_nonneg hK hh.le
  have hnh : -h≤x := by linarith
  obtain ⟨z,hz,hmz⟩ := (hu.upperSemicontinuousOn (Icc (-h) x)).exists_isMaxOn
    (Set.nonempty_Icc.mpr hnh) isCompact_Icc
  have hmax : ∀ t∈Icc (-h) x,G t≤G z := hmz
  have hbadz : C<G z := lt_of_lt_of_le hbad (hmax x ⟨hnh,le_rfl⟩)
  have hzK : K*h<z := by
    by_contra! hzK
    exact (not_lt_of_ge (hinit z hzK)) hbadz
  let c : I→ℝ := fun i=>if w i≤z+h then b i*(B (z-w i)/B z) else 0
  have hc0 : ∀ i,0≤c i := by
    intro i
    dsimp [c]
    split_ifs
    · exact mul_nonneg (hb i) (div_nonneg (hB _).le (hB _).le)
    · exact le_rfl
  have hcb : ∀ i,c i≤b i := by
    intro i
    dsimp [c]
    split_ifs
    · have hr : B (z-w i)/B z≤1 := (div_le_iff₀ (hB z)).2 (by
        rw [one_mul]
        exact hm (by linarith [hw i]))
      simpa only [mul_one] using mul_le_mul_of_nonneg_left hr (hb i)
    · exact hb i
  have hcs : Summable c := Summable.of_nonneg_of_le hc0 hcb hs
  have hshift : ∀ i,G (z-w i)≤G z := by
    intro i
    by_cases hi : z-w i< -h
    · rw [hzero _ hi]
      exact hn _
    · exact hmax _ ⟨le_of_not_gt hi,by linarith [hz.2,hw i]⟩
  have hpt : ∀ i,c i*G (z-w i)≤c i*G z :=
    fun i=>mul_le_mul_of_nonneg_left (hshift i) (hc0 i)
  have hsprod : Summable (fun i=>c i*G (z-w i)) :=
    Summable.of_nonneg_of_le (fun i=>mul_nonneg (hc0 i) (hn _)) hpt (hcs.mul_right _)
  have hsum := hsprod.tsum_le_tsum hpt (hcs.mul_right (G z))
  rw [tsum_mul_right] at hsum
  have hineq : z*G z≤∑' i,c i*G (z-w i) := hrec z hzK
  have hcst : (∑' i,c i)<z := hstrict z hzK
  exact (not_lt_of_ge (hineq.trans hsum)) (mul_lt_mul_of_pos_right hcst (hC.trans_lt hbadz))

theorem exp_deficit_small (u : ℝ) (hu : 0≤u) (hu1 : u≤1) :
    u/2≤1-Real.exp (-u) := by
  have he := Real.add_one_le_exp u
  have h1 : 0<1+u := by linarith
  have hrec : Real.exp (-u)≤1/(1+u) := by
    rw [Real.exp_neg,inv_eq_one_div]
    exact one_div_le_one_div_of_le h1 (by linarith)
  have hh : u/2≤1-1/(1+u) := by
    have ht : (u/2)*(1+u)≤u := by nlinarith [mul_nonneg hu (sub_nonneg.mpr hu1)]
    apply (le_sub_iff_add_le).2
    calc
      u/2+1/(1+u) = (u/2*(1+u)+1)/(1+u) := by field_simp
      _ ≤ 1 := (div_le_iff₀ h1).2 (by linarith)
  linarith

theorem exp_deficit_large (u : ℝ) (hu : 1≤u) :
    (1:ℝ)/2≤1-Real.exp (-u) := by
  have h := exp_deficit_small 1 (by norm_num) (by norm_num)
  have he : Real.exp (-u)≤Real.exp (-1) := Real.exp_monotone (by linarith)
  linarith

theorem strict_contraction_scalar (A c C k t : ℝ)
    (hA : 0<A) (hc : 0<c) (hk : 0<k) (ht : 0<t)
    (hcap : t≤c/(4*A)) (hC : C>4*A/(c*k)) :
    1+A*t-c*(1-Real.exp (-C*k*t))<1 := by
  have hck : 4*A<C*(c*k) := (div_lt_iff₀ (mul_pos hc hk)).1 hC
  have hCp : 0<C := lt_trans (by positivity : 0<4*A/(c*k)) hC
  have hpos : 0≤C*k*t := by positivity
  by_cases hu : C*k*t≤1
  · have h := exp_deficit_small (C*k*t) hpos hu
    have hh := mul_le_mul_of_nonneg_left h hc.le
    have hstrong := mul_lt_mul_of_pos_right hck ht
    rw [← neg_mul,← neg_mul] at hh
    linarith only [hh,hstrong,mul_pos hA ht]
  · have h := exp_deficit_large (C*k*t) (by linarith)
    have hh := mul_le_mul_of_nonneg_left h hc.le
    have hcap' := (le_div_iff₀ (show 0<4*A by positivity)).1 hcap
    rw [← neg_mul,← neg_mul] at hh
    linarith only [hh,hcap',mul_pos hA ht]

def activeMass {I : Type*} (b w : I→ℝ) (z : ℝ) : ℝ :=
  ∑' i, if w i≤z then b i else 0

def windowMass {I : Type*} (b w : I→ℝ) (x : ℝ) : ℝ :=
  ∑' i, if x/4≤w i ∧ w i≤x/2 then b i else 0

def ratioMass {I : Type*} (b w : I→ℝ) (x h : ℝ) (r : I→ℝ) : ℝ :=
  ∑' i, if w i≤x+h then b i*r i else 0

theorem window_mass_contraction {I : Type*} (b w r : I→ℝ) (x h E : ℝ)
    (hx : 0<x) (hh : 0≤h) (hb : ∀ i,0≤b i) (hs : Summable b)
    (_hE : 0≤E) (_hE1 : E≤1) (hr : ∀ i,0≤r i ∧ r i≤1)
    (hwin : ∀ i,x/4≤w i → w i≤x/2 → r i≤E) :
    ratioMass b w x h r ≤ activeMass b w (x+h)-(1-E)*windowMass b w x := by
  classical
  let a : I→ℝ := fun i=>if w i≤x+h then b i else 0
  let d : I→ℝ := fun i=>if x/4≤w i ∧ w i≤x/2 then b i else 0
  let q : I→ℝ := fun i=>if w i≤x+h then b i*r i else 0
  have ha0 : ∀ i,0≤a i := by intro i; dsimp [a]; split_ifs <;> first | exact hb i | exact le_rfl
  have hd0 : ∀ i,0≤d i := by intro i; dsimp [d]; split_ifs <;> first | exact hb i | exact le_rfl
  have hqa : ∀ i,q i≤b i := by
    intro i
    dsimp [q]
    split_ifs
    · simpa only [mul_one] using mul_le_mul_of_nonneg_left (hr i).2 (hb i)
    · exact hb i
  have hqa0 : ∀ i,0≤q i := by
    intro i
    dsimp [q]; split_ifs
    · exact mul_nonneg (hb i) (hr i).1
    · exact le_rfl
  have hsa : Summable a := Summable.of_nonneg_of_le ha0 (by intro i; dsimp [a]; split_ifs <;> first | exact le_rfl | exact hb i) hs
  have hsd : Summable d := Summable.of_nonneg_of_le hd0 (by intro i; dsimp [d]; split_ifs <;> first | exact le_rfl | exact hb i) hs
  have hsq : Summable q := Summable.of_nonneg_of_le hqa0 hqa hs
  have hpt : ∀ i,q i≤a i-(1-E)*d i := by
    intro i
    dsimp [q,a,d]
    by_cases hd : x/4≤w i ∧ w i≤x/2
    · have ha : w i≤x+h := by linarith [hd.2]
      simp only [if_pos ha,if_pos hd]
      have h := mul_le_mul_of_nonneg_left (hwin i hd.1 hd.2) (hb i)
      linarith
    · by_cases ha : w i≤x+h
      · simp only [if_pos ha,if_neg hd,mul_zero,sub_zero]
        simpa only [mul_one] using mul_le_mul_of_nonneg_left (hr i).2 (hb i)
      · simp only [if_neg ha,if_neg hd,mul_zero,sub_zero,le_refl]
  have ht := hsq.tsum_le_tsum hpt (hsa.sub (hsd.mul_left (1-E)))
  rw [hsa.tsum_sub (hsd.mul_left (1-E)),tsum_mul_left] at ht
  exact ht

theorem small_window_strict {I : Type*} (b w r : I→ℝ) (x h A c C k t : ℝ)
    (hx : 0<x) (hh : 0≤h) (hb : ∀ i,0≤b i) (hs : Summable b)
    (hA : 0<A) (hc : 0<c) (hk : 0<k) (ht : 0<t)
    (hcap : t≤c/(4*A)) (hC : C>4*A/(c*k))
    (ha : activeMass b w (x+h)≤x*(1+A*t))
    (hd : c*x≤windowMass b w x)
    (hr : ∀ i,0≤r i ∧ r i≤1)
    (hwin : ∀ i,x/4≤w i → w i≤x/2 → r i≤Real.exp (-C*k*t)) :
    ratioMass b w x h r<x := by
  have hCp : 0<C := lt_trans (by positivity : 0<4*A/(c*k)) hC
  let E := Real.exp (-C*k*t)
  have hE : 0≤E := (Real.exp_pos _).le
  have hE1 : E≤1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_pos (mul_pos hCp hk) ht])
  have hsum := window_mass_contraction b w r x h E hx hh hb hs hE hE1 hr hwin
  have hdef := mul_le_mul_of_nonneg_left hd (sub_nonneg.mpr hE1)
  have hst := strict_contraction_scalar A c C k t hA hc hk ht hcap hC
  have hstx := mul_lt_mul_of_pos_right hst hx
  dsimp [E] at hsum hdef
  nlinarith only [hsum,ha,hdef,hstx]

def barrier (R η C h x : ℝ) : ℝ :=
  Real.exp (C*(min (max x 0) R)^η - C*h/(max x 0+h))

theorem barrier_pos (R η C h x : ℝ) : 0<barrier R η C h x := Real.exp_pos _

theorem barrier_monotone (R η C h : ℝ) (hR : 0≤R) (hη : 0≤η) (hC : 0≤C) (hh : 0<h) :
    Monotone (barrier R η C h) := by
  intro x y hxy
  unfold barrier
  apply Real.exp_monotone
  have hm : (max x 0)≤max y 0 := max_le_max hxy le_rfl
  have hp : 0≤min (max x 0) R := le_min (le_max_right _ _) hR
  have hpow := Real.rpow_le_rpow hp (min_le_min hm le_rfl) hη
  have hx : 0<max x 0+h := by linarith [le_max_right x 0]
  have hy : 0<max y 0+h := by linarith [le_max_right y 0]
  have hdiv : C*h/(max y 0+h)≤C*h/(max x 0+h) :=
    div_le_div_of_nonneg_left (mul_nonneg hC hh.le) hx (by linarith)
  linarith [mul_le_mul_of_nonneg_left hpow hC]

theorem barrier_bounds (R η C h x : ℝ) (hR : 0≤R) (hη : 0≤η) (hC : 0≤C) (hh : 0<h) :
    Real.exp (-C)≤barrier R η C h x ∧ barrier R η C h x≤Real.exp (C*R^η) := by
  unfold barrier
  have hp : 0≤min (max x 0) R := le_min (le_max_right _ _) hR
  have hx : 0<max x 0+h := by linarith [le_max_right x 0]
  have hdiv : C*h/(max x 0+h)≤C := (div_le_iff₀ hx).2 (by nlinarith [mul_nonneg hC (le_max_right x 0)])
  have hp0 : 0≤C*(min (max x 0) R)^η := mul_nonneg hC (Real.rpow_nonneg hp _)
  have hp1 := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hp (min_le_right _ _) hη) hC
  have hd0 := div_nonneg (mul_nonneg hC hh.le) hx.le
  exact ⟨Real.exp_monotone (by linarith),Real.exp_monotone (by linarith)⟩

theorem barrier_ratio (R η C h x y : ℝ) (hR : 0≤R) (hη : 0≤η) (hC : 0≤C)
    (hh : 0<h) (hy : 0≤y) :
    0≤barrier R η C h (x-y)/barrier R η C h x ∧
      barrier R η C h (x-y)/barrier R η C h x≤1 := by
  refine ⟨div_nonneg (barrier_pos ..).le (barrier_pos ..).le,?_⟩
  apply (div_le_iff₀ (barrier_pos ..)).2
  rw [one_mul]
  exact barrier_monotone R η C h hR hη hC hh (by linarith)

def ksmall (η : ℝ) : ℝ := min (1-(3/4:ℝ)^η) (1/16)

theorem ksmall_pos (η : ℝ) (hη : 0<η) : 0<ksmall η := by
  unfold ksmall
  apply lt_min
  · exact sub_pos.mpr (by
      have h := Real.rpow_lt_rpow (by norm_num : 0≤(3/4:ℝ)) (by norm_num : (3/4:ℝ)<1) hη
      simpa only [Real.one_rpow] using h)
  · norm_num

theorem rational_window_loss (x y h : ℝ) (hx : 0<x) (hh : 0≤h) (hhx : h≤x)
    (hy1 : x/4≤y) (hy2 : y≤x/2) :
    h/(16*x)≤h/(x-y+h)-h/(x+h) := by
  have hA : 0<x-y+h := by linarith
  have hB : 0<x+h := by linarith
  have hden : 0<(x-y+h)*(x+h) := mul_pos hA hB
  have h4 : (x-y+h)*(x+h)≤4*x*x := by
    have h1 : x-y+h≤2*x := by linarith
    have h2 : x+h≤2*x := by linarith
    nlinarith only [mul_le_mul h1 h2 hB.le (by positivity : 0≤2*x)]
  have h16 : (x-y+h)*(x+h)≤16*x*y := by
    have h1 := mul_le_mul_of_nonneg_left (show x≤4*y by linarith) (show 0≤4*x by positivity)
    nlinarith
  have heq : h/(x-y+h)-h/(x+h)=h*y/((x-y+h)*(x+h)) := by field_simp; ring
  rw [heq]
  apply (div_le_div_iff₀ (by positivity : 0<16*x) hden).2
  nlinarith only [mul_le_mul_of_nonneg_left h16 hh]

theorem barrier_window_ratio (R η C h x y : ℝ)
    (hη : 0<η) (hC : 0≤C) (hh : 0<h) (hx : 0<x) (hxR : x≤R)
    (hhx : h≤x) (hy1 : x/4≤y) (hy2 : y≤x/2) :
    barrier R η C h (x-y)/barrier R η C h x≤
      Real.exp (-C*ksmall η*(x^η+h/x)) := by
  have hy0 : 0≤x-y := by linarith
  have hyR : x-y≤R := by linarith
  have h3 : 0≤(3/4:ℝ) := by norm_num
  have hpow := Real.rpow_le_rpow hy0 (show x-y≤x*(3/4:ℝ) by linarith) hη.le
  rw [Real.mul_rpow hx.le h3] at hpow
  have hpow' : (1-(3/4:ℝ)^η)*x^η≤x^η-(x-y)^η := by linarith
  have hk : ksmall η≤1-(3/4:ℝ)^η := min_le_left _ _
  have hk2 : ksmall η≤1/16 := min_le_right _ _
  have hpl := mul_le_mul_of_nonneg_right hk (Real.rpow_nonneg hx.le η)
  have hfrac : ksmall η*(h/x)≤h/(16*x) := by
    calc
      _ ≤ (1/16)*(h/x) := mul_le_mul_of_nonneg_right hk2 (div_nonneg hh.le hx.le)
      _ = _ := by ring
  have hrat := rational_window_loss x y h hx hh.le hhx hy1 hy2
  have hsum : ksmall η*(x^η+h/x)≤x^η-(x-y)^η+(h/(x-y+h)-h/(x+h)) := by nlinarith only [hpow',hpl,hfrac,hrat]
  unfold barrier
  rw [← Real.exp_sub]
  simp only [max_eq_left hy0,max_eq_left hx.le,min_eq_left hyR,min_eq_left hxR]
  apply Real.exp_monotone
  have hmul := mul_le_mul_of_nonneg_left hsum hC
  rw [mul_div_assoc C h, mul_div_assoc C h]
  nlinarith only [hmul]

theorem positive_shift_medium (R δ η y : ℝ) (hδ : 0<δ) (hR : δ≤R)
    (hη : 0<η) (hy : 0<y) :
    ∃ l>0, ∀ x∈Icc δ R, l≤x^η-(max (x-y) 0)^η := by
  let f : ℝ→ℝ := fun x=>x^η-(max (x-y) 0)^η
  have hc : Continuous f := by
    apply Continuous.sub (Real.continuous_rpow_const hη.le)
    exact (continuous_id.sub continuous_const |>.max continuous_const).rpow_const (fun _=>Or.inr hη.le)
  obtain ⟨x,hx,hm⟩ := isCompact_Icc.exists_isMinOn (Set.nonempty_Icc.mpr hR) hc.continuousOn
  refine ⟨f x,?_,hm⟩
  have hxpos : 0<x := hδ.trans_le hx.1
  unfold f
  apply sub_pos.mpr
  exact Real.rpow_lt_rpow (le_max_right _ _) (max_lt (by linarith) hxpos) hη

theorem barrier_medium_ratio (R δ η C h x y l : ℝ) (hδ : 0<δ) (_hR : δ≤R)
    (_hη : 0<η) (hC : 0≤C) (hh : 0<h) (hx : x∈Icc δ R) (hy : 0≤y)
    (hl : l≤x^η-(max (x-y) 0)^η) :
    barrier R η C h (x-y)/barrier R η C h x≤Real.exp (-C*l) := by
  have hxp : 0<x := hδ.trans_le hx.1
  have hmax : max (x-y) 0≤x := max_le (by linarith) hxp.le
  have hmaxR := hmax.trans hx.2
  unfold barrier
  rw [← Real.exp_sub]
  simp only [max_eq_left hxp.le,min_eq_left hmaxR,min_eq_left hx.2]
  apply Real.exp_monotone
  have hdx : 0<max (x-y) 0+h := by linarith [le_max_right (x-y) 0]
  have hdiv := div_le_div_of_nonneg_left (show 0≤C*h by positivity) hdx (show max (x-y) 0+h≤x+h by linarith)
  have hmul := mul_le_mul_of_nonneg_left hl hC
  linarith only [hdiv,hmul]

theorem exponential_weight_tail (b l : ℕ→ℝ) (hb : ∀ i,0≤b i) (hs : Summable b)
    (hl : ∀ i,0<l i) (e C0 : ℝ) (he : 0<e) :
    ∃ C≥max C0 0, ∀ C'≥C, (∑' i,b i*Real.exp (-C'*l i))<e := by
  classical
  let T := ∑' i,b i
  have hT : 0≤T := tsum_nonneg hb
  have hconv := hs.tendsto_sum_tsum_nat
  have hevent : ∀ᶠ N : ℕ in Filter.atTop,T-e/2 < ∑ i∈Finset.range N,b i :=
    hconv.eventually_const_lt (by linarith : T-e/2<T)
  obtain ⟨N,hN,hN1⟩ := (hevent.and (Filter.eventually_ge_atTop (1:ℕ))).exists
  have hne : (Finset.range N).Nonempty := ⟨0,Finset.mem_range.mpr (by omega)⟩
  obtain ⟨j,hj,hjmin⟩ := Finset.exists_min_image (Finset.range N) l hne
  let C := max (max C0 0) ((2*T+1)/(e*l j))
  refine ⟨C,le_max_left _ _,?_⟩
  intro C' hCC
  have hCp : 0≤C' := (le_max_right C0 0).trans ((le_max_left _ _).trans hCC)
  have hCbound : (2*T+1)/(e*l j)≤C' := (le_max_right _ _).trans hCC
  have hCe : 2*T+1≤C'*(e*l j) := (div_le_iff₀ (mul_pos he (hl j))).1 hCbound
  have hden : 0<1+C'*l j := by nlinarith [mul_nonneg hCp (hl j).le]
  have hrec : Real.exp (-C'*l j)≤1/(1+C'*l j) := by
    rw [neg_mul,Real.exp_neg,inv_eq_one_div]
    exact one_div_le_one_div_of_le hden (by linarith [Real.add_one_le_exp (C'*l j)])
  have hhead : T*Real.exp (-C'*l j)<e/2 := by
    have hh := mul_le_mul_of_nonneg_left hrec hT
    have hstrict : T/(1+C'*l j)<e/2 := (div_lt_iff₀ hden).2 (by nlinarith only [hCe,he])
    rw [mul_one_div] at hh
    exact hh.trans_lt hstrict
  let f : ℕ→ℝ := fun i=>b i*Real.exp (-C'*l i)
  have hf0 : ∀ i,0≤f i := fun i=>mul_nonneg (hb i) (Real.exp_pos _).le
  have hfb : ∀ i,f i≤b i := by
    intro i
    have hx : Real.exp (-C'*l i)≤1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hCp (hl i).le])
    simpa only [f,mul_one] using mul_le_mul_of_nonneg_left hx (hb i)
  have hsf : Summable f := Summable.of_nonneg_of_le hf0 hfb hs
  have hpre : (∑ i∈Finset.range N,f i)≤T*Real.exp (-C'*l j) := by
    have hh : (∑ i∈Finset.range N,f i)≤(∑ i∈Finset.range N,b i)*Real.exp (-C'*l j) := by
      rw [Finset.sum_mul]
      apply Finset.sum_le_sum
      intro i hi
      exact mul_le_mul_of_nonneg_left (Real.exp_monotone (by nlinarith [mul_le_mul_of_nonneg_left (hjmin i hi) hCp])) (hb i)
    exact hh.trans (mul_le_mul_of_nonneg_right (Summable.sum_le_tsum _ (fun i _=>hb i) hs) (Real.exp_pos _).le)
  have hbt : Summable (fun i=>b (i+N)) := (summable_nat_add_iff N).mpr hs
  have hft : Summable (fun i=>f (i+N)) := (summable_nat_add_iff N).mpr hsf
  have htail := hft.tsum_le_tsum (fun i=>hfb (i+N)) hbt
  have hbsp := hs.sum_add_tsum_nat_add N
  have hfsp := hsf.sum_add_tsum_nat_add N
  change (∑' i,f i)<e
  linarith only [hhead,hpre,htail,hbsp,hfsp,hN]

theorem barrier_continuous (R η C h : ℝ) (hη : 0≤η) (hh : 0<h) :
    Continuous (barrier R η C h) := by
  unfold barrier
  apply Real.continuous_exp.comp
  apply Continuous.sub
  · exact continuous_const.mul (((continuous_id.max continuous_const).min continuous_const).rpow_const (fun _=>Or.inr hη))
  · exact continuous_const.div ((continuous_id.max continuous_const).add continuous_const)
      (fun x=>ne_of_gt (by linarith [le_max_right x 0]))

theorem usc_positive_div (f B : ℝ→ℝ) (_hf : ∀ x,0≤f x) (hu : UpperSemicontinuous f)
    (hB : ∀ x,0<B x) (hc : Continuous B) :
    UpperSemicontinuous (fun x=>f x/B x) := by
  intro x y hxy
  have hxy' : f x<y*B x := (div_lt_iff₀ (hB x)).1 hxy
  let c := (f x+y*B x)/2
  have hc1 : f x<c := by dsimp [c]; linarith
  have hc2 : c<y*B x := by dsimp [c]; linarith
  have hu' := hu x c hc1
  have hc' := (continuous_const.mul hc).continuousAt.eventually_const_lt hc2
  filter_upwards [hu',hc'] with z h1 h2
  exact (div_lt_iff₀ (hB z)).2 (h1.trans h2)

theorem mass_barrier_bound {I : Type*} (b w : I→ℝ) (h K : ℝ)
    (hh : 0<h) (hK : 0≤K) (hw : ∀ i,0<w i) (hb : ∀ i,0≤b i) (hs : Summable b)
    (f B : ℝ→ℝ) (hf : ∀ x,0≤f x) (hu : UpperSemicontinuous f)
    (hB : ∀ x,0<B x) (hBc : Continuous B) (hBm : Monotone B)
    (L U a : ℝ) (hL : 0<L) (_hU : 0≤U) (ha : 0≤a)
    (hlow : ∀ x,L≤B x) (hhigh : ∀ x,B x≤U)
    (hin : ∀ x∈Icc (-h) (K*h),f x≤a*(x+h))
    (hzero : ∀ x< -h,f x=0)
    (hrec : ∀ x>K*h,x*f x≤∑' i, if w i≤x+h then b i*f (x-w i) else 0)
    (hstrict : ∀ x>K*h,ratioMass b w x h (fun i=>B (x-w i)/B x)<x) :
    ∀ x,f x≤a*(K+1)*U/L*h := by
  classical
  let G : ℝ→ℝ := fun x=>f x/(h*B x)
  let C := a*(K+1)/L
  have hC : 0≤C := by dsimp [C]; positivity
  have hG0 : ∀ x,0≤G x := fun x=>div_nonneg (hf x) (mul_nonneg hh.le (hB x).le)
  have hGu : UpperSemicontinuous G := usc_positive_div f _ hf hu
    (fun x=>mul_pos hh (hB x)) (continuous_const.mul hBc)
  have hGzero : ∀ x< -h,G x=0 := by intro x hx; simp [G,hzero x hx]
  have hGinit : ∀ x≤K*h,G x≤C := by
    intro x hx
    by_cases hv : x< -h
    · rw [hGzero x hv]; exact hC
    have hfx := hin x ⟨le_of_not_gt hv,hx⟩
    have h1 : f x≤a*(K+1)*h := by
      have hm := mul_le_mul_of_nonneg_left (show x+h≤(K+1)*h by nlinarith) ha
      nlinarith
    apply (div_le_iff₀ (mul_pos hh (hB x))).2
    have h2 : a*(K+1)*h≤C*(h*B x) := by
      have hCe : C*L=a*(K+1) := by dsimp [C]; field_simp
      have hm := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hlow x) hh.le) hC
      nlinarith only [hm,congrArg (fun t:ℝ=>h*t) hCe]
    exact h1.trans h2
  have hGrec : ∀ x>K*h,x*G x≤∑' i,(if w i≤x+h then b i*(B (x-w i)/B x) else 0)*G (x-w i) := by
    intro x hx
    have h := div_le_div_of_nonneg_right (hrec x hx) (mul_nonneg hh.le (hB x).le)
    dsimp [G]
    rw [mul_div_assoc,← tsum_div_const] at h
    convert h using 1
    congr 1
    funext i
    split_ifs
    · field_simp [ne_of_gt hh,ne_of_gt (hB x),ne_of_gt (hB (x-w i))]
    · simp
  have hG := compact_barrier_max w b h K hh hK hw hb hs G hG0 hGu B hB hBm C hC hGinit hGzero hGrec hstrict
  intro x
  have h1 := (div_le_iff₀ (mul_pos hh (hB x))).1 (hG x)
  have h2 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hhigh x) hh.le) hC
  have hEq : C*(h*U)=a*(K+1)*U/L*h := by dsimp [C]; ring
  exact h1.trans (h2.trans_eq hEq)

theorem full_barrier_strict (b w : ℕ→ℝ) (hb : ∀ i,0≤b i) (hs : Summable b) (hw : ∀ i,0<w i)
    (R δ η A c K : ℝ) (hδ : 0<δ) (hR : δ≤R) (hη : 0<η)
    (hA : 0<A) (hc : 0<c) (hK : 1≤K)
    (hlarge : 2*(∑' i,b i)≤R)
    (hcap : δ^η+1/K≤c/(4*A))
    (ha : ∀ x h,0<h → K*h<x → x≤δ →
      activeMass b w (x+h)≤x*(1+A*(x^η+h/x)))
    (hd : ∀ x,0<x → x≤δ → c*x≤windowMass b w x) :
    ∃ C>0, ∀ h x,0<h → K*h<x →
      ratioMass b w x h (fun i=>barrier R η C h (x-w i)/barrier R η C h x)<x := by
  classical
  choose l hl hmedium using fun i=>positive_shift_medium R δ η (w i) hδ hR hη (hw i)
  let C0 := 4*A/(c*ksmall η)+1
  obtain ⟨C,hC,hCs⟩ := exponential_weight_tail b l hb hs hl (δ/2) C0 (by positivity)
  have hk := ksmall_pos η hη
  have hC0 : C0≤C := (le_max_left _ _).trans hC
  have hC1 : C>4*A/(c*ksmall η) := by dsimp [C0] at hC0; linarith
  have hCp : 0<C := lt_trans (by positivity : 0<4*A/(c*ksmall η)) hC1
  refine ⟨C,hCp,?_⟩
  intro h x hh hx
  have hKh : h≤K*h := by nlinarith [mul_nonneg hh.le (sub_nonneg.mpr hK)]
  have hxp : 0<x := hh.trans_le (hKh.trans hx.le)
  let r : ℕ→ℝ := fun i=>barrier R η C h (x-w i)/barrier R η C h x
  have hr : ∀ i,0≤r i ∧ r i≤1 :=
    fun i=>barrier_ratio R η C h x (w i) (hδ.le.trans hR) hη.le hCp.le hh (hw i).le
  by_cases hsmall : x≤δ
  · have ht : 0<x^η+h/x := add_pos_of_pos_of_nonneg (Real.rpow_pos_of_pos hxp _) (div_nonneg hh.le hxp.le)
    have hfrac : h/x≤1/K := (div_le_div_iff₀ hxp (by linarith : 0<K)).2 (by linarith)
    have hp := Real.rpow_le_rpow hxp.le hsmall hη.le
    have htcap := (add_le_add hp hfrac).trans hcap
    exact small_window_strict b w r x h A c C (ksmall η) (x^η+h/x) hxp hh.le hb hs hA hc hk ht htcap hC1
      (ha x h hh hx hsmall) (hd x hxp hsmall) hr
      (fun i h1 h2=>barrier_window_ratio R η C h x (w i) hη hCp.le hh hxp (hsmall.trans hR) (hKh.trans hx.le) h1 h2)
  let q : ℕ→ℝ := fun i=>if w i≤x+h then b i*r i else 0
  have hq0 : ∀ i,0≤q i := by
    intro i; dsimp [q]; split_ifs
    · exact mul_nonneg (hb i) (hr i).1
    · exact le_rfl
  have hqb : ∀ i,q i≤b i := by
    intro i; dsimp [q]; split_ifs
    · simpa only [mul_one] using mul_le_mul_of_nonneg_left (hr i).2 (hb i)
    · exact hb i
  have hsq : Summable q := Summable.of_nonneg_of_le hq0 hqb hs
  change (∑' i,q i)<x
  by_cases hmed : x≤R
  · have hp : ∀ i,q i≤b i*Real.exp (-C*l i) := by
      intro i; dsimp [q]
      split_ifs
      · exact mul_le_mul_of_nonneg_left
          (barrier_medium_ratio R δ η C h x (w i) (l i) hδ hR hη hCp.le hh
            ⟨le_of_not_ge hsmall,hmed⟩ (hw i).le (hmedium i x ⟨le_of_not_ge hsmall,hmed⟩)) (hb i)
      · exact mul_nonneg (hb i) (Real.exp_pos _).le
    have he0 : ∀ i,0≤b i*Real.exp (-C*l i) := fun i=>mul_nonneg (hb i) (Real.exp_pos _).le
    have heb : ∀ i,b i*Real.exp (-C*l i)≤b i := by
      intro i
      have he : Real.exp (-C*l i)≤1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hCp.le (hl i).le])
      simpa only [mul_one] using mul_le_mul_of_nonneg_left he (hb i)
    have hse := Summable.of_nonneg_of_le he0 heb hs
    have hsum := hsq.tsum_le_tsum hp hse
    exact hsum.trans_lt ((hCs C le_rfl).trans_le (by linarith))
  · have hsum := hsq.tsum_le_tsum hqb hs
    have hT : 0≤∑' i,b i := tsum_nonneg hb
    linarith

theorem uniform_mass_from_critical_estimates (b w : ℕ→ℝ) (hb : ∀ i,0≤b i) (hs : Summable b)
    (hw : ∀ i,0<w i) (R δ η A c K a d : ℝ) (hδ : 0<δ) (hR : δ≤R) (hη : 0<η)
    (hA : 0<A) (hc : 0<c) (hK : 1≤K) (ha0 : 0≤a) (_hd0 : 0<d)
    (hlarge : 2*(∑' i,b i)≤R)
    (hcap : δ^η+1/K≤c/(4*A))
    (ha : ∀ x h,0<h → K*h<x → x≤δ →
      activeMass b w (x+h)≤x*(1+A*(x^η+h/x)))
    (hd : ∀ x,0<x → x≤δ → c*x≤windowMass b w x)
    (f : ℝ→ℝ→ℝ)
    (hf : ∀ h x,0<h → 0≤f h x)
    (hu : ∀ h,0<h→UpperSemicontinuous (f h))
    (hzero : ∀ h x,0<h → x< -h→f h x=0)
    (hinit : ∀ h x,0<h → -h≤x → x+h≤d → f h x≤a*(x+h))
    (hrec : ∀ h x,0<h → K*h<x →
      x*f h x≤∑' i,if w i≤x+h then b i*f h (x-w i) else 0) :
    ∃ M≥0, ∀ h x,0<h → h≤d/(K+1) → f h x≤M*h := by
  obtain ⟨C,hC,hstrict⟩ := full_barrier_strict b w hb hs hw R δ η A c K hδ hR hη hA hc hK hlarge hcap ha hd
  let L := Real.exp (-C)
  let U := Real.exp (C*R^η)
  have hL : 0<L := Real.exp_pos _
  have hU : 0<U := Real.exp_pos _
  refine ⟨a*(K+1)*U/L,by positivity,?_⟩
  intro h x hh hhd
  let B := barrier R η C h
  have hR0 : 0≤R := hδ.le.trans hR
  have hK0 : 0≤K := by linarith
  have hbound : ∀ t,L≤B t ∧ B t≤U := fun t=>barrier_bounds R η C h t hR0 hη.le hC.le hh
  apply mass_barrier_bound b w h K hh hK0 hw hb hs (f h) B (fun t=>hf h t hh) (hu h hh)
    (fun t=>barrier_pos ..) (barrier_continuous R η C h hη.le hh)
    (barrier_monotone R η C h hR0 hη.le hC.le hh)
    L U a hL hU.le ha0 (fun t=>(hbound t).1) (fun t=>(hbound t).2) _ (fun t ht=>hzero h t hh ht)
    (fun t ht=>hrec h t hh ht) (fun t ht=>hstrict h t hh ht) x
  intro t ht
  apply hinit h t hh ht.1
  have hhd' := (le_div_iff₀ (show 0<K+1 by linarith)).1 hhd
  nlinarith [ht.2]

def harmonicW (n : ℕ) : ℝ := 1/((n:ℝ)+2)
def harmonicB (n : ℕ) : ℝ := 1/(((n:ℝ)+1)*((n:ℝ)+2))

theorem harmonicW_pos (n : ℕ) : 0<harmonicW n := by unfold harmonicW; positivity
theorem harmonicB_nonneg (n : ℕ) : 0≤harmonicB n := by unfold harmonicB; positivity

theorem harmonicB_diff (n : ℕ) :
    harmonicB n=1/((n:ℝ)+1)-1/((n:ℝ)+2) := by
  unfold harmonicB
  field_simp
  ring

theorem harmonicB_prefix (N : ℕ) :
    ∑ i∈Finset.range N,harmonicB i=1-1/((N:ℝ)+1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ,ih,harmonicB_diff]
    push_cast
    ring

theorem harmonicB_hasSum : HasSum harmonicB 1 := by
  apply (hasSum_iff_tendsto_nat_of_nonneg harmonicB_nonneg 1).2
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜:=ℝ))
  simpa only [harmonicB_prefix,sub_zero] using (tendsto_const_nhds.sub h : Filter.Tendsto (fun n : ℕ=>(1:ℝ)-1/((n:ℝ)+1)) Filter.atTop (nhds (1-0)))

theorem harmonicB_summable : Summable harmonicB := harmonicB_hasSum.summable
theorem harmonicB_tsum : ∑' i,harmonicB i=1 := harmonicB_hasSum.tsum_eq

theorem harmonicB_tail (N : ℕ) : ∑' i,harmonicB (i+N)=1/((N:ℝ)+1) := by
  have h := harmonicB_summable.sum_add_tsum_nat_add N
  rw [harmonicB_prefix,harmonicB_tsum] at h
  linarith

theorem harmonicW_cutoff (z : ℝ) (hz : 0<z) (i : ℕ) :
    harmonicW i≤z ↔ ⌈1/z⌉₊≤ i+2 := by
  rw [Nat.ceil_le]
  push_cast
  unfold harmonicW
  rw [div_le_iff₀ (by positivity : 0<(i:ℝ)+2),div_le_iff₀ hz]
  constructor <;> intro h <;> nlinarith

theorem harmonic_active_exact (z : ℝ) (hz : 0<z) (hz1 : z≤1/2) :
    activeMass harmonicB harmonicW z=1/((⌈1/z⌉₊:ℝ)-1) := by
  classical
  let k := ⌈1/z⌉₊
  have hk2 : 2≤k := by
    have h := Nat.le_ceil (1/z)
    have h2 : (2:ℝ)≤1/z := (le_div_iff₀ hz).2 (by linarith)
    exact_mod_cast h2.trans h
  let N := k-2
  have hNe : N+2=k := by dsimp [N]; omega
  let f : ℕ→ℝ := fun i=>if harmonicW i≤z then harmonicB i else 0
  have hf : Summable f := Summable.of_nonneg_of_le
    (fun i=>by dsimp [f]; split_ifs <;> first | exact harmonicB_nonneg _ | exact le_rfl)
    (fun i=>by dsimp [f]; split_ifs <;> first | exact harmonicB_nonneg _ | exact le_rfl)
    harmonicB_summable
  have hpre : ∑ i∈Finset.range N,f i=0 := by
    apply Finset.sum_eq_zero
    intro i hi
    dsimp [f]
    rw [if_neg]
    intro h
    have hh := (harmonicW_cutoff z hz i).1 h
    have hi' := Finset.mem_range.1 hi
    change k≤ i+2 at hh
    omega
  have htail : (fun i=>f (i+N))=(fun i=>harmonicB (i+N)) := by
    funext i
    dsimp [f]
    rw [if_pos]
    apply (harmonicW_cutoff z hz _).2
    change k≤ i+N+2
    omega
  have hsum := hf.sum_add_tsum_nat_add N
  rw [hpre,zero_add,htail,harmonicB_tail] at hsum
  change (∑' i,f i)=1/((k:ℝ)-1)
  rw [← hsum]
  have hc := congrArg (fun n:ℕ=>(n:ℝ)) hNe
  push_cast at hc
  congr 1
  linarith

theorem harmonic_active_bound (z : ℝ) (hz : 0<z) (hz1 : z≤1/2) :
    activeMass harmonicB harmonicW z≤z/(1-z) := by
  rw [harmonic_active_exact z hz hz1]
  have h1 := Nat.le_ceil (1/z)
  have hzpos : 0<1-z := by linarith
  have hk : 0<(⌈1/z⌉₊:ℝ)-1 := by
    have h2 : (2:ℝ)≤1/z := (le_div_iff₀ hz).2 (by linarith)
    linarith
  apply (div_le_div_iff₀ hk hzpos).2
  have h := (div_le_iff₀ hz).1 h1
  nlinarith

theorem harmonic_window_bound (x : ℝ) (hx : 0<x) (hx1 : x≤1/200) :
    x/5≤windowMass harmonicB harmonicW x := by
  classical
  let a := ⌈2/x⌉₊
  let b := ⌊4/x⌋₊
  have ha : 2≤a := by
    have hh : (2:ℝ)≤2/x := (le_div_iff₀ hx).2 (by linarith)
    exact_mod_cast hh.trans (Nat.le_ceil (2/x))
  have hb : 1≤b := by
    apply Nat.le_floor
    norm_num
    exact (le_div_iff₀ hx).2 (by linarith)
  have ha' : (a:ℝ)<2/x+1 := Nat.ceil_lt_add_one (by positivity)
  have hb' : 4/x<(b:ℝ)+1 := Nat.lt_floor_add_one _
  have hab : a≤b+1 := by
    have h : (2:ℝ)/x+1≤4/x := by
      have h1 : 1≤2/x := (le_div_iff₀ hx).2 (by linarith)
      have heq : 4/x=2*(2/x) := by ring
      linarith
    have h' : (a:ℝ)<(b:ℝ)+1 := by linarith
    exact_mod_cast h'.le
  let N := a-2
  let M := b-1
  have hNe : N+2=a := by dsimp [N]; omega
  have hMe : M+1=b := by dsimp [M]; omega
  have hNM : N≤M := by omega
  let f : ℕ→ℝ := fun i=>if x/4≤harmonicW i ∧ harmonicW i≤x/2 then harmonicB i else 0
  have hf0 : ∀ i,0≤f i := by
    intro i; dsimp [f]; split_ifs <;> first | exact harmonicB_nonneg _ | exact le_rfl
  have hfb : ∀ i,f i≤harmonicB i := by
    intro i; dsimp [f]; split_ifs <;> first | exact harmonicB_nonneg _ | exact le_rfl
  have hsf : Summable f := Summable.of_nonneg_of_le hf0 hfb harmonicB_summable
  have hmem : ∀ i∈Finset.Ico N M, f i=harmonicB i := by
    intro i hi
    obtain ⟨hi1,hi2⟩ := Finset.mem_Ico.1 hi
    dsimp [f]
    apply if_pos
    constructor
    · have hi' : i+2≤b := by omega
      have hc : ((i:ℝ)+2)≤4/x := by
        have h1 : ((i+2:ℕ):ℝ)≤(b:ℝ) := by exact_mod_cast hi'
        push_cast at h1
        exact h1.trans (Nat.floor_le (by positivity))
      unfold harmonicW
      apply (le_div_iff₀ (by positivity : 0<(i:ℝ)+2)).2
      have hh := (le_div_iff₀ hx).1 hc
      nlinarith
    · have hi' : a≤ i+2 := by omega
      have hc : 2/x≤((i:ℝ)+2) := by
        have h1 : (a:ℝ)≤((i+2:ℕ):ℝ) := by exact_mod_cast hi'
        push_cast at h1
        exact (Nat.le_ceil _).trans h1
      unfold harmonicW
      apply (div_le_iff₀ (by positivity : 0<(i:ℝ)+2)).2
      have hh := (div_le_iff₀ hx).1 hc
      nlinarith
  have hsum := Summable.sum_le_tsum (Finset.Ico N M) (fun i _=>hf0 i) hsf
  rw [Finset.sum_congr rfl hmem,Finset.sum_Ico_eq_sub harmonicB hNM,harmonicB_prefix,harmonicB_prefix] at hsum
  have hn : (N:ℝ)+1<2/x := by
    have hh := congrArg (fun n:ℕ=>(n:ℝ)) hNe
    push_cast at hh
    linarith
  have hm : 4/x-1<(M:ℝ)+1 := by
    have hh := congrArg (fun n:ℕ=>(n:ℝ)) hMe
    push_cast at hh
    linarith
  have hNpos : 0<(N:ℝ)+1 := by positivity
  have hMpos : 0<(M:ℝ)+1 := by positivity
  have hfirst : x/2≤1/((N:ℝ)+1) := by
    apply (le_div_iff₀ hNpos).2
    have hh := (lt_div_iff₀ hx).1 hn
    nlinarith
  have hsecond : 1/((M:ℝ)+1)≤x/(4-x) := by
    apply (div_le_div_iff₀ hMpos (by linarith : 0<4-x)).2
    have hh := (div_lt_iff₀ hx).1 (show 4/x<(M:ℝ)+2 by linarith)
    nlinarith
  have hex : x/(4-x)≤3*x/10 := by
    apply (div_le_iff₀ (by linarith : 0<4-x)).2
    nlinarith [mul_nonneg hx.le (show 0≤1/200-x by linarith)]
  change x/5≤∑' i,f i
  linarith

theorem harmonic_small_active (x h : ℝ) (hh : 0<h) (hx : 200*h<x) (hx1 : x≤1/200) :
    activeMass harmonicB harmonicW (x+h)≤x*(1+4*(x+h/x)) := by
  have hxp : 0<x := by linarith
  have hz : 0<x+h := by linarith
  have hz1 : x+h≤1/2 := by linarith
  have ha := harmonic_active_bound (x+h) hz hz1
  have hratio : (x+h)/(1-(x+h))≤x+h+4*x*x := by
    apply (div_le_iff₀ (by linarith : 0<1-(x+h))).2
    have h1 : 0≤4*x*x*(1-(x+h))-(x+h)^2 := by
      have h2 : (x+h)^2≤(201/200*x)^2 := by nlinarith [mul_nonneg (show 0≤201/200*x-(x+h) by linarith) (show 0≤201/200*x+(x+h) by linarith)]
      have h3 : 0≤x*x*(1/100-(x+h)) := mul_nonneg (mul_nonneg hxp.le hxp.le) (by linarith)
      nlinarith only [h2,h3,sq_nonneg x]
    nlinarith only [h1]
  have htarget : x+h+4*x*x≤x*(1+4*(x+h/x)) := by
    have heq : x*(h/x)=h := by field_simp
    nlinarith [heq]
  exact ha.trans (hratio.trans htarget)

theorem literal_harmonic_mass_bound (f : ℝ→ℝ→ℝ) (d a : ℝ) (hd : 0<d) (ha : 0≤a)
    (hf : ∀ h x,0<h → 0≤f h x)
    (hu : ∀ h,0<h→UpperSemicontinuous (f h))
    (hzero : ∀ h x,0<h → x< -h→f h x=0)
    (hinit : ∀ h x,0<h → -h≤x → x+h≤d → f h x≤a*(x+h))
    (hrec : ∀ h x,0<h → 200*h<x →
      x*f h x≤∑' i,if harmonicW i≤x+h then harmonicB i*f h (x-harmonicW i) else 0) :
    ∃ M≥0, ∀ h x,0<h → h≤d/201 → f h x≤M*h := by
  have hh := uniform_mass_from_critical_estimates harmonicB harmonicW harmonicB_nonneg harmonicB_summable harmonicW_pos
    2 (1/200) 1 4 (1/5) 200 a d (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) ha hd
    (by rw [harmonicB_tsum]; norm_num)
    (by rw [Real.rpow_one]; norm_num)
    (by intro x h hh hx hx1; rw [Real.rpow_one]; exact harmonic_small_active x h hh hx hx1)
    (by intro x hx hx1; have h := harmonic_window_bound x hx hx1; linarith)
    f hf hu hzero hinit hrec
  simpa only [show (200:ℝ)+1=201 by norm_num] using hh

open MeasureTheory Filter

theorem interval_mass_usc (μ : Measure ℝ) [IsFiniteMeasure μ] (h : ℝ) :
    UpperSemicontinuous (fun x=>μ.real (Icc x (x+h))) := by
  intro x y hxy
  let e : ℕ→ℝ := fun n=>1/((n:ℝ)+1)
  have hepos : ∀ n,0<e n := by intro n; dsimp [e]; positivity
  have heanti : Antitone e := by
    intro m n hmn
    dsimp [e]
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hmn 1)
  have het : Tendsto e atTop (nhds 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let J : ℕ→Set ℝ := fun n=>Icc (x-e n) (x+h+e n)
  have hJa : Antitone J := by
    intro n m hnm z hz
    have h := heanti hnm
    exact ⟨by linarith [hz.1],by linarith [hz.2]⟩
  have hJi : (⋂ n,J n)=Icc x (x+h) := by
    ext z
    constructor
    · intro hz
      have hp : ∀ n,z∈J n := mem_iInter.1 hz
      constructor
      · by_contra! hbad
        obtain ⟨n,hn⟩ := (het.eventually_lt_const (show 0<x-z by linarith)).exists
        linarith [(hp n).1]
      · by_contra! hbad
        obtain ⟨n,hn⟩ := (het.eventually_lt_const (show 0<z-(x+h) by linarith)).exists
        linarith [(hp n).2]
    · intro hz
      apply mem_iInter.2
      intro n
      exact ⟨by linarith [hz.1,hepos n],by linarith [hz.2,hepos n]⟩
  have ht := tendsto_measure_iInter_atTop (μ:=μ) (fun n=>show NullMeasurableSet (J n) μ from nullMeasurableSet_Icc)
    hJa ⟨0,measure_ne_top μ _⟩
  rw [hJi] at ht
  have ht' : Tendsto (fun n=>μ.real (J n)) atTop (nhds (μ.real (Icc x (x+h)))) :=
    (ENNReal.tendsto_toReal (measure_ne_top μ _)).comp ht
  obtain ⟨N,hN⟩ := (ht'.eventually_lt_const hxy).exists
  filter_upwards [eventually_gt_nhds (show x-e N<x by linarith [hepos N]),
    eventually_lt_nhds (show x<x+e N by linarith [hepos N])] with z hz1 hz2
  have hsub : Icc z (z+h)⊆J N := by
    intro t ht
    exact ⟨by linarith [ht.1],by linarith [ht.2]⟩
  exact (measureReal_mono hsub (measure_ne_top μ _)).trans_lt hN

theorem literal_harmonic_measure_bound (μ : Measure ℝ) [IsFiniteMeasure μ] (d a : ℝ)
    (hd : 0<d) (ha : 0≤a) (hsupport : μ (Iio 0)=0)
    (hendpoint : ∀ z,0≤z → z≤d → μ.real (Icc 0 z)≤a*z)
    (hrec : ∀ h x,0<h → 200*h<x →
      x*μ.real (Icc x (x+h))≤∑' i,if harmonicW i≤x+h then harmonicB i*μ.real (Icc (x-harmonicW i) (x+h-harmonicW i)) else 0) :
    ∃ M≥0, ∀ h x,0<h → h≤d/201 → μ.real (Icc x (x+h))≤M*h := by
  apply literal_harmonic_mass_bound (fun h x=>μ.real (Icc x (x+h))) d a hd ha
  · intro h x hh; exact ENNReal.toReal_nonneg
  · intro h hh; exact interval_mass_usc μ h
  · intro h x hh hx
    have hsub : Icc x (x+h)⊆Iio 0 := by
      intro y hy; exact lt_of_le_of_lt hy.2 (by linarith)
    have h0 : μ (Icc x (x+h))=0 := le_antisymm (hsupport ▸ measure_mono hsub) bot_le
    rw [measureReal_def,h0]; rfl
  · intro h x hh hx hd
    have hsub : Icc x (x+h)⊆Icc 0 (x+h) ∪ Iio 0 := by
      intro y hy
      by_cases hy0 : 0≤y
      · exact Or.inl ⟨hy0,hy.2⟩
      · exact Or.inr (lt_of_not_ge hy0)
    have hle := measure_mono (μ:=μ) hsub
    have hle' : μ (Icc 0 (x+h) ∪ Iio 0)≤μ (Icc 0 (x+h)) := by
      have h := measure_union_le (μ:=μ) (Icc 0 (x+h)) (Iio 0)
      rwa [hsupport,add_zero] at h
    exact (ENNReal.toReal_mono (measure_ne_top μ _) (hle.trans hle')).trans (hendpoint _ (by linarith) hd)
  · intro h x hh hx
    simp_rw [show ∀ i, x-harmonicW i+h=x+h-harmonicW i by intro i; ring]
    exact hrec h x hh hx

theorem harmonic_zero_prefix (N : ℕ) :
    (∏ i∈Finset.range N,(1-harmonicW i))=1/((N:ℝ)+1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.prod_range_succ,ih]
    unfold harmonicW
    push_cast
    field_simp
    ring

theorem harmonic_endpoint_upper (F : ℝ→ℝ)
    (h : ∀ z N,0<z → (∀ i<N,z<harmonicW i) → F z≤∏ i∈Finset.range N,(1-harmonicW i)) :
    ∀ z,0<z → z≤1/2 → F z≤2*z := by
  intro z hz hz1
  let k := ⌈1/z⌉₊
  have hk2 : 2≤k := by
    have h1 := Nat.le_ceil (1/z)
    have h2 : (2:ℝ)≤1/z := (le_div_iff₀ hz).2 (by linarith)
    exact_mod_cast h2.trans h1
  let N := k-2
  have hNe : N+2=k := by dsimp [N]; omega
  have hw : ∀ i<N,z<harmonicW i := by
    intro i hi
    by_contra! hbad
    have hh := (harmonicW_cutoff z hz i).1 hbad
    change k≤ i+2 at hh
    omega
  have hF := h z N hz hw
  rw [harmonic_zero_prefix] at hF
  have hcast := congrArg (fun n:ℕ=>(n:ℝ)) hNe
  push_cast at hcast
  have hk : (k:ℝ)-1=(N:ℝ)+1 := by linarith
  have he : 1/((N:ℝ)+1)=activeMass harmonicB harmonicW z := by
    rw [harmonic_active_exact z hz hz1]
    change 1/((N:ℝ)+1)=1/((k:ℝ)-1)
    rw [hk]
  rw [he] at hF
  have ha := harmonic_active_bound z hz hz1
  have hb : z/(1-z)≤2*z := (div_le_iff₀ (by linarith : 0<1-z)).2
    (by nlinarith [mul_nonneg hz.le (show 0≤1-2*z by linarith)])
  exact hF.trans (ha.trans hb)

theorem literal_harmonic_measure_from_prefix (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hsupport : μ (Iio 0)=0)
    (hprefix : ∀ z N,0<z → (∀ i<N,z<harmonicW i) →
      μ.real (Icc 0 z)≤∏ i∈Finset.range N,(1-harmonicW i))
    (hrec : ∀ h x,0<h → 200*h<x →
      x*μ.real (Icc x (x+h))≤∑' i,if harmonicW i≤x+h then harmonicB i*μ.real (Icc (x-harmonicW i) (x+h-harmonicW i)) else 0) :
    ∃ M≥0, ∀ h x,0<h → h≤1/402 → μ.real (Icc x (x+h))≤M*h := by
  have hep := harmonic_endpoint_upper (fun z=>μ.real (Icc 0 z)) hprefix
  have hzero : μ.real (Icc 0 0)=0 := by
    have h0 : 0≤μ.real (Icc 0 0) := ENNReal.toReal_nonneg
    by_contra hnez
    have hp : 0<μ.real (Icc 0 0) := lt_of_le_of_ne h0 (Ne.symm hnez)
    let z := min (1/2:ℝ) (μ.real (Icc 0 0)/4)
    have hz : 0<z := lt_min (by norm_num) (by positivity)
    have hz1 : z≤1/2 := min_le_left _ _
    have hz2 : z≤μ.real (Icc 0 0)/4 := min_le_right _ _
    have hm : μ.real (Icc 0 0)≤μ.real (Icc 0 z) := measureReal_mono (Icc_subset_Icc_right hz.le) (measure_ne_top μ _)
    have hbound := hep z hz hz1
    linarith
  have H : ∀ z,0≤z → z≤1/2 → μ.real (Icc 0 z)≤2*z := by
    intro z hz hz1
    rcases eq_or_lt_of_le hz with h | h
    · rw [← h,hzero]; norm_num
    · exact hep z h hz1
  have h := literal_harmonic_measure_bound μ (1/2) 2 (by norm_num) (by norm_num) hsupport H hrec
  simpa only [show (1/2:ℝ)/201=1/402 by norm_num] using h

theorem cdf_increment (μ : Measure ℝ) [IsFiniteMeasure μ] (x y : ℝ) (hxy : x≤y) :
    μ.real (Iic y)-μ.real (Iic x)=μ.real (Ioc x y) := by
  rw [← Iic_diff_Iic,measureReal_diff (Iic_subset_Iic.mpr hxy) measurableSet_Iic (measure_ne_top μ _)]

theorem small_interval_cdf_lipschitz (μ : Measure ℝ) [IsFiniteMeasure μ]
    (M d : ℝ) (_hM : 0≤M) (hd : 0<d)
    (h : ∀ t x,0<t → t≤d → μ.real (Icc x (x+t))≤M*t) :
    ∀ x y, x≤y → μ.real (Iic y)-μ.real (Iic x)≤M*(y-x) := by
  intro x y hxy
  by_cases he : x=y
  · subst y; simp
  have hxy' : x<y := lt_of_le_of_ne hxy he
  obtain ⟨N,hN⟩ := exists_nat_gt ((y-x)/d)
  have hNp : 0<(N:ℝ) := lt_trans (div_pos (sub_pos.mpr hxy') hd) hN
  let t := (y-x)/(N:ℝ)
  have ht : 0<t := div_pos (sub_pos.mpr hxy') hNp
  have htd : t≤d := (div_le_iff₀ hNp).2 (by
    have hh := (div_lt_iff₀ hd).1 hN
    nlinarith)
  let F : ℝ→ℝ := fun z=>μ.real (Iic z)
  have hsmall : ∀ z,F (z+t)-F z≤M*t := by
    intro z
    rw [show F (z+t)-F z=μ.real (Ioc z (z+t)) from cdf_increment μ z (z+t) (by linarith)]
    exact (measureReal_mono Ioc_subset_Icc_self (measure_ne_top μ _)).trans (h t z ht htd)
  have hn : ∀ n:ℕ,F (x+(n:ℝ)*t)-F x≤M*((n:ℝ)*t) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have ht' := hsmall (x+(n:ℝ)*t)
      push_cast
      rw [show x+((n:ℝ)+1)*t=x+(n:ℝ)*t+t by ring]
      nlinarith only [ih,ht']
  have hfinal := hn N
  have heq : (N:ℝ)*t=y-x := by dsimp [t]; field_simp
  rw [heq,add_sub_cancel] at hfinal
  exact hfinal

theorem interval_bound_measure_dominance (μ : Measure ℝ) [IsFiniteMeasure μ]
    (M d : ℝ) (hM : 0≤M) (hd : 0<d)
    (h : ∀ t x,0<t → t≤d → μ.real (Icc x (x+t))≤M*t) :
    μ≤ENNReal.ofReal M • (volume : Measure ℝ) := by
  let F : ℝ→ℝ := fun z=>μ.real (Iic z)
  have hmono : Monotone F := fun x y hxy=>measureReal_mono (Iic_subset_Iic.mpr hxy) (measure_ne_top μ _)
  have hinc : ∀ x y,x≤y→F y-F x≤M*(y-x) := small_interval_cdf_lipschitz μ M d hM hd h
  have hlip : LipschitzWith ⟨M,hM⟩ F := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    simp only [Real.dist_eq]
    change |F x-F y|≤M*|x-y|
    rcases le_total x y with hxy|hyx
    · rw [abs_of_nonpos (sub_nonpos.mpr (hmono hxy)),abs_of_nonpos (sub_nonpos.mpr hxy)]
      linarith [hinc x y hxy]
    · rw [abs_of_nonneg (sub_nonneg.mpr (hmono hyx)),abs_of_nonneg (sub_nonneg.mpr hyx)]
      exact hinc y x hyx
  let G : StieltjesFunction ℝ :=
    {toFun := fun x=>M*x-F x
     mono' := by intro x y hxy; linarith [hinc x y hxy]
     right_continuous' := fun x=>((continuous_const.mul continuous_id).sub hlip.continuous).continuousAt.continuousWithinAt}
  have hsum : G.measure+μ=ENNReal.ofReal M • (volume : Measure ℝ) := by
    apply Measure.ext_of_Ioc'
    · intro x y hxy
      rw [Measure.add_apply,StieltjesFunction.measure_Ioc]
      exact ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,measure_ne_top μ _⟩
    intro x y hxy
    rw [Measure.add_apply,Measure.smul_apply,StieltjesFunction.measure_Ioc,Real.volume_Ioc]
    have hm : μ (Ioc x y)=ENNReal.ofReal (F y-F x) := by
      rw [show F y-F x=μ.real (Ioc x y) from cdf_increment μ x y hxy.le,measureReal_def,ENNReal.ofReal_toReal (measure_ne_top μ _)]
    rw [hm]
    have hg : (G y)-(G x)≥0 := sub_nonneg.mpr (G.mono' hxy.le)
    have hf : 0≤F y-F x := sub_nonneg.mpr (hmono hxy.le)
    rw [← ENNReal.ofReal_add hg hf]
    change ENNReal.ofReal ((M*y-F y-(M*x-F x))+(F y-F x))=ENNReal.ofReal M*ENNReal.ofReal (y-x)
    rw [← ENNReal.ofReal_mul hM]
    congr 1
    ring
  rw [← hsum]
  exact Measure.le_add_left le_rfl

theorem literal_harmonic_domination (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hsupport : μ (Iio 0)=0)
    (hprefix : ∀ z N,0<z → (∀ i<N,z<harmonicW i) →
      μ.real (Icc 0 z)≤∏ i∈Finset.range N,(1-harmonicW i))
    (hrec : ∀ h x,0<h → 200*h<x →
      x*μ.real (Icc x (x+h))≤∑' i,if harmonicW i≤x+h then harmonicB i*μ.real (Icc (x-harmonicW i) (x+h-harmonicW i)) else 0) :
    ∃ M≥0, μ≤ENNReal.ofReal M • (volume : Measure ℝ) := by
  obtain ⟨M,hM,h⟩ := literal_harmonic_measure_from_prefix μ hsupport hprefix hrec
  exact ⟨M,hM,interval_bound_measure_dominance μ M (1/402) hM (by norm_num) h⟩

theorem critical_measure_domination (μ : Measure ℝ) [IsFiniteMeasure μ]
    (b w : ℕ→ℝ) (hb : ∀ i,0≤b i) (hs : Summable b)
    (hw : ∀ i,0<w i) (R δ η A c K a d : ℝ) (hδ : 0<δ) (hR : δ≤R) (hη : 0<η)
    (hA : 0<A) (hc : 0<c) (hK : 1≤K) (ha0 : 0≤a) (hd0 : 0<d)
    (hlarge : 2*(∑' i,b i)≤R)
    (hcap : δ^η+1/K≤c/(4*A))
    (ha : ∀ x h,0<h → K*h<x → x≤δ →
      activeMass b w (x+h)≤x*(1+A*(x^η+h/x)))
    (hd : ∀ x,0<x → x≤δ → c*x≤windowMass b w x)
    (hsupport : μ (Iio 0)=0)
    (hendpoint : ∀ z,0≤z → z≤d → μ.real (Icc 0 z)≤a*z)
    (hrec : ∀ h x,0<h → K*h<x →
      x*μ.real (Icc x (x+h))≤∑' i,if w i≤x+h then b i*μ.real (Icc (x-w i) (x+h-w i)) else 0) :
    ∃ M≥0, μ≤ENNReal.ofReal M • (volume : Measure ℝ) := by
  let f : ℝ→ℝ→ℝ := fun h x=>μ.real (Icc x (x+h))
  have hf : ∀ h x,0<h → 0≤f h x := fun _ _ _=>ENNReal.toReal_nonneg
  have hu : ∀ h,0<h→UpperSemicontinuous (f h) := fun h _=>interval_mass_usc μ h
  have hzero : ∀ h x,0<h → x< -h→f h x=0 := by
    intro h x hh hx
    have hsub : Icc x (x+h)⊆Iio 0 := by
      intro y hy; exact lt_of_le_of_lt hy.2 (by linarith)
    have h0 : μ (Icc x (x+h))=0 := le_antisymm (hsupport ▸ measure_mono hsub) bot_le
    simp [f,measureReal_def,h0]
  have hinit : ∀ h x,0<h → -h≤x → x+h≤d → f h x≤a*(x+h) := by
    intro h x hh hx hd
    have hsub : Icc x (x+h)⊆Icc 0 (x+h) ∪ Iio 0 := by
      intro y hy
      by_cases hy0 : 0≤y
      · exact Or.inl ⟨hy0,hy.2⟩
      · exact Or.inr (lt_of_not_ge hy0)
    have hle := measure_mono (μ:=μ) hsub
    have hle' : μ (Icc 0 (x+h) ∪ Iio 0)≤μ (Icc 0 (x+h)) := by
      have h := measure_union_le (μ:=μ) (Icc 0 (x+h)) (Iio 0)
      rwa [hsupport,add_zero] at h
    exact (ENNReal.toReal_mono (measure_ne_top μ _) (hle.trans hle')).trans (hendpoint _ (by linarith) hd)
  have hrec' : ∀ h x,0<h → K*h<x →
      x*f h x≤∑' i,if w i≤x+h then b i*f h (x-w i) else 0 := by
    intro h x hh hx
    dsimp [f]
    simp_rw [show ∀ i,x-w i+h=x+h-w i by intro i; ring]
    exact hrec h x hh hx
  obtain ⟨M,hM,h⟩ := uniform_mass_from_critical_estimates b w hb hs hw R δ η A c K a d hδ hR hη hA hc hK ha0 hd0 hlarge hcap ha hd f hf hu hzero hinit hrec'
  exact ⟨M,hM,interval_bound_measure_dominance μ M (d/(K+1)) hM (div_pos hd0 (by linarith)) h⟩

end
end PPPTBarrier

#print axioms PPPTBarrier.compact_barrier_max
#print axioms PPPTBarrier.exp_deficit_small
#print axioms PPPTBarrier.exp_deficit_large
#print axioms PPPTBarrier.strict_contraction_scalar
#print axioms PPPTBarrier.window_mass_contraction
#print axioms PPPTBarrier.small_window_strict
#print axioms PPPTBarrier.barrier_pos
#print axioms PPPTBarrier.barrier_monotone
#print axioms PPPTBarrier.barrier_bounds
#print axioms PPPTBarrier.barrier_ratio
#print axioms PPPTBarrier.ksmall_pos
#print axioms PPPTBarrier.rational_window_loss
#print axioms PPPTBarrier.barrier_window_ratio
#print axioms PPPTBarrier.positive_shift_medium
#print axioms PPPTBarrier.barrier_medium_ratio
#print axioms PPPTBarrier.exponential_weight_tail
#print axioms PPPTBarrier.barrier_continuous
#print axioms PPPTBarrier.usc_positive_div
#print axioms PPPTBarrier.mass_barrier_bound
#print axioms PPPTBarrier.full_barrier_strict
#print axioms PPPTBarrier.uniform_mass_from_critical_estimates
#print axioms PPPTBarrier.harmonicW_pos
#print axioms PPPTBarrier.harmonicB_nonneg
#print axioms PPPTBarrier.harmonicB_diff
#print axioms PPPTBarrier.harmonicB_prefix
#print axioms PPPTBarrier.harmonicB_hasSum
#print axioms PPPTBarrier.harmonicB_summable
#print axioms PPPTBarrier.harmonicB_tsum
#print axioms PPPTBarrier.harmonicB_tail
#print axioms PPPTBarrier.harmonicW_cutoff
#print axioms PPPTBarrier.harmonic_active_exact
#print axioms PPPTBarrier.harmonic_active_bound
#print axioms PPPTBarrier.harmonic_window_bound
#print axioms PPPTBarrier.harmonic_small_active
#print axioms PPPTBarrier.literal_harmonic_mass_bound
#print axioms PPPTBarrier.interval_mass_usc
#print axioms PPPTBarrier.literal_harmonic_measure_bound
#print axioms PPPTBarrier.harmonic_zero_prefix
#print axioms PPPTBarrier.harmonic_endpoint_upper
#print axioms PPPTBarrier.literal_harmonic_measure_from_prefix
#print axioms PPPTBarrier.cdf_increment
#print axioms PPPTBarrier.small_interval_cdf_lipschitz
#print axioms PPPTBarrier.interval_bound_measure_dominance
#print axioms PPPTBarrier.literal_harmonic_domination
#print axioms PPPTBarrier.critical_measure_domination
