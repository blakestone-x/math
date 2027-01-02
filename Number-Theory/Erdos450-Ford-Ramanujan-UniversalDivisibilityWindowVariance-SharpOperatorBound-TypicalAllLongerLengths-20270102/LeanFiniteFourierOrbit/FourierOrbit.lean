import Mathlib.Analysis.Fourier.ZMod
import Mathlib.Tactic

noncomputable section
open BigOperators Finset
namespace DivisorWindow
variable {P : ℕ} [NeZero P]

abbrev chi (x : ZMod P) : ℂ := ZMod.stdAddChar x

theorem chi_normSq (x : ZMod P) : Complex.normSq (chi x)=1 := by
  rw [Complex.normSq_eq_norm_sq]; change ‖ZMod.stdAddChar x‖^2=1; rw [ZMod.stdAddChar_apply,Circle.norm_coe]
  norm_num

theorem chi_star (x : ZMod P) : starRingEnd ℂ (chi x)=chi (-x) := by
  change starRingEnd ℂ (ZMod.stdAddChar x)=ZMod.stdAddChar (-x)
  rw [AddChar.map_neg_eq_inv,Complex.inv_def,chi_normSq]
  simp

theorem chi_sum (k : ZMod P) :
    ∑ x : ZMod P, chi (k*x) = if k=0 then (P:ℂ) else 0 := by
  split_ifs with h
  · simp [h,ZMod.card]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar P h)

def freq (f : ZMod P → ℂ) (k : ZMod P) : ℂ := (P:ℂ)⁻¹*ZMod.dft f k

def mean (f : ZMod P → ℂ) : ℂ := freq f 0

def center (f : ZMod P→ℂ) : ZMod P→ℂ := fun x=>f x-mean f

def avgNormSq (f : ZMod P→ℂ) : ℝ := (P:ℝ)⁻¹ * ∑ x,Complex.normSq (f x)

def variance (f : ZMod P→ℂ) : ℝ := avgNormSq (center f)

def expand (b : ZMod P→ℂ) (x : ZMod P) : ℂ := ∑ k,chi (k*x)*b k

