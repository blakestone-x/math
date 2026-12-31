import WF.Isotropic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
open scoped BigOperators
open Matrix
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

def complexSq (z : ι→ℂ) : ℝ := ∑ i,Complex.normSq (z i)

omit [DecidableEq ι] in
theorem complexSq_positive {z : ι→ℂ} (hz : z≠0) : 0<complexSq z := by
  obtain ⟨i,hi⟩ : ∃ i,z i≠0 := by
    by_contra! h
    exact hz (funext h)
  unfold complexSq
  have he : Complex.normSq (z i)≤∑ j,Complex.normSq (z j) :=
    Finset.single_le_sum (fun j _=>Complex.normSq_nonneg _) (Finset.mem_univ i)
  exact (Complex.normSq_pos.mpr hi).trans_le he

omit [DecidableEq ι] in
theorem complexSq_smul (c : ℂ) (z : ι→ℂ) : complexSq (c•z)=Complex.normSq c*complexSq z := by
  unfold complexSq
  simp only [Pi.smul_apply,smul_eq_mul,Complex.normSq_mul,Finset.mul_sum]

omit [DecidableEq ι] in
theorem complexSq_split (z : ι→ℂ) : complexSq z=sqnorm (fun i=>(z i).re)+sqnorm (fun i=>(z i).im) := by
  unfold complexSq sqnorm dot
  simp [Complex.normSq_apply,Finset.sum_add_distrib]

def complexify (A : Matrix ι ι ℝ) : Matrix ι ι ℂ := A.map Complex.ofRealHom

omit [DecidableEq ι] in
theorem complexify_real (A : Matrix ι ι ℝ) (z : ι→ℂ) (i : ι) :
    ((complexify A).mulVec z i).re=(A.mulVec (fun j=>(z j).re)) i := by
  simp [complexify,Matrix.mulVec,dotProduct,Complex.re_sum,Complex.mul_re]

omit [DecidableEq ι] in
theorem complexify_imag (A : Matrix ι ι ℝ) (z : ι→ℂ) (i : ι) :
    ((complexify A).mulVec z i).im=(A.mulVec (fun j=>(z j).im)) i := by
  simp [complexify,Matrix.mulVec,dotProduct,Complex.im_sum,Complex.mul_im]

omit [DecidableEq ι] in
theorem complex_opBound {A : Matrix ι ι ℝ} {C : ℝ} (h : OpBound A C) (z : ι→ℂ) :
    complexSq ((complexify A).mulVec z)≤C^2*complexSq z := by
  rw [complexSq_split,complexSq_split]
  simp_rw [complexify_real,complexify_imag]
  have hr := (opBound_iff_sq _ _ h.1).mp h (fun i=>(z i).re)
  have hi := (opBound_iff_sq _ _ h.1).mp h (fun i=>(z i).im)
  linarith

theorem complexify_pow (A : Matrix ι ι ℝ) (m : ℕ) :
    complexify (A^m)=(complexify A)^m := by
  induction m with
  | zero => simp [complexify]
  | succ m ih =>
    rw [pow_succ,pow_succ,←ih]
    unfold complexify
    exact Matrix.map_mul

def Eigenpair (A : Matrix ι ι ℝ) (lam : ℂ) (z : ι→ℂ) : Prop :=
  z≠0 ∧ (complexify A).mulVec z=lam•z

theorem eigenpair_pow {A : Matrix ι ι ℝ} {lam : ℂ} {z : ι→ℂ} (h : Eigenpair A lam z) (m : ℕ) :
    (complexify (A^m)).mulVec z=(lam^m)•z := by
  rw [complexify_pow]
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ',←Matrix.mulVec_mulVec,ih,Matrix.mulVec_smul,h.2,pow_succ,smul_smul]

theorem normSq_pow (z : ℂ) (m : ℕ) : Complex.normSq (z^m)=Complex.normSq z^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ,pow_succ,Complex.normSq_mul,ih]

theorem eigen_power_bound {A : Matrix ι ι ℝ} {lam : ℂ} {z : ι→ℂ} (h : Eigenpair A lam z)
    {C : ℝ} {m : ℕ} (hB : OpBound (A^m) C) :
    Complex.normSq lam^m≤C^2 := by
  have he := complex_opBound hB z
  rw [eigenpair_pow h m,complexSq_smul,normSq_pow] at he
  exact le_of_mul_le_mul_right he (complexSq_positive h.1)

theorem scalar_growth_rate {a q K : ℝ} (_ha : 0≤a) (hq : 0≤q) (_hK : 0≤K)
    (h : ∀ m : ℕ,a^m≤K*q^m) : a≤q := by
  by_cases hq0 : q=0
  · subst q
    simpa using h 1
  by_contra! hn
  have hqp : 0<q := lt_of_le_of_ne hq (Ne.symm hq0)
  have hr : 1<a/q := (lt_div_iff₀ hqp).mpr (by simpa)
  obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt K hr
  have he := h m
  rw [div_pow] at hm
  have hh := (lt_div_iff₀ (pow_pos hqp _)).mp hm
  exact (not_lt_of_ge he) hh

theorem eigen_rate {A : Matrix ι ι ℝ} {lam : ℂ} {z : ι→ℂ} (h : Eigenpair A lam z)
    {K q : ℝ} (_hK : 0≤K) (hq : 0≤q)
    (hB : ∀ m : ℕ,OpBound (A^m) (K*q^m)) : ‖lam‖≤q := by
  have hsq : Complex.normSq lam≤q^2 := by
    apply scalar_growth_rate (Complex.normSq_nonneg _) (sq_nonneg q) (sq_nonneg K)
    intro m
    have he := eigen_power_bound h (hB m)
    simpa [mul_pow,pow_right_comm] using he
  rw [Complex.normSq_eq_norm_sq] at hsq
  nlinarith [norm_nonneg lam]

