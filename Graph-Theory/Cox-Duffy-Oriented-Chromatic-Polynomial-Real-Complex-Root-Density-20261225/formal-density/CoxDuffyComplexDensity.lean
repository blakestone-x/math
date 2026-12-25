import CoxDuffyOrientedColoring
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

open Filter Set
open scoped Topology
namespace CoxDuffyDensity
open CoxDuffy
noncomputable section

def AA (z : ℂ) := Complex.log ((z-2)/(z-1))
def BB (z : ℂ) := Complex.log ((z-2)/(z-3))
def CC (z : ℂ) := Complex.log (3-z)

theorem nonreal_sub {z : ℂ} (h : z.im≠0) (a : ℝ) : z-(a:ℂ)≠0 := avoids_real h a

theorem ratio_A_im (z : ℂ) (h : z.im≠0) :
    ((z-2)/(z-1)).im = z.im / Complex.normSq (z-1) := by
  rw [Complex.div_im]
  norm_num [Complex.sub_im,Complex.sub_re]
  have hn : Complex.normSq (z-1) ≠ 0 :=
    Complex.normSq_pos.mpr (by simpa using nonreal_sub h 1) |>.ne'
  field_simp
  ring

theorem ratio_B_im (z : ℂ) (h : z.im≠0) :
    ((z-2)/(z-3)).im = -z.im / Complex.normSq (z-3) := by
  rw [Complex.div_im]
  norm_num [Complex.sub_im,Complex.sub_re]
  have hn : Complex.normSq (z-3) ≠ 0 :=
    Complex.normSq_pos.mpr (by simpa using nonreal_sub h 3) |>.ne'
  field_simp
  ring

theorem deriv_A (z : ℂ) (hi : z.im≠0) :
    HasStrictDerivAt AA (1/(z-2)/(z-1)) z := by
  have h1 : z-1≠0 := by simpa using nonreal_sub hi 1
  have h2 : z-2≠0 := by simpa using nonreal_sub hi 2
  have hslit : (z-2)/(z-1) ∈ Complex.slitPlane := by
    rw [Complex.slitPlane]
    right
    rw [ratio_A_im z hi]
    exact div_ne_zero hi (Complex.normSq_pos.mpr h1).ne'
  have h := (Complex.hasStrictDerivAt_log hslit).comp z
    (((hasStrictDerivAt_id z).sub (hasStrictDerivAt_const z (2:ℂ))).div ((hasStrictDerivAt_id z).sub (hasStrictDerivAt_const z (1:ℂ))) h1)
  convert h using 1
  dsimp
  field_simp
  ring

theorem deriv_B (z : ℂ) (hi : z.im≠0) :
    HasStrictDerivAt BB (-1/(z-2)/(z-3)) z := by
  have h2 : z-2≠0 := by simpa using nonreal_sub hi 2
  have h3 : z-3≠0 := by simpa using nonreal_sub hi 3
  have hslit : (z-2)/(z-3) ∈ Complex.slitPlane := by
    rw [Complex.slitPlane]
    right
    rw [ratio_B_im z hi]
    exact div_ne_zero (neg_ne_zero.mpr hi) (Complex.normSq_pos.mpr h3).ne'
  have h := (Complex.hasStrictDerivAt_log hslit).comp z
    (((hasStrictDerivAt_id z).sub (hasStrictDerivAt_const z (2:ℂ))).div ((hasStrictDerivAt_id z).sub (hasStrictDerivAt_const z (3:ℂ))) h3)
  convert h using 1
  dsimp
  field_simp
  ring

theorem deriv_C (z : ℂ) (hi : z.im≠0) :
    HasStrictDerivAt CC (-1/(3-z)) z := by
  have h3 : (3:ℂ)-z≠0 := sub_ne_zero.mpr (by
    intro h
    apply hi
    rw [← h]
    norm_num)
  have hslit : (3:ℂ)-z ∈ Complex.slitPlane := by
    rw [Complex.slitPlane]
    right
    simp [Complex.sub_im,hi]
  have h := (Complex.hasStrictDerivAt_log hslit).comp z ((hasStrictDerivAt_id z).const_sub (3:ℂ))
  convert h using 1
  field_simp

