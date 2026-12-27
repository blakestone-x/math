import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Tactic

open Polynomial Finset
namespace CircumballCoefficient
noncomputable section

def a (g : ℝ[X]) (d j : ℕ) : ℝ := (g^j).coeff d

def chooseR (n j : ℕ) : ℝ := n.choose j

theorem a_zero (g : ℝ[X]) (d : ℕ) (hd : 0<d) : a g d 0=0 := by
  simp [a,coeff_one,hd.ne']

theorem a_high (g : ℝ[X]) (h0 : g.coeff 0=0) (d j : ℕ) (h : d<j) :
    a g d j=0 := by
  obtain ⟨p,hp⟩ := X_dvd_iff.mpr h0
  rw [a,hp,mul_pow,coeff_X_pow_mul',if_neg (not_le.mpr h)]

theorem chooseR_high (n j : ℕ) (h : n<j) : chooseR n j=0 := by
  simp [chooseR,Nat.choose_eq_zero_of_lt h]

theorem chooseR_weight (n j : ℕ) :
    ((n:ℝ)-1)*chooseR n j =
      ((j:ℝ)-1)*chooseR n j + (j+1:ℝ)*chooseR n (j+1) := by
  by_cases h : j≤n
  · have hh := Nat.choose_succ_right_eq n j
    have hcast : (n.choose (j+1):ℝ)*((j:ℝ)+1) = (n.choose j:ℝ)*((n:ℝ)-j) := by
      exact_mod_cast hh
    unfold chooseR
    linarith [hcast]
  · have hn : n<j := Nat.lt_of_not_ge h
    rw [chooseR_high n j hn,chooseR_high n (j+1) (by omega)]
    ring

theorem coeff_power_binomial (g : ℝ[X]) (h0 : g.coeff 0=0) (d n : ℕ) :
    ((1+g)^n).coeff d = ∑ j ∈ range (d+1), chooseR n j * a g d j := by
  rw [add_comm,add_pow,finset_sum_coeff]
  simp only [one_pow,mul_one]
  have he : (∑ j ∈ range (n+1), (g^j*(n.choose j : ℝ[X])).coeff d) =
      ∑ j ∈ range (n+1),chooseR n j*a g d j := by
    apply sum_congr rfl
    intro j hj
    rw [← map_natCast (C : ℝ →+* ℝ[X]),coeff_mul_C]
    simp [chooseR,a,mul_comm]
  rw [he]
  by_cases h : n≤d
  · apply sum_subset (range_mono (by omega))
    intro j hj hnj
    have hn : n<j := by simp at hnj; omega
    simp [chooseR_high n j hn]
  · symm
    apply sum_subset (range_mono (by omega))
    intro j hj hdj
    have hdd : d<j := by simp at hdj; omega
    simp [a_high g h0 d j hdd]

def m (g : ℝ[X]) (d q : ℕ) : ℝ :=
  (q:ℝ)*a g d (q+1)+(q+1:ℝ)*a g d q

theorem binomial_support_identity (g : ℝ[X]) (h0 : g.coeff 0=0)
    (d n : ℕ) (hd : 0<d) :
    ((n:ℝ)-1)*((1+g)^n).coeff d =
      ∑ q ∈ range (d+1), chooseR n (q+1)*m g d q := by
  rw [coeff_power_binomial g h0,mul_sum]
  have he (j : ℕ) : ((n:ℝ)-1)*(chooseR n j*a g d j) =
      ((j:ℝ)-1)*chooseR n j*a g d j+(j+1:ℝ)*chooseR n (j+1)*a g d j := by
    rw [← mul_assoc,chooseR_weight]; ring
  simp_rw [he,sum_add_distrib]
  have hshift :
      (∑ j ∈ range (d+1), ((j:ℝ)-1)*chooseR n j*a g d j) =
      ∑ q ∈ range (d+1), (q:ℝ)*chooseR n (q+1)*a g d (q+1) := by
    rw [sum_range_succ']
    simp only [a_zero g d hd,mul_zero,add_zero,Nat.cast_add,Nat.cast_one,add_sub_cancel_right]
    rw [sum_range_succ,a_high g h0 d (d+1) (by omega),mul_zero,add_zero]
  rw [hshift,← sum_add_distrib]
  apply sum_congr rfl
  intro q hq
  unfold m
  ring

theorem triangular_coeff_unique (d : ℕ) (u v : ℕ→ℝ) (h0 : u 0=v 0)
    (h : ∀ n, 2≤n → n≤d+1 →
      ∑ q ∈ range (d+1), chooseR n (q+1)*u q =
      ∑ q ∈ range (d+1), chooseR n (q+1)*v q) :
    ∀ q≤d, u q=v q := by
  intro q
  induction q using Nat.strong_induction_on with
  | h q ih =>
    intro hq
    by_cases hq0 : q=0
    · simpa [hq0] using h0
    · have hn : 2≤q+1 := by omega
      have hh := h (q+1) hn (by omega)
      have hu : (∑ j ∈ range (d+1), chooseR (q+1) (j+1)*u j) =
          ∑ j ∈ range (q+1), chooseR (q+1) (j+1)*u j := by
        symm
        apply sum_subset (range_mono (by omega))
        intro j hj hnj
        have hhigh : q+1<j+1 := by simp at hnj; omega
        simp [chooseR_high _ _ hhigh]
      have hv : (∑ j ∈ range (d+1), chooseR (q+1) (j+1)*v j) =
          ∑ j ∈ range (q+1), chooseR (q+1) (j+1)*v j := by
        symm
        apply sum_subset (range_mono (by omega))
        intro j hj hnj
        have hhigh : q+1<j+1 := by simp at hnj; omega
        simp [chooseR_high _ _ hhigh]
      rw [hu,hv,sum_range_succ,sum_range_succ] at hh
      have hprev : (∑ j ∈ range q, chooseR (q+1) (j+1)*u j) =
          ∑ j ∈ range q, chooseR (q+1) (j+1)*v j := by
        apply sum_congr rfl
        intro j hj
        have hjlt : j<q := mem_range.mp hj
        rw [ih j hjlt (by omega)]
      rw [hprev] at hh
      simp [chooseR] at hh
      linarith

theorem actual_coefficient_inversion (g : ℝ[X]) (h0 : g.coeff 0=0) (d : ℕ) (hd : 0<d)
    (M : ℕ→ℝ) (hm0 : M 0=0)
    (h : ∀ n, 2≤n → n≤d+1 → ∑ q ∈ range (d+1),chooseR n (q+1)*M q =
      ((n:ℝ)-1)*((1+g)^n).coeff d) :
    ∀ q≤d, M q=m g d q := by
  apply triangular_coeff_unique d M (m g d)
  · simp [m,hm0,a_zero g d hd]
  · intro n hn hn'
    rw [h n hn hn',binomial_support_identity g h0 d n hd]

def κ (j : ℕ) : ℝ := Real.pi ^ ((j:ℝ)/2) / Real.Gamma (1+(j:ℝ)/2)

theorem κ_pos (j : ℕ) : 0<κ j := by
  unfold κ
  positivity

theorem κ_zero : κ 0=1 := by simp [κ,Real.Gamma_one]
theorem κ_one : κ 1=2 := by
  unfold κ
  norm_num
  rw [show (3:ℝ)/2=1/2+1 by ring,Real.Gamma_add_one (by norm_num : (1:ℝ)/2≠0),Real.Gamma_one_half_eq,
    ← Real.sqrt_eq_rpow]
  have h : Real.sqrt Real.pi ≠ 0 := by positivity
  field_simp
theorem κ_two : κ 2=Real.pi := by norm_num [κ,Real.Gamma_add_one (by norm_num : (1:ℝ)≠0),Real.Gamma_one]

def f (d : ℕ) : ℝ[X] :=
    ∑ j ∈ range (d+1), monomial j (κ (d-j)/((j.factorial:ℝ)*κ j))

def g (d : ℕ) : ℝ[X] := C (κ d)⁻¹ * f d - 1

theorem f_coeff (d j : ℕ) :
    (f d).coeff j = if j≤d then κ (d-j)/((j.factorial:ℝ)*κ j) else 0 := by
  unfold f
  rw [finset_sum_coeff]
  by_cases h : j≤d
  · rw [if_pos h,sum_eq_single j]
    · simp
    · intro b hb hbj
      simp [coeff_monomial,hbj]
    · simp [Nat.lt_succ_of_le h]
  · rw [if_neg h]
    apply sum_eq_zero
    intro i hi
    have hi' : i≤d := by simpa using hi
    have hn : i≠j := by omega
    simp [coeff_monomial,hn]

theorem g_zero (d : ℕ) : (g d).coeff 0=0 := by
  unfold g
  rw [coeff_sub,coeff_C_mul,f_coeff,if_pos (Nat.zero_le _)]
  simp [κ_zero,ne_of_gt (κ_pos d)]

theorem g_coeff_pos (d j : ℕ) (hj : 0<j) (hd : j≤d) :
    (g d).coeff j = κ (d-j)/((κ d)*(j.factorial:ℝ)*κ j) ∧ 0<(g d).coeff j := by
  have h := κ_pos d
  have hj' := κ_pos j
  have h' := κ_pos (d-j)
  have hf : (j.factorial:ℝ)>0 := by exact_mod_cast Nat.factorial_pos j
  have he : (g d).coeff j = κ (d-j)/(κ d*(j.factorial:ℝ)*κ j) := by
    unfold g
    rw [coeff_sub,coeff_C_mul,f_coeff,if_pos hd,coeff_one,if_neg hj.ne']
    field_simp
    ring
  exact ⟨he,by rw [he]; positivity⟩

theorem g_coeff_nonneg (d j : ℕ) : 0≤(g d).coeff j := by
  by_cases h : j=0
  · simp [h,g_zero]
  · by_cases h' : j≤d
    · exact (g_coeff_pos d j (by omega) h').2.le
    · simp [g,coeff_sub,coeff_C_mul,f_coeff,coeff_one,h,h']

theorem coeff_mul_nonneg (p q : ℝ[X]) (hp : ∀ j, 0≤p.coeff j) (hq : ∀ j, 0≤q.coeff j) (j : ℕ) :
    0≤(p*q).coeff j := by
  rw [coeff_mul]
  exact sum_nonneg fun i _ => mul_nonneg (hp i.1) (hq i.2)

theorem a_nonneg (d j : ℕ) : 0≤a (g d) d j := by
  have h : ∀ j k : ℕ, 0≤((g d)^j).coeff k := by
    intro j
    induction j with
    | zero => intro k; simp [coeff_one]; split <;> norm_num
    | succ j ih =>
      intro k
      rw [pow_succ]
      exact coeff_mul_nonneg _ _ ih (g_coeff_nonneg d) _
  exact h j d

theorem m_nonneg (d q : ℕ) : 0≤m (g d) d q := by
  unfold m
  have h := a_nonneg d q
  have h' := a_nonneg d (q+1)
  positivity

theorem coeff_g_power_positive (d n : ℕ) (hd : 0<d) (hn : 0<n) :
    0<((1+g d)^n).coeff d := by
  rw [coeff_power_binomial _ (g_zero d)]
  apply sum_pos'
  · intro j hj
    have ha := a_nonneg d j
    unfold chooseR
    positivity
  · refine ⟨1,mem_range.mpr (by omega),?_⟩
    have hc := (g_coeff_pos d d hd le_rfl).2
    simp [chooseR,a]
    positivity

def probabilityFormula (d n : ℕ) : ℝ :=
    (d.factorial:ℝ)*κ d^2*((1+g d)^n).coeff d / chooseR (d*n) d

def supportWeight (d n q : ℕ) : ℝ :=
    chooseR n (q+1)*m (g d) d q / (((n:ℝ)-1)*((1+g d)^n).coeff d)

theorem supportWeight_nonneg (d n q : ℕ) (hd : 0<d) (hn : 2≤n) :
    0≤supportWeight d n q := by
  unfold supportWeight chooseR
  have ha := m_nonneg d q
  have hc := coeff_g_power_positive d n hd (by omega)
  have hh : (1:ℝ)≤n := by exact_mod_cast (by omega : 1≤n)
  exact div_nonneg (mul_nonneg (by positivity) ha) (mul_nonneg (sub_nonneg.mpr hh) hc.le)

theorem supportWeight_total (d n : ℕ) (hd : 0<d) (hn : 2≤n) :
    ∑ q ∈ range (d+1), supportWeight d n q = 1 := by
  unfold supportWeight
  rw [← sum_div,← binomial_support_identity (g d) (g_zero d) d n hd]
  have hc := coeff_g_power_positive d n hd (by omega)
  have hh : (1:ℝ)<n := by exact_mod_cast (by omega : 1<n)
  exact div_self (ne_of_gt (mul_pos (sub_pos.mpr hh) hc))

def bFactor (d q : ℕ) : ℝ :=
  (∏ i ∈ range q, ((d-q+i+1:ℕ):ℝ)*κ (d-q+i+1)) /
    (∏ i ∈ range q, ((i+1:ℕ):ℝ)*κ (i+1))

theorem bFactor_pos (d q : ℕ) : 0<bFactor d q := by
  unfold bFactor
  exact div_pos (prod_pos (fun i hi => mul_pos (by positivity) (κ_pos _)))
    (prod_pos (fun i hi => mul_pos (by positivity) (κ_pos _)))

def momentFormula (d q : ℕ) : ℝ :=
  (d:ℝ)*d.factorial*κ d^(q+2)*m (g d) d q /
    (bFactor d q*(q.factorial:ℝ)^(d-q+1))

def normalizedMoment (d q : ℕ) (M : ℕ→ℝ) : ℝ :=
  bFactor d q * (q.factorial:ℝ)^(d-q+1)*M q /
    ((d:ℝ)*d.factorial*κ d^(q+2))

theorem moment_inversion (d : ℕ) (hd : 0<d) (M : ℕ→ℝ) (hm0 : M 0=0)
    (h : ∀ n, 2≤n → n≤d+1 →
      ∑ q ∈ range (d+1), chooseR n (q+1)*normalizedMoment d q M =
        ((n:ℝ)-1)*((1+g d)^n).coeff d) :
    ∀ q≤d, M q=momentFormula d q := by
  have hm : normalizedMoment d 0 M=0 := by simp [normalizedMoment,hm0]
  have h_inv := actual_coefficient_inversion (g d) (g_zero d) d hd (normalizedMoment d · M) hm h
  intro q hq
  have he := h_inv q hq
  unfold normalizedMoment at he
  unfold momentFormula
  have hκ := κ_pos d
  have hb := bFactor_pos d q
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hfac : 0<(q.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos q
  have hdf : 0<(d.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos d
  field_simp at he ⊢
  nlinarith only [he]

theorem coeff_top_power (p : ℝ[X]) (h0 : p.coeff 0=0) (d : ℕ) :
    a p d d=(p.coeff 1)^d := by
  obtain ⟨u,hu⟩ := X_dvd_iff.mpr h0
  rw [a,hu,mul_pow,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self]
  rw [coeff_X_mul]
  rw [← constantCoeff_apply,map_pow,constantCoeff_apply]

theorem g_linear_coeff (d : ℕ) (hd : 0<d) :
    (g d).coeff 1=κ (d-1)/(2*κ d) := by
  rw [(g_coeff_pos d 1 (by norm_num) (by omega)).1,κ_one]
  norm_num
  ring

theorem m_top (d : ℕ) (hd : 0<d) :
    m (g d) d d = (d+1:ℝ)*(κ (d-1)/(2*κ d))^d := by
  unfold m
  rw [a_high _ (g_zero d) d (d+1) (by omega),mul_zero,zero_add,coeff_top_power _ (g_zero d),g_linear_coeff d hd]

theorem bFactor_diag (d : ℕ) : bFactor d d=1 := by
  unfold bFactor
  simp only [Nat.sub_self,zero_add]
  rw [div_self]
  exact ne_of_gt (prod_pos fun _ _ => mul_pos (by positivity) (κ_pos _))

theorem moment_top (d : ℕ) (hd : 0<d) :
    momentFormula d d=(d:ℝ)*(d+1)*κ d^2*(κ (d-1)/2)^d := by
  unfold momentFormula
  rw [m_top d hd,bFactor_diag,Nat.sub_self,zero_add,pow_one,one_mul]
  have hκ := κ_pos d
  have hf : 0<(d.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos d
  rw [show κ (d-1)/(2*κ d)=(κ (d-1)/2)/κ d by ring,div_pow,pow_add]
  field_simp

theorem a_one_dim_1 : a (g 1) 1 1=1/4 := by
  rw [a,pow_one,(g_coeff_pos 1 1 (by decide) (by decide)).1,κ_one]
  norm_num [κ_zero]

theorem a_one_dim_2 : a (g 2) 2 1=1/(2*Real.pi^2) := by
  rw [a,pow_one,(g_coeff_pos 2 2 (by decide) (by decide)).1,κ_two]
  norm_num [κ_zero]
  ring

theorem a_two_dim_2 : a (g 2) 2 2=1/Real.pi^2 := by
  rw [coeff_top_power _ (g_zero 2),g_linear_coeff 2 (by decide),κ_one,κ_two]
  ring

theorem coeff_one_dim (n : ℕ) :
    ((1+g 1)^n).coeff 1=(n:ℝ)/4 := by
  rw [coeff_power_binomial _ (g_zero 1)]
  norm_num [sum_range_succ,a_zero _ 1 (by decide),a_one_dim_1,chooseR]
  ring

theorem coeff_two_dim (n : ℕ) :
    ((1+g 2)^n).coeff 2=(n:ℝ)^2/(2*Real.pi^2) := by
  rw [coeff_power_binomial _ (g_zero 2)]
  norm_num [sum_range_succ,a_zero _ 2 (by decide),a_one_dim_2,a_two_dim_2,chooseR,Nat.cast_choose_two]
  have hπ : Real.pi≠0 := by positivity
  field_simp
  ring

theorem probability_one_dim (n : ℕ) (hn : 0<n) : probabilityFormula 1 n=1 := by
  unfold probabilityFormula
  rw [κ_one,coeff_one_dim]
  simp [chooseR]
  have hn' : (n:ℝ)≠0 := by exact_mod_cast hn.ne'
  field_simp
  norm_num

theorem probability_two_dim (n : ℕ) (hn : 0<n) : probabilityFormula 2 n=(n:ℝ)/(2*n-1) := by
  unfold probabilityFormula
  rw [κ_two,coeff_two_dim]
  norm_num [chooseR,Nat.cast_choose_two]
  have hp : Real.pi≠0 := by positivity
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hn'' : (1:ℝ)≤n := by exact_mod_cast (show 1≤n by omega)
  have hh : 2*(n:ℝ)-1≠0 := by linarith
  field_simp

def criticalFormula (d q : ℕ) : ℝ :=
  (d.factorial:ℝ)*κ d^2*Real.Gamma q/((q+1).factorial:ℝ)*m (g d) d q

theorem critical_two_dim_edge : criticalFormula 2 1 = 2 := by
  unfold criticalFormula m
  rw [κ_two,a_one_dim_2,a_two_dim_2]
  norm_num [Real.Gamma_one]
  have hπ : Real.pi≠0 := by positivity
  field_simp
  ring

theorem critical_two_dim_triangle : criticalFormula 2 2 = 1 := by
  unfold criticalFormula m
  rw [κ_two,a_two_dim_2,a_high _ (g_zero 2) 2 3 (by decide)]
  norm_num [Real.Gamma_add_one (by norm_num : (1:ℝ)≠0),Real.Gamma_one]
  have hπ : Real.pi≠0 := by positivity
  field_simp
  ring

theorem f_eq_normalized (d : ℕ) : f d = C (κ d)*(1+g d) := by
  unfold g
  have hh : κ d*(κ d)⁻¹=1 := mul_inv_cancel₀ (ne_of_gt (κ_pos d))
  ring_nf
  rw [← C_mul,hh,C_1,one_mul]

theorem normalizing_coeff (d n j : ℕ) :
    ((f d)^n).coeff j=κ d^n*((1+g d)^n).coeff j := by
  rw [f_eq_normalized d,mul_pow,← map_pow,coeff_C_mul]

def coefficientIter (d : ℕ) : ℕ → ℕ → ℝ
  | 0, j => if j=0 then 1 else 0
  | n+1, j => ∑ i ∈ range (j+1), coefficientIter d n i * (f d).coeff (j-i)

theorem coefficientIter_eq (d n j : ℕ) :
    coefficientIter d n j=((f d)^n).coeff j := by
  induction n generalizing j with
  | zero => simp [coefficientIter,coeff_one]
  | succ n ih =>
    rw [coefficientIter,pow_succ,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    apply sum_congr rfl
    intro i hi
    rw [ih]

def quotientFactor (d n : ℕ) : ℝ := (d.factorial:ℝ)*κ d*((f d)^n).coeff d

theorem quotientFactor_iterated (d n : ℕ) :
    quotientFactor d n=(d.factorial:ℝ)*κ d*coefficientIter d n d := by
  rw [coefficientIter_eq]
  rfl

theorem probability_normalized (d n : ℕ) :
    probabilityFormula d n=quotientFactor d n/(κ d^(n-1)*chooseR (d*n) d) := by
  by_cases h : n=0
  · subst n
    by_cases hd : d=0
    · subst d
      norm_num [probabilityFormula,quotientFactor,κ_zero,chooseR]
    · simp [probabilityFormula,quotientFactor,coeff_one,hd]
  · unfold probabilityFormula quotientFactor
    rw [normalizing_coeff]
    have hκ := κ_pos d
    have he : κ d^n=κ d^(n-1)*κ d := by
      exact (congrArg (fun k : ℕ => κ d^k) (show n=(n-1)+1 by omega)).trans (pow_succ _ _)
    rw [he]
    field_simp

def rawMoment (d q : ℕ) (M : ℕ→ℝ) : ℝ :=
  bFactor d q*(q.factorial:ℝ)^(d-q+1)*M q / κ d^(q+1)

theorem rawMoment_factor (d q : ℕ) (hd : 0<d) (M : ℕ→ℝ) :
    rawMoment d q M=((d:ℝ)*d.factorial*κ d)*normalizedMoment d q M := by
  unfold rawMoment normalizedMoment
  have hκ := κ_pos d
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hf : 0<(d.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos d
  have he : κ d^(q+2)=κ d^(q+1)*κ d := pow_succ _ _
  rw [he]
  field_simp

theorem source_raw_inversion (d : ℕ) (hd : 0<d) (M : ℕ→ℝ) (hM : M 0=0)
    (h : ∀ n, 2≤n → n≤d+1 →
      ∑ q ∈ range (d+1), chooseR n (q+1)*rawMoment d q M =
      ((d:ℝ)*d.factorial*κ d)*((n:ℝ)-1)*((1+g d)^n).coeff d) :
    ∀ q≤d, M q=momentFormula d q := by
  apply moment_inversion d hd M hM
  intro n hn hn'
  have hh := h n hn hn'
  simp_rw [rawMoment_factor d _ hd M] at hh
  have he (q : ℕ) : chooseR n (q+1)*((d:ℝ)*d.factorial*κ d*normalizedMoment d q M)=
      ((d:ℝ)*d.factorial*κ d)*(chooseR n (q+1)*normalizedMoment d q M) := by ring
  simp_rw [he,← mul_sum] at hh
  have hκ := κ_pos d
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hf : 0<(d.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos d
  exact (mul_left_cancel₀ (by positivity : (d:ℝ)*d.factorial*κ d ≠ 0))
    (by simpa only [mul_assoc] using hh)

theorem critical_from_moment (d q : ℕ) (hd : 0<d) :
    bFactor d q*(q.factorial:ℝ)^(d-q+1)*Real.Gamma q*momentFormula d q /
      ((d:ℝ)*((q+1).factorial:ℝ)*κ d^q) = criticalFormula d q := by
  unfold momentFormula criticalFormula
  have hκ := κ_pos d
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hb := bFactor_pos d q
  have hq : 0<(q.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos q
  have hq' : 0<((q+1).factorial:ℝ) := by exact_mod_cast Nat.factorial_pos (q+1)
  rw [pow_add]
  field_simp
  ring

end
end CircumballCoefficient

#print axioms CircumballCoefficient.a_zero
#print axioms CircumballCoefficient.a_high
#print axioms CircumballCoefficient.chooseR_high
#print axioms CircumballCoefficient.chooseR_weight
#print axioms CircumballCoefficient.coeff_power_binomial
#print axioms CircumballCoefficient.binomial_support_identity
#print axioms CircumballCoefficient.triangular_coeff_unique
#print axioms CircumballCoefficient.actual_coefficient_inversion
#print axioms CircumballCoefficient.f_coeff
#print axioms CircumballCoefficient.g_zero
#print axioms CircumballCoefficient.g_coeff_pos
#print axioms CircumballCoefficient.g_coeff_nonneg
#print axioms CircumballCoefficient.coeff_mul_nonneg
#print axioms CircumballCoefficient.a_nonneg
#print axioms CircumballCoefficient.m_nonneg
#print axioms CircumballCoefficient.coeff_g_power_positive
#print axioms CircumballCoefficient.supportWeight_nonneg
#print axioms CircumballCoefficient.supportWeight_total
#print axioms CircumballCoefficient.bFactor_pos
#print axioms CircumballCoefficient.moment_inversion
#print axioms CircumballCoefficient.coeff_top_power
#print axioms CircumballCoefficient.g_linear_coeff
#print axioms CircumballCoefficient.m_top
#print axioms CircumballCoefficient.bFactor_diag
#print axioms CircumballCoefficient.moment_top
#print axioms CircumballCoefficient.a_one_dim_1
#print axioms CircumballCoefficient.a_one_dim_2
#print axioms CircumballCoefficient.a_two_dim_2
#print axioms CircumballCoefficient.coeff_one_dim
#print axioms CircumballCoefficient.coeff_two_dim
#print axioms CircumballCoefficient.probability_one_dim
#print axioms CircumballCoefficient.probability_two_dim
#print axioms CircumballCoefficient.critical_two_dim_edge
#print axioms CircumballCoefficient.critical_two_dim_triangle
#print axioms CircumballCoefficient.f_eq_normalized
#print axioms CircumballCoefficient.normalizing_coeff
#print axioms CircumballCoefficient.coefficientIter_eq
#print axioms CircumballCoefficient.quotientFactor_iterated
#print axioms CircumballCoefficient.probability_normalized
#print axioms CircumballCoefficient.rawMoment_factor
#print axioms CircumballCoefficient.source_raw_inversion
#print axioms CircumballCoefficient.critical_from_moment
#print axioms CircumballCoefficient.κ_pos
#print axioms CircumballCoefficient.κ_zero
#print axioms CircumballCoefficient.κ_one
#print axioms CircumballCoefficient.κ_two
