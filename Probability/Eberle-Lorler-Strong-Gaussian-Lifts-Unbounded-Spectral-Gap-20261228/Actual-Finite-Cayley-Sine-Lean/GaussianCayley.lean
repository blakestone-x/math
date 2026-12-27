import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic

open scoped Matrix.Norms.L2Operator
open Matrix
namespace GaussianCayley
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def symPart (B : Matrix ι ι ℝ) : Matrix ι ι ℝ := (1/2:ℝ) • (B+Bᵀ)
def skewPart (B : Matrix ι ι ℝ) : Matrix ι ι ℝ := (1/2:ℝ) • (B-Bᵀ)

omit [Fintype ι] [DecidableEq ι] in
theorem parts_add (B : Matrix ι ι ℝ) : symPart B+skewPart B=B := by
  ext i j
  simp [symPart,skewPart]
  ring

omit [Fintype ι] [DecidableEq ι] in
theorem skew_transpose (B : Matrix ι ι ℝ) : (skewPart B)ᵀ= -skewPart B := by
  ext i j
  simp [skewPart]
  ring

theorem inverse_sym_congruence (B T : Matrix ι ι ℝ) (h : B*T=1) :
    Tᵀ*(B+Bᵀ)*T=T+Tᵀ := by
  have ht : Tᵀ*Bᵀ=1 := by
    rw [←Matrix.transpose_mul,h,Matrix.transpose_one]
  rw [Matrix.mul_add,Matrix.add_mul,Matrix.mul_assoc Tᵀ B T,h,Matrix.mul_one,
      ht,Matrix.one_mul,add_comm]

theorem inverse_accretive (B T : Matrix ι ι ℝ) (h : B*T=1)
    (hB : (B+Bᵀ).PosSemidef) : (T+Tᵀ).PosSemidef := by
  rw [←inverse_sym_congruence B T h]
  simpa only [Matrix.conjTranspose_eq_transpose_of_trivial] using hB.conjTranspose_mul_mul_same T

theorem constrained_inverse_skew (B T : Matrix ι ι ℝ) (hBT : B*T=1) (hTB : T*B=1)
    (w : ι→ℝ) (hw : (B+Bᵀ) *ᵥ w=0) :
    skewPart T *ᵥ (B *ᵥ w)=w := by
  have hsum : B *ᵥ w + Bᵀ *ᵥ w=0 := by simpa only [Matrix.add_mulVec] using hw
  have hneg : Bᵀ *ᵥ w= -(B *ᵥ w) := eq_neg_of_add_eq_zero_right hsum
  have ht : Tᵀ*Bᵀ=1 := by rw [←Matrix.transpose_mul,hBT,Matrix.transpose_one]
  have h1 : T *ᵥ (B *ᵥ w)=w := by rw [Matrix.mulVec_mulVec,hTB,Matrix.one_mulVec]
  have h2 : Tᵀ *ᵥ (B *ᵥ w)= -w := by
    have hh : Tᵀ *ᵥ (Bᵀ *ᵥ w)=w := by rw [Matrix.mulVec_mulVec,ht,Matrix.one_mulVec]
    rw [hneg,Matrix.mulVec_neg] at hh
    exact neg_eq_iff_eq_neg.mp hh
  rw [skewPart,Matrix.smul_mulVec,Matrix.sub_mulVec,h1,h2]
  ext i
  simp
  ring

theorem constrained_norm (B T : Matrix ι ι ℝ) (hBT : B*T=1) (hTB : T*B=1)
    (w : EuclideanSpace ℝ ι) (hw : (B+Bᵀ) *ᵥ w=0) :
    ‖w‖ ≤ ‖skewPart T‖ * ‖(EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w)‖ := by
  have h := Matrix.l2_opNorm_mulVec (skewPart T)
    ((EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w))
  change ‖(EuclideanSpace.equiv ι ℝ).symm (skewPart T *ᵥ (B *ᵥ w))‖ ≤ _ at h
  rw [constrained_inverse_skew B T hBT hTB w hw] at h
  exact h

