import Mathlib.Tactic
open Finset
namespace EntropyTransfer
noncomputable def D (a b : ℝ) := a*(Real.log a-Real.log b)-a+b
theorem hellinger_bound (a b : ℝ) (ha : 0<a) (hb : 0<b) :
    (Real.sqrt a-Real.sqrt b)^2≤D a b := by
  have hsa := Real.sqrt_pos.2 ha
  have hsb := Real.sqrt_pos.2 hb
  have hs := Real.log_le_sub_one_of_pos (div_pos hsb hsa)
  rw [Real.log_div hsb.ne' hsa.ne',Real.log_sqrt hb.le,Real.log_sqrt ha.le] at hs
  have hm := mul_le_mul_of_nonneg_left hs (show 0≤2*a by positivity)
  have hdiv : 2*a*(Real.sqrt b/Real.sqrt a-1)=2*Real.sqrt a*Real.sqrt b-2*a := by
    field_simp
    nlinarith [congrArg (fun t : ℝ => 2*t*Real.sqrt b) (Real.sq_sqrt ha.le)]
  rw [hdiv] at hm
  unfold D
  nlinarith [Real.sq_sqrt ha.le,Real.sq_sqrt hb.le]
theorem D_nonneg (a b : ℝ) (ha : 0<a) (hb : 0<b) : 0≤D a b :=
  le_trans (sq_nonneg _) (hellinger_bound a b ha hb)
theorem weighted_cauchy {I : Type*} (S : Finset I) (q x y : I → ℝ)
    (hq : ∀ i∈S,0≤q i) :
    (∑ i∈S,q i*x i*y i)^2≤(∑ i∈S,q i*(x i)^2)*(∑ i∈S,q i*(y i)^2) := by
  have h := sum_mul_sq_le_sq_mul_sq S (fun i => Real.sqrt (q i)*x i)
    (fun i => Real.sqrt (q i)*y i)
  have h1 : (∑ i∈S,(Real.sqrt (q i)*x i)*(Real.sqrt (q i)*y i))=∑ i∈S,q i*x i*y i := by
    apply sum_congr rfl
    intro i hi
    nlinarith [congrArg (fun t : ℝ => t*x i*y i) (Real.sq_sqrt (hq i hi))]
  have h2 : ∀ z : I → ℝ, (∑ i∈S,(Real.sqrt (q i)*z i)^2)=∑ i∈S,q i*(z i)^2 := by
    intro z
    apply sum_congr rfl
    intro i hi
    rw [mul_pow,Real.sq_sqrt (hq i hi)]
  rw [h1,h2,h2] at h
  exact h
theorem D_mean_decomposition {I : Type*} (S : Finset I) (q f : I → ℝ)
    (b F : ℝ) (hq : ∑ i∈S,q i=1) (hF : ∑ i∈S,q i*f i=F) :
    ∑ i∈S,q i*D (f i) b = (∑ i∈S,q i*D (f i) F)+D F b := by
  have he : ∀ i∈S, q i*D (f i) b=q i*D (f i) F+
      q i*f i*(Real.log F-Real.log b)+q i*(b-F) := by
    intro i _
    unfold D
    ring
  rw [sum_congr rfl he,sum_add_distrib,sum_add_distrib,← sum_mul,← sum_mul,hF,hq,one_mul]
  unfold D
  ring
theorem D_mean_lower {I : Type*} (S : Finset I) (q f : I → ℝ)
    (b F : ℝ) (hq : ∀ i∈S,0≤q i) (hf : ∀ i∈S,0<f i)
    (hs : ∑ i∈S,q i=1) (hF : ∑ i∈S,q i*f i=F)
    (hFp : 0<F) :
    D F b≤∑ i∈S,q i*D (f i) b := by
  rw [D_mean_decomposition S q f b F hs hF]
  have h : 0≤∑ i∈S,q i*D (f i) F :=
    sum_nonneg (fun i hi => mul_nonneg (hq i hi) (D_nonneg _ _ (hf i hi) hFp))
  linarith
