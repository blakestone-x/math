import MaclaurinEntropy

namespace MaclaurinEntropy.Weighted
noncomputable section
open scoped BigOperators

variable {I J : Type*} [Fintype I] [Fintype J]

def mean (b f : I → ℝ) : ℝ := ∑ i,b i*f i
def tilt (b f : I → ℝ) (i : I) : ℝ := b i*f i/mean b f

theorem tilt_prob (b f : I → ℝ) (hb : prob b) (hf : ∀ i,0≤f i)
    (hZ : 0<mean b f) : prob (tilt b f) := by
  constructor
  · intro i; exact div_nonneg (mul_nonneg (hb.1 i) (hf i)) (le_of_lt hZ)
  · unfold tilt mean
    simp only [div_eq_mul_inv]
    rw [←Finset.sum_mul]
    exact mul_inv_cancel₀ (ne_of_gt hZ)

theorem tilt_support (b f : I → ℝ) (hZ : 0<mean b f)
    {i : I} (hi : 0<tilt b f i) (hb : 0≤b i) :
    0<b i ∧ 0<f i := by
  unfold tilt at hi
  have hh := (div_pos_iff.mp hi).elim And.left (fun h=>False.elim ((not_lt_of_ge (le_of_lt hZ)) h.2))
  exact (mul_pos_iff.mp hh).elim id (fun h=>False.elim ((not_lt_of_ge hb) h.1))

theorem mean_positive (b f p : I → ℝ) (hb : prob b) (hp : prob p)
    (hf : ∀ i,0≤f i) (hs : ∀ i,0<p i → 0<b i ∧ 0<f i) : 0<mean b f := by
  have hpos : ∃ i,0<p i := by
    by_contra! h
    have hz : ∀ i,p i=0 := fun i=>le_antisymm (h i) (hp.1 i)
    have hh := hp.2
    simp [hz] at hh
  obtain ⟨i,hi⟩ := hpos
  have hh : b i*f i≤mean b f := Finset.single_le_sum (fun j _=>mul_nonneg (hb.1 j) (hf j)) (Finset.mem_univ i)
  exact lt_of_lt_of_le (mul_pos (hs i hi).1 (hs i hi).2) hh

theorem Gibbs_identity (p b f : I → ℝ) (hp : prob p)
    (hZ : 0<mean b f) (hs : ∀ i,0<p i → 0<b i ∧ 0<f i) :
    elog p f-KL p b=Real.log (mean b f)-KL p (tilt b f) := by
  have he : ∀ i,p i*Real.log (f i)-atom (p i) (b i)=
      p i*Real.log (mean b f)-atom (p i) (tilt b f i) := by
    intro i
    by_cases h : p i=0
    · simp [atom,h]
    · have hh := hs i (lt_of_le_of_ne (hp.1 i) (Ne.symm h))
      unfold atom tilt
      rw [Real.log_div (ne_of_gt (mul_pos hh.1 hh.2)) (ne_of_gt hZ),
        Real.log_mul (ne_of_gt hh.1) (ne_of_gt hh.2)]
      ring
  unfold elog KL
  rw [←Finset.sum_sub_distrib]
  simp_rw [he,Finset.sum_sub_distrib,←Finset.sum_mul,hp.2,one_mul]

theorem Gibbs_upper (p b f : I → ℝ) (hp : prob p) (hb : prob b)
    (hf : ∀ i,0≤f i) (hZ : 0<mean b f)
    (hs : ∀ i,0<p i → 0<b i ∧ 0<f i) :
    elog p f-KL p b≤Real.log (mean b f) := by
  rw [Gibbs_identity p b f hp hZ hs]
  have hl := KL_nonneg p (tilt b f) hp (tilt_prob b f hb hf hZ)
    (fun i hi=>div_pos (mul_pos (hs i hi).1 (hs i hi).2) hZ)
  linarith