theorem eigenpair_delta {w : Ω→ℝ} {A : Ω→Matrix ι ι ℝ} {u : ℝ} [Nonempty ι]
    (h : IsotropicRight w A u) :
    Eigenpair (tensorMean 2 w A) (u:ℂ) (fun i=> (delta i:ℂ)) := by
  refine ⟨?_,?_⟩
  · obtain ⟨a⟩ := ‹Nonempty ι›
    intro hz
    have he := congrFun hz (fun _ : Fin 2=>a)
    simp [delta] at he
  · funext i
    apply Complex.ext
    · rw [complexify_real]
      have he := congrFun (delta_eigen w A h) i
      simpa [Pi.smul_apply,smul_eq_mul,Complex.mul_re] using he
    · simp [complexify,Matrix.mulVec,dotProduct,Complex.mul_im]

theorem exact_design_eigen_upper (r : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) {u C : ℝ} (hu : 0≤u) (hC : 0≤C)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (h : IsotropicLeft w A u) {lam : ℂ} {z : Index ι r→ℂ}
    (he : Eigenpair (tensorMean r w A) lam z) : ‖lam‖≤u := by
  apply eigen_rate he (K:=C^(r-2)*(Fintype.card ι:ℝ)) (by positivity) hu
  intro m
  exact exact_design_higher_bound r m hr w A hw hC (hp m) h

theorem exact_design_second_radius (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) [Nonempty ι]
    (hw : ∀ o,0≤w o) {u C : ℝ} (hu : 0≤u) (hC : 0≤C)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (hl : IsotropicLeft w A u) (hr : IsotropicRight w A u) :
    (∃ z,Eigenpair (tensorMean 2 w A) (u:ℂ) z) ∧
    (∀ lam z,Eigenpair (tensorMean 2 w A) lam z→ ‖lam‖≤u) := by
  exact ⟨⟨_,eigenpair_delta hr⟩,fun _ _ he=>exact_design_eigen_upper 2 (by norm_num) w A hw hu hC hp hl he⟩

theorem higher_eigen_rate (r : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) {q C K : ℝ} (hq : 0≤q) (hC : 0≤C) (hK : 0≤K)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (h₂ : ∀ m,OpBound ((tensorMean 2 w A)^m) (K*q^m)) {lam : ℂ} {z : Index ι r→ℂ}
    (he : Eigenpair (tensorMean r w A) lam z) : ‖lam‖≤q := by
  apply eigen_rate he (K:=C^(r-2)*(Fintype.card ι:ℝ)*K) (by positivity) hq
  intro m
  simpa [mul_assoc] using higher_moment_bound r m hr w A hw hC (hp m) (h₂ m)

theorem sqrt_power (q : ℝ) (hq : 0≤q) (m : ℕ) : Real.sqrt (q^m)=(Real.sqrt q)^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ,pow_succ,Real.sqrt_mul (pow_nonneg hq _),ih]

theorem one_copy_eigen_rate (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) (hm : ∑ o,w o=1) {q K : ℝ} (hq : 0≤q) (hK : 0≤K)
    (h₂ : ∀ m,OpBound ((tensorMean 2 w A)^m) (K*q^m)) {lam : ℂ} {z : Index ι 1→ℂ}
    (he : Eigenpair (tensorMean 1 w A) lam z) : ‖lam‖≤Real.sqrt q := by
  apply eigen_rate he (K:=Real.sqrt ((Fintype.card ι:ℝ)*K)) (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  intro m
  have hh := one_copy_frob_bound m w A hw hm (h₂ m)
  rw [←mul_assoc,Real.sqrt_mul (by positivity),sqrt_power q hq] at hh
  exact hh

omit [Fintype ι] in
theorem tensorMean_one_scalar (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {f : ℝ}
    (h : matrixMean w A=f•1) : tensorMean 1 w A=f•1 := by
  ext i j
  have he := congrArg (fun M : Matrix ι ι ℝ=>M (i 0) (j 0)) h
  have hij : i 0=j 0↔i=j := by
    constructor
    · intro hh
      funext k
      fin_cases k
      exact hh
    · rintro rfl
      rfl
  simpa [tensorMean,matrixMean,tensor,Fin.prod_univ_one,Matrix.sum_apply,Matrix.smul_apply,Matrix.one_apply,smul_eq_mul,hij] using he

end
end WF

#print axioms WF.complexSq
#print axioms WF.complexSq_positive
#print axioms WF.complexSq_smul
#print axioms WF.complexSq_split
#print axioms WF.complexify
#print axioms WF.complexify_real
#print axioms WF.complexify_imag
#print axioms WF.complex_opBound
#print axioms WF.complexify_pow
#print axioms WF.Eigenpair
#print axioms WF.eigenpair_pow
#print axioms WF.normSq_pow
#print axioms WF.eigen_power_bound
#print axioms WF.scalar_growth_rate
#print axioms WF.eigen_rate
#print axioms WF.eigenpair_delta
#print axioms WF.exact_design_eigen_upper
#print axioms WF.exact_design_second_radius
#print axioms WF.higher_eigen_rate
#print axioms WF.sqrt_power
#print axioms WF.one_copy_eigen_rate
#print axioms WF.tensorMean_one_scalar
