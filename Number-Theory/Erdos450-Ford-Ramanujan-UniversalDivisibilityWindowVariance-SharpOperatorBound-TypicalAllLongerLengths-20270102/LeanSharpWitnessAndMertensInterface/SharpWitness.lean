import RamanujanBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds

noncomputable section

namespace DivisorWindow
open BigOperators Finset
variable {d : ℕ} [NeZero d]

theorem primitive_class_units :
    classes (P:=d) 1=Finset.univ.image (fun u : (ZMod d)ˣ=>(u:ZMod d)) := by
  ext k
  constructor
  · intro hk
    have hg := (Finset.mem_filter.mp hk).2
    have hu : IsUnit k := by
      rw [← ZMod.natCast_zmod_val k,ZMod.isUnit_iff_coprime,Nat.coprime_iff_gcd_eq_one]
      exact hg
    obtain ⟨u,rfl⟩ := hu
    exact Finset.mem_image.mpr ⟨u,Finset.mem_univ _,rfl⟩
  · intro hk
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hk
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(ZMod.val_coe_unit_coprime u).gcd_eq_one⟩

theorem primitive_class_card : (classes (P:=d) 1).card=d.totient := by
  rw [primitive_class_units,Finset.card_image_of_injective _ (fun x y h=>Units.ext h),Finset.card_univ,ZMod.card_units_eq_totient]

theorem primitive_class_energy (L : ℕ) :
    orbitEnergy (P:=d) L 1=primitiveEnergy d L := by
  unfold orbitEnergy primitiveEnergy
  rw [primitive_class_card,primitive_class_units,Finset.sum_image]
  intro x hx y hy h
  exact Units.ext h

theorem pureOrbit_ramSum (x : ZMod d) : pureOrbit d 1 x=ramSum x := by
  unfold pureOrbit expand indicatorClass ramSum
  simp only [mul_ite,mul_one,mul_zero]
  rw [← Finset.sum_filter]
  change (∑ k∈classes (P:=d) 1,chi (k*x))=_
  rw [primitive_class_units,Finset.sum_image]
  intro u hu v hv h
  exact Units.ext h