theorem Gibbs_eq_iff (p b f : I → ℝ) (hp : prob p) (hb : prob b)
    (hf : ∀ i,0≤f i) (hZ : 0<mean b f)
    (hs : ∀ i,0<p i → 0<b i ∧ 0<f i) :
    elog p f-KL p b=Real.log (mean b f) ↔ p=tilt b f := by
  rw [Gibbs_identity p b f hp hZ hs]
  rw [←KL_zero_iff p (tilt b f) hp (tilt_prob b f hb hf hZ)
    (fun i hi=>div_pos (mul_pos (hs i hi).1 (hs i hi).2) hZ)]
  constructor <;> intro h <;> linarith

theorem Gibbs_attained (b f : I → ℝ) (hb : prob b)
    (hf : ∀ i,0≤f i) (hZ : 0<mean b f) :
    elog (tilt b f) f-KL (tilt b f) b=Real.log (mean b f) :=
  (Gibbs_eq_iff _ b f (tilt_prob b f hb hf hZ) hb hf hZ
    (fun i hi=>tilt_support b f hZ hi (hb.1 i))).mpr rfl

def density (p b : I → ℝ) (i : I) : ℝ := p i/b i

theorem density_mul (p b : I → ℝ) (hp : prob p) (_hb : prob b)
    (hs : ∀ i,0<p i → 0<b i) (i : I) : b i*density p b i=p i := by
  unfold density
  by_cases h : b i=0
  · have hzero : p i=0 := le_antisymm (le_of_not_gt (fun hh=>by have := hs i hh; linarith)) (hp.1 i)
    simp [h,hzero]
  · field_simp

theorem density_mean (p b : I → ℝ) (hp : prob p) (hb : prob b)
    (hs : ∀ i,0<p i → 0<b i) : mean b (density p b)=1 := by
  unfold mean
  simp_rw [density_mul p b hp hb hs,hp.2]

theorem density_tilt (p b : I → ℝ) (hp : prob p) (hb : prob b)
    (hs : ∀ i,0<p i → 0<b i) : tilt b (density p b)=p := by
  funext i
  rw [tilt,density_mean p b hp hb hs,div_one,density_mul p b hp hb hs]

theorem density_elog (p b : I → ℝ) (hp : prob p) (hb : prob b)
    (hs : ∀ i,0<p i → 0<b i) : elog p (density p b)=KL p b := by
  have hf : ∀ i,0≤density p b i := fun i=>div_nonneg (hp.1 i) (hb.1 i)
  have hZ : 0<mean b (density p b) := by rw [density_mean p b hp hb hs]; norm_num
  have h := Gibbs_attained b (density p b) hb hf hZ
  rw [density_tilt p b hp hb hs,density_mean p b hp hb hs,Real.log_one] at h
  linarith