theorem small_mean_fisher {I : Type*} (S : Finset I) (q f R A : I → ℝ)
    (b F J : ℝ) (hb : 0<b) (_hF : 0<F) (hJ : 0≤J)
    (hq : ∀ i∈S,0≤q i) (hf : ∀ i∈S,0<f i) (hR : ∀ i∈S,0≤R i)
    (hscore : ∀ i∈S,(A i)^2≤J*R i)
    (hRs : ∑ i∈S,q i*R i=1) (hFs : ∑ i∈S,q i*R i*f i=F)
    (hzero : ∑ i∈S,q i*A i=0) (hbF : b≤2*F) :
    (∑ i∈S,q i*f i*A i)^2≤6*J*F*(∑ i∈S,q i*D (f i) b) := by
  let x := fun i => Real.sqrt (f i)-Real.sqrt b
  let y := fun i => (Real.sqrt (f i)+Real.sqrt b)*A i
  let E := ∑ i∈S,q i*D (f i) b
  have he : (∑ i∈S,q i*x i*y i)=∑ i∈S,q i*f i*A i := by
    have hh : (∑ i∈S,q i*x i*y i)=∑ i∈S,(q i*f i*A i-b*(q i*A i)) := by
      apply sum_congr rfl
      intro i hi
      unfold x y
      nlinarith [congrArg (fun t : ℝ => q i*A i*t) (Real.sq_sqrt (hf i hi).le),
        congrArg (fun t : ℝ => q i*A i*t) (Real.sq_sqrt hb.le)]
    rw [hh,sum_sub_distrib,← mul_sum,hzero,mul_zero,sub_zero]
  have hx : (∑ i∈S,q i*(x i)^2)≤E :=
    sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hellinger_bound _ _ (hf i hi) hb) (hq i hi))
  have hy : (∑ i∈S,q i*(y i)^2)≤2*J*(F+b) := by
    have hh : ∀ i∈S,q i*(y i)^2≤2*J*(q i*R i*f i+b*(q i*R i)) := by
      intro i hi
      have h1 : (Real.sqrt (f i)+Real.sqrt b)^2≤2*(f i+b) := by
        nlinarith [sq_nonneg (Real.sqrt (f i)-Real.sqrt b),Real.sq_sqrt (hf i hi).le,Real.sq_sqrt hb.le]
      have hc1 := mul_le_mul_of_nonneg_right (hscore i hi) (sq_nonneg (Real.sqrt (f i)+Real.sqrt b))
      have hc2 := mul_le_mul_of_nonneg_left h1 (mul_nonneg hJ (hR i hi))
      have hc3 := mul_le_mul_of_nonneg_left (le_trans hc1 (show J*R i*(Real.sqrt (f i)+Real.sqrt b)^2≤J*R i*(2*(f i+b)) from by linarith)) (hq i hi)
      unfold y
      rw [mul_pow]
      nlinarith
    have hsum := sum_le_sum hh
    rw [← mul_sum,sum_add_distrib,← mul_sum,hRs,hFs] at hsum
    simpa using hsum
  have hE : 0≤E := sum_nonneg (fun i hi => mul_nonneg (hq i hi) (D_nonneg _ _ (hf i hi) hb))
  have hys : 0≤∑ i∈S,q i*(y i)^2 := sum_nonneg (fun i hi => mul_nonneg (hq i hi) (sq_nonneg _))
  have hh := weighted_cauchy S q x y hq
  rw [he] at hh
  have hprod := mul_le_mul hx hy hys hE
  have hfin : E*(2*J*(F+b))≤6*J*F*E := by
    have hm := mul_le_mul_of_nonneg_left hbF (mul_nonneg hE hJ)
    nlinarith
  exact le_trans hh (le_trans hprod hfin)