theorem constrained_lower (B T : Matrix ι ι ℝ) (hBT : B*T=1) (hTB : T*B=1)
    (w : EuclideanSpace ℝ ι) (hw : (B+Bᵀ) *ᵥ w=0)
    {g c : ℝ} (hg : 0<g) (hc : 0<c) (hn : ‖skewPart T‖≤c/g) :
    (g/c)*‖w‖ ≤ ‖(EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w)‖ := by
  have h := constrained_norm B T hBT hTB w hw
  have hx : 0≤‖(EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w)‖ := norm_nonneg _
  have h' := h.trans (mul_le_mul_of_nonneg_right hn hx)
  have h'' := (le_div_iff₀ hg).mp (by simpa only [div_mul_eq_mul_div] using h')
  rw [div_mul_eq_mul_div]
  exact (div_le_iff₀ hc).mpr (by linarith)

omit [Fintype ι] [DecidableEq ι] in
theorem psd_entry_square (H : Matrix ι ι ℝ) (hH : H.PosSemidef) (i j : ι) :
    (H i j)^2≤H i i*H j j := by
  let e : Fin 2 → ι := fun t=>if t=0 then i else j
  have hd := (hH.submatrix e).det_nonneg
  have hs : H j i=H i j := by
    have h := congrFun (congrFun hH.1.eq j) i
    simpa [Matrix.conjTranspose_apply] using h.symm
  rw [Matrix.det_fin_two] at hd
  simp [Matrix.submatrix_apply,e,hs] at hd
  nlinarith

omit [Fintype ι] [DecidableEq ι] in
theorem psd_uniform_entry (H : Matrix ι ι ℝ) (hH : H.PosSemidef)
    (a : ℝ) (ha : 0≤a) (hb : ∀ i,H i i≤a) (i j : ι) : |H i j|≤a := by
  have h := psd_entry_square H hH i j
  have hmul := mul_le_mul (hb i) (hb j) hH.diag_nonneg ha
  rw [←sq_abs (H i j)] at h
  nlinarith [abs_nonneg (H i j)]

theorem real_block_skew_bound {a u v b g : ℝ}
    (hg : 0<g) (ha : a≥g*(a^2+b^2)) (hprod : u*v=b^2)
    (hpsd : |(u-v)/2|≤a) : |(u+v)/2|≤1/g := by
  have ha0 : 0≤a := (mul_nonneg hg.le (by positivity)).trans ha
  have h1 : a≤1/g := by
    apply (le_div_iff₀ hg).mpr
    by_contra! h
    have hp : 0<a := by nlinarith
    nlinarith [mul_pos hp (sub_pos.mpr h)]
  have h2 : a^2+b^2≤(1/g)^2 := by
    have h := (le_div_iff₀ hg).mpr (by nlinarith [ha] : (a^2+b^2)*g≤a)
    have h' : a/g≤(1/g)/g := div_le_div_of_nonneg_right h1 hg.le
    calc
      _ ≤ a/g := h
      _ ≤ (1/g)/g := h'
      _ = _ := by ring
  have h3 : ((u-v)/2)^2≤a^2 := by
    rw [←sq_abs ((u-v)/2)]
    nlinarith [abs_nonneg ((u-v)/2)]
  have h4 : ((u+v)/2)^2≤(1/g)^2 := by nlinarith [h2,h3,hprod]
  rw [←sq_abs ((u+v)/2)] at h4
  nlinarith [abs_nonneg ((u+v)/2),show 0≤1/g by positivity]

def RealSchurBounds (T : Matrix ι ι ℝ) (g : ℝ) : Prop :=
  (∀ i,T i i≤1/g) ∧
  (∀ i j, i≠j →
    T i j=0 ∨ T j i=0 ∨
    ∃ a u v b : ℝ, T i i=a ∧ T j j=a ∧ T i j=u ∧ T j i= -v ∧
      u*v=b^2 ∧ a≥g*(a^2+b^2))

omit [Fintype ι] in
theorem schur_skew_entries (T : Matrix ι ι ℝ) {g : ℝ} (hg : 0<g)
    (hH : (symPart T).PosSemidef) (hT : RealSchurBounds T g) :
    ∀ i j, |skewPart T i j|≤1/g := by
  have hdiag (i : ι) : symPart T i i=T i i := by simp [symPart]; ring
  have hall : ∀ i,(symPart T) i i≤1/g := fun i=>(hdiag i).trans_le (hT.1 i)
  intro i j
  by_cases he : i=j
  · subst j
    simp [skewPart]
    positivity
  · have hh := psd_uniform_entry (symPart T) hH (1/g) (by positivity) hall i j
    rcases hT.2 i j he with h|h|⟨a,u,v,b,haa,hbb,hu,hv,hprod,habs⟩
    · have heq : skewPart T i j= -(symPart T i j) := by simp [symPart,skewPart,h]
      rw [heq,abs_neg]
      exact hh
    · have heq : skewPart T i j=symPart T i j := by simp [symPart,skewPart,h]
      rw [heq]
      exact hh
    · have hsq := psd_entry_square (symPart T) hH i j
      have hi : symPart T i i=a := (hdiag i).trans haa
      have hj : symPart T j j=a := (hdiag j).trans hbb
      have h0 := hH.diag_nonneg (i:=i)
      rw [hi] at h0
      rw [hi,hj] at hsq
      have hs : symPart T i j=(u-v)/2 := by simp [symPart,hu,hv]; ring
      rw [hs,←sq_abs ((u-v)/2)] at hsq
      have hab : |(u-v)/2|≤a := by nlinarith [abs_nonneg ((u-v)/2)]
      have hk : skewPart T i j=(u+v)/2 := by simp [skewPart,hu,hv]; ring
      rw [hk]
      exact real_block_skew_bound hg habs hprod hab

theorem schur_skew_norm (T : Matrix ι ι ℝ) {g c : ℝ} (hg : 0<g)
    (hH : (symPart T).PosSemidef) (hT : RealSchurBounds T g)
    (skewUnitBound : ∀ K : Matrix ι ι ℝ,
      Kᵀ= -K → (∀ i j, |K i j|≤1) → ‖K‖≤c) :
    ‖skewPart T‖≤c/g := by
  let K := g • skewPart T
  have hs : Kᵀ= -K := by
    dsimp [K]
    rw [skew_transpose,smul_neg]
  have he (i j : ι) : |K i j|≤1 := by
    have h := schur_skew_entries T hg hH hT i j
    change |g*skewPart T i j|≤1
    rw [abs_mul,abs_of_pos hg]
    have he := mul_le_mul_of_nonneg_left h hg.le
    rw [mul_one_div_cancel hg.ne'] at he
    exact he
  have h := skewUnitBound K hs he
  change ‖g • skewPart T‖≤c at h
  rw [norm_smul,Real.norm_eq_abs,abs_of_pos hg] at h
  exact (le_div_iff₀ hg).mpr (by linarith)

theorem inverse_skew_conditional_cotangent (B T : Matrix ι ι ℝ) {g : ℝ}
    (hg : 0<g) (hc : 0<Real.cot (Real.pi/(2*Fintype.card ι)))
    (hBT : B*T=1) (hTB : T*B=1) (hH : (symPart T).PosSemidef)
    (hT : RealSchurBounds T g)
    (classicalSkew : ∀ K : Matrix ι ι ℝ,
      Kᵀ= -K → (∀ i j, |K i j|≤1) →
      ‖K‖≤Real.cot (Real.pi/(2*Fintype.card ι)))
    (w : EuclideanSpace ℝ ι) (hw : (B+Bᵀ) *ᵥ w=0) :
    (g/Real.cot (Real.pi/(2*Fintype.card ι)))*‖w‖ ≤
      ‖(EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w)‖ :=
  constrained_lower B T hBT hTB w hw hg hc
    (schur_skew_norm T hg hH hT classicalSkew)

theorem reciprocal_gap (z : ℂ) (hz : z≠0) {g : ℝ} (h : g≤z⁻¹.re) :
    z.re≥g*(z.re^2+z.im^2) := by
  rw [Complex.inv_re] at h
  have hp : 0<Complex.normSq z := Complex.normSq_pos.mpr hz
  have hh := (le_div_iff₀ hp).mp h
  rw [Complex.normSq_apply] at hh
  nlinarith

omit [DecidableEq ι] in
theorem orthogonal_skew_similarity (T Q : Matrix ι ι ℝ) :
    skewPart (Qᵀ*T*Q)=Qᵀ*skewPart T*Q := by
  simp only [skewPart,Matrix.transpose_mul,Matrix.transpose_transpose,
    Matrix.mul_smul,Matrix.smul_mul]
  congr 1
  noncomm_ring

theorem orthogonal_norm (T Q : Matrix ι ι ℝ) (h1 : Qᵀ*Q=1) (h2 : Q*Qᵀ=1) :
    ‖Qᵀ*T*Q‖=‖T‖ := by
  have hQ : Q∈unitary (Matrix ι ι ℝ) := by
    apply Unitary.mem_iff.mpr
    change Qᴴ*Q=1 ∧ Q*Qᴴ=1
    simpa only [Matrix.conjTranspose_eq_transpose_of_trivial] using And.intro h1 h2
  have hQt : Qᵀ∈unitary (Matrix ι ι ℝ) := by
    apply Unitary.mem_iff.mpr
    change (Qᵀ)ᴴ*Qᵀ=1 ∧ Qᵀ*(Qᵀ)ᴴ=1
    simpa only [Matrix.conjTranspose_eq_transpose_of_trivial,Matrix.transpose_transpose] using And.intro h2 h1
  rw [CStarRing.norm_mul_mem_unitary _ hQ,CStarRing.norm_mem_unitary_mul _ hQt]

theorem inverse_skew_orthogonal_bound (B T Q : Matrix ι ι ℝ) {g c : ℝ}
    (hg : 0<g) (hc : 0<c) (hBT : B*T=1) (hTB : T*B=1)
    (hB : (B+Bᵀ).PosSemidef)
    (h1 : Qᵀ*Q=1) (h2 : Q*Qᵀ=1)
    (hT : RealSchurBounds (Qᵀ*T*Q) g)
    (classicalSkew : ∀ K : Matrix ι ι ℝ,
      Kᵀ= -K → (∀ i j, |K i j|≤1) → ‖K‖≤c)
    (w : EuclideanSpace ℝ ι) (hw : (B+Bᵀ) *ᵥ w=0) :
    (g/c)*‖w‖ ≤ ‖(EuclideanSpace.equiv ι ℝ).symm (B *ᵥ w)‖ := by
  have hTpos := inverse_accretive B T hBT hB
  have hT' : (symPart (Qᵀ*T*Q)).PosSemidef := by
    have he := hTpos.conjTranspose_mul_mul_same Q
    rw [Matrix.conjTranspose_eq_transpose_of_trivial] at he
    have he' := he.smul (show 0≤(1/2:ℝ) by norm_num)
    convert he' using 1
    simp only [symPart,Matrix.transpose_mul,Matrix.transpose_transpose]
    congr 1
    noncomm_ring
  have hk := schur_skew_norm (Qᵀ*T*Q) hg hT' hT classicalSkew
  rw [orthogonal_skew_similarity,orthogonal_norm _ _ h1 h2] at hk
  exact constrained_lower B T hBT hTB w hw hg hc hk

section Shift
variable (n : ℕ)

def shift : Matrix (Fin n) (Fin n) ℝ :=
  fun i j=>if j.val=i.val+1 then 1 else 0

theorem shift_mul_apply (A : Matrix (Fin n) (Fin n) ℝ) (i j : Fin n) :
    (shift n*A) i j=if h:i.val+1<n then A ⟨i.val+1,h⟩ j else 0 := by
  rw [Matrix.mul_apply]
  by_cases h : i.val+1<n
  · rw [dif_pos h,Finset.sum_eq_single ⟨i.val+1,h⟩]
    · simp [shift]
    · intro k hk hne
      have he : k.val≠i.val+1 := fun he=>hne (Fin.ext he)
      simp [shift,he]
    · simp
  · rw [dif_neg h]
    apply Finset.sum_eq_zero
    intro k hk
    have he : k.val≠i.val+1 := by have := k.isLt; omega
    simp [shift,he]

theorem mul_shift_apply (A : Matrix (Fin n) (Fin n) ℝ) (i j : Fin n) :
    (A*shift n) i j=if h:0<j.val then A i ⟨j.val-1,by omega⟩ else 0 := by
  rw [Matrix.mul_apply]
  by_cases h : 0<j.val
  · rw [dif_pos h,Finset.sum_eq_single ⟨j.val-1,by omega⟩]
    · simp [shift,show j.val-1+1=j.val by omega]
    · intro k hk hne
      have he : j.val≠k.val+1 := by intro he; apply hne; apply Fin.ext; change k.val=j.val-1; omega
      simp [shift,he]
    · simp
  · rw [dif_neg h]
    apply Finset.sum_eq_zero
    intro k hk
    have he : j.val≠k.val+1 := by omega
    simp [shift,he]

theorem shift_pow (k : ℕ) (i j : Fin n) :
    (shift n^k) i j=if j.val=i.val+k then 1 else 0 := by
  induction k generalizing i j with
  | zero =>
    simp [Matrix.one_apply,Fin.ext_iff,eq_comm]
  | succ k ih =>
    rw [pow_succ',shift_mul_apply]
    by_cases h : i.val+1<n
    · rw [dif_pos h,ih]
      have he : j.val=(⟨i.val+1,h⟩:Fin n).val+k ↔ j.val=i.val+(k+1) := by dsimp; omega
      simp only [he]
    · rw [dif_neg h]
      have he : j.val≠i.val+(k+1) := by have := j.isLt; omega
      rw [if_neg he]

theorem shift_nilpotent : shift n^n=0 := by
  ext i j
  rw [shift_pow]
  have he : j.val≠i.val+n := by have := j.isLt; omega
  rw [if_neg he]
  rfl

def plusInverse : Matrix (Fin n) (Fin n) ℝ := ∑ k ∈ Finset.range n, (-shift n)^k

theorem plusInverse_right : (1+shift n)*plusInverse n=1 := by
  have h := mul_geom_sum (-shift n) n
  rw [neg_pow,shift_nilpotent] at h
  simp only [mul_zero,zero_sub] at h
  have h' : -(1+shift n)*plusInverse n= -1 := by
    simpa only [plusInverse,show -shift n-1= -(1+shift n) by noncomm_ring] using h
  exact neg_injective (by simpa only [neg_mul] using h')

theorem plusInverse_left : plusInverse n*(1+shift n)=1 := by
  have h := geom_sum_mul (-shift n) n
  rw [neg_pow,shift_nilpotent] at h
  simp only [mul_zero,zero_sub] at h
  have h' : plusInverse n*(-(1+shift n))= -1 := by
    simpa only [plusInverse,show -shift n-1= -(1+shift n) by noncomm_ring] using h
  exact neg_injective (by simpa only [mul_neg] using h')

def cayleyDrift : Matrix (Fin n) (Fin n) ℝ := (1-shift n)*plusInverse n

def triangularInverse : Matrix (Fin n) (Fin n) ℝ :=
  fun i j=>if i=j then 1 else if i.val < j.val then 2 else 0

theorem triangularInverse_times_minus :
    triangularInverse n*(1-shift n)=1+shift n := by
  ext i j
  rw [Matrix.mul_sub,Matrix.mul_one,Matrix.sub_apply,mul_shift_apply]
  simp only [Matrix.add_apply,Matrix.one_apply,triangularInverse,shift]
  split_ifs <;> simp only [Fin.ext_iff] at * <;> (try omega) <;> norm_num

theorem minus_times_triangularInverse :
    (1-shift n)*triangularInverse n=1+shift n := by
  ext i j
  rw [Matrix.sub_mul,Matrix.one_mul,Matrix.sub_apply,shift_mul_apply]
  simp only [Matrix.add_apply,Matrix.one_apply,triangularInverse,shift]
  split_ifs <;> simp only [Fin.ext_iff] at * <;> (try omega) <;> norm_num

theorem cayley_inverse_left : triangularInverse n*cayleyDrift n=1 := by
  rw [cayleyDrift,←Matrix.mul_assoc,triangularInverse_times_minus,plusInverse_right]

theorem cayley_inverse_right : cayleyDrift n*triangularInverse n=1 :=
  mul_eq_one_comm.mp (cayley_inverse_left n)

theorem cayley_times_plus : cayleyDrift n*(1+shift n)=1-shift n := by
  rw [cayleyDrift,Matrix.mul_assoc,plusInverse_left,Matrix.mul_one]

theorem cayley_noise_congruence :
    (1+shift n)ᵀ*(cayleyDrift n+(cayleyDrift n)ᵀ)*(1+shift n)=
      (2:ℝ) • (1-(shift n)ᵀ*shift n) := by
  have he := congrArg Matrix.transpose (cayley_times_plus n)
  simp only [Matrix.transpose_mul,Matrix.transpose_sub,Matrix.transpose_one] at he
  calc
    _ = (1+shift n)ᵀ*cayleyDrift n*(1+shift n)+(1+shift n)ᵀ*(cayleyDrift n)ᵀ*(1+shift n) := by noncomm_ring
    _ = _ := by
      rw [Matrix.mul_assoc _ (cayleyDrift n) _,cayley_times_plus,he,Matrix.transpose_add,Matrix.transpose_one]
      rw [two_smul]
      noncomm_ring

def transitiveSkew : Matrix (Fin n) (Fin n) ℝ :=
  fun i j=>if i.val<j.val then 1 else if j.val < i.val then -1 else 0

theorem inverse_sym_ones : symPart (triangularInverse n)=fun _ _=>1 := by
  ext i j
  simp [symPart,triangularInverse,Fin.ext_iff]
  split_ifs <;> (try omega) <;> norm_num

theorem inverse_skew_transitive : skewPart (triangularInverse n)=transitiveSkew n := by
  ext i j
  simp [skewPart,triangularInverse,transitiveSkew,Fin.ext_iff]
  split_ifs <;> (try omega) <;> norm_num

def firstVector : Fin n→ℝ := fun i=>if i.val=0 then 1 else 0

theorem shift_defect_rank_one :
    1-(shift n)ᵀ*shift n=Matrix.vecMulVec (firstVector n) (firstVector n) := by
  ext i j
  rw [Matrix.sub_apply,mul_shift_apply]
  simp only [Matrix.one_apply,Matrix.vecMulVec_apply,firstVector,Matrix.transpose_apply,shift]
  split_ifs <;> simp only [Fin.ext_iff] at * <;> (try omega) <;> norm_num

def noiseVector : Fin n→ℝ := (plusInverse n)ᵀ *ᵥ firstVector n

theorem cayley_noise_rank_one_identity :
    cayleyDrift n+(cayleyDrift n)ᵀ= (2:ℝ) • Matrix.vecMulVec (noiseVector n) (noiseVector n) := by
  have h := cayley_noise_congruence n
  rw [shift_defect_rank_one] at h
  have ht : (plusInverse n)ᵀ*(1+shift n)ᵀ=1 := by
    rw [←Matrix.transpose_mul,plusInverse_right,Matrix.transpose_one]
  have he := congrArg (fun A=> (plusInverse n)ᵀ*A*plusInverse n) h
  change (plusInverse n)ᵀ*((1+shift n)ᵀ*(cayleyDrift n+(cayleyDrift n)ᵀ)*(1+shift n))*plusInverse n =
    (plusInverse n)ᵀ*((2:ℝ) • Matrix.vecMulVec (firstVector n) (firstVector n))*plusInverse n at he
  have hl : (plusInverse n)ᵀ*((1+shift n)ᵀ*(cayleyDrift n+(cayleyDrift n)ᵀ)*(1+shift n))*plusInverse n =
    cayleyDrift n+(cayleyDrift n)ᵀ := by
    calc
      _ = ((plusInverse n)ᵀ*(1+shift n)ᵀ)*(cayleyDrift n+(cayleyDrift n)ᵀ)*((1+shift n)*plusInverse n) := by noncomm_ring
      _ = _ := by rw [ht,plusInverse_right,Matrix.one_mul,Matrix.mul_one]
  rw [hl,Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_vecMulVec,Matrix.vecMulVec_mul,←Matrix.mulVec_transpose] at he
  exact he

theorem cayley_accretive : (cayleyDrift n+(cayleyDrift n)ᵀ).PosSemidef := by
  rw [cayley_noise_rank_one_identity]
  have h := Matrix.posSemidef_vecMulVec_self_star (noiseVector n)
  have h' : (Matrix.vecMulVec (noiseVector n) (noiseVector n)).PosSemidef := by simpa using h
  exact h'.smul (by norm_num : 0≤(2:ℝ))

theorem cayley_noise_nonzero (hn : 0<n) : noiseVector n≠0 := by
  intro he
  have ht : (1+shift n)ᵀ*(plusInverse n)ᵀ=1 := by
    rw [←Matrix.transpose_mul,plusInverse_left,Matrix.transpose_one]
  have hh : (1+shift n)ᵀ *ᵥ noiseVector n=firstVector n := by
    rw [noiseVector,Matrix.mulVec_mulVec,ht,Matrix.one_mulVec]
  rw [he,Matrix.mulVec_zero] at hh
  have h0 := congrFun hh (⟨0,hn⟩:Fin n)
  simp [firstVector] at h0

theorem neg_shift_pow (k : ℕ) (i j : Fin n) :
    ((-shift n)^k) i j=if j.val=i.val+k then (-1:ℝ)^k else 0 := by
  induction k generalizing i j with
  | zero => simp [Matrix.one_apply,Fin.ext_iff,eq_comm]
  | succ k ih =>
    rw [pow_succ',neg_mul,Matrix.neg_apply,shift_mul_apply]
    by_cases h : i.val+1<n
    · rw [dif_pos h,ih]
      have he : j.val=(⟨i.val+1,h⟩:Fin n).val+k ↔ j.val=i.val+(k+1) := by dsimp; omega
      simp only [he]
      split_ifs <;> simp [pow_succ]
    · rw [dif_neg h]
      have he : j.val≠i.val+(k+1) := by have := j.isLt; omega
      rw [if_neg he,neg_zero]

theorem plusInverse_upper (i j : Fin n) (h : j.val < i.val) :
    plusInverse n i j=0 := by
  unfold plusInverse
  rw [Matrix.sum_apply]
  apply Finset.sum_eq_zero
  intro k hk
  rw [neg_shift_pow,if_neg (by omega)]

theorem plusInverse_diag (i : Fin n) : plusInverse n i i=1 := by
  unfold plusInverse
  rw [Matrix.sum_apply,Finset.sum_eq_single 0]
  · simp
  · intro k hk hne
    rw [neg_shift_pow,if_neg (by omega)]
  · intro h
    exact False.elim (h (Finset.mem_range.mpr (by have := i.isLt; omega)))

theorem cayley_upper (i j : Fin n) (h : j.val < i.val) :
    cayleyDrift n i j=0 := by
  rw [cayleyDrift,Matrix.sub_mul,Matrix.one_mul,Matrix.sub_apply,plusInverse_upper n i j h,shift_mul_apply]
  split_ifs with he
  · rw [plusInverse_upper]
    · simp
    · change j.val < i.val+1
      omega
  · simp

theorem cayley_diag (i : Fin n) : cayleyDrift n i i=1 := by
  rw [cayleyDrift,Matrix.sub_mul,Matrix.one_mul,Matrix.sub_apply,plusInverse_diag,shift_mul_apply]
  split_ifs with he
  · rw [plusInverse_upper]
    · simp
    · change i.val < i.val+1
      omega
  · simp

theorem cayley_charpoly :
    (cayleyDrift n).charpoly=(Polynomial.X-1)^n := by
  rw [Matrix.charpoly_of_upperTriangular]
  · simp only [cayley_diag,Polynomial.C_1,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  · intro i j h
    exact cayley_upper n i j h

end Shift
end
end GaussianCayley

#print axioms GaussianCayley.parts_add
#print axioms GaussianCayley.skew_transpose
#print axioms GaussianCayley.inverse_sym_congruence
#print axioms GaussianCayley.inverse_accretive
#print axioms GaussianCayley.constrained_inverse_skew
#print axioms GaussianCayley.constrained_norm
#print axioms GaussianCayley.constrained_lower
#print axioms GaussianCayley.psd_entry_square
#print axioms GaussianCayley.psd_uniform_entry
#print axioms GaussianCayley.real_block_skew_bound
#print axioms GaussianCayley.schur_skew_entries
#print axioms GaussianCayley.schur_skew_norm
#print axioms GaussianCayley.inverse_skew_conditional_cotangent
#print axioms GaussianCayley.reciprocal_gap
#print axioms GaussianCayley.orthogonal_skew_similarity
#print axioms GaussianCayley.orthogonal_norm
#print axioms GaussianCayley.inverse_skew_orthogonal_bound
#print axioms GaussianCayley.shift_mul_apply
#print axioms GaussianCayley.mul_shift_apply
#print axioms GaussianCayley.shift_pow
#print axioms GaussianCayley.shift_nilpotent
#print axioms GaussianCayley.plusInverse_right
#print axioms GaussianCayley.plusInverse_left
#print axioms GaussianCayley.triangularInverse_times_minus
#print axioms GaussianCayley.minus_times_triangularInverse
#print axioms GaussianCayley.cayley_inverse_left
#print axioms GaussianCayley.cayley_inverse_right
#print axioms GaussianCayley.cayley_times_plus
#print axioms GaussianCayley.cayley_noise_congruence
#print axioms GaussianCayley.inverse_sym_ones
#print axioms GaussianCayley.inverse_skew_transitive
#print axioms GaussianCayley.shift_defect_rank_one
#print axioms GaussianCayley.cayley_noise_rank_one_identity
#print axioms GaussianCayley.cayley_accretive
#print axioms GaussianCayley.cayley_noise_nonzero
#print axioms GaussianCayley.neg_shift_pow
#print axioms GaussianCayley.plusInverse_upper
#print axioms GaussianCayley.plusInverse_diag
#print axioms GaussianCayley.cayley_upper
#print axioms GaussianCayley.cayley_diag
#print axioms GaussianCayley.cayley_charpoly