theorem product_elog (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (f : I → ℝ)
    (hf : ∀ i,0<marginal ρ i → 0<f i) :
    elog ρ (product f)=2*elog (marginal ρ) f := by
  have he : ∀ z : I×I, ρ z*Real.log (product f z)=
      ρ z*Real.log (f z.1)+ρ z*Real.log (f z.2) := by
    rintro ⟨i,j⟩
    by_cases h : ρ (i,j)=0
    · simp [h]
    · have hp : 0<ρ (i,j) := lt_of_le_of_ne (hρ.1 _) (Ne.symm h)
      have h1 := hf i (marginal_positive ρ hρ hp)
      have h2 := hf j (marginal_positive ρ hρ (i:=j) (j:=i) (by rwa [←hs i j]))
      simp only [product]
      rw [Real.log_mul (ne_of_gt h1) (ne_of_gt h2)]
      ring
  have h1 : (∑ z : I×I,ρ z*Real.log (f z.1))=elog (marginal ρ) f := by
    unfold elog
    rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro i hi
    change (∑ j,ρ (i,j)*Real.log (f i))=_
    rw [←Finset.sum_mul]
    rfl
  have h2 : (∑ z : I×I,ρ z*Real.log (f z.2))=elog (marginal ρ) f := by
    unfold elog
    rw [Fintype.sum_prod_type,Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    simp_rw [hs]
    rw [←Finset.sum_mul]
    rfl
  unfold elog
  simp_rw [he,Finset.sum_add_distrib]
  change (∑ z : I×I,ρ z*Real.log (f z.1))+(∑ z : I×I,ρ z*Real.log (f z.2))=_
  rw [h1,h2]
  unfold elog
  ring

theorem pair_entropy_contraction (R ρ : I×I → ℝ) (b : I → ℝ)
    (hR : prob R) (hρ : prob ρ) (hb : prob b)
    (hsym : ∀ i j,ρ (i,j)=ρ (j,i))
    (habs : ∀ z,0<ρ z → 0<R z)
    (href : ∀ z,0<R z → 0<b z.1 ∧ 0<b z.2)
    (hpair : ∀ f : I→ℝ, (∀ i,0≤f i) → mean R (product f)≤(mean b f)^2) :
    2*KL (marginal ρ) b≤KL ρ R := by
  let p := marginal ρ
  have hp := marginal_prob ρ hρ
  have hs : ∀ i,0<p i → 0<b i := by
    intro i hi
    by_contra h
    have hz : ∀ j,ρ (i,j)=0 := fun j=>le_antisymm
      (le_of_not_gt (fun h'=>h (href _ (habs _ h')).1)) (hρ.1 _)
    simp [p,marginal,hz] at hi
  let f := density p b
  have hf : ∀ i,0≤f i := fun i=>div_nonneg (hp.1 i) (hb.1 i)
  have hfs : ∀ i,0<p i → 0<f i := fun i hi=>div_pos hi (hs i hi)
  have hprod : ∀ z,0≤product f z := fun z=>mul_nonneg (hf _) (hf _)
  have hsupp : ∀ z,0<ρ z → 0<R z ∧ 0<product f z := by
    rintro ⟨i,j⟩ hz
    exact ⟨habs _ hz,mul_pos (hfs _ (marginal_positive ρ hρ hz))
      (hfs _ (marginal_positive ρ hρ (i:=j) (j:=i) (by rwa [←hsym i j])))⟩
  have hZ := mean_positive R (product f) ρ hR hρ hprod hsupp
  have hG := Gibbs_upper ρ R (product f) hρ hR hprod hZ hsupp
  have hbound := hpair f hf
  rw [density_mean p b hp hb hs] at hbound
  have hlog : Real.log (mean R (product f))≤0 := by
    have hh := Real.log_le_log hZ (by simpa using hbound)
    simpa using hh
  rw [product_elog ρ hρ hsym f hfs,density_elog p b hp hb hs] at hG
  linarith

section Isotropic
variable {n : ℕ}

def dot (z : I → Fin n → ℝ) (i j : I) : ℝ := ∑ a,z i a*z j a

def covariance (z : I → Fin n → ℝ) (b f : I → ℝ) (a c : Fin n) : ℝ :=
  ∑ i,b i*f i*z i a*z i c

def trace (z : I → Fin n → ℝ) (b f : I → ℝ) : ℝ :=
  ∑ a,covariance z b f a a

def energy (z : I → Fin n → ℝ) (b f : I → ℝ) : ℝ :=
  ∑ a,∑ c,covariance z b f a c ^ 2

def unit (z : I → Fin n → ℝ) : Prop := ∀ i,∑ a,z i a^2=1

def isotropic (z : I → Fin n → ℝ) (b : I → ℝ) : Prop :=
  ∀ a c, covariance z b (fun _=>1) a c = if a=c then 1/(n:ℝ) else 0

theorem trace_identity (z : I → Fin n → ℝ) (b f : I → ℝ) (hz : unit z) :
    trace z b f=mean b f := by
  unfold trace covariance mean
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  have he : ∑ a,b i*f i*z i a*z i a = ∑ a,(b i*f i)*(z i a^2) := by
    apply Finset.sum_congr rfl
    intro a ha
    ring
  rw [he,←Finset.mul_sum,hz i,mul_one]