theorem expand_freq (f : ZMod P→ℂ) (x : ZMod P) : expand (freq f) x=f x := by
  have h := congrFun (ZMod.dft.symm_apply_apply f) x
  rw [ZMod.invDFT_apply] at h
  unfold expand freq
  simp only [smul_eq_mul] at h
  rw [← h,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem freq_expand (b : ZMod P→ℂ) (k : ZMod P) : freq (expand b) k=b k := by
  have hh : ZMod.dft.symm (((P:ℂ) • b))=expand b := by
    ext x
    rw [ZMod.invDFT_apply]
    simp only [smul_eq_mul,Pi.smul_apply]
    unfold expand
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    field_simp [NeZero.ne (P:ℂ)]
  unfold freq
  rw [← hh,ZMod.dft.apply_symm_apply]
  simp [Pi.smul_apply,smul_eq_mul,NeZero.ne (P:ℂ)]

theorem parseval_expand (b : ZMod P→ℂ) :
    avgNormSq (expand b)=∑ k,Complex.normSq (b k) := by
  have hP : (P:ℂ)≠0 := NeZero.ne _
  apply Complex.ofReal_injective
  unfold avgNormSq expand
  rw [Complex.ofReal_mul,Complex.ofReal_inv,Complex.ofReal_natCast,Complex.ofReal_sum,Complex.ofReal_sum]
  simp only [← Complex.mul_conj,map_sum,map_mul]
  calc
    _ = (P:ℂ)⁻¹ * ∑ a : ZMod P, ∑ b' : ZMod P,
         ((b a)*starRingEnd ℂ (b b')) * ∑ x : ZMod P,chi ((a-b')*x) := by
      congr 1
      simp_rw [Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b' hb
      apply Finset.sum_congr rfl
      intro x hx
      rw [chi_star]
      have hchi : chi (a*x)*chi (-(b'*x))=chi ((a-b')*x) := by
        change ZMod.stdAddChar (a*x)*ZMod.stdAddChar (-(b'*x))=ZMod.stdAddChar ((a-b')*x)
        rw [← AddChar.map_add_eq_mul]; congr 1; ring
      rw [← hchi]; ring
    _ = _ := by
      simp_rw [chi_sum,sub_eq_zero, mul_ite,mul_zero]
      simp [← Finset.sum_mul,← mul_assoc]
      field_simp [hP]

theorem parseval (f : ZMod P→ℂ) : avgNormSq f=∑ k,Complex.normSq (freq f k) := by
  rw [← parseval_expand (freq f)]
  congr 1
  funext x
  exact (expand_freq f x).symm

end DivisorWindow

namespace DivisorWindow
variable {P : ℕ} [NeZero P]
open BigOperators Finset

def centeredFreq (f : ZMod P→ℂ) (k : ZMod P) : ℂ :=
  if k=0 then 0 else freq f k

theorem center_expand (f : ZMod P→ℂ) : center f=expand (centeredFreq f) := by
  funext x
  have h := expand_freq f x
  unfold center mean expand at *
  rw [← h]
  have hzero : ∑ k : ZMod P, (if k=0 then freq f 0 else 0)=freq f 0 := by simp
  conv_lhs => rw [← hzero,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro k hk
  by_cases hk0 : k=0
  · subst k; simp [centeredFreq,chi,AddChar.map_zero_eq_one]
  · simp [centeredFreq,hk0]

def win (L : ℕ) (f : ZMod P→ℂ) (x : ZMod P) : ℂ :=
  (L:ℂ)⁻¹ * ∑ j∈Finset.range L,f (x+(↑(j+1):ZMod P))

def kernel (L : ℕ) (k : ZMod P) : ℂ :=
  (L:ℂ)⁻¹ * ∑ j∈Finset.range L,chi (k*(↑(j+1):ZMod P))

theorem chi_add (a b : ZMod P) : chi (a+b)=chi a*chi b := ZMod.stdAddChar.map_add_eq_mul a b

set_option maxHeartbeats 1000000 in
theorem win_expand (L : ℕ) (b : ZMod P→ℂ) :
    win L (expand b) = expand (fun k=>kernel L k*b k) := by
  funext x
  unfold win expand kernel
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  simp_rw [Finset.mul_sum,Finset.sum_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have he : chi (k*(x+(↑(j+1):ZMod P))) = chi (k*x)*chi (k*(↑(j+1):ZMod P)) := by
    rw [mul_add,chi_add]
  rw [he]
  ring

theorem win_center (L : ℕ) (hL : 0<L) (f : ZMod P→ℂ) :
    (fun x=>win L f x-mean f)= win L (center f) := by
  have hLc : (L:ℂ)≠0 := Nat.cast_ne_zero.mpr (by omega)
  funext x
  unfold win center
  rw [Finset.sum_sub_distrib]
  simp [mul_sub,hLc]

theorem variance_freq (f : ZMod P→ℂ) :
    variance f=∑ k,Complex.normSq (centeredFreq f k) := by
  rw [variance,center_expand,parseval_expand]

theorem variance_window (L : ℕ) (hL : 0<L) (f : ZMod P→ℂ) :
    avgNormSq (fun x=>win L f x-mean f) =
      ∑ k,Complex.normSq (centeredFreq f k)*Complex.normSq (kernel L k) := by
  rw [win_center L hL,center_expand,win_expand,parseval_expand]
  simp [Complex.normSq_mul,mul_comm]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def GcdEven (f : ZMod P→ℂ) : Prop :=
  ∀ x y, x.val.gcd P=y.val.gcd P → f x=f y

omit [NeZero P] in
theorem gcd_unit_mul (u : (ZMod P)ˣ) (x : ZMod P) :
    ((u:ZMod P)*x).val.gcd P=x.val.gcd P := by
  have hu : (u:ZMod P).val.Coprime P := by
    exact ZMod.val_coe_unit_coprime u
  rw [ZMod.val_mul,← Nat.gcd_rec P, Nat.gcd_comm P]
  exact hu.gcd_mul_left_cancel _

omit [NeZero P] in
theorem gcd_mul_divisor (u : (ZMod P)ˣ) (d : ℕ) (hd : d∣P) :
    ((u:ZMod P)*(d:ZMod P)).val.gcd P=d := by
  rw [gcd_unit_mul,ZMod.val_natCast,← Nat.gcd_rec P,Nat.gcd_comm P,Nat.gcd_eq_left_iff_dvd.mpr hd]

omit [NeZero P] in
theorem gcd_orbit (x y : ZMod P) :
    x.val.gcd P=y.val.gcd P ↔ ∃ u : (ZMod P)ˣ, y=(u:ZMod P)*x := by
  constructor
  · intro h
    obtain ⟨d,hd,v,hv,hx⟩ := ZMod.eq_unit_mul_divisor x
    obtain ⟨e,he,w,hw,hy⟩ := ZMod.eq_unit_mul_divisor y
    obtain ⟨v,rfl⟩ := hv
    obtain ⟨w,rfl⟩ := hw
    have hde : d=e := by rw [hx,hy,gcd_mul_divisor v d hd,gcd_mul_divisor w e he] at h; exact h
    subst e
    refine ⟨w*v⁻¹,?_⟩
    rw [hx,hy]
    simp [mul_assoc]
  · rintro ⟨u,rfl⟩
    exact (gcd_unit_mul u x).symm

theorem freq_unit (f : ZMod P→ℂ) (hf : GcdEven f) (u : (ZMod P)ˣ) (k : ZMod P) :
    freq f ((u:ZMod P)*k)=freq f k := by
  have h := ZMod.dft_comp_unitMul f u⁻¹ k
  have he : (fun j=> f (↑u⁻¹*j))=f := funext (fun x=>hf _ _ (gcd_unit_mul u⁻¹ x))
  rw [he,inv_inv] at h
  unfold freq
  rw [← h]

theorem freq_gcd_even (f : ZMod P→ℂ) (hf : GcdEven f) : GcdEven (freq f) := by
  intro x y h
  obtain ⟨u,rfl⟩ := (gcd_orbit x y).mp h
  exact (freq_unit f hf u x).symm

theorem centeredFreq_unit (f : ZMod P→ℂ) (hf : GcdEven f) (u : (ZMod P)ˣ) (k : ZMod P) :
    centeredFreq f ((u:ZMod P)*k)=centeredFreq f k := by
  have hzero : (u:ZMod P)*k=0 ↔ k=0 := by
    constructor
    · intro h; have hh := congrArg (fun x=>(↑u⁻¹:ZMod P)*x) h; simpa [← mul_assoc] using hh
    · rintro rfl; simp
  simp [centeredFreq,hzero,freq_unit f hf u k]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def classes (g : ℕ) : Finset (ZMod P) :=
  Finset.univ.filter (fun k=>k.val.gcd P=g)

def orbitEnergy (L g : ℕ) : ℝ :=
  (∑ k∈classes (P:=P) g,Complex.normSq (kernel L k)) / ((classes (P:=P) g).card:ℝ)

omit [NeZero P] in
theorem gcd_cast_divisor (g : ℕ) (hg : g∣P) : (g:ZMod P).val.gcd P=g := by
  simpa using gcd_mul_divisor (P:=P) 1 g hg

theorem class_nonempty (g : ℕ) (hg : g∣P) : (classes (P:=P) g).Nonempty :=
  ⟨(g:ZMod P),Finset.mem_filter.mpr ⟨Finset.mem_univ _,gcd_cast_divisor g hg⟩⟩

theorem class_zero_iff (k : ZMod P) : k.val.gcd P=P ↔ k=0 := by
  constructor
  · intro h
    have hd := Nat.gcd_eq_right_iff_dvd.mp h
    exact (ZMod.val_eq_zero k).mp (Nat.eq_zero_of_dvd_of_lt hd (ZMod.val_lt k))
  · rintro rfl; simp

def coeffClass (f : ZMod P→ℂ) (g : ℕ) : ℂ := centeredFreq f (g:ZMod P)

theorem centeredFreq_class (f : ZMod P→ℂ) (hf : GcdEven f) {k : ZMod P} {g : ℕ}
    (hk : k∈classes (P:=P) g) : centeredFreq f k=coeffClass f g := by
  have hg : k.val.gcd P=g := (Finset.mem_filter.mp hk).2
  have hd : g∣P := hg ▸ Nat.gcd_dvd_right _ _
  obtain ⟨u,hu⟩ := (gcd_orbit (g:ZMod P) k).mp ((gcd_cast_divisor g hd).trans hg.symm)
  rw [hu,centeredFreq_unit f hf]
  rfl

theorem variance_classes (f : ZMod P→ℂ) (hf : GcdEven f) :
    variance f =
      ∑ g∈(Finset.range (P+1)), ((classes (P:=P) g).card:ℝ)*Complex.normSq (coeffClass f g) := by
  rw [variance_freq]
  rw [← Finset.sum_fiberwise_of_maps_to
    (g:=fun k : ZMod P=>k.val.gcd P) (t:=Finset.range (P+1))
    (fun k _=>Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.gcd_le_right _ (NeZero.pos P)))) (fun k=>Complex.normSq (centeredFreq f k))]
  apply Finset.sum_congr rfl
  intro g hg
  change (∑ k∈classes (P:=P) g,Complex.normSq (centeredFreq f k))=_
  rw [show (∑ k∈classes (P:=P) g,Complex.normSq (centeredFreq f k))=
    ∑ _k∈classes (P:=P) g,Complex.normSq (coeffClass f g) by
      apply Finset.sum_congr rfl; intro k hk; rw [centeredFreq_class f hf hk]]
  simp [nsmul_eq_mul]

theorem variance_window_classes (L : ℕ) (hL : 0<L) (f : ZMod P→ℂ) (hf : GcdEven f) :
    avgNormSq (fun x=>win L f x-mean f) =
      ∑ g∈Finset.range (P+1), ((classes (P:=P) g).card:ℝ)*Complex.normSq (coeffClass f g)*orbitEnergy (P:=P) L g := by
  rw [variance_window L hL]
  rw [← Finset.sum_fiberwise_of_maps_to
    (g:=fun k : ZMod P=>k.val.gcd P) (t:=Finset.range (P+1))
    (fun k _=>Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.gcd_le_right _ (NeZero.pos P)))) (fun k=>Complex.normSq (centeredFreq f k)*Complex.normSq (kernel L k))]
  apply Finset.sum_congr rfl
  intro g hg
  change (∑ k∈classes (P:=P) g,Complex.normSq (centeredFreq f k)*Complex.normSq (kernel L k))=_
  rw [show (∑ k∈classes (P:=P) g,Complex.normSq (centeredFreq f k)*Complex.normSq (kernel L k))=
    ∑ k∈classes (P:=P) g,Complex.normSq (coeffClass f g)*Complex.normSq (kernel L k) by
      apply Finset.sum_congr rfl; intro k hk; rw [centeredFreq_class f hf hk],
    ← Finset.mul_sum,orbitEnergy]
  by_cases hcard : (classes (P:=P) g).card=0
  · have he := Finset.card_eq_zero.mp hcard
    simp [he]
  · field_simp [Nat.cast_ne_zero.mpr hcard]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

