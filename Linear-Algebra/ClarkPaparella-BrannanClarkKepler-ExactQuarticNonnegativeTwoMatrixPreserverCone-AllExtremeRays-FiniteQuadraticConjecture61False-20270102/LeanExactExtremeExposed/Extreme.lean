import Numerical

noncomputable section

namespace Quartic

def evenLinear (x : ℝ) : Coeff →ₗ[ℝ] ℝ where
  toFun p := evenPart p x
  map_add' p q := by simp [evenPart,Pi.add_apply]; ring
  map_smul' a p := by simp [evenPart,Pi.smul_apply]; ring
def oddLinear (x : ℝ) : Coeff →ₗ[ℝ] ℝ where
  toFun p := oddPart p x
  map_add' p q := by simp [oddPart,Pi.add_apply]; ring
  map_smul' a p := by simp [oddPart,Pi.smul_apply]; ring
def derivLinear (x : ℝ) : Coeff →ₗ[ℝ] ℝ where
  toFun p := derivPart p x
  map_add' p q := by simp [derivPart,Pi.add_apply]; ring
  map_smul' a p := by simp [derivPart,Pi.smul_apply]; ring

theorem scalar_add {p q : Coeff} (hp : ScalarCone p) (hq : ScalarCone q) :
    ScalarCone (p+q) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    change 0 ≤ evenLinear x (p+q)
    rw [map_add]
    exact add_nonneg (hp.1 x hx) (hq.1 x hx)
  · intro x hx
    change 0 ≤ oddLinear x (p+q)
    rw [map_add]
    exact add_nonneg (hp.2.1 x hx) (hq.2.1 x hx)
  · intro x hx
    change 0 ≤ derivLinear x (p+q)
    rw [map_add]
    exact add_nonneg (hp.2.2 x hx) (hq.2.2 x hx)

theorem scalar_smul {p : Coeff} (hp : ScalarCone p) {a : ℝ} (ha : 0 ≤ a) :
    ScalarCone (a • p) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    change 0 ≤ evenLinear x (a • p)
    rw [map_smul]
    exact mul_nonneg ha (hp.1 x hx)
  · intro x hx
    change 0 ≤ oddLinear x (a • p)
    rw [map_smul]
    exact mul_nonneg ha (hp.2.1 x hx)
  · intro x hx
    change 0 ≤ derivLinear x (a • p)
    rw [map_smul]
    exact mul_nonneg ha (hp.2.2 x hx)

def Ray (p q : Coeff) : Prop := ∃ a : ℝ, 0 ≤ a ∧ q=a • p

def Extreme (p : Coeff) : Prop :=
  ScalarCone p ∧ p ≠ 0 ∧ ∀ u v : Coeff, ScalarCone u → ScalarCone v → p=u+v →
    Ray p u ∧ Ray p v

def Exposed (p : Coeff) : Prop :=
  ScalarCone p ∧ p ≠ 0 ∧ ∃ L : Coeff →ₗ[ℝ] ℝ,
    (∀ q, ScalarCone q → 0 ≤ L q) ∧ ∀ q, ScalarCone q → (L q=0 ↔ Ray p q)

theorem exposed_extreme {p : Coeff} (h : Exposed p) : Extreme p := by
  obtain ⟨hp,hn,L,hL,he⟩ := h
  refine ⟨hp,hn,?_⟩
  intro u v hu hv hsum
  have hp0 : L p=0 := (he p hp).mpr ⟨1,by norm_num,by simp⟩
  have huv : L u+L v=0 := by rw [← map_add,← hsum,hp0]
  exact ⟨(he u hu).mp (by linarith [hL u hu,hL v hv]),
    (he v hv).mp (by linarith [hL u hu,hL v hv])⟩