theorem energy_identity (z : I → Fin n → ℝ) (b f : I → ℝ) :
    energy z b f=∑ i,∑ j,(b i*f i)*(b j*f j)*dot z i j^2 := by
  unfold energy covariance dot
  simp_rw [pow_two,Finset.sum_mul_sum]
  calc
    (∑ a,∑ c,∑ i,∑ j,b i*f i*z i a*z i c*(b j*f j*z j a*z j c)) =
      ∑ a,∑ i,∑ j,∑ c,b i*f i*z i a*z i c*(b j*f j*z j a*z j c) := by
        apply Finset.sum_congr rfl
        intro a ha
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro i hi
        rw [Finset.sum_comm]
    _ = ∑ i,∑ j,∑ a,∑ c,b i*f i*z i a*z i c*(b j*f j*z j a*z j c) := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro i hi
        rw [Finset.sum_comm]
    _ = ∑ i,∑ j,(b i*f i)*(b j*f j)*(∑ a,∑ c,z i a*z j a*(z i c*z j c)) := by
        apply Finset.sum_congr rfl
        intro i hi
        apply Finset.sum_congr rfl
        intro j hj
        simp_rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro a ha
        apply Finset.sum_congr rfl
        intro c hc
        ring

theorem energy_lower (z : I → Fin n → ℝ) (b f : I → ℝ) (hn : 0<n) :
    (trace z b f)^2/(n:ℝ)≤energy z b f := by
  classical
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  let u := trace z b f/(n:ℝ)
  have hh : 0≤∑ a,(covariance z b f a a-u)^2 := Finset.sum_nonneg (fun a _=>sq_nonneg _)
  have he : (∑ a,(covariance z b f a a-u)^2) =
      (∑ a,covariance z b f a a^2)-trace z b f^2/(n:ℝ) := by
    have hx : (∑ a,(covariance z b f a a-u)^2)=
        ∑ a,(covariance z b f a a^2-(2*u)*covariance z b f a a+u^2) := by
      apply Finset.sum_congr rfl
      intro a ha
      ring
    rw [hx,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_const,
      Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    change (∑ a,covariance z b f a a^2)-2*u*trace z b f+(n:ℝ)*u^2=_
    dsimp [u]
    field_simp
    ring
  have hdiag : (∑ a,covariance z b f a a^2)≤energy z b f := by
    unfold energy
    apply Finset.sum_le_sum
    intro a ha
    exact Finset.single_le_sum (fun c _=>sq_nonneg _) (Finset.mem_univ a)
  linarith

omit [Fintype I] in
theorem dot_square_le_one (z : I → Fin n → ℝ) (hz : unit z) (i j : I) :
    dot z i j^2≤1 := by
  have hp : 0≤∑ a,(z i a+z j a)^2 := Finset.sum_nonneg (fun a _=>sq_nonneg _)
  have hm : 0≤∑ a,(z i a-z j a)^2 := Finset.sum_nonneg (fun a _=>sq_nonneg _)
  have he1 : (∑ a,(z i a+z j a)^2)=2+2*dot z i j := by
    simp_rw [add_sq,Finset.sum_add_distrib]
    have he : ∑ a,2*z i a*z j a=2*dot z i j := by
      simp only [dot,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a ha
      ring
    rw [hz i,hz j,he]
    ring
  have he2 : (∑ a,(z i a-z j a)^2)=2-2*dot z i j := by
    simp_rw [sub_sq,Finset.sum_add_distrib,Finset.sum_sub_distrib]
    have he : ∑ a,2*z i a*z j a=2*dot z i j := by
      simp only [dot,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a ha
      ring
    rw [hz i,hz j,he]
    ring
  have ha : -1≤dot z i j := by linarith
  have hb : dot z i j≤1 := by linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hb) (by linarith : 0≤1+dot z i j)]

theorem isotropic_dot_square (z : I → Fin n → ℝ) (b : I → ℝ)
    (hz : unit z) (hiso : isotropic z b) (i : I) :
    ∑ j,b j*dot z i j^2=1/(n:ℝ) := by
  classical
  unfold dot
  simp_rw [pow_two,Finset.sum_mul_sum,Finset.mul_sum]
  calc
    (∑ j,∑ a,∑ c,b j*(z i a*z j a*(z i c*z j c))) =
      ∑ a,∑ c,∑ j,b j*(z i a*z j a*(z i c*z j c)) := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro a ha
        rw [Finset.sum_comm]
    _ = ∑ a,∑ c,z i a*z i c*covariance z b (fun _=>1) a c := by
        apply Finset.sum_congr rfl
        intro a ha
        apply Finset.sum_congr rfl
        intro c hc
        unfold covariance
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
    _ = ∑ a,z i a^2/(n:ℝ) := by
        apply Finset.sum_congr rfl
        intro a ha
        unfold isotropic at hiso
        simp_rw [hiso]
        rw [Finset.sum_eq_single a]
        · simp [pow_two,div_eq_mul_inv,mul_assoc]
        · intro c hc hne
          simp [Ne.symm hne]
        · simp
    _ = 1/(n:ℝ) := by
        simp only [div_eq_mul_inv]
        rw [←Finset.sum_mul,hz i]

def pairRef (z : I → Fin n → ℝ) (b : I → ℝ) (ij : I×I) : ℝ :=
  (1-dot z ij.1 ij.2^2)/(1-1/(n:ℝ))*b ij.1*b ij.2

theorem pairRef_nonneg (z : I → Fin n → ℝ) (b : I → ℝ) (hz : unit z)
    (hb : prob b) (hn : 2≤n) (ij : I×I) : 0≤pairRef z b ij := by
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have hden : 0<1-1/(n:ℝ) := by
    have h : (1:ℝ)/(n:ℝ)<1 := (div_lt_iff₀ (by linarith : (0:ℝ)<n)).mpr (by linarith)
    linarith
  exact mul_nonneg (mul_nonneg (div_nonneg (sub_nonneg.mpr (dot_square_le_one z hz _ _)) (le_of_lt hden)) (hb.1 _)) (hb.1 _)

theorem pairRef_marginal (z : I → Fin n → ℝ) (b : I → ℝ) (hz : unit z)
    (hiso : isotropic z b) (hb : prob b) (hn : 2≤n) (i : I) :
    marginal (pairRef z b) i=b i := by
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have hden : 0<1-1/(n:ℝ) := by
    have h : (1:ℝ)/(n:ℝ)<1 := (div_lt_iff₀ (by linarith : (0:ℝ)<n)).mpr (by linarith)
    linarith
  have he : marginal (pairRef z b) i=(b i/(1-1/(n:ℝ)))*∑ j,(b j-b j*dot z i j^2) := by
    unfold marginal
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    unfold pairRef
    ring
  rw [he,Finset.sum_sub_distrib,hb.2,isotropic_dot_square z b hz hiso i]
  exact div_mul_cancel₀ _ (ne_of_gt hden)

theorem pairRef_prob (z : I → Fin n → ℝ) (b : I → ℝ) (hz : unit z)
    (hiso : isotropic z b) (hb : prob b) (hn : 2≤n) : prob (pairRef z b) := by
  constructor
  · exact pairRef_nonneg z b hz hb hn
  · rw [Fintype.sum_prod_type]
    change (∑ i,marginal (pairRef z b) i)=1
    simp_rw [pairRef_marginal z b hz hiso hb hn]
    exact hb.2

theorem pairRef_support (z : I → Fin n → ℝ) (b : I → ℝ) (hb : prob b)
    {ij : I×I} (h : 0<pairRef z b ij) : 0<b ij.1 ∧ 0<b ij.2 := by
  constructor
  · by_contra hne
    have hz : b ij.1=0 := le_antisymm (le_of_not_gt hne) (hb.1 _)
    simp [pairRef,hz] at h
  · by_contra hne
    have hz : b ij.2=0 := le_antisymm (le_of_not_gt hne) (hb.1 _)
    simp [pairRef,hz] at h

theorem pairRef_moment (z : I → Fin n → ℝ) (b f : I → ℝ) :
    mean (pairRef z b) (product f)=((mean b f)^2-energy z b f)/(1-1/(n:ℝ)) := by
  have hh : mean (pairRef z b) (product f)=
      ∑ ij : I×I, ((b ij.1*f ij.1)*(b ij.2*f ij.2)-
        (b ij.1*f ij.1)*(b ij.2*f ij.2)*dot z ij.1 ij.2^2)/(1-1/(n:ℝ)) := by
    unfold mean
    apply Finset.sum_congr rfl
    intro ij hij
    unfold pairRef product
    ring
  rw [hh]
  simp only [div_eq_mul_inv]
  rw [←Finset.sum_mul,Finset.sum_sub_distrib,Fintype.sum_prod_type,Fintype.sum_prod_type,
      ←energy_identity]
  congr 2
  unfold mean
  rw [pow_two,Finset.sum_mul_sum]

theorem pairRef_negative_association (z : I → Fin n → ℝ) (b : I → ℝ)
    (hz : unit z) (hn : 2≤n) (f : I → ℝ) :
    mean (pairRef z b) (product f)≤(mean b f)^2 := by
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have hden : 0<1-1/(n:ℝ) := by
    have h : (1:ℝ)/(n:ℝ)<1 := (div_lt_iff₀ (by linarith : (0:ℝ)<n)).mpr (by linarith)
    linarith
  have hl := energy_lower z b f (by omega)
  rw [trace_identity z b f hz] at hl
  rw [pairRef_moment]
  apply (div_le_iff₀ hden).mpr
  rw [mul_sub,mul_one,mul_one_div]
  linarith only [hl]

/-- Literal finite real isotropic squared-volume pair contraction. -/
theorem isotropic_pair_entropy (z : I → Fin n → ℝ) (b : I → ℝ) (ρ : I×I → ℝ)
    (hz : unit z) (hiso : isotropic z b) (hb : prob b) (hn : 2≤n)
    (hρ : prob ρ) (hsym : ∀ i j,ρ (i,j)=ρ (j,i))
    (habs : ∀ ij,0<ρ ij → 0<pairRef z b ij) :
    2*KL (marginal ρ) b≤KL ρ (pairRef z b) := by
  apply pair_entropy_contraction (pairRef z b) ρ b
    (pairRef_prob z b hz hiso hb hn) hρ hb hsym habs
    (fun ij hi=>pairRef_support z b hb hi)
  intro f hf
  exact pairRef_negative_association z b hz hn f

end Isotropic
theorem weighted_Finner_log (K : I → J → ℝ) (hK : rowKernel K) (t : ℝ) (ht : 0<t)
    (b : I→ℝ) (c : J→ℝ) (hb : prob b) (hc : prob c)
    (f : J → ℝ) (hf : ∀ j,0≤f j) (hZ : 0<mean c f)
    (hg : 0<mean b (transfer K t f))
    (href : ∀ i j,0<b i → 0<K i j → 0<c j)
    (hcontract : ∀ p,prob p → (∀ i,0<p i → 0<b i) →
      t*KL (down K p) c≤KL p b) :
    Real.log (mean b (transfer K t f))≤t*Real.log (mean c f) := by
  let g := transfer K t f
  let p := tilt b g
  have hp := tilt_prob b g hb (transfer_nonneg K t f) hg
  have hsup : ∀ i,0<p i → 0<b i ∧ 0<g i :=
    fun i hi=>tilt_support b g hg hi (hb.1 i)
  have hsup' : ∀ j,0<down K p j → 0<c j ∧ 0<f j := by
    intro j hj
    refine ⟨?_,down_support K hK t f p hp (fun i hi=>(hsup i hi).2) hj⟩
    by_contra h
    have hz : ∀ i,p i*K i j=0 := by
      intro i
      by_cases hi : p i=0
      · simp [hi]
      · have hip : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm hi)
        have hk : K i j=0 := le_antisymm (le_of_not_gt (fun hk=>h (href i j (hsup i hip).1 hk))) ((hK i).1 j)
        simp [hk]
    simp [down,hz] at hj
  have h1 := Gibbs_attained b g hb (transfer_nonneg K t f) hg
  have h2 := Gibbs_upper (down K p) c f (down_prob K hK p hp) hc hf hZ hsup'
  have h3 := hcontract p hp (fun i hi=>(hsup i hi).1)
  rw [transfer_elog K t f p hp (fun i hi=>(hsup i hi).2)] at h1
  have h4 := mul_le_mul_of_nonneg_left h2 (le_of_lt ht)
  linarith