abbrev Triple := ℂ × (ℂ × ℂ)
def Phi (v : Triple) : Triple :=
  (AA v.1 + v.2.1*BB v.1-v.2.2*CC v.1,v.2)

def dPhi (z p q : ℂ) : Triple →L[ℂ] Triple :=
  let f := ContinuousLinearMap.fst ℂ ℂ (ℂ × ℂ)
  let g := ContinuousLinearMap.snd ℂ ℂ (ℂ × ℂ)
  let g1 := (ContinuousLinearMap.fst ℂ ℂ ℂ).comp g
  let g2 := (ContinuousLinearMap.snd ℂ ℂ ℂ).comp g
  ((1/(z-2)/(z-1) + p*(-1/(z-2)/(z-3)) - q*(-1/(3-z))) • f +
    BB z • g1 - CC z • g2).prod g

theorem dPhi_apply (z p q : ℂ) (v : Triple) :
    dPhi z p q v =
      ((1/(z-2)/(z-1) + p*(-1/(z-2)/(z-3)) - q*(-1/(3-z)))*v.1 +
        BB z*v.2.1-CC z*v.2.2,v.2) := by
  simp [dPhi,smul_eq_mul]

theorem Phi_deriv (z p q : ℂ) (hi : z.im≠0) :
    HasStrictFDerivAt Phi (dPhi z p q) (z,p,q) := by
  let v : Triple := (z,p,q)
  let f := ContinuousLinearMap.fst ℂ ℂ (ℂ × ℂ)
  let g := ContinuousLinearMap.snd ℂ ℂ (ℂ × ℂ)
  let g1 := (ContinuousLinearMap.fst ℂ ℂ ℂ).comp g
  let g2 := (ContinuousLinearMap.snd ℂ ℂ ℂ).comp g
  have ha := (deriv_A z hi).hasStrictFDerivAt.comp v f.hasStrictFDerivAt
  have hb := (deriv_B z hi).hasStrictFDerivAt.comp v f.hasStrictFDerivAt
  have hc := (deriv_C z hi).hasStrictFDerivAt.comp v f.hasStrictFDerivAt
  have hh := (ha.add (g1.hasStrictFDerivAt.mul hb)).sub (g2.hasStrictFDerivAt.mul hc)
  have h := hh.prodMk g.hasStrictFDerivAt
  convert h using 1
  ext <;> simp [dPhi,f,g,g1,g2,v,smul_eq_mul,ContinuousLinearMap.smulRight_apply]

theorem dPhi_surj (z : ℂ) (t : ℝ) (hi : z.im≠0) :
    Function.Surjective (dPhi z (t:ℂ) 0) := by
  intro w
  let D := 1/(z-2)/(z-1) + (t:ℂ)*(-1/(z-2)/(z-3)) - (0:ℂ)*(-1/(3-z))
  have hD : D≠0 := by
    have he : D=(1/(z-2))*(1/(z-1)-(t:ℂ)/(z-3)) := by
      unfold D
      ring
    rw [he]
    exact derivative_nonzero z hi t
  refine ⟨((w.1-BB z*w.2.1+CC z*w.2.2)/D,w.2),?_⟩
  rw [dPhi_apply]
  apply Prod.ext
  · change D*((w.1-BB z*w.2.1+CC z*w.2.2)/D)+BB z*w.2.1-CC z*w.2.2=w.1
    field_simp
    ring
  · rfl