theorem expand_unit (b : ZMod P→ℂ) (hb : GcdEven b) (u : (ZMod P)ˣ) (x : ZMod P) :
    expand b ((u:ZMod P)*x)=expand b x := by
  unfold expand
  apply Fintype.sum_equiv (u.mulLeft)
  intro k
  simp only [Units.mulLeft_apply]
  rw [hb _ _ (gcd_unit_mul u k)]
  congr 1
  congr 1
  ring

theorem expand_gcd_even (b : ZMod P→ℂ) (hb : GcdEven b) : GcdEven (expand b) := by
  intro x y h
  obtain ⟨u,rfl⟩ := (gcd_orbit x y).mp h
  exact (expand_unit b hb u x).symm

def indicatorClass (P : ℕ) [NeZero P] (g : ℕ) (k : ZMod P) : ℂ :=
  if k.val.gcd P=g then 1 else 0

def pureOrbit (P : ℕ) [NeZero P] (g : ℕ) : ZMod P→ℂ := expand (indicatorClass P g)

theorem pure_gcd_even (g : ℕ) : GcdEven (pureOrbit P g) :=
  expand_gcd_even _ (fun x y h=>by simp [indicatorClass,h])

theorem pure_center (g : ℕ) (hg : g≠P) (k : ZMod P) :
    centeredFreq (pureOrbit P g) k=indicatorClass P g k := by
  unfold centeredFreq pureOrbit
  rw [freq_expand]
  by_cases hk : k=0
  · subst k; simp [indicatorClass,hg.symm]
  · simp [hk]