theorem weighted_Finner_log_eq (K : I → J → ℝ) (hK : rowKernel K) (t : ℝ) (ht : 0<t)
    (b : I→ℝ) (c : J→ℝ) (hb : prob b) (hc : prob c)
    (f : J → ℝ) (hf : ∀ j,0≤f j) (hZ : 0<mean c f)
    (hg : 0<mean b (transfer K t f))
    (href : ∀ i j,0<b i → 0<K i j → 0<c j)
    (hcontract : ∀ p,prob p → (∀ i,0<p i → 0<b i) →
      t*KL (down K p) c≤KL p b)
    (he : Real.log (mean b (transfer K t f))=t*Real.log (mean c f)) :
    t*KL (down K (tilt b (transfer K t f))) c=KL (tilt b (transfer K t f)) b ∧
      down K (tilt b (transfer K t f))=tilt c f := by
  let g := transfer K t f
  let p := tilt b g
  have hp := tilt_prob b g hb (transfer_nonneg K t f) hg
  have hsup : ∀ i,0<p i → 0<b i ∧ 0<g i :=
    fun i hi=>tilt_support b g hg hi (hb.1 i)
  have hsup' : ∀ j,0<down K p j → 0<c j ∧ 0<f j := by
    intro j hj
    refine ⟨?_,down_support K hK t f p hp (fun i hi=>(hsup i hi).2) hj⟩
    by_contra h
    have hz : ∀ i,p i*K i j=0 := by
      intro i
      by_cases hi : p i=0
      · simp [hi]
      · have hip : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm hi)
        have hk : K i j=0 := le_antisymm (le_of_not_gt (fun hk=>h (href i j (hsup i hip).1 hk))) ((hK i).1 j)
        simp [hk]
    simp [down,hz] at hj
  have h1 := Gibbs_attained b g hb (transfer_nonneg K t f) hg
  have h2 := Gibbs_upper (down K p) c f (down_prob K hK p hp) hc hf hZ hsup'
  have h3 := hcontract p hp (fun i hi=>(hsup i hi).1)
  rw [transfer_elog K t f p hp (fun i hi=>(hsup i hi).2)] at h1
  have h4 := mul_le_mul_of_nonneg_left h2 (le_of_lt ht)
  have h5 : t*KL (down K p) c=KL p b := by linarith
  refine ⟨h5,?_⟩
  apply (Gibbs_eq_iff (down K p) c f (down_prob K hK p hp) hc hf hZ hsup').mp
  apply mul_left_cancel₀ (ne_of_gt ht)
  linarith

end
end MaclaurinEntropy.Weighted

#print axioms MaclaurinEntropy.Weighted.tilt_prob
#print axioms MaclaurinEntropy.Weighted.tilt_support
#print axioms MaclaurinEntropy.Weighted.mean_positive
#print axioms MaclaurinEntropy.Weighted.Gibbs_identity
#print axioms MaclaurinEntropy.Weighted.Gibbs_upper
#print axioms MaclaurinEntropy.Weighted.Gibbs_eq_iff
#print axioms MaclaurinEntropy.Weighted.Gibbs_attained
#print axioms MaclaurinEntropy.Weighted.density_mul
#print axioms MaclaurinEntropy.Weighted.density_mean
#print axioms MaclaurinEntropy.Weighted.density_tilt
#print axioms MaclaurinEntropy.Weighted.density_elog
#print axioms MaclaurinEntropy.Weighted.product_elog
#print axioms MaclaurinEntropy.Weighted.pair_entropy_contraction
#print axioms MaclaurinEntropy.Weighted.trace_identity
#print axioms MaclaurinEntropy.Weighted.energy_identity
#print axioms MaclaurinEntropy.Weighted.energy_lower
#print axioms MaclaurinEntropy.Weighted.dot_square_le_one
#print axioms MaclaurinEntropy.Weighted.isotropic_dot_square
#print axioms MaclaurinEntropy.Weighted.pairRef_nonneg
#print axioms MaclaurinEntropy.Weighted.pairRef_marginal
#print axioms MaclaurinEntropy.Weighted.pairRef_prob
#print axioms MaclaurinEntropy.Weighted.pairRef_support
#print axioms MaclaurinEntropy.Weighted.pairRef_moment
#print axioms MaclaurinEntropy.Weighted.pairRef_negative_association
#print axioms MaclaurinEntropy.Weighted.isotropic_pair_entropy
#print axioms MaclaurinEntropy.Weighted.weighted_Finner_log
#print axioms MaclaurinEntropy.Weighted.weighted_Finner_log_eq