theorem D_half_lower (F b : ℝ) (hF : 0<F) (hb : 0<b) (h : F≤b/2) :
    b*(1-Real.log 2)/2≤D F b := by
  have hmid : 0<b/2 := by positivity
  have hh := D_nonneg F (b/2) hF hmid
  unfold D at hh ⊢
  rw [Real.log_div hb.ne' (by norm_num : (2:ℝ)≠0)] at hh
  have hl := Real.log_pos (by norm_num : (1:ℝ)<2)
  nlinarith [mul_le_mul_of_nonneg_right h hl.le]
theorem score_cauchy {I : Type*} (S : Finset I) (q f R A : I → ℝ)
    (b F J : ℝ) (hJ : 0≤J) (hq : ∀ i∈S,0≤q i)
    (hf : ∀ i∈S,0<f i) (hR : ∀ i∈S,0≤R i)
    (hscore : ∀ i∈S,(A i)^2≤J*R i)
    (hbs : ∑ i∈S,q i*f i=b) (hFs : ∑ i∈S,q i*R i*f i=F) :
    (∑ i∈S,q i*f i*A i)^2≤J*b*F := by
  let x := fun i => Real.sqrt (R i)
  let y := fun i => A i/Real.sqrt (R i)
  let q' := fun i => q i*f i
  have hx : ∀ i∈S, x i^2=R i := fun i hi => Real.sq_sqrt (hR i hi)
  have hy : ∀ i∈S, y i^2≤J := by
    intro i hi
    by_cases h : R i=0
    · simp [y,h,hJ]
    · have hp : 0<R i := lt_of_le_of_ne (hR i hi) (Ne.symm h)
      unfold y
      rw [div_pow,Real.sq_sqrt (hR i hi)]
      exact (div_le_iff₀ hp).2 (hscore i hi)
  have he : ∀ i∈S, x i*y i=A i := by
    intro i hi
    by_cases h : R i=0
    · have hh := hscore i hi
      rw [h,mul_zero] at hh
      have ha : A i=0 := by nlinarith
      simp [x,y,h,ha]
    · have hp := Real.sqrt_pos.2 (lt_of_le_of_ne (hR i hi) (Ne.symm h))
      unfold x y
      field_simp
  have hs := weighted_cauchy S q' x y (fun i hi => mul_nonneg (hq i hi) (hf i hi).le)
  have hleft : (∑ i∈S,q' i*x i*y i)=∑ i∈S,q i*f i*A i := by
    apply sum_congr rfl
    intro i hi
    rw [mul_assoc,he i hi]
  have hright : (∑ i∈S,q' i*x i^2)=F := by
    rw [← hFs]
    apply sum_congr rfl
    intro i hi
    rw [hx i hi]
    unfold q'
    ring
  have hright' : (∑ i∈S,q' i*y i^2)≤J*b := by
    have hh := sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hy i hi) (mul_nonneg (hq i hi) (hf i hi).le))
    rw [← sum_mul] at hh
    have he' : ∑ i∈S,q' i=b := hbs
    rw [he'] at hh
    simpa [mul_comm] using hh
  rw [hleft,hright] at hs
  have hF : 0≤F := by
    rw [← hFs]
    exact sum_nonneg (fun i hi => mul_nonneg (mul_nonneg (hq i hi) (hR i hi)) (hf i hi).le)
  exact le_trans hs (by nlinarith [mul_le_mul_of_nonneg_left hright' hF])
theorem large_mean_fisher {I : Type*} (S : Finset I) (q f R A : I → ℝ)
    (b F J Z : ℝ) (hb : 0<b) (hF : 0<F) (hJ : 0≤J) (hZ : 0<Z)
    (hq : ∀ i∈S,0≤q i) (hf : ∀ i∈S,0<f i) (hR : ∀ i∈S,0≤R i)
    (hZdom : ∀ i∈S,Z*R i≤1)
    (hscore : ∀ i∈S,(A i)^2≤J*R i)
    (hRs : ∑ i∈S,q i*R i=1) (hFs : ∑ i∈S,q i*R i*f i=F)
    (hbs : ∑ i∈S,q i*f i=b) (hbF : 2*F≤b) :
    (∑ i∈S,q i*f i*A i)^2≤(2/(Z*(1-Real.log 2)))*J*F*(∑ i∈S,q i*D (f i) b) := by
  let E := ∑ i∈S,q i*D (f i) b
  let q' := fun i => q i*R i
  have he := D_mean_lower S q' f b F (fun i hi => mul_nonneg (hq i hi) (hR i hi)) hf hRs hFs hF
  have hdom : Z*(∑ i∈S,q' i*D (f i) b)≤E := by
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    unfold q'
    have h := mul_le_mul_of_nonneg_right (hZdom i hi) (mul_nonneg (hq i hi) (D_nonneg _ _ (hf i hi) hb))
    nlinarith
  have hE : Z*(b*(1-Real.log 2)/2)≤E :=
    le_trans (mul_le_mul_of_nonneg_left (le_trans (D_half_lower F b hF hb (by linarith)) he) hZ.le) hdom
  have hlog : Real.log 2<1 := by
    have h := Real.log_lt_sub_one_of_pos (by norm_num : (0:ℝ)<2) (by norm_num)
    linarith
  have hpos : 0<Z*(1-Real.log 2) := mul_pos hZ (by linarith)
  have hbE : b≤2*E/(Z*(1-Real.log 2)) := (le_div_iff₀ hpos).2 (by nlinarith)
  have hc := score_cauchy S q f R A b F J hJ hq hf hR hscore hbs hFs
  have hm := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hbE hJ) hF.le
  have heq : J*(2*E/(Z*(1-Real.log 2)))*F=(2/(Z*(1-Real.log 2)))*J*F*E := by ring
  rw [heq] at hm
  exact le_trans hc hm
theorem local_fisher {I : Type*} (S : Finset I) (q f R A : I → ℝ)
    (b F J Z : ℝ) (hb : 0<b) (hF : 0<F) (hJ : 0≤J) (hZ : 0<Z)
    (hq : ∀ i∈S,0≤q i) (hf : ∀ i∈S,0<f i) (hR : ∀ i∈S,0≤R i)
    (hZdom : ∀ i∈S,Z*R i≤1)
    (hscore : ∀ i∈S,(A i)^2≤J*R i)
    (hRs : ∑ i∈S,q i*R i=1) (hFs : ∑ i∈S,q i*R i*f i=F)
    (hbs : ∑ i∈S,q i*f i=b) (hzero : ∑ i∈S,q i*A i=0) :
    (∑ i∈S,q i*f i*A i)^2/F≤max 6 (2/(Z*(1-Real.log 2)))*J*(∑ i∈S,q i*D (f i) b) := by
  let E := ∑ i∈S,q i*D (f i) b
  let C := max 6 (2/(Z*(1-Real.log 2)))
  have hE : 0≤E := sum_nonneg (fun i hi => mul_nonneg (hq i hi) (D_nonneg _ _ (hf i hi) hb))
  apply (div_le_iff₀ hF).2
  change _≤C*J*E*F
  by_cases h : b≤2*F
  · have hh := small_mean_fisher S q f R A b F J hb hF hJ hq hf hR hscore hRs hFs hzero h
    have hm := mul_le_mul_of_nonneg_right (le_max_left (6:ℝ) (2/(Z*(1-Real.log 2)))) (show 0≤J*F*E by positivity)
    nlinarith
  · have hh := large_mean_fisher S q f R A b F J Z hb hF hJ hZ hq hf hR hZdom hscore hRs hFs hbs (by linarith)
    have hm := mul_le_mul_of_nonneg_right (le_max_right (6:ℝ) (2/(Z*(1-Real.log 2)))) (show 0≤J*F*E by positivity)
    nlinarith
theorem noninvariant_entropy_decomposition {I : Type*} (S : Finset I)
    (pi f : I → ℝ) (Q : I → I → ℝ) (b : ℝ)
    (hrow : ∀ i∈S,∑ j∈S,Q i j=1) :
    (∑ j∈S,(∑ i∈S,pi i*Q i j)*D (f j) b) =
      (∑ i∈S,pi i*D (∑ j∈S,Q i j*f j) b) +
      ∑ i∈S,pi i*∑ j∈S,Q i j*D (f j) (∑ l∈S,Q i l*f l) := by
  have h : (∑ j∈S,(∑ i∈S,pi i*Q i j)*D (f j) b)=
      ∑ i∈S,pi i*∑ j∈S,Q i j*D (f j) b := by
    simp_rw [sum_mul,mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    ring
  rw [h]
  have hh : ∀ i∈S,(∑ j∈S,Q i j*D (f j) b)=
      (∑ j∈S,Q i j*D (f j) (∑ l∈S,Q i l*f l))+D (∑ j∈S,Q i j*f j) b :=
    fun i hi => D_mean_decomposition S (Q i) f b _ (hrow i hi) rfl
  simp_rw [sum_congr rfl (fun i hi => congrArg (fun z : ℝ => pi i*z) (hh i hi))]
  simp_rw [mul_add,sum_add_distrib]
  ring
end EntropyTransfer
#print axioms EntropyTransfer.hellinger_bound
#print axioms EntropyTransfer.D_nonneg
#print axioms EntropyTransfer.weighted_cauchy
#print axioms EntropyTransfer.D_mean_decomposition
#print axioms EntropyTransfer.D_mean_lower
#print axioms EntropyTransfer.small_mean_fisher
#print axioms EntropyTransfer.D_half_lower
#print axioms EntropyTransfer.score_cauchy
#print axioms EntropyTransfer.large_mean_fisher
#print axioms EntropyTransfer.local_fisher
#print axioms EntropyTransfer.noninvariant_entropy_decomposition