theorem pure_variance (g : ℕ) (hg : g≠P) :
    variance (pureOrbit P g)=((classes (P:=P) g).card:ℝ) := by
  rw [variance_freq]
  simp_rw [pure_center g hg]
  simp only [indicatorClass,apply_ite Complex.normSq,map_one,map_zero]
  rw [← Finset.sum_filter]
  simp [classes]

theorem pure_window (L : ℕ) (hL : 0<L) (g : ℕ) (hg : g≠P) :
    avgNormSq (fun x=>win L (pureOrbit P g) x-mean (pureOrbit P g)) =
      ∑ k∈classes (P:=P) g,Complex.normSq (kernel L k) := by
  rw [variance_window L hL]
  simp_rw [pure_center g hg]
  simp only [indicatorClass,apply_ite Complex.normSq,map_one,map_zero,ite_mul,one_mul,zero_mul]
  rw [← Finset.sum_filter]
  rfl

theorem pure_ratio (L : ℕ) (hL : 0<L) (g : ℕ) (hg : g≠P) :
    avgNormSq (fun x=>win L (pureOrbit P g) x-mean (pureOrbit P g)) /
      variance (pureOrbit P g)=orbitEnergy (P:=P) L g := by
  rw [pure_variance g hg,pure_window L hL g hg,orbitEnergy]