theorem even_zero_eq (p : Coeff) (hp : ScalarCone p) (t : ℝ) (ht : 0 < t)
    (hzero : evenPart p t=0) :
    p 2=2*p 4*t^2 ∧ p 0=p 4*t^4 := by
  obtain ⟨h0,h1,h3,h4⟩ := scalar_signs p hp
  by_cases hb : 0 < p 2
  · obtain ⟨hd,ha⟩ := (even_iff p hb).mp hp.1
    have hsq : evenPart p t = p 0-p 2^2/(4*p 4)+p 4*(t^2-p 2/(2*p 4))^2 := by
      unfold evenPart
      field_simp
      ring
    rw [hsq] at hzero
    have hz : p 4*(t^2-p 2/(2*p 4))^2=0 := by
      have hp := mul_nonneg hd.le (sq_nonneg (t^2-p 2/(2*p 4)))
      linarith
    have he : t^2=p 2/(2*p 4) := by
      have hh := (mul_eq_zero.mp hz).resolve_left hd.ne'
      have hhh := eq_zero_of_pow_eq_zero hh
      linarith
    have hb' : p 2=2*p 4*t^2 := by
      have hh := (eq_div_iff (by positivity : 2*p 4 ≠ 0)).mp he
      linarith
    refine ⟨hb',?_⟩
    have hzero' := hp.1 t ht.le
    have heq : p 0=p 2^2/(4*p 4) := by linarith
    rw [heq,hb']
    field_simp
    ring
  · have hb0 := le_of_not_gt hb
    unfold evenPart at hzero
    have hnb : 0 ≤ -p 2*t^2 := mul_nonneg (neg_nonneg.mpr hb0) (sq_nonneg _)
    have hd : 0 ≤ p 4*t^4 := mul_nonneg h4 (pow_nonneg ht.le 4)
    have hbd : p 2=0 := by
      by_contra hn
      have hbn : p 2<0 := lt_of_le_of_ne hb0 hn
      have hh : 0 < -p 2*t^2 := mul_pos (by linarith) (by positivity)
      linarith
    have hdd : p 4=0 := by
      by_contra hn
      have hh : 0 < p 4*t^4 := mul_pos (lt_of_le_of_ne h4 (Ne.symm hn)) (by positivity)
      linarith
    rw [hbd,hdd]
    simp at hzero ⊢
    linarith

theorem deriv_zero_eq (p : Coeff) (hp : ScalarCone p) (r : ℝ) (hr : 0 < r)
    (hzero : derivPart p r=0) :
    p 2=3*p 3*r+6*p 4*r^2 ∧ p 1=3*p 3*r^2+8*p 4*r^3 := by
  obtain ⟨h0,h1,h3,h4⟩ := scalar_signs p hp
  by_cases hb : 0 < p 2
  · obtain ⟨hd,_⟩ := (even_iff p hb).mp hp.1
    obtain ⟨hs,he⟩ := critical_spec p hb h3 hd
    have hc := (deriv_iff p (critical p) hs h3 hd.le he).mp hp.2.2
    rw [deriv_factor p (critical p) r he] at hzero
    have hh : 0 < 4*p 4*r+8*p 4*critical p+3*p 3 := by positivity
    have hz : (r-critical p)^2*(4*p 4*r+8*p 4*critical p+3*p 3)=0 := by
      have hnon := mul_nonneg (sq_nonneg (r-critical p)) hh.le
      linarith
    have hrr : r=critical p := by
      have heq := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hz).resolve_right hh.ne')
      linarith
    rw [hrr]
    exact ⟨he,by linarith⟩
  · have hb0 := le_of_not_gt hb
    unfold derivPart at hzero
    have hnb : 0 ≤ -2*p 2*r := by nlinarith [mul_nonneg (neg_nonneg.mpr hb0) hr.le]
    have hnc : 0 ≤ 3*p 3*r^2 := by positivity
    have hnd : 0 ≤ 4*p 4*r^3 := by positivity
    have hb' : p 2=0 := by
      by_contra hn
      have hbn : p 2<0 := lt_of_le_of_ne hb0 hn
      have hh : 0 < -p 2*r := mul_pos (by linarith) hr
      linarith
    have hc' : p 3=0 := by
      by_contra hn
      have hh : 0 < 3*p 3*r^2 := by positivity
      linarith
    have hd' : p 4=0 := by
      by_contra hn
      have hh : 0 < 4*p 4*r^3 := by positivity
      linarith
    rw [hb',hc',hd']
    simp at hzero ⊢
    linarith

def Tight (p : Coeff) : Prop :=
  ∃ r : ℝ, 0 < r ∧ 0 ≤ p 3 ∧ 0 < p 4 ∧ p 2=3*p 3*r+6*p 4*r^2 ∧
    p 0=p 2^2/(4*p 4) ∧ p 1=3*p 3*r^2+8*p 4*r^3

theorem tight_mem (p : Coeff) (h : Tight p) : ScalarCone p := by
  obtain ⟨r,hr,hc,hd,hb,h0,h1⟩ := h
  have hb0 : 0 < p 2 := by rw [hb]; positivity
  refine ⟨(even_iff p hb0).mpr ⟨hd,h0.ge⟩,?_,(deriv_iff p r hr hc hd.le hb).mpr h1.ge⟩
  intro x hx
  unfold oddPart
  rw [h1]
  positivity

theorem tight_nonzero (p : Coeff) (h : Tight p) : p ≠ 0 := by
  obtain ⟨r,hr,hc,hd,rest⟩ := h
  intro he
  have hh := congrFun he 4
  change p 4=0 at hh
  linarith

theorem same_zeros_ray (p q : Coeff) (hp : ScalarCone p) (hq : ScalarCone q)
    (hd : 0 < p 4) (t r : ℝ) (ht : 0 < t) (hr : 0 < r)
    (hpe : evenPart p t=0) (hpd : derivPart p r=0)
    (hqe : evenPart q t=0) (hqd : derivPart q r=0) : Ray p q := by
  obtain ⟨hpB,hp0⟩ := even_zero_eq p hp t ht hpe
  obtain ⟨hqB,hq0⟩ := even_zero_eq q hq t ht hqe
  obtain ⟨hpB',hp1⟩ := deriv_zero_eq p hp r hr hpd
  obtain ⟨hqB',hq1⟩ := deriv_zero_eq q hq r hr hqd
  let k := q 4/p 4
  have hk : 0 ≤ k := div_nonneg (scalar_signs q hq).2.2.2 hd.le
  have hk4 : q 4=k*p 4 := by dsimp [k]; field_simp
  have hk2 : q 2=k*p 2 := by rw [hqB,hpB,hk4]; ring
  have hk0 : q 0=k*p 0 := by rw [hq0,hp0,hk4]; ring
  have hk3 : q 3=k*p 3 := by
    have he : (q 3-k*p 3)*(3*r)=0 := by
      rw [hk2,hk4] at hqB'
      nlinarith [congrArg (fun (z : ℝ) => k*z) hpB']
    exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right (by positivity))
  have hk1 : q 1=k*p 1 := by rw [hq1,hp1,hk4,hk3]; ring
  refine ⟨k,hk,?_⟩
  funext i
  fin_cases i
  · exact hk0
  · exact hk1
  · exact hk2
  · exact hk3
  · exact hk4

theorem tight_exposed (p : Coeff) (h : Tight p) : Exposed p := by
  have hp := tight_mem p h
  have hn := tight_nonzero p h
  obtain ⟨r,hr,hc,hd,hb,h0,h1⟩ := h
  have hb0 : 0 < p 2 := by rw [hb]; positivity
  let t := Real.sqrt (p 2/(2*p 4))
  have ht : 0 < t := Real.sqrt_pos.2 (by positivity)
  have hsq : t^2=p 2/(2*p 4) := Real.sq_sqrt (by positivity)
  have hpe : evenPart p t=0 := by
    unfold evenPart
    rw [show t^4=(t^2)^2 by ring,hsq,h0]
    field_simp
    ring
  have hpd : derivPart p r=0 := by unfold derivPart; rw [hb,h1]; ring
  let L := evenLinear t + derivLinear r
  have hLp : L p=0 := by change evenPart p t+derivPart p r=0; rw [hpe,hpd]; norm_num
  refine ⟨hp,hn,L,?_,?_⟩
  · intro q hq
    exact add_nonneg (hq.1 t ht.le) (hq.2.2 r hr.le)
  · intro q hq
    constructor
    · intro hz
      change evenPart q t+derivPart q r=0 at hz
      have hqe : evenPart q t=0 := by linarith [hq.1 t ht.le,hq.2.2 r hr.le]
      have hqd : derivPart q r=0 := by linarith [hq.1 t ht.le,hq.2.2 r hr.le]
      exact same_zeros_ray p q hp hq hd t r ht hr hpe hpd hqe hqd
    · rintro ⟨a,ha,rfl⟩
      rw [map_smul,hLp]
      simp

end Quartic
#print axioms Quartic.scalar_add
#print axioms Quartic.scalar_smul
#print axioms Quartic.exposed_extreme
#print axioms Quartic.even_zero_eq
#print axioms Quartic.deriv_zero_eq
#print axioms Quartic.tight_mem
#print axioms Quartic.tight_nonzero
#print axioms Quartic.same_zeros_ray
#print axioms Quartic.tight_exposed

namespace Quartic

def ordinaryCoeff (p : Coeff) (i : Fin 5) := if i=2 then -p i else p i
def OrdinaryNonneg (p : Coeff) := ∀ i, 0 ≤ ordinaryCoeff p i
def mono (i : Fin 5) : Coeff := fun j => if j=i then if i=2 then -1 else 1 else 0

theorem ordinary_add (p q : Coeff) (i : Fin 5) :
    ordinaryCoeff (p+q) i=ordinaryCoeff p i+ordinaryCoeff q i := by
  by_cases hi : i=2 <;> simp [ordinaryCoeff,hi,Pi.add_apply]
  ring
theorem ordinary_sub (p q : Coeff) (i : Fin 5) :
    ordinaryCoeff (p-q) i=ordinaryCoeff p i-ordinaryCoeff q i := by
  by_cases hi : i=2 <;> simp [ordinaryCoeff,hi,Pi.sub_apply]
  ring
theorem ordinary_smul (a : ℝ) (p : Coeff) (i : Fin 5) :
    ordinaryCoeff (a • p) i=a*ordinaryCoeff p i := by
  by_cases hi : i=2 <;> simp [ordinaryCoeff,hi,Pi.smul_apply]
theorem ordinary_mono (i j : Fin 5) :
    ordinaryCoeff (mono i) j = if j=i then 1 else 0 := by
  by_cases h : j=i
  · subst j; by_cases hi : i=2 <;> simp [ordinaryCoeff,mono,hi]
  · by_cases hj : j=2
    · subst j; simp [ordinaryCoeff,mono,h]
    · simp [ordinaryCoeff,mono,h,hj]
theorem ordinaryCoeff_injective (p q : Coeff) (h : ∀ i, ordinaryCoeff p i=ordinaryCoeff q i) :
    p=q := by
  funext i
  by_cases hi : i=2 <;> simpa [ordinaryCoeff,hi] using h i

theorem ordinary_nonneg_iff (p : Coeff) : OrdinaryNonneg p ↔ Signs p ∧ p 2 ≤ 0 := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    have h2 := h 2
    have h3 := h 3
    have h4 := h 4
    norm_num [ordinaryCoeff] at *
    exact ⟨⟨h0,h1,h3,h4⟩,h2⟩
  · rintro ⟨⟨h0,h1,h3,h4⟩,h2⟩ i
    fin_cases i
    · exact h0
    · exact h1
    · exact neg_nonneg.mpr h2
    · exact h3
    · exact h4

theorem mono_mem (i : Fin 5) : ScalarCone (mono i) := by
  have hh : OrdinaryNonneg (mono i) := by intro j; rw [ordinary_mono]; split <;> norm_num
  exact scalar_nonnegative _ ((ordinary_nonneg_iff _).mp hh).1 ((ordinary_nonneg_iff _).mp hh).2

theorem mono_nonzero (i : Fin 5) : mono i ≠ 0 := by
  intro h
  have hh := ordinary_mono i i
  rw [h] at hh
  simp [ordinaryCoeff] at hh

theorem positive_center_forces (p : Coeff) (hp : ScalarCone p) (hb : 0 < p 2) :
    0 < p 0 ∧ 0 < p 1 ∧ 0 < p 4 := by
  obtain ⟨hs,hn⟩ := (scalar_numeric p).mp hp
  rcases hn with h | ⟨_,hd,h0,h1⟩
  · linarith
  obtain ⟨hr,he⟩ := critical_spec p hb hs.2.2.1 hd
  refine ⟨lt_of_lt_of_le (by positivity) h0,lt_of_lt_of_le ?_ h1,hd⟩
  have hc := hs.2.2.1
  positivity

theorem mono_scaled_extreme (i : Fin 5) (a : ℝ) (ha : 0 < a) :
    Extreme (a • mono i) := by
  refine ⟨scalar_smul (mono_mem i) ha.le,?_,?_⟩
  · intro hh
    have h := congrArg (fun p => ordinaryCoeff p i) hh
    change ordinaryCoeff (a • mono i) i = ordinaryCoeff 0 i at h
    rw [ordinary_smul,ordinary_mono,if_pos rfl,mul_one] at h
    simp [ordinaryCoeff] at h
    linarith
  · intro u v hu hv he
    have su := scalar_signs u hu
    have sv := scalar_signs v hv
    have hmiss (j : Fin 5) (hj : j≠i) (hc : j=0 ∨ j=1 ∨ j=3 ∨ j=4) :
        u j=0 ∧ v j=0 := by
      have hh := congrFun he j
      have huv : 0 ≤ u j ∧ 0 ≤ v j := by
        rcases hc with rfl|rfl|rfl|rfl
        · exact ⟨su.1,sv.1⟩
        · exact ⟨su.2.1,sv.2.1⟩
        · exact ⟨su.2.2.1,sv.2.2.1⟩
        · exact ⟨su.2.2.2,sv.2.2.2⟩
      simp [mono,hj,Pi.smul_apply,Pi.add_apply] at hh
      constructor <;> linarith [huv.1,huv.2]
    have hbu : u 2 ≤ 0 := by
      by_contra! hb
      have hh := positive_center_forces u hu hb
      by_cases hi : i=0
      · have hm := hmiss 1 (by rw [hi]; decide) (by simp)
        linarith [hh.2.1,hm.1]
      · have hm := hmiss 0 (Ne.symm hi) (by simp)
        linarith [hh.1,hm.1]
    have hbv : v 2 ≤ 0 := by
      by_contra! hb
      have hh := positive_center_forces v hv hb
      by_cases hi : i=0
      · have hm := hmiss 1 (by rw [hi]; decide) (by simp)
        linarith [hh.2.1,hm.2]
      · have hm := hmiss 0 (Ne.symm hi) (by simp)
        linarith [hh.1,hm.2]
    have onu := (ordinary_nonneg_iff u).mpr ⟨su,hbu⟩
    have onv := (ordinary_nonneg_iff v).mpr ⟨sv,hbv⟩
    have hm (j : Fin 5) (hj : j≠i) : ordinaryCoeff u j=0 ∧ ordinaryCoeff v j=0 := by
      have hh := congrArg (fun p => ordinaryCoeff p j) he
      change ordinaryCoeff (a • mono i) j = ordinaryCoeff (u+v) j at hh
      rw [ordinary_smul,ordinary_mono,if_neg hj,mul_zero,ordinary_add] at hh
      exact ⟨by linarith [onu j,onv j],by linarith [onu j,onv j]⟩
    constructor
    · refine ⟨ordinaryCoeff u i/a,div_nonneg (onu i) ha.le,?_⟩
      apply ordinaryCoeff_injective
      intro j
      rw [ordinary_smul,ordinary_smul,ordinary_mono]
      by_cases hj : j=i
      · subst j; simp; field_simp
      · rw [(hm j hj).1,if_neg hj,mul_zero,mul_zero]
    · refine ⟨ordinaryCoeff v i/a,div_nonneg (onv i) ha.le,?_⟩
      apply ordinaryCoeff_injective
      intro j
      rw [ordinary_smul,ordinary_smul,ordinary_mono]
      by_cases hj : j=i
      · subst j; simp; field_simp
      · rw [(hm j hj).2,if_neg hj,mul_zero,mul_zero]

theorem ordinary_extreme_mono (p : Coeff) (h : Extreme p) (hn : OrdinaryNonneg p) :
    ∃ i : Fin 5, ∃ a : ℝ, 0 < a ∧ p=a • mono i := by
  have hex : ∃ i, 0 < ordinaryCoeff p i := by
    by_contra! hh
    apply h.2.1
    apply ordinaryCoeff_injective
    intro i
    have hz : ordinaryCoeff p i=0 := le_antisymm (hh i) (hn i)
    rw [hz]
    simp [ordinaryCoeff]
  obtain ⟨i,hi⟩ := hex
  let a := ordinaryCoeff p i
  let u := a • mono i
  let v := p-u
  have hu : ScalarCone u := scalar_smul (mono_mem i) hi.le
  have hvn : OrdinaryNonneg v := by
    intro j
    change 0 ≤ ordinaryCoeff (p-u) j
    rw [ordinary_sub]
    change 0 ≤ ordinaryCoeff p j-ordinaryCoeff (a • mono i) j
    rw [ordinary_smul,ordinary_mono]
    by_cases hj : j=i
    · subst j; simp [a]
    · simp [hj,hn j]
  have hv : ScalarCone v := scalar_nonnegative v ((ordinary_nonneg_iff v).mp hvn).1 ((ordinary_nonneg_iff v).mp hvn).2
  have he : p=u+v := by dsimp [v]; abel
  obtain ⟨k,hk,hku⟩ := (h.2.2 u v hu hv he).1
  have hk0 : 0 < k := by
    have hh := congrArg (fun p => ordinaryCoeff p i) hku
    change ordinaryCoeff (a • mono i) i = ordinaryCoeff (k • p) i at hh
    rw [ordinary_smul,ordinary_mono,if_pos rfl,mul_one,ordinary_smul] at hh
    by_contra! hkbad
    have hkz : k=0 := le_antisymm hkbad hk
    rw [hkz,zero_mul] at hh
    linarith
  refine ⟨i,a/k,div_pos hi hk0,?_⟩
  apply ordinaryCoeff_injective
  intro j
  have hh := congrArg (fun p => ordinaryCoeff p j) hku
  change ordinaryCoeff (a • mono i) j=ordinaryCoeff (k • p) j at hh
  rw [ordinary_smul,ordinary_smul] at hh
  rw [ordinary_smul]
  field_simp
  nlinarith

theorem extreme_positive_tight (p : Coeff) (h : Extreme p) (hb : 0 < p 2) : Tight p := by
  obtain ⟨hs,hn⟩ := (scalar_numeric p).mp h.1
  rcases hn with hbad|⟨_,hd,h0,h1⟩
  · linarith
  obtain ⟨hr,he⟩ := critical_spec p hb hs.2.2.1 hd
  have h0eq : p 0=p 2^2/(4*p 4) := by
    by_contra hn
    have ha : 0 < p 0-p 2^2/(4*p 4) := by linarith [lt_of_le_of_ne h0 (Ne.symm hn)]
    let a := p 0-p 2^2/(4*p 4)
    let u := a • mono 0
    let v := p-u
    have hu : ScalarCone u := scalar_smul (mono_mem 0) ha.le
    have hv : ScalarCone v := by
      apply (scalar_numeric v).mpr
      have hv0 : v 0=p 0-a := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv1 : v 1=p 1 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv2 : v 2=p 2 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv3 : v 3=p 3 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv4 : v 4=p 4 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hc : critical v=critical p := by unfold critical; rw [hv2,hv3,hv4]
      refine ⟨⟨?_,?_,?_,?_⟩,Or.inr ?_⟩
      · rw [hv0]; dsimp [a]; have hh := div_nonneg (sq_nonneg (p 2)) (by positivity : 0 ≤ 4*p 4); linarith
      · rw [hv1]; exact hs.2.1
      · rw [hv3]; exact hs.2.2.1
      · rw [hv4]; exact hd.le
      · rw [hv0,hv1,hv2,hv3,hv4,hc]
        exact ⟨hb,hd,by dsimp [a]; linarith,h1⟩
    have hsum : p=u+v := by dsimp [v]; abel
    obtain ⟨k,hk,hku⟩ := (h.2.2 u v hu hv hsum).1
    have h2 := congrFun hku 2
    simp [u,mono,Pi.smul_apply] at h2
    have hk0 := h2.resolve_right hb.ne'
    have hh := congrFun hku 0
    simp [u,mono,Pi.smul_apply,hk0] at hh
    linarith
  have h1eq : p 1=3*p 3*(critical p)^2+8*p 4*(critical p)^3 := by
    by_contra hn
    have ha : 0 < p 1-(3*p 3*(critical p)^2+8*p 4*(critical p)^3) := by linarith [lt_of_le_of_ne h1 (Ne.symm hn)]
    let a := p 1-(3*p 3*(critical p)^2+8*p 4*(critical p)^3)
    let u := a • mono 1
    let v := p-u
    have hu : ScalarCone u := scalar_smul (mono_mem 1) ha.le
    have hv : ScalarCone v := by
      apply (scalar_numeric v).mpr
      have hv0 : v 0=p 0 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv1 : v 1=p 1-a := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv2 : v 2=p 2 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv3 : v 3=p 3 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hv4 : v 4=p 4 := by simp [v,u,mono,Pi.sub_apply,Pi.smul_apply]
      have hc : critical v=critical p := by unfold critical; rw [hv2,hv3,hv4]
      refine ⟨⟨?_,?_,?_,?_⟩,Or.inr ?_⟩
      · rw [hv0]; exact hs.1
      · rw [hv1]
        dsimp [a]
        have hc := hs.2.2.1
        have hh : 0 ≤ 3*p 3*(critical p)^2+8*p 4*(critical p)^3 := by positivity
        linarith
      · rw [hv3]; exact hs.2.2.1
      · rw [hv4]; exact hd.le
      · rw [hv0,hv1,hv2,hv3,hv4,hc]
        exact ⟨hb,hd,h0,by dsimp [a]; linarith⟩
    have hsum : p=u+v := by dsimp [v]; abel
    obtain ⟨k,hk,hku⟩ := (h.2.2 u v hu hv hsum).1
    have h2 := congrFun hku 2
    simp [u,mono,Pi.smul_apply] at h2
    have hk0 := h2.resolve_right hb.ne'
    have hh := congrFun hku 1
    simp [u,mono,Pi.smul_apply,hk0] at hh
    linarith
  exact ⟨critical p,hr,hs.2.2.1,hd,he,h0eq,h1eq⟩

theorem extreme_iff (p : Coeff) :
    Extreme p ↔ (∃ i : Fin 5, ∃ a : ℝ, 0 < a ∧ p=a • mono i) ∨ Tight p := by
  constructor
  · intro h
    by_cases hb : 0 < p 2
    · exact Or.inr (extreme_positive_tight p h hb)
    · exact Or.inl (ordinary_extreme_mono p h ((ordinary_nonneg_iff p).mpr ⟨scalar_signs p h.1,le_of_not_gt hb⟩))
  · rintro (⟨i,a,ha,rfl⟩|ht)
    · exact mono_scaled_extreme i a ha
    · exact exposed_extreme (tight_exposed p ht)

end Quartic
#print axioms Quartic.ordinary_add
#print axioms Quartic.ordinary_sub
#print axioms Quartic.ordinary_smul
#print axioms Quartic.ordinary_mono
#print axioms Quartic.ordinaryCoeff_injective
#print axioms Quartic.ordinary_nonneg_iff
#print axioms Quartic.mono_mem
#print axioms Quartic.mono_nonzero
#print axioms Quartic.positive_center_forces
#print axioms Quartic.mono_scaled_extreme
#print axioms Quartic.ordinary_extreme_mono
#print axioms Quartic.extreme_positive_tight
#print axioms Quartic.extreme_iff

namespace Quartic

theorem exposed_from_test (p : Coeff) (hp : ScalarCone p) (hn : p ≠ 0)
    (L : Coeff →ₗ[ℝ] ℝ) (hL : ∀ q, ScalarCone q → 0 ≤ L q)
    (hp0 : L p=0) (hker : ∀ q, ScalarCone q → L q=0 → Ray p q) : Exposed p := by
  refine ⟨hp,hn,L,hL,fun q hq => ⟨hker q hq,?_⟩⟩
  rintro ⟨a,ha,rfl⟩
  rw [map_smul,hp0]
  simp

theorem ray_mono_support (q : Coeff) (i : Fin 5)
    (hi : 0 ≤ ordinaryCoeff q i) (h : ∀ j, j≠i → q j=0) : Ray (mono i) q := by
  refine ⟨ordinaryCoeff q i,hi,?_⟩
  apply ordinaryCoeff_injective
  intro j
  rw [ordinary_smul,ordinary_mono]
  by_cases hj : j=i
  · subst j; simp
  · rw [if_neg hj]
    simp [ordinaryCoeff,h j hj]

def coordLinear (i : Fin 5) : Coeff →ₗ[ℝ] ℝ := LinearMap.proj i

def expose0 : Coeff →ₗ[ℝ] ℝ := coordLinear 1+coordLinear 3+coordLinear 4+derivLinear 1
def expose1 : Coeff →ₗ[ℝ] ℝ := coordLinear 0+coordLinear 3+coordLinear 4+evenLinear 1
def expose2 : Coeff →ₗ[ℝ] ℝ := coordLinear 0+coordLinear 1+coordLinear 3+coordLinear 4
def expose3 : Coeff →ₗ[ℝ] ℝ := coordLinear 0+coordLinear 1+coordLinear 4+evenLinear 1

theorem mono0_exposed : Exposed (mono 0) := by
  apply exposed_from_test _ (mono_mem 0) (mono_nonzero 0) expose0
  · intro q hq
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change 0 ≤ q 1+q 3+q 4+derivPart q 1
    linarith [hq.2.2 1 (by norm_num)]
  · change mono 0 1+mono 0 3+mono 0 4+derivPart (mono 0) 1=0
    norm_num [mono,derivPart,Fin.ext_iff]
  · intro q hq hz
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change q 1+q 3+q 4+derivPart q 1=0 at hz
    have hh := hq.2.2 1 (by norm_num)
    have hz1 : q 1=0 := by linarith
    have hz3 : q 3=0 := by linarith
    have hz4 : q 4=0 := by linarith
    have hD : derivPart q 1=0 := by linarith
    unfold derivPart at hD
    have hz2 : q 2=0 := by rw [hz1,hz3,hz4] at hD; linarith
    apply ray_mono_support q 0 h0
    intro j hj
    fin_cases j
    · contradiction
    · exact hz1
    · exact hz2
    · exact hz3
    · exact hz4

theorem mono1_exposed : Exposed (mono 1) := by
  apply exposed_from_test _ (mono_mem 1) (mono_nonzero 1) expose1
  · intro q hq
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change 0 ≤ q 0+q 3+q 4+evenPart q 1
    linarith [hq.1 1 (by norm_num)]
  · change mono 1 0+mono 1 3+mono 1 4+evenPart (mono 1) 1=0
    norm_num [mono,evenPart,Fin.ext_iff]
  · intro q hq hz
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change q 0+q 3+q 4+evenPart q 1=0 at hz
    have hh := hq.1 1 (by norm_num)
    have hz0 : q 0=0 := by linarith
    have hz3 : q 3=0 := by linarith
    have hz4 : q 4=0 := by linarith
    have hE : evenPart q 1=0 := by linarith
    unfold evenPart at hE
    have hz2 : q 2=0 := by rw [hz0,hz4] at hE; linarith
    apply ray_mono_support q 1 h1
    intro j hj
    fin_cases j
    · exact hz0
    · contradiction
    · exact hz2
    · exact hz3
    · exact hz4

theorem mono2_exposed : Exposed (mono 2) := by
  apply exposed_from_test _ (mono_mem 2) (mono_nonzero 2) expose2
  · intro q hq
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change 0 ≤ q 0+q 1+q 3+q 4
    linarith
  · change mono 2 0+mono 2 1+mono 2 3+mono 2 4=0
    norm_num [mono,Fin.ext_iff]
  · intro q hq hz
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change q 0+q 1+q 3+q 4=0 at hz
    have hz0 : q 0=0 := by linarith
    have hz1 : q 1=0 := by linarith
    have hz3 : q 3=0 := by linarith
    have hz4 : q 4=0 := by linarith
    have hn : q 2≤0 := by
      by_contra! hb
      linarith [(positive_center_forces q hq hb).1]
    apply ray_mono_support q 2 (neg_nonneg.mpr hn)
    intro j hj
    fin_cases j
    · exact hz0
    · exact hz1
    · contradiction
    · exact hz3
    · exact hz4

theorem mono3_exposed : Exposed (mono 3) := by
  apply exposed_from_test _ (mono_mem 3) (mono_nonzero 3) expose3
  · intro q hq
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change 0 ≤ q 0+q 1+q 4+evenPart q 1
    linarith [hq.1 1 (by norm_num)]
  · change mono 3 0+mono 3 1+mono 3 4+evenPart (mono 3) 1=0
    norm_num [mono,evenPart,Fin.ext_iff]
  · intro q hq hz
    obtain ⟨h0,h1,h3,h4⟩ := scalar_signs q hq
    change q 0+q 1+q 4+evenPart q 1=0 at hz
    have hh := hq.1 1 (by norm_num)
    have hz0 : q 0=0 := by linarith
    have hz1 : q 1=0 := by linarith
    have hz4 : q 4=0 := by linarith
    have hE : evenPart q 1=0 := by linarith
    unfold evenPart at hE
    have hz2 : q 2=0 := by rw [hz0,hz4] at hE; linarith
    apply ray_mono_support q 3 h3
    intro j hj
    fin_cases j
    · exact hz0
    · exact hz1
    · exact hz2
    · contradiction
    · exact hz4

theorem mono_exposed_except4 (i : Fin 5) (hi : i≠4) : Exposed (mono i) := by
  fin_cases i
  · exact mono0_exposed
  · exact mono1_exposed
  · exact mono2_exposed
  · exact mono3_exposed
  · contradiction

theorem ray_pos_smul (p q : Coeff) (a : ℝ) (ha : 0 < a) : Ray (a • p) q ↔ Ray p q := by
  constructor
  · rintro ⟨k,hk,rfl⟩
    exact ⟨k*a,mul_nonneg hk ha.le,by rw [smul_smul]⟩
  · rintro ⟨k,hk,rfl⟩
    refine ⟨k/a,div_nonneg hk ha.le,?_⟩
    rw [smul_smul]
    congr 1
    field_simp

theorem exposed_pos_smul_iff (p : Coeff) (a : ℝ) (ha : 0 < a) :
    Exposed (a • p) ↔ Exposed p := by
  constructor
  · rintro ⟨hp,hn,L,hL,he⟩
    have hpp := scalar_smul hp (inv_nonneg.mpr ha.le)
    rw [smul_smul,inv_mul_cancel₀ ha.ne',one_smul] at hpp
    refine ⟨hpp,?_,L,hL,fun q hq => (he q hq).trans (ray_pos_smul p q a ha)⟩
    intro hh
    exact hn (by rw [hh,smul_zero])
  · rintro ⟨hp,hn,L,hL,he⟩
    refine ⟨scalar_smul hp ha.le,?_,L,hL,fun q hq => (he q hq).trans (ray_pos_smul p q a ha).symm⟩
    intro hh
    apply hn
    have h := congrArg (fun p : Coeff => a⁻¹ • p) hh
    change a⁻¹ • (a • p)=a⁻¹ • (0:Coeff) at h
    rw [smul_smul,inv_mul_cancel₀ ha.ne',one_smul,smul_zero] at h
    exact h

end Quartic
#print axioms Quartic.exposed_from_test
#print axioms Quartic.ray_mono_support
#print axioms Quartic.mono0_exposed
#print axioms Quartic.mono1_exposed
#print axioms Quartic.mono2_exposed
#print axioms Quartic.mono3_exposed
#print axioms Quartic.mono_exposed_except4
#print axioms Quartic.ray_pos_smul
#print axioms Quartic.exposed_pos_smul_iff

namespace Quartic

def nearQuartic (r : ℝ) : Coeff :=
  ((3/2 : ℝ)*r^2) • mono 0 + ((4/3 : ℝ)*r) • mono 1 - mono 2 +
    (1/(6*r^2)) • mono 4

theorem nearQuartic_tight (r : ℝ) (hr : 0 < r) : Tight (nearQuartic r) := by
  refine ⟨r,hr,?_,?_,?_,?_,?_⟩
  · norm_num [nearQuartic,mono,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Fin.ext_iff]
  · norm_num [nearQuartic,mono,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Fin.ext_iff]
    positivity
  · norm_num [nearQuartic,mono,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Fin.ext_iff]
    field_simp
  · norm_num [nearQuartic,mono,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Fin.ext_iff]
    field_simp
    ring
  · norm_num [nearQuartic,mono,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Fin.ext_iff]
    field_simp
    ring

theorem mono4_not_exposed : ¬ Exposed (mono 4) := by
  rintro ⟨hp,hn,L,hL,hker⟩
  have h4 : L (mono 4)=0 := (hker _ (mono_mem 4)).mpr ⟨1,by norm_num,by simp⟩
  have h2 : 0 < L (mono 2) := by
    have hn := hL _ (mono_mem 2)
    by_contra! h
    have hz : L (mono 2)=0 := le_antisymm h hn
    obtain ⟨k,hk,he⟩ := (hker _ (mono_mem 2)).mp hz
    have hh := congrFun he 2
    norm_num [mono,Pi.smul_apply,Fin.ext_iff] at hh
  let A := L (mono 0)
  let B := L (mono 1)
  let C := L (mono 2)
  have hA : 0 ≤ A := hL _ (mono_mem 0)
  have hB : 0 ≤ B := hL _ (mono_mem 1)
  have hC : 0 < C := h2
  let r := C/(4*(A+B+C+1))
  have hden : 0 < 4*(A+B+C+1) := by positivity
  have hr : 0 < r := div_pos hC hden
  have hr1 : r < 1 := (div_lt_one hden).mpr (by linarith)
  have hmul : r*(4*(A+B+C+1))=C := by dsimp [r]; field_simp
  have hh := hL (nearQuartic r) (tight_mem _ (nearQuartic_tight r hr))
  unfold nearQuartic at hh
  simp only [map_add,map_sub,map_smul,smul_eq_mul,h4,mul_zero,add_zero] at hh
  change 0 ≤ (3/2 : ℝ)*r^2*A+(4/3 : ℝ)*r*B-C at hh
  have hr2 : r^2 ≤ r := by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hr1.le)]
  have hA2 := mul_le_mul_of_nonneg_right hr2 hA
  have hAr := mul_nonneg hr.le hA
  have hBr := mul_nonneg hr.le hB
  have hCr := mul_nonneg hr.le hC.le
  nlinarith

theorem exposed_iff (p : Coeff) :
    Exposed p ↔ (∃ i : Fin 5, i≠4 ∧ ∃ a : ℝ, 0 < a ∧ p=a • mono i) ∨ Tight p := by
  constructor
  · intro h
    rcases (extreme_iff p).mp (exposed_extreme h) with ⟨i,a,ha,he⟩|ht
    · refine Or.inl ⟨i,?_,a,ha,he⟩
      intro hi
      subst i
      rw [he] at h
      exact mono4_not_exposed ((exposed_pos_smul_iff (mono 4) a ha).mp h)
    · exact Or.inr ht
  · rintro (⟨i,hi,a,ha,rfl⟩|ht)
    · exact (exposed_pos_smul_iff (mono i) a ha).mpr (mono_exposed_except4 i hi)
    · exact tight_exposed p ht

-- State the same definitions using the actual ordinary-matrix cone.
def MatrixExtreme (p : Coeff) : Prop :=
  MatrixCone p ∧ p≠0 ∧ ∀ u v, MatrixCone u → MatrixCone v → p=u+v → Ray p u ∧ Ray p v

def MatrixExposed (p : Coeff) : Prop :=
  MatrixCone p ∧ p≠0 ∧ ∃ L : Coeff →ₗ[ℝ] ℝ,
    (∀ q, MatrixCone q → 0 ≤ L q) ∧ ∀ q, MatrixCone q → (L q=0 ↔ Ray p q)

theorem matrix_extreme_iff (p : Coeff) :
    MatrixExtreme p ↔ (∃ i : Fin 5, ∃ a : ℝ, 0 < a ∧ p=a • mono i) ∨ Tight p := by
  simp only [MatrixExtreme,matrix_scalar_iff]
  exact extreme_iff p

theorem matrix_exposed_iff (p : Coeff) :
    MatrixExposed p ↔ (∃ i : Fin 5, i≠4 ∧ ∃ a : ℝ, 0 < a ∧ p=a • mono i) ∨ Tight p := by
  simp only [MatrixExposed,matrix_scalar_iff]
  exact exposed_iff p

end Quartic
#print axioms Quartic.nearQuartic_tight
#print axioms Quartic.mono4_not_exposed
#print axioms Quartic.exposed_iff
#print axioms Quartic.matrix_extreme_iff
#print axioms Quartic.matrix_exposed_iff