theorem ramSum_real (x : ZMod d) : (ramSum x).im=0 := by
  let q := d/(x.val.gcd d)
  have hq : 0<q := Nat.div_pos (Nat.gcd_le_right _ (NeZero.pos d)) (Nat.gcd_pos_of_pos_right _ (NeZero.pos d))
  have hφ : 0<(q.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr hq
  have h := ramSum_exact x
  change (q.totient:ℂ)*ramSum x=(d.totient:ℂ)*ramOne q at h
  rw [ramOne_moebius q hq] at h
  have hh := congrArg Complex.im h
  simp [Complex.mul_im] at hh
  exact hh.resolve_left hq.ne'

theorem ramSum_norm_le (x : ZMod d) : ‖ramSum x‖≤(d.totient:ℝ) := by
  unfold ramSum
  apply (norm_sum_le _ _).trans
  simp [chi,ZMod.stdAddChar_apply,ZMod.card_units_eq_totient]

def boundedFreq (d : ℕ) [NeZero d] (k : ZMod d) : ℂ :=
  if k=0 then 1/2 else (1/(2*(d.totient:ℂ)))*indicatorClass d 1 k

def boundedOrbit (d : ℕ) [NeZero d] : ZMod d→ℂ := expand (boundedFreq d)

theorem boundedFreq_affine (hd : 1<d) (k : ZMod d) :
    boundedFreq d k=(if k=0 then (1/2:ℂ) else 0)+(1/(2*(d.totient:ℂ)))*indicatorClass d 1 k := by
  by_cases hk : k=0
  · subst k; simp [boundedFreq,indicatorClass,hd.ne']
  · simp [boundedFreq,hk]

theorem boundedOrbit_affine (hd : 1<d) (x : ZMod d) :
    boundedOrbit d x=1/2 + (1/(2*(d.totient:ℂ)))*ramSum x := by
  unfold boundedOrbit expand
  simp_rw [boundedFreq_affine hd,mul_add,Finset.sum_add_distrib]
  rw [← pureOrbit_ramSum]
  unfold pureOrbit expand
  have h0 : (∑ k : ZMod d,chi (k*x)*(if k=0 then (1/2:ℂ) else 0))=1/2 := by
    simp [mul_ite,chi,AddChar.map_zero_eq_one]
  rw [h0]
  congr 1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem boundedOrbit_even : GcdEven (boundedOrbit d) := by
  apply expand_gcd_even
  intro x y h
  have hz : x=0 ↔ y=0 := by
    rw [← class_zero_iff x,← class_zero_iff y,h]
  by_cases hx : x=0
  · simp [boundedFreq,hx,hz.mp hx]
  · simp [boundedFreq,hx,mt hz.mpr hx,indicatorClass,h]

theorem boundedOrbit_real_range (hd : 1<d) (x : ZMod d) :
    (boundedOrbit d x).im=0 ∧ 0≤(boundedOrbit d x).re ∧ (boundedOrbit d x).re≤1 := by
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hr := ramSum_real x
  have hnorm := (Complex.abs_re_le_norm (ramSum x)).trans (ramSum_norm_le x)
  have hf : boundedOrbit d x = Complex.ofReal ((1/2:ℝ)+(ramSum x).re/(2*(d.totient:ℝ))) := by
    rw [boundedOrbit_affine hd]
    have he : ramSum x=(((ramSum x).re:ℝ):ℂ) := Complex.ext rfl (by simpa using hr)
    rw [he]
    push_cast
    simp only [Complex.ofReal_re]
    ring
  rw [hf]
  simp only [Complex.ofReal_im,Complex.ofReal_re,true_and]
  have h₁ := (abs_le.mp hnorm).1
  have h₂ := (abs_le.mp hnorm).2
  constructor
  · have := (le_div_iff₀ (show 0<2*(d.totient:ℝ) by positivity)).mpr (show (-1/2:ℝ)*(2*(d.totient:ℝ))≤(ramSum x).re by linarith)
    linarith
  · have := (div_le_iff₀ (show 0<2*(d.totient:ℝ) by positivity)).mpr (show (ramSum x).re≤(1/2:ℝ)*(2*(d.totient:ℝ)) by linarith)
    linarith

theorem bounded_center (hd : 1<d) (k : ZMod d) :
    centeredFreq (boundedOrbit d) k=(1/(2*(d.totient:ℂ)))*indicatorClass d 1 k := by
  unfold centeredFreq boundedOrbit
  rw [freq_expand]
  by_cases hk : k=0
  · subst k; simp [indicatorClass,hd.ne']
  · simp [boundedFreq,hk]

theorem bounded_variance (hd : 1<d) :
    variance (boundedOrbit d)=Complex.normSq (1/(2*(d.totient:ℂ)))*(d.totient:ℝ) := by
  rw [variance_freq]
  simp_rw [bounded_center hd,Complex.normSq_mul]
  rw [← Finset.mul_sum]
  simp only [indicatorClass,apply_ite Complex.normSq,map_one,map_zero]
  rw [← Finset.sum_filter]
  change _ * (∑ _k∈classes (P:=d) 1,(1:ℝ))=_
  simp [primitive_class_card]

theorem bounded_window (hd : 1<d) (L : ℕ) (hL : 0<L) :
    avgNormSq (fun x=>win L (boundedOrbit d) x-mean (boundedOrbit d)) =
      Complex.normSq (1/(2*(d.totient:ℂ)))*(∑ k∈classes (P:=d) 1,Complex.normSq (kernel L k)) := by
  rw [variance_window L hL]
  simp_rw [bounded_center hd,Complex.normSq_mul,mul_assoc]
  rw [← Finset.mul_sum]
  congr 1
  simp only [indicatorClass,apply_ite Complex.normSq,map_one,map_zero,ite_mul,one_mul,zero_mul]
  rw [← Finset.sum_filter]
  rfl

theorem bounded_orbit_attains (hd : 1<d) (L : ℕ) (hL : 0<L) :
    GcdEven (boundedOrbit d) ∧
    (∀ x,(boundedOrbit d x).im=0 ∧ 0≤(boundedOrbit d x).re ∧ (boundedOrbit d x).re≤1) ∧
    0<variance (boundedOrbit d) ∧
    avgNormSq (fun x=>win L (boundedOrbit d) x-mean (boundedOrbit d))/
      variance (boundedOrbit d)=primitiveEnergy d L := by
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hpc : (d.totient:ℂ)≠0 := by exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos d)).ne'
  have hs : 0<Complex.normSq (1/(2*(d.totient:ℂ))) :=
    Complex.normSq_pos.mpr (div_ne_zero one_ne_zero (mul_ne_zero (by norm_num) hpc))
  refine ⟨boundedOrbit_even,boundedOrbit_real_range hd,?_,?_⟩
  · rw [bounded_variance hd]; positivity
  · rw [bounded_window hd L hL,bounded_variance hd,← primitive_class_energy,orbitEnergy,primitive_class_card]
    field_simp [hs.ne',hp.ne']

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {d : ℕ} [NeZero d]

theorem chi_norm (x : ZMod d) : ‖chi x‖=1 := by
  change ‖ZMod.stdAddChar x‖=1
  simp [ZMod.stdAddChar_apply]

theorem raw_geom (L : ℕ) :
    (chi (1:ZMod d)-1)*rawKernel L (1:ZMod d) =
      chi (1:ZMod d)*(chi (L:ZMod d)-1) := by
  induction L with
  | zero => simp [rawKernel,chi,AddChar.map_zero_eq_one]
  | succ L ih =>
    rw [rawKernel_add]
    have h1 : rawKernel 1 (1:ZMod d)=chi (1:ZMod d) := by simp [rawKernel]
    rw [h1,one_mul,mul_add,ih,Nat.cast_add,Nat.cast_one,chi_add]
    ring_nf

theorem chi_dist_sine (j : ℕ) :
    ‖chi (j:ZMod d)-1‖=‖2*Real.sin (Real.pi*j/d)‖ := by
  rw [chi_nat]
  have he : (2*(Real.pi:ℂ)*Complex.I*j/d)=Complex.I*Complex.ofReal (2*Real.pi*j/d) := by push_cast; ring_nf
  rw [he,Complex.norm_exp_I_mul_ofReal_sub_one]
  congr 2
  ring_nf

theorem raw_lower (L : ℕ) (hL : 0<L) (hd : 2*L≤d) :
    2*(L:ℝ)/Real.pi ≤ ‖rawKernel L (1:ZMod d)‖ := by
  have hdp : 0<(d:ℝ) := by exact_mod_cast NeZero.pos d
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hd' : 2*(L:ℝ)≤d := by exact_mod_cast hd
  have hp := Real.pi_pos
  have hangle : Real.pi*(L:ℝ)/(d:ℝ)≤Real.pi/2 := by
    apply (div_le_iff₀ hdp).mpr
    nlinarith [mul_le_mul_of_nonneg_left hd' hp.le]
  have hs := Real.mul_le_sin (show 0≤Real.pi*(L:ℝ)/(d:ℝ) by positivity) hangle
  have hs' : 2*(L:ℝ)/(d:ℝ)≤Real.sin (Real.pi*(L:ℝ)/(d:ℝ)) := by
    convert hs using 1
    field_simp [hp.ne',hdp.ne']
  have hsin : 0≤Real.sin (Real.pi*(L:ℝ)/(d:ℝ)) := (by positivity : 0≤2*(L:ℝ)/(d:ℝ)).trans hs'
  have hnum : 4*(L:ℝ)/(d:ℝ)≤‖chi (L:ZMod d)-1‖ := by
    rw [chi_dist_sine,Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (by norm_num) hsin)]
    calc
      4*(L:ℝ)/(d:ℝ)=2*(2*(L:ℝ)/(d:ℝ)) := by ring_nf
      _≤_ := mul_le_mul_of_nonneg_left hs' (by norm_num)
  have hdangle : Real.pi/(d:ℝ)≤Real.pi := by
    apply (div_le_iff₀ hdp).mpr
    have hd1 : (1:ℝ)≤d := by exact_mod_cast (show 1≤d by omega)
    nlinarith
  have hsd := Real.sin_nonneg_of_nonneg_of_le_pi (show 0≤Real.pi/(d:ℝ) by positivity) hdangle
  have hden : ‖chi (1:ZMod d)-1‖≤2*Real.pi/(d:ℝ) := by
    rw [← Nat.cast_one,chi_dist_sine,Nat.cast_one,mul_one,Real.norm_eq_abs,abs_of_nonneg (by positivity)]
    calc
      _≤ 2*(Real.pi/(d:ℝ)) := mul_le_mul_of_nonneg_left (Real.sin_le (by positivity)) (by norm_num)
      _ = _ := by ring_nf
  have hid := congrArg norm (raw_geom (d:=d) L)
  rw [Complex.norm_mul,Complex.norm_mul,chi_norm,one_mul] at hid
  have hr := mul_le_mul_of_nonneg_right hden (norm_nonneg (rawKernel L (1:ZMod d)))
  have h := hnum.trans (hid.symm.le.trans hr)
  apply (div_le_iff₀ hp).mpr
  have hh := (div_le_iff₀ hdp).mp (show (4*(L:ℝ)/(d:ℝ))≤(2*Real.pi/(d:ℝ))*‖rawKernel L (1:ZMod d)‖ from h)
  rw [div_mul_eq_mul_div,div_mul_cancel₀ _ hdp.ne'] at hh
  nlinarith

theorem primitive_lower (L : ℕ) (hL : 0<L) (hd : 2*L≤d) :
    4/(Real.pi^2*(d.totient:ℝ))≤primitiveEnergy d L := by
  have hφ : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hp := Real.pi_pos
  have hr := raw_lower (d:=d) L hL hd
  have hsq : (2*(L:ℝ)/Real.pi)^2≤‖rawKernel L (1:ZMod d)‖^2 :=
    pow_le_pow_left₀ (by positivity) hr 2
  have hterm : 4/Real.pi^2≤Complex.normSq (kernel L (1:ZMod d)) := by
    rw [kernel_raw L hL,Complex.normSq_eq_norm_sq]
    apply (le_div_iff₀ (sq_pos_of_pos hl)).mpr
    convert hsq using 1
    field_simp [hp.ne']; ring_nf
  have hsum := Finset.single_le_sum (f:=fun u : (ZMod d)ˣ=>Complex.normSq (kernel L (u:ZMod d)))
    (fun _ _=>Complex.normSq_nonneg _) (Finset.mem_univ (1:(ZMod d)ˣ))
  change Complex.normSq (kernel L (1:ZMod d))≤_ at hsum
  unfold primitiveEnergy
  apply (le_div_iff₀ hφ).mpr
  rw [div_mul_eq_mul_div]
  convert hterm.trans hsum using 1
  field_simp [hφ.ne',hp.ne']

theorem lower_from_totient_witness (L : ℕ) (hL : 0<L) (hd : 2*L≤d) (hd' : d≤3*L)
    (T : ℝ) (hT : T≤(d:ℝ)/(d.totient:ℝ)) :
    ∃ f : ZMod d→ℂ, GcdEven f ∧
      (∀ x,(f x).im=0 ∧ 0≤(f x).re ∧ (f x).re≤1) ∧ 0<variance f ∧
      4*T/(3*Real.pi^2*(L:ℝ))≤
        avgNormSq (fun x=>win L f x-mean f)/variance f := by
  obtain ⟨he,hr,hv,ha⟩ := bounded_orbit_attains (d:=d) (by omega) L hL
  refine ⟨boundedOrbit d,he,hr,hv,?_⟩
  rw [ha]
  apply le_trans _ (primitive_lower L hL hd)
  have hφ : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hp := Real.pi_pos
  have hT' := (le_div_iff₀ hφ).mp hT
  have hd'' : (d:ℝ)≤3*(L:ℝ) := by exact_mod_cast hd'
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith [mul_le_mul_of_nonneg_right (hT'.trans hd'') (show 0≤4*Real.pi^2 by positivity)]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset

def loglogScale (x : ℝ) : ℝ := Real.log (Real.log (3*x))

theorem log3_gt_one (x : ℝ) (hx : 1≤x) : 1<Real.log (3*x) := by
  rw [← Real.log_exp 1]
  exact Real.log_lt_log (Real.exp_pos _) (Real.exp_one_lt_three.trans_le (by linarith))

theorem loglogScale_pos (x : ℝ) (hx : 1≤x) : 0<loglogScale x :=
  Real.log_pos (log3_gt_one x hx)

theorem loglogScale_mono (x y : ℝ) (hx : 1≤x) (hxy : x≤y) :
    loglogScale x≤loglogScale y := by
  unfold loglogScale
  apply Real.log_le_log (lt_trans zero_lt_one (log3_gt_one x hx))
  exact Real.log_le_log (by linarith) (by linarith)

theorem loglogScale_square (x y : ℝ) (hx : 1≤x) (hy : 1≤y) (hxy : y≤x^2) :
    loglogScale y≤loglogScale x+1 := by
  have hp : 0<Real.log (3*x) := lt_trans zero_lt_one (log3_gt_one x hx)
  have h : Real.log (3*y)≤2*Real.log (3*x) := by
    calc
      _≤Real.log ((3*x)^2) := Real.log_le_log (by linarith) (by nlinarith)
      _=_ := by rw [Real.log_pow]; norm_num
  unfold loglogScale
  calc
    _≤Real.log (2*Real.log (3*x)) := Real.log_le_log (lt_trans zero_lt_one (log3_gt_one y hy)) h
    _=Real.log 2+Real.log (Real.log (3*x)) := Real.log_mul (by norm_num) hp.ne'
    _≤_ := by linarith [Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))]

theorem loglogScale_tail (x y : ℝ) (hx : 1≤x) (hxy : x≤y) :
    loglogScale y/y≤(loglogScale x+1)/x := by
  have hxp : 0<x := by linarith
  have hyp : 0<y := by linarith
  have ha : 1<Real.log (3*x) := log3_gt_one x hx
  have hb : 1<Real.log (3*y) := log3_gt_one y (hx.trans hxy)
  let r := y/x
  have hr : 1≤r := (le_div_iff₀ hxp).mpr (by simpa using hxy)
  have hrp : 0<r := by linarith
  have hy : y=x*r := by dsimp [r]; field_simp
  have hlog : Real.log (3*y)=Real.log (3*x)+Real.log r := by
    rw [hy,← mul_assoc,Real.log_mul (by positivity) hrp.ne']
  have hdiff : loglogScale y-loglogScale x≤r-1 := by
    unfold loglogScale
    rw [← Real.log_div (by linarith : Real.log (3*y)≠0) (by linarith : Real.log (3*x)≠0)]
    have h := Real.log_le_sub_one_of_pos (div_pos (show 0<Real.log (3*y) by linarith) (show 0<Real.log (3*x) by linarith))
    apply h.trans
    rw [hlog,add_div,div_self (by linarith : Real.log (3*x)≠0)]
    have hle : Real.log r / Real.log (3*x)≤Real.log r := by
      apply (div_le_iff₀ (show 0<Real.log (3*x) by linarith)).mpr
      nlinarith [Real.log_nonneg hr]
    linarith [Real.log_le_sub_one_of_pos hrp]
  have hg : 0≤loglogScale x := (loglogScale_pos x hx).le
  apply (div_le_div_iff₀ hyp hxp).mpr
  calc
    _≤(loglogScale x+r-1)*x := mul_le_mul_of_nonneg_right (by linarith) hxp.le
    _≤(loglogScale x+1)*(x*r) := by
      nlinarith [mul_nonneg hxp.le (mul_nonneg hg (sub_nonneg.mpr hr))]
    _=_ := by rw [← hy]

theorem universal_from_mertens {P : ℕ} [NeZero P] (L : ℕ) (hL : 0<L)
    (M : ℝ) (hM : 0≤M)
    (hMertens : ∀ n : ℕ,1<n → (n:ℝ)/(n.totient:ℝ)≤M*loglogScale n)
    (f : ZMod P→ℂ) (hf : GcdEven f) :
    avgNormSq (fun x=>win L f x-mean f)≤
      (M+(1+M)/loglogScale 1)*loglogScale L/(L:ℝ)*variance f := by
  have hl : (1:ℝ)≤L := by exact_mod_cast (show 1≤L by omega)
  have hlp : 0<(L:ℝ) := by exact_mod_cast hL
  have hG := loglogScale_pos 1 le_rfl
  have hGL := loglogScale_mono 1 L le_rfl hl
  let C := M*(loglogScale L+1)
  have hC : 0≤C := by dsimp [C]; have := loglogScale_pos L hl; positivity
  have hsmall (e : ℕ) (he : 1<e) (heL : e≤L*L) : (e:ℝ)/(e.totient:ℝ)≤C := by
    apply (hMertens e he).trans
    apply mul_le_mul_of_nonneg_left _ hM
    exact loglogScale_square L e hl (by exact_mod_cast (show 1≤e by omega)) (by exact_mod_cast (show e≤L^2 by simpa [pow_two] using heL))
  have hlarge (q : ℕ) (hq : L<q) : (1:ℝ)/(q.totient:ℝ)≤C/(L:ℝ) := by
    have hqp : 0<(q:ℝ) := by exact_mod_cast (show 0<q by omega)
    have h := div_le_div_of_nonneg_right (hMertens q (by omega)) hqp.le
    have ht := loglogScale_tail L q hl (by exact_mod_cast hq.le)
    have hle := mul_le_mul_of_nonneg_left ht hM
    dsimp [C]
    rw [← mul_div_assoc,← mul_div_assoc] at hle
    convert h.trans hle using 1
    have hφ : 0<(q.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (show 0<q by omega)
    field_simp [hqp.ne',hφ.ne']
  have hbase := universal_from_totient_envelope L hL C hC hsmall hlarge f hf
  apply hbase.trans
  have hv : 0≤variance f := by rw [variance_freq]; exact Finset.sum_nonneg (fun _ _=>Complex.normSq_nonneg _)
  apply mul_le_mul_of_nonneg_right _ hv
  apply (div_le_div_iff_of_pos_right hlp).mpr
  dsimp [C]
  have hc : 0≤(1+M)/loglogScale 1 := by positivity
  have he := mul_le_mul_of_nonneg_left hGL hc
  have hh : ((1+M)/loglogScale 1)*loglogScale 1=1+M := div_mul_cancel₀ _ hG.ne'
  rw [hh] at he
  nlinarith

end DivisorWindow

#print axioms DivisorWindow.primitive_class_units
#print axioms DivisorWindow.primitive_class_card
#print axioms DivisorWindow.primitive_class_energy
#print axioms DivisorWindow.pureOrbit_ramSum
#print axioms DivisorWindow.ramSum_real
#print axioms DivisorWindow.ramSum_norm_le
#print axioms DivisorWindow.boundedFreq_affine
#print axioms DivisorWindow.boundedOrbit_affine
#print axioms DivisorWindow.boundedOrbit_even
#print axioms DivisorWindow.boundedOrbit_real_range
#print axioms DivisorWindow.bounded_center
#print axioms DivisorWindow.bounded_variance
#print axioms DivisorWindow.bounded_window
#print axioms DivisorWindow.bounded_orbit_attains
#print axioms DivisorWindow.chi_norm
#print axioms DivisorWindow.raw_geom
#print axioms DivisorWindow.chi_dist_sine
#print axioms DivisorWindow.raw_lower
#print axioms DivisorWindow.primitive_lower
#print axioms DivisorWindow.lower_from_totient_witness
#print axioms DivisorWindow.log3_gt_one
#print axioms DivisorWindow.loglogScale_pos
#print axioms DivisorWindow.loglogScale_mono
#print axioms DivisorWindow.loglogScale_square
#print axioms DivisorWindow.loglogScale_tail
#print axioms DivisorWindow.universal_from_mertens