theorem orbit_bound (L : ℕ) (hL : 0<L) (B : ℝ)
    (hB : ∀ g, g∣P → g≠P → orbitEnergy (P:=P) L g≤B)
    (f : ZMod P→ℂ) (hf : GcdEven f) :
    avgNormSq (fun x=>win L f x-mean f)≤B*variance f := by
  rw [variance_window_classes L hL f hf,variance_classes f hf,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro g hg
  have hn : 0≤((classes (P:=P) g).card:ℝ)*Complex.normSq (coeffClass f g) := mul_nonneg (by positivity) (Complex.normSq_nonneg _)
  by_cases hdiv : g∣P
  · by_cases hpg : g=P
    · subst g
      have hz : coeffClass f P=0 := by simp [coeffClass,centeredFreq]
      simp [hz]
    · rw [mul_comm B]
      exact mul_le_mul_of_nonneg_left (hB g hdiv hpg) hn
  · have he : classes (P:=P) g=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro k hk
      exact hdiv ((Finset.mem_filter.mp hk).2 ▸ Nat.gcd_dvd_right k.val P)
    simp [he]

theorem exact_operator_bound (L : ℕ) (hL : 0<L) (B : ℝ) :
    (∀ f : ZMod P→ℂ,GcdEven f →
       avgNormSq (fun x=>win L f x-mean f)≤B*variance f) ↔
      ∀ g,g∣P → g≠P → orbitEnergy (P:=P) L g≤B := by
  constructor
  · intro h g hd hg
    have hp : 0<variance (pureOrbit P g) := by
      rw [pure_variance g hg]
      exact_mod_cast Finset.card_pos.mpr (class_nonempty g hd)
    have hh := h (pureOrbit P g) (pure_gcd_even g)
    rw [← pure_ratio L hL g hg]
    exact (div_le_iff₀ hp).mpr hh
  · intro h f hf
    exact orbit_bound L hL B h f hf

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset

def liftPrimitive (g d : ℕ) [NeZero d] (u : (ZMod d)ˣ) : ZMod (g*d) :=
  (g*(u:ZMod d).val:ℕ)

theorem liftPrimitive_val (g d : ℕ) [NeZero d] (hg : 0<g) (u : (ZMod d)ˣ) :
    (liftPrimitive g d u).val=g*(u:ZMod d).val :=
  ZMod.val_natCast_of_lt (Nat.mul_lt_mul_of_pos_left (ZMod.val_lt _) hg)

theorem liftPrimitive_injective (g d : ℕ) [NeZero d] (hg : 0<g) :
    Function.Injective (liftPrimitive g d) := by
  intro u v h
  have hh := congrArg ZMod.val h
  rw [liftPrimitive_val g d hg,liftPrimitive_val g d hg] at hh
  exact Units.ext (ZMod.val_injective d (Nat.mul_left_cancel hg hh))

theorem class_eq_image (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g) :
    classes (P:=g*d) g = Finset.univ.image (liftPrimitive g d) := by
  ext k
  constructor
  · intro hk
    have hkg : k.val.gcd (g*d)=g := (Finset.mem_filter.mp hk).2
    obtain ⟨b,hb⟩ := hkg ▸ Nat.gcd_dvd_left k.val (g*d)
    have hlt : b<d := by
      have hh := ZMod.val_lt k
      rw [hb] at hh
      exact Nat.lt_of_mul_lt_mul_left hh
    have hc : b.Coprime d := by
      rw [Nat.coprime_iff_gcd_eq_one]
      rw [hb,Nat.gcd_mul_left] at hkg
      exact Nat.mul_left_cancel hg (hkg.trans (Nat.mul_one g).symm)
    refine Finset.mem_image.mpr ⟨ZMod.unitOfCoprime b hc,Finset.mem_univ _,?_⟩
    apply ZMod.val_injective (g*d)
    rw [liftPrimitive_val g d hg,ZMod.coe_unitOfCoprime,ZMod.val_natCast_of_lt hlt,hb]
  · intro hk
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hk
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
    rw [liftPrimitive_val g d hg,Nat.gcd_mul_left,(ZMod.val_coe_unit_coprime u).gcd_eq_one,mul_one]

theorem class_card_totient (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g) :
    (classes (P:=g*d) g).card=d.totient := by
  rw [class_eq_image g d hg,Finset.card_image_of_injective _ (liftPrimitive_injective g d hg),Finset.card_univ,ZMod.card_units_eq_totient]

theorem chi_nat (N : ℕ) [NeZero N] (a : ℕ) :
    chi (a:ZMod N)=Complex.exp (2*(Real.pi:ℂ)*Complex.I*a/N) := by
  change ZMod.stdAddChar (a:ZMod N)=_
  rw [ZMod.stdAddChar_apply,ZMod.toCircle_natCast]

theorem chi_lift (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g)
    (u : (ZMod d)ˣ) (j : ℕ) :
    chi (liftPrimitive g d u * (j:ZMod (g*d)))=chi ((u:ZMod d)*(j:ZMod d)) := by
  unfold liftPrimitive
  rw [← ZMod.natCast_zmod_val (u:ZMod d),← Nat.cast_mul,← Nat.cast_mul,chi_nat,chi_nat]
  simp only [ZMod.natCast_zmod_val]
  congr 1
  push_cast
  have hgc : (g:ℂ)≠0 := Nat.cast_ne_zero.mpr (by omega)
  field_simp [hgc,NeZero.ne (d:ℂ)]

theorem kernel_lift (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g)
    (L : ℕ) (u : (ZMod d)ˣ) :
    kernel L (liftPrimitive g d u)=kernel L (u:ZMod d) := by
  unfold kernel
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  exact chi_lift g d hg u (j+1)

def primitiveEnergy (d : ℕ) [NeZero d] (L : ℕ) : ℝ :=
  (∑ u : (ZMod d)ˣ,Complex.normSq (kernel L (u:ZMod d)))/(d.totient:ℝ)

theorem orbitEnergy_primitive (g d : ℕ) [NeZero d] [NeZero (g*d)] (hg : 0<g) (L : ℕ) :
    orbitEnergy (P:=g*d) L g=primitiveEnergy d L := by
  unfold orbitEnergy primitiveEnergy
  rw [class_card_totient g d hg,class_eq_image g d hg,Finset.sum_image (liftPrimitive_injective g d hg).injOn]
  simp_rw [kernel_lift g d hg]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def rawKernel (L : ℕ) (k : ZMod P) : ℂ :=
  ∑ j∈Finset.range L,chi (k*(↑(j+1):ZMod P))

theorem kernel_raw (L : ℕ) (hL : 0<L) (k : ZMod P) :
    Complex.normSq (kernel L k)=Complex.normSq (rawKernel L k)/(L:ℝ)^2 := by
  change Complex.normSq ((L:ℂ)⁻¹ * rawKernel L k)=_
  rw [Complex.normSq_mul,map_inv₀]
  rw [Complex.normSq_natCast]
  have h : (L:ℝ)≠0 := by exact_mod_cast (show L≠0 by omega)
  field_simp [h]

theorem raw_parseval (L : ℕ) (hL : L≤P) :
    ∑ k : ZMod P, Complex.normSq (rawKernel L k)=(P:ℝ)*L := by
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_natCast,Complex.ofReal_natCast]
  simp only [← Complex.mul_conj,rawKernel,map_sum,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ a∈Finset.range L,∑ b∈Finset.range L,
      ∑ k : ZMod P,chi ((↑(b+1)-↑(a+1))*k) := by
      apply Finset.sum_congr rfl
      intro a ha
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b hb
      apply Finset.sum_congr rfl
      intro k hk
      rw [chi_star,← chi_add]
      congr 1
      ring
    _ = (P:ℂ)*L := by
      simp_rw [chi_sum,sub_eq_zero]
      have hcast (a b : ℕ) (ha : a∈Finset.range L) (hb : b∈Finset.range L) :
          ((a+1:ℕ):ZMod P)=((b+1:ℕ):ZMod P) ↔ a=b := by
        push_cast
        rw [add_left_inj]
        constructor
        · intro h
          have hv := congrArg ZMod.val h
          rw [ZMod.val_natCast_of_lt (lt_of_lt_of_le (Finset.mem_range.mp ha) hL),
              ZMod.val_natCast_of_lt (lt_of_lt_of_le (Finset.mem_range.mp hb) hL)] at hv
          exact hv
        · rintro rfl; rfl
      calc
        _ = ∑ a∈Finset.range L,∑ b∈Finset.range L,if a=b then (P:ℂ) else 0 := by
          apply Finset.sum_congr rfl
          intro a ha
          apply Finset.sum_congr rfl
          intro b hb
          rw [if_congr ((hcast b a hb ha).trans eq_comm) rfl rfl]
        _ = _ := by
          rw [show (∑ a∈Finset.range L,∑ b∈Finset.range L,if a=b then (P:ℂ) else 0)=∑ _a∈Finset.range L,(P:ℂ) by
            apply Finset.sum_congr rfl; intro a ha; simp [Finset.mem_range.mp ha]]
          simp [nsmul_eq_mul,mul_comm]

theorem unit_sum_le_all (L : ℕ) :
    (∑ u : (ZMod P)ˣ,Complex.normSq (rawKernel L (u:ZMod P))) ≤
      ∑ k : ZMod P,Complex.normSq (rawKernel L k) := by
  let h : (ZMod P)ˣ → ZMod P := fun u=>u.val
  have hi : Function.Injective h := fun u v h=>Units.ext h
  change (∑ u : (ZMod P)ˣ,Complex.normSq (rawKernel L (h u)))≤_
  have hh := Finset.sum_image (s:=(Finset.univ : Finset (ZMod P)ˣ)) (f:=fun k=>Complex.normSq (rawKernel L k)) hi.injOn
  rw [← hh]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun k _ _=>Complex.normSq_nonneg _)