theorem Phi_open (z : ℂ) (t : ℝ) (hi : z.im≠0) :
    Filter.map Phi (𝓝 ((z,(t:ℂ),(0:ℂ)):Triple)) = 𝓝 (Phi (z,(t:ℂ),0)) :=
  (Phi_deriv z (t:ℂ) 0 hi).map_nhds_eq_of_surj (LinearMap.range_eq_top.mpr (dPhi_surj z t hi))


def target (m n : ℕ) (k : ℤ) : Triple :=
  (((k:ℂ)*(2*(Real.pi:ℂ)*Complex.I))/(m:ℂ),(n:ℂ)/(m:ℂ),1/(m:ℂ))

theorem round_params (t u δ : ℝ) (ht : 0<t) (hδ : 0<δ) :
    ∃ (m n : ℕ) (k : ℤ), 0<m ∧
      dist (target m n k) (((u:ℂ)*Complex.I,(t:ℂ),0):Triple) < δ := by
  obtain ⟨m,hm'⟩ := exists_nat_gt ((2*Real.pi+1)/δ+1)
  have hm : 0<(m:ℝ) := by
    have hh : 0<(2*Real.pi+1)/δ := by positivity
    linarith
  have hmd : 2*Real.pi+1 < δ*m := by
    have h := (div_lt_iff₀ hδ).mp (show (2*Real.pi+1)/δ < (m:ℝ) by linarith)
    linarith
  have hq : 1/(m:ℝ)<δ := (div_lt_iff₀ hm).mpr (by linarith [Real.pi_pos])
  have hp : 2*Real.pi/(m:ℝ)<δ := (div_lt_iff₀ hm).mpr (by linarith [Real.pi_pos])
  let n := ⌈t*(m:ℝ)⌉₊
  let k := ⌊u*(m:ℝ)/(2*Real.pi)⌋
  have hnlo : t*(m:ℝ)≤(n:ℝ) := Nat.le_ceil _
  have hnhi : (n:ℝ)<t*(m:ℝ)+1 := Nat.ceil_lt_add_one (mul_nonneg ht.le hm.le)
  have hna : |(n:ℝ)/(m:ℝ)-t|<δ := by
    rw [abs_lt]
    constructor
    · have hh := (le_div_iff₀ hm).mpr hnlo
      linarith
    · have hh : (n:ℝ)/(m:ℝ)<t+1/(m:ℝ) := by
        apply (div_lt_iff₀ hm).mpr
        rw [add_mul,div_mul_cancel₀ _ hm.ne']
        exact hnhi
      linarith
  have hklo : (k:ℝ)≤u*(m:ℝ)/(2*Real.pi) := Int.floor_le _
  have hkhi : u*(m:ℝ)/(2*Real.pi)<(k:ℝ)+1 := Int.lt_floor_add_one _
  have hpi : 0<2*Real.pi := by positivity
  have hku : (k:ℝ)*(2*Real.pi)≤u*m := (le_div_iff₀ hpi).mp hklo
  have hkl : u*m<((k:ℝ)+1)*(2*Real.pi) := (div_lt_iff₀ hpi).mp hkhi
  have hka : |(k:ℝ)*(2*Real.pi)/(m:ℝ)-u|<δ := by
    rw [abs_lt]
    constructor
    · have hh : u-2*Real.pi/(m:ℝ)<(k:ℝ)*(2*Real.pi)/(m:ℝ) := by
        apply (lt_div_iff₀ hm).mpr
        rw [sub_mul,div_mul_cancel₀ _ hm.ne']
        linarith [hkl]
      linarith
    · have hh := (div_le_iff₀ hm).mpr hku
      linarith
  refine ⟨m,n,k,by exact_mod_cast hm,?_⟩
  rw [Prod.dist_eq,Prod.dist_eq,max_lt_iff,max_lt_iff]
  refine ⟨?_,?_,?_⟩
  · change dist (((k:ℂ)*(2*(Real.pi:ℂ)*Complex.I))/(m:ℂ)) ((u:ℂ)*Complex.I)<δ
    rw [dist_eq_norm]
    have he : ((k:ℂ)*(2*(Real.pi:ℂ)*Complex.I))/(m:ℂ)-(u:ℂ)*Complex.I =
        (((((k:ℝ)*(2*Real.pi)/(m:ℝ)-u):ℝ):ℂ))*Complex.I := by
      push_cast
      ring
    rw [he,Complex.norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs]
    exact hka
  · change dist ((n:ℂ)/(m:ℂ)) (t:ℂ)<δ
    rw [dist_eq_norm,← Complex.ofReal_natCast n,← Complex.ofReal_natCast m,
      ← Complex.ofReal_div,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
    exact hna
  · change dist (1/(m:ℂ)) 0<δ
    rw [dist_zero_right,← Complex.ofReal_natCast m,← Complex.ofReal_one,← Complex.ofReal_div,
      Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (div_nonneg zero_le_one hm.le)]
    exact hq

theorem exp_target_root (z : ℂ) (hi : z.im≠0) (m n : ℕ) (k : ℤ) (hm : 0<m)
    (hEq : Phi (z,(n:ℂ)/(m:ℂ),1/(m:ℂ)) = target m n k) :
    value m n z = 0 := by
  have h1 : z-1≠0 := by simpa using nonreal_sub hi 1
  have h2 : z-2≠0 := by simpa using nonreal_sub hi 2
  have h3 : z-3≠0 := by simpa using nonreal_sub hi 3
  have hC : (3:ℂ)-z≠0 := by intro he; exact h3 (by linear_combination -he)
  have hm' : (m:ℂ)≠0 := by exact_mod_cast hm.ne'
  have h := congrArg Prod.fst hEq
  change AA z + (n:ℂ)/(m:ℂ)*BB z - 1/(m:ℂ)*CC z =
    (k:ℂ)*(2*(Real.pi:ℂ)*Complex.I)/(m:ℂ) at h
  have hmEq : (m:ℂ)*AA z+(n:ℂ)*BB z-CC z=(k:ℂ)*(2*(Real.pi:ℂ)*Complex.I) := by
    field_simp at h
    linear_combination h
  have hex := congrArg Complex.exp hmEq
  rw [Complex.exp_int_mul_two_pi_mul_I,Complex.exp_sub,Complex.exp_add,
    Complex.exp_nat_mul,Complex.exp_nat_mul] at hex
  unfold AA BB CC at hex
  rw [Complex.exp_log (div_ne_zero h2 h1),Complex.exp_log (div_ne_zero h2 h3),
    Complex.exp_log hC] at hex
  have hrat : ((z-2)/(z-1))^m*((z-2)/(z-3))^n=3-z := by
    exact (div_eq_iff hC).mp hex |>.trans (one_mul _)
  rw [div_pow,div_pow,div_mul_div_comm,← pow_add] at hrat
  have hpow := (div_eq_iff (mul_ne_zero (pow_ne_zero _ h1) (pow_ne_zero _ h3))).mp hrat
  unfold value
  rw [hpow]
  ring

theorem local_roots (z : ℂ) (hi : z.im≠0) (hz : z.re<3/2 ∨ 5/2<z.re)
    (ε : ℝ) (hε : 0<ε) : ∃ (m n : ℕ) (w : ℂ), dist w z<ε ∧ value m n w=0 := by
  have hs : ((AA z).re>0 ∧ (BB z).re<0) ∨ ((AA z).re<0 ∧ (BB z).re>0) := by
    unfold AA BB
    simp only [Complex.log_re]
    rcases hz with hl|hr
    · exact Or.inl (opposite_log_moduli_left z hi hl)
    · exact Or.inr (opposite_log_moduli_right z hi hr)
  let t := -(AA z).re/(BB z).re
  have hBn : (BB z).re≠0 := by rcases hs with ⟨ha,hb⟩|⟨ha,hb⟩ <;> linarith
  have ht : 0<t := by
    unfold t
    rcases hs with ⟨ha,hb⟩|⟨ha,hb⟩
    · exact div_pos_of_neg_of_neg (by linarith) hb
    · exact div_pos (by linarith) hb
  let F := AA z+(t:ℂ)*BB z
  have hRe : F.re=0 := by
    unfold F
    norm_num [Complex.add_re,Complex.mul_re,t]
    field_simp
  let u := F.im
  have hF : F=(u:ℂ)*Complex.I := by
    have hh := Complex.re_add_im F
    rw [hRe,Complex.ofReal_zero,zero_add] at hh
    exact hh.symm
  let r := min ε |z.im|
  have hr : 0<r := lt_min hε (abs_pos.mpr hi)
  let center : Triple := (z,(t:ℂ),0)
  have hopen := Phi_open z t hi
  have hcenter : Phi center = ((u:ℂ)*Complex.I,(t:ℂ),0) := by
    change (AA z+(t:ℂ)*BB z-0*CC z,(t:ℂ),0)=_
    simp [F,hF]
  have hnh : Phi '' Metric.ball center r ∈ 𝓝 (Phi center) := by
    rw [← hopen,Filter.mem_map]
    exact Filter.mem_of_superset (Metric.ball_mem_nhds _ hr)
      (fun x hx => ⟨x,hx,rfl⟩)
  obtain ⟨δ,hδ,hδball⟩ := Metric.eventually_nhds_iff.mp hnh
  obtain ⟨m,n,k,hm,hround⟩ := round_params t u δ ht hδ
  rw [← hcenter] at hround
  obtain ⟨w,hw,hEq⟩ := hδball hround
  have hd : dist w.1 z < r := by
    have hw' := Metric.mem_ball.mp hw
    rw [Prod.dist_eq,max_lt_iff] at hw'
    exact hw'.1
  have hwi : w.1.im≠0 := by
    intro hzero
    have hbound := Complex.abs_im_le_norm (w.1-z)
    rw [Complex.sub_im,hzero,zero_sub,abs_neg] at hbound
    rw [dist_eq_norm] at hd
    have hrr : r≤|z.im| := min_le_right _ _
    linarith
  have hpq := congrArg Prod.snd hEq
  change w.2 = ((n:ℂ)/(m:ℂ),1/(m:ℂ)) at hpq
  have hEq' : Phi (w.1,(n:ℂ)/(m:ℂ),1/(m:ℂ))=target m n k := by
    have he : w = (w.1,(n:ℂ)/(m:ℂ),1/(m:ℂ)) := Prod.ext rfl hpq
    rw [← he]
    exact hEq
  exact ⟨m,n,w.1,lt_of_lt_of_le hd (min_le_left _ _),exp_target_root w.1 hwi m n k hm hEq'⟩


open Polynomial

def complexGadget (m n : ℕ) : Polynomial ℂ := (gadgetPolynomial m n).map Complex.ofRealHom
def complexSource (m n : ℕ) : Polynomial ℂ := (sourcePolynomial m n 1).map Complex.ofRealHom

theorem complexGadget_eval (m n : ℕ) (z : ℂ) :
    (complexGadget m n).eval z = value m n z := by
  unfold complexGadget gadgetPolynomial value
  simp

theorem complexSource_eval (m n : ℕ) (z : ℂ) :
    (complexSource m n).eval z = z*value m n (z-1) := by
  unfold complexSource sourcePolynomial
  simp [Polynomial.map_comp,Polynomial.eval_comp,gadgetPolynomial,value]

theorem one_source_matches (m n k : ℕ) (hk : 4≤k) :
    (sourcePolynomial m n 1).eval ((k+1:ℕ):ℝ) =
      (Fintype.card {f : Option (V m n) → Fin (k+1) // good (sourceArc Arc) f}:ℝ) := by
  rw [source_eval,universal_source_count]
  unfold shiftedValue
  simp only [Finset.prod_range_succ,Finset.prod_range_zero,Nat.cast_zero,sub_zero,one_mul,
    Nat.cast_add,Nat.cast_one,add_sub_cancel_right,Nat.cast_mul]
  rw [value_matches m n k hk]
  rfl

def rootSet : Set ℂ := {w | ∃ m n, (complexGadget m n).eval w=0 ∨ (complexSource m n).eval w=0}

theorem perturb_nonreal (z : ℂ) (ε : ℝ) (hε : 0<ε) :
    ∃ z' : ℂ, dist z' z < ε/2 ∧ z'.im≠0 ∧ z'.re≠5/2 := by
  let h := if z.re=5/2 then -ε/8 else 0
  let v := if z.im=0 then ε/8 else 0
  let z' := z+(h:ℂ)+(v:ℂ)*Complex.I
  have hh : |h|≤ε/8 := by
    by_cases he : z.re=5/2 <;> simp [h,he,abs_div,abs_of_pos hε]; linarith
  have hv : |v|≤ε/8 := by
    by_cases he : z.im=0 <;> simp [v,he,abs_of_pos (show 0<ε/8 by positivity)]; linarith
  refine ⟨z',?_,?_,?_⟩
  · rw [dist_eq_norm]
    have he : z'-z=(h:ℂ)+(v:ℂ)*Complex.I := by unfold z'; ring
    rw [he]
    have hd := norm_add_le (h:ℂ) ((v:ℂ)*Complex.I)
    rw [Complex.norm_real,Real.norm_eq_abs,Complex.norm_mul,Complex.norm_real,Real.norm_eq_abs,Complex.norm_I,mul_one] at hd
    linarith
  · unfold z'
    simp only [Complex.add_im,Complex.ofReal_im,add_zero,Complex.mul_I_im,Complex.ofReal_re]
    by_cases he : z.im=0 <;> simp [v,he,hε.ne']
  · unfold z'
    simp only [Complex.add_re,Complex.ofReal_re,Complex.mul_I_re,Complex.ofReal_im,neg_zero,add_zero]
    by_cases he : z.re=5/2
    · simp [h,he]; linarith
    · simp [h,he]

/-- Exact full complex density of the explicit gadget polynomials and their single
universal-source shifts, proved using strict inverse-function openness rather than Rouché. -/
theorem complex_density : Dense rootSet := by
  rw [Metric.dense_iff]
  intro z ε hε
  obtain ⟨z',hd,hi,hr⟩ := perturb_nonreal z ε hε
  rcases lt_or_gt_of_ne hr with hl|hgr
  · have hi' : (z'-1).im≠0 := by simpa [Complex.sub_im] using hi
    have hleft : (z'-1).re<3/2 := by norm_num [Complex.sub_re]; linarith
    obtain ⟨m,n,w,hw,hroot⟩ := local_roots (z'-1) hi' (Or.inl hleft) (ε/2) (by positivity)
    have hdist : dist (w+1) z'<ε/2 := by
      have hh := dist_add_right w (z'-1) (1:ℂ)
      rw [sub_add_cancel] at hh
      rw [hh]
      exact hw
    refine ⟨w+1,⟨Metric.mem_ball.mpr (lt_of_le_of_lt (dist_triangle _ z' _) (by linarith)),m,n,Or.inr ?_⟩⟩
    rw [complexSource_eval,add_sub_cancel_right,hroot,mul_zero]
  · obtain ⟨m,n,w,hw,hroot⟩ := local_roots z' hi (Or.inr hgr) (ε/2) (by positivity)
    exact ⟨w,⟨Metric.mem_ball.mpr (lt_of_le_of_lt (dist_triangle _ z' _) (by linarith)),
      m,n,Or.inl (by rw [complexGadget_eval,hroot])⟩⟩

end
end CoxDuffyDensity