theorem primitive_middle_bound (d L : ℕ) [NeZero d] (hL : 0<L) (hLd : L≤d) :
    primitiveEnergy d L≤(d:ℝ)/((d.totient:ℝ)*L) := by
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hsum := unit_sum_le_all (P:=d) L
  rw [raw_parseval L hLd] at hsum
  unfold primitiveEnergy
  simp_rw [kernel_raw L hL]
  rw [← Finset.sum_div]
  apply (le_div_iff₀ (mul_pos hp hl)).mpr
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hp).mpr
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (sq_pos_of_pos hl)).mpr
  nlinarith [mul_le_mul_of_nonneg_right hsum (mul_nonneg hp.le hl.le)]

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

theorem rawKernel_add (a b : ℕ) (k : ZMod P) :
    rawKernel (a+b) k=rawKernel a k+chi (k*(a:ZMod P))*rawKernel b k := by
  unfold rawKernel
  rw [Finset.sum_range_add,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  push_cast
  rw [show k*((a:ZMod P)+(j:ZMod P)+1)=k*a+k*(j+1) by ring,chi_add]

theorem rawKernel_full (k : ZMod P) (hk : k≠0) :
    rawKernel P k=0 := by
  unfold rawKernel
  rw [← Fin.sum_univ_eq_sum_range]
  have h : (∑ i : Fin P, chi (k*(↑(↑i+1:ℕ):ZMod P)))=∑ x : ZMod P,chi (k*x) := by
    apply Fintype.sum_equiv ((ZMod.finEquiv P).toEquiv.trans (Equiv.addRight 1))
    intro i
    congr 2
    have hz : ZMod.finEquiv P i=(i.val:ZMod P) := by
      apply ZMod.val_injective P
      rw [ZMod.val_natCast_of_lt i.isLt]
      cases P with
      | zero => exact (NeZero.ne 0 rfl).elim
      | succ p => rfl
    simp [hz]
  rw [h,chi_sum,if_neg hk]

theorem rawKernel_period_mul (q : ℕ) (k : ZMod P) (hk : k≠0) :
    rawKernel (P*q) k=0 := by
  induction q with
  | zero => simp [rawKernel]
  | succ q ih => rw [Nat.mul_succ,rawKernel_add,ih,rawKernel_full k hk]; simp

theorem rawKernel_remainder (L : ℕ) (k : ZMod P) (hk : k≠0) :
    rawKernel L k=rawKernel (L%P) k := by
  conv_lhs => rw [← Nat.mod_add_div L P,add_comm,rawKernel_add,rawKernel_period_mul _ k hk]
  simp [Nat.cast_mul,chi,AddChar.map_zero_eq_one]

theorem primitive_small_bound (d L : ℕ) [NeZero d] (hd : 1<d) (hL : 0<L) :
    primitiveEnergy d L≤((d:ℝ)*d)/((d.totient:ℝ)*(L:ℝ)^2) := by
  haveI : Nontrivial (ZMod d) := ZMod.nontrivial_iff.mpr hd.ne'
  have hp : 0<(d.totient:ℝ) := by exact_mod_cast Nat.totient_pos.mpr (NeZero.pos d)
  have hl : 0<(L:ℝ) := by exact_mod_cast hL
  have hsum := unit_sum_le_all (P:=d) (L%d)
  rw [raw_parseval (L%d) (Nat.mod_lt _ (NeZero.pos d)).le] at hsum
  unfold primitiveEnergy
  have hr (u : (ZMod d)ˣ) := rawKernel_remainder L (u:ZMod d) u.ne_zero
  simp_rw [kernel_raw L hL,hr]
  rw [← Finset.sum_div]
  have hle : (L%d:ℕ)≤d := (Nat.mod_lt _ (NeZero.pos d)).le
  have hle' : ((L%d:ℕ):ℝ)≤d := by exact_mod_cast hle
  apply (le_div_iff₀ (mul_pos hp (sq_pos_of_pos hl))).mpr
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hp).mpr
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (sq_pos_of_pos hl)).mpr
  have hsum' := hsum.trans (mul_le_mul_of_nonneg_left hle' (by positivity : 0≤(d:ℝ)))
  nlinarith [mul_le_mul_of_nonneg_right hsum' (mul_nonneg hp.le (sq_nonneg (L:ℝ)))]

end DivisorWindow

#print axioms DivisorWindow.chi_normSq
#print axioms DivisorWindow.chi_star
#print axioms DivisorWindow.chi_sum
#print axioms DivisorWindow.expand_freq
#print axioms DivisorWindow.freq_expand
#print axioms DivisorWindow.parseval_expand
#print axioms DivisorWindow.parseval
#print axioms DivisorWindow.center_expand
#print axioms DivisorWindow.chi_add
#print axioms DivisorWindow.win_expand
#print axioms DivisorWindow.win_center
#print axioms DivisorWindow.variance_freq
#print axioms DivisorWindow.variance_window
#print axioms DivisorWindow.gcd_unit_mul
#print axioms DivisorWindow.gcd_mul_divisor
#print axioms DivisorWindow.gcd_orbit
#print axioms DivisorWindow.freq_unit
#print axioms DivisorWindow.freq_gcd_even
#print axioms DivisorWindow.centeredFreq_unit
#print axioms DivisorWindow.gcd_cast_divisor
#print axioms DivisorWindow.class_nonempty
#print axioms DivisorWindow.class_zero_iff
#print axioms DivisorWindow.centeredFreq_class
#print axioms DivisorWindow.variance_classes
#print axioms DivisorWindow.variance_window_classes
#print axioms DivisorWindow.expand_unit
#print axioms DivisorWindow.expand_gcd_even
#print axioms DivisorWindow.pure_gcd_even
#print axioms DivisorWindow.pure_center
#print axioms DivisorWindow.pure_variance
#print axioms DivisorWindow.pure_window
#print axioms DivisorWindow.pure_ratio
#print axioms DivisorWindow.orbit_bound
#print axioms DivisorWindow.exact_operator_bound
#print axioms DivisorWindow.liftPrimitive_val
#print axioms DivisorWindow.liftPrimitive_injective
#print axioms DivisorWindow.class_eq_image
#print axioms DivisorWindow.class_card_totient
#print axioms DivisorWindow.chi_nat
#print axioms DivisorWindow.chi_lift
#print axioms DivisorWindow.kernel_lift
#print axioms DivisorWindow.orbitEnergy_primitive
#print axioms DivisorWindow.kernel_raw
#print axioms DivisorWindow.raw_parseval
#print axioms DivisorWindow.unit_sum_le_all
#print axioms DivisorWindow.primitive_middle_bound
#print axioms DivisorWindow.rawKernel_add
#print axioms DivisorWindow.rawKernel_full
#print axioms DivisorWindow.rawKernel_period_mul
#print axioms DivisorWindow.rawKernel_remainder
#print axioms DivisorWindow.primitive_small_bound
