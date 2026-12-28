import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Tactic

open Unitary
open scoped BigOperators Matrix ComplexConjugate ComplexOrder
noncomputable section
namespace CoolingMoments

variable {J R C : Type*} [Fintype J] [Fintype R] [Fintype C]

def moment (A B : Matrix R C ℂ) : ℂ := Matrix.trace (Bᴴ * A)

theorem moment_left_combination (A : J → Matrix R C ℂ) (c : J → ℂ) (B : Matrix R C ℂ) :
    moment (∑ i, c i • A i) B = ∑ i, c i * moment (A i) B := by
  simp [moment,Matrix.mul_sum,Matrix.mul_smul,Matrix.trace_sum,Matrix.trace_smul]

theorem moment_right_combination (A : J → Matrix R C ℂ) (c : J → ℂ) (B : Matrix R C ℂ) :
    moment B (∑ i, c i • A i) = ∑ i, star (c i) * moment B (A i) := by
  simp [moment,Matrix.conjTranspose_sum,Matrix.conjTranspose_smul,Matrix.sum_mul,
    Matrix.smul_mul,Matrix.trace_sum,Matrix.trace_smul]

theorem moment_self_zero_iff (A : Matrix R C ℂ) : moment A A = 0 ↔ A = 0 := by
  exact Matrix.trace_conjTranspose_mul_self_eq_zero_iff

theorem gram_relation_transfer {R' C' : Type*} [Fintype R'] [Fintype C']
    (A : J → Matrix R C ℂ) (B : J → Matrix R' C' ℂ) (c : J → ℂ)
    (k : ℂ) (hk : k ≠ 0) (h : ∀ i j, moment (A i) (A j) = k * moment (B i) (B j)) :
    (∑ i, c i • A i) = 0 ↔ (∑ i, c i • B i) = 0 := by
  have he : moment (∑ i, c i • A i) (∑ i, c i • A i) =
      k * moment (∑ i, c i • B i) (∑ i, c i • B i) := by
    rw [moment_left_combination,moment_left_combination]
    simp_rw [moment_right_combination,h]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [← moment_self_zero_iff,← moment_self_zero_iff,he,mul_eq_zero]
  simp [hk]

variable {N : Type*} [Fintype N] [DecidableEq N]

def unitary (U : Matrix N N ℂ) : Prop := Uᴴ * U = 1 ∧ U * Uᴴ = 1

theorem unitary_one : unitary (1 : Matrix N N ℂ) := by simp [unitary]

theorem unitary_mul (U V : Matrix N N ℂ) (hU : unitary U) (hV : unitary V) :
    unitary (U*V) := by
  constructor
  · rw [Matrix.conjTranspose_mul, mul_assoc, ← mul_assoc Uᴴ U, hU.1,one_mul,hV.1]
  · rw [Matrix.conjTranspose_mul, mul_assoc, ← mul_assoc V Vᴴ,hV.2,one_mul,hU.2]

theorem unitary_star (U : Matrix N N ℂ) (hU : unitary U) : unitary Uᴴ := by
  simpa [unitary,and_comm] using hU

def W (U V : Matrix N N ℂ) : Matrix N N ℂ := Uᴴ * V

theorem W_unitary (U V : Matrix N N ℂ) (hU : unitary U) (hV : unitary V) :
    unitary (W U V) := unitary_mul _ _ (unitary_star U hU) hV

theorem skew_of_sum_unitary (U V Z : Matrix N N ℂ) (hU : unitary U) (hV : unitary V)
    (hZ : unitary Z) (a : ℝ) (ha : a^2 = 1/2) (hr : Z = (a:ℂ) • (U+V)) :
    W U V + (W U V)ᴴ = 0 := by
  have hq : (a:ℂ) * (a:ℂ) = 1/2 := by
    have h : a*a=1/2 := by nlinarith
    rw [← Complex.ofReal_mul,h]
    norm_num
  have hv := hZ.1
  rw [hr,Matrix.conjTranspose_smul, Matrix.conjTranspose_add,Matrix.smul_mul,
    Matrix.mul_smul,smul_smul,Complex.star_def,Complex.conj_ofReal,
    hq,Matrix.add_mul,Matrix.mul_add,Matrix.mul_add,hU.1,hV.1] at hv
  have hv' : (1/2:ℂ) • ((1:Matrix N N ℂ) + W U V + (W U V)ᴴ + 1) = 1 := by
    simpa only [W,Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,add_assoc] using hv
  have h2 : ((1:Matrix N N ℂ) + W U V + (W U V)ᴴ + 1) = (2:ℂ) • 1 := by
    calc
      _ = (2:ℂ) • ((1/2:ℂ) • ((1:Matrix N N ℂ) + W U V + (W U V)ᴴ + 1)) := by rw [smul_smul]; norm_num
      _ = _ := by rw [hv']
  rw [two_smul] at h2
  abel_nf at h2 ⊢
  exact add_left_cancel (h2.trans (add_zero _).symm)


theorem hermitian_idempotent_trace (P : Matrix N N ℂ) (hP : P.IsHermitian) (hP2 : P*P=P) :
    ∃ m : ℕ, m ≤ Fintype.card N ∧ Matrix.trace P = (m:ℂ) := by
  classical
  let T := conjStarAlgAut ℂ _ (star hP.eigenvectorUnitary)
  have ht : T P = Matrix.diagonal (fun i => (hP.eigenvalues i : ℂ)) :=
    hP.conjStarAlgAut_star_eigenvectorUnitary
  have he : T P * T P = T P := by rw [← map_mul,hP2]
  rw [ht,Matrix.diagonal_mul_diagonal] at he
  have hv : ∀ i, hP.eigenvalues i = 0 ∨ hP.eigenvalues i = 1 := by
    intro i
    have hi := congrFun (congrFun he i) i
    simp only [Matrix.diagonal_apply_eq] at hi
    have hreal : hP.eigenvalues i * hP.eigenvalues i = hP.eigenvalues i := by exact_mod_cast hi
    rcases mul_eq_zero.mp (show hP.eigenvalues i * (hP.eigenvalues i-1) = 0 by nlinarith) with h|h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  let S := Finset.univ.filter fun i : N => hP.eigenvalues i = 1
  refine ⟨S.card,Finset.card_filter_le _ _,?_⟩
  rw [hP.trace_eq_sum_eigenvalues]
  have hval : ∀ i, (hP.eigenvalues i : ℂ) = if hP.eigenvalues i = 1 then 1 else 0 := by
    intro i
    rcases hv i with h|h <;> simp [h]
  simp [hval,S]

def plusProjection (W : Matrix N N ℂ) : Matrix N N ℂ :=
  (1/2:ℂ) • (1 - Complex.I • W)

theorem skew_unitary_square (W : Matrix N N ℂ) (hW : unitary W) (hs : W+Wᴴ=0) :
    W*W = -1 := by
  have hstar : Wᴴ = -W := by
    have := eq_neg_of_add_eq_zero_right hs
    exact this
  have h := hW.2
  rw [hstar,mul_neg] at h
  simpa using congrArg Neg.neg h

omit [Fintype N] in
theorem plusProjection_hermitian (W : Matrix N N ℂ) (hs : W+Wᴴ=0) :
    (plusProjection W).IsHermitian := by
  change (plusProjection W)ᴴ = plusProjection W
  have hstar : Wᴴ = -W := eq_neg_of_add_eq_zero_right hs
  simp [plusProjection,Matrix.conjTranspose_smul,Matrix.conjTranspose_sub,hstar,Complex.conj_I]

theorem plusProjection_idempotent (W : Matrix N N ℂ) (hW : unitary W) (hs : W+Wᴴ=0) :
    plusProjection W * plusProjection W = plusProjection W := by
  have hsquare := skew_unitary_square W hW hs
  let V := Complex.I • W
  have hVV : V*V = 1 := by
    dsimp [V]
    rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul,Complex.I_mul_I,hsquare]
    simp
  change (1/2:ℂ) • (1-V) * ((1/2:ℂ) • (1-V)) = (1/2:ℂ) • (1-V)
  have hh : (1-V)*(1-V) = (2:ℂ) • (1-V) := by
    rw [sub_mul,mul_sub,mul_sub,one_mul,mul_one,hVV,two_smul]
    simp only [one_mul]
    abel
  rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul,hh,smul_smul]
  norm_num

theorem skew_trace_multiplicity (W : Matrix N N ℂ) (hW : unitary W) (hs : W+Wᴴ=0) :
    ∃ m : ℕ, m ≤ Fintype.card N ∧
      Matrix.trace W = Complex.I * ((2*m:ℕ):ℂ) - Complex.I * (Fintype.card N:ℂ) := by
  obtain ⟨m,hm,htrace⟩ := hermitian_idempotent_trace (plusProjection W)
    (plusProjection_hermitian W hs) (plusProjection_idempotent W hW hs)
  refine ⟨m,hm,?_⟩
  simp [plusProjection,Matrix.trace_smul,Matrix.trace_sub,Matrix.trace_one] at htrace
  have hi : Complex.I^2 = -1 := Complex.I_sq
  push_cast
  linear_combination Complex.I * 2 * htrace + W.trace * hi

theorem qutrit_rational_weight (U V Z : Matrix N N ℂ) (hU : unitary U) (hV : unitary V)
    (hZ : unitary Z) (a : ℝ) (ha : a^2 = 1/2) (hr : Z = (a:ℂ) • (U+V))
    (w : ℝ) (hw : Matrix.trace (W U V) = Complex.I * ((2*w-1:ℝ):ℂ) * (Fintype.card N:ℂ))
    (hN : 0 < Fintype.card N) :
    ∃ m : ℕ, m ≤ Fintype.card N ∧ w = (m:ℝ) / (Fintype.card N:ℝ) := by
  obtain ⟨m,hm,he⟩ := skew_trace_multiplicity (W U V) (W_unitary U V hU hV)
    (skew_of_sum_unitary U V Z hU hV hZ a ha hr)
  rw [hw] at he
  have hreal := congrArg Complex.im he
  simp [Complex.mul_im] at hreal
  refine ⟨m,hm,?_⟩
  apply (eq_div_iff (show (Fintype.card N:ℝ) ≠ 0 by positivity)).2
  nlinarith


def phase (a : ℝ) (b : Bool) : Fin 3 → ℂ :=
  ![1, if b then Complex.I else -Complex.I,
    (a:ℂ)*(1 + if b then Complex.I else -Complex.I)]

def weightedRows (a w : ℝ) (i : Fin 3) : Matrix (Fin 1) (Fin 2) ℂ :=
  fun _ k => if k=0 then (Real.sqrt w:ℂ) * phase a true i
    else (Real.sqrt (1-w):ℂ)*phase a false i

def coolCorr (a w : ℝ) (i j : Fin 3) : ℂ :=
  moment (weightedRows a w i) (weightedRows a w j)

theorem weightedRows_relation (a w : ℝ) :
    (∑ i : Fin 3, (![ -(a:ℂ), -(a:ℂ), 1 ] : Fin 3 → ℂ) i • weightedRows a w i) = 0 := by
  ext i j
  fin_cases i
  fin_cases j <;> simp only [Fin.sum_univ_succ,Matrix.add_apply,Matrix.smul_apply,smul_eq_mul,
    Matrix.cons_val_zero,Matrix.cons_val_succ,weightedRows,phase] <;> norm_num <;> ring

theorem coolCorr_10 (a w : ℝ) (hw : 0 ≤ w) (hw' : w ≤ 1) :
    coolCorr a w 1 0 = Complex.I * ((2*w-1:ℝ):ℂ) := by
  have h1 : (Real.sqrt w : ℂ)^2 = (w:ℂ) := by exact_mod_cast Real.sq_sqrt hw
  have h2 : (Real.sqrt (1-w) : ℂ)^2 = ((1-w:ℝ):ℂ) := by exact_mod_cast Real.sq_sqrt (sub_nonneg.mpr hw')
  simp [coolCorr,moment,Matrix.trace,Matrix.mul_apply,weightedRows,phase,Fin.sum_univ_succ, Matrix.conjTranspose_apply]
  push_cast at h2 ⊢
  linear_combination Complex.I*h1 - Complex.I*h2

theorem actual_coolCorr_necessity (a w : ℝ) (ha : a^2 = 1/2) (hw : 0 ≤ w) (hw' : w ≤ 1)
    (A : Fin 3 → Matrix N N ℂ) (hA : ∀ i, unitary (A i))
    (hGram : ∀ i j, moment (A i) (A j) = (Fintype.card N:ℂ)*coolCorr a w i j)
    (hN : 0 < Fintype.card N) :
    ∃ m : ℕ, m ≤ Fintype.card N ∧ w = (m:ℝ)/(Fintype.card N:ℝ) := by
  have hn : (Fintype.card N:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt hN
  have hrel := (gram_relation_transfer A (weightedRows a w) ![-(a:ℂ),-(a:ℂ),1]
      (Fintype.card N:ℂ) hn hGram).mpr (weightedRows_relation a w)
  have hr : A 2 = (a:ℂ) • (A 0+A 1) := by
    simp [Fin.sum_univ_succ] at hrel
    rw [← add_assoc] at hrel
    have hh := eq_neg_of_add_eq_zero_right hrel
    have hh' : A 2 = a • A 1 + a • A 0 := by simpa using hh
    rw [hh']
    simp [smul_add,add_comm]
    ext i j
    rfl
  have htrace : Matrix.trace (W (A 0) (A 1)) =
      Complex.I * ((2*w-1:ℝ):ℂ)*(Fintype.card N:ℂ) := by
    have h := hGram 1 0
    rw [coolCorr_10 a w hw hw'] at h
    simpa [W,moment,mul_comm] using h
  exact qutrit_rational_weight _ _ _ (hA 0) (hA 1) (hA 2) a ha hr w htrace hN


theorem phase_unit (a : ℝ) (ha : a^2 = 1/2) (b : Bool) (i : Fin 3) :
    star (phase a b i) * phase a b i = 1 := by
  fin_cases i <;> cases b <;>
    simp [phase,Complex.conj_I] <;>
      apply Complex.ext <;> simp [Complex.mul_re,Complex.mul_im] <;> nlinarith

theorem coolCorr_formula (a w : ℝ) (hw : 0 ≤ w) (hw' : w ≤ 1) (i j : Fin 3) :
    coolCorr a w i j = (w:ℂ) * phase a true i * star (phase a true j) +
      ((1-w:ℝ):ℂ) * phase a false i * star (phase a false j) := by
  have h1 : (Real.sqrt w : ℂ) * (Real.sqrt w : ℂ) = (w:ℂ) := by
    rw [← Complex.ofReal_mul]; congr 1; nlinarith [Real.sq_sqrt hw]
  have h2 : (Real.sqrt (1-w) : ℂ) * (Real.sqrt (1-w) : ℂ) = ((1-w:ℝ):ℂ) := by
    rw [← Complex.ofReal_mul]; congr 1; nlinarith [Real.sq_sqrt (sub_nonneg.mpr hw')]
  simp [coolCorr,moment,Matrix.trace,Matrix.mul_apply,weightedRows,Fin.sum_univ_succ,Matrix.conjTranspose_apply]
  simp only [starRingEnd_apply]
  push_cast at h2
  linear_combination (phase a true i * star (phase a true j))*h1 +
    (phase a false i * star (phase a false j))*h2

def phaseWitness (g m : ℕ) (a : ℝ) (i : Fin 3) : Matrix (Fin g) (Fin g) ℂ :=
  Matrix.diagonal fun k => phase a (decide ((k:ℕ) < m)) i

theorem phaseWitness_unitary (g m : ℕ) (a : ℝ) (ha : a^2 = 1/2) (i : Fin 3) :
    unitary (phaseWitness g m a i) := by
  unfold phaseWitness unitary
  rw [Matrix.diagonal_conjTranspose,Matrix.diagonal_mul_diagonal,Matrix.diagonal_mul_diagonal]
  constructor
  · ext k l
    by_cases h : k=l
    · subst l
      simpa only [Matrix.diagonal_apply_eq,Matrix.one_apply_eq,Pi.mul_apply,Pi.star_apply] using phase_unit a ha (decide ((k:ℕ)<m)) i
    · simp [h]
  · ext k l
    by_cases h : k=l
    · subst l
      simpa only [Matrix.diagonal_apply_eq,Matrix.one_apply_eq,Pi.mul_apply,Pi.star_apply,mul_comm (phase a _ i)] using phase_unit a ha (decide ((k:ℕ)<m)) i
    · simp [h]

theorem phaseWitness_gram (g m : ℕ) (hg : 0 < g) (hm : m ≤ g) (a : ℝ) (i j : Fin 3) :
    moment (phaseWitness g m a i) (phaseWitness g m a j) =
      (g:ℂ)*coolCorr a ((m:ℝ)/(g:ℝ)) i j := by
  have h0 : 0 ≤ (m:ℝ)/(g:ℝ) := by positivity
  have h1 : (m:ℝ)/(g:ℝ) ≤ 1 := (div_le_one (by positivity)).2 (by exact_mod_cast hm)
  rw [coolCorr_formula a _ h0 h1]
  unfold moment phaseWitness
  rw [Matrix.diagonal_conjTranspose,Matrix.diagonal_mul_diagonal,Matrix.trace_diagonal]
  have hf : (Finset.univ.filter (fun k : Fin g => (k:ℕ)<m)).card = m := by
    rw [Fin.card_filter_val_lt, min_eq_right hm]
  have hg' : (g:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt hg
  have hsplit : (∑ k : Fin g, star (phase a (decide ((k:ℕ)<m)) j) *
      phase a (decide ((k:ℕ)<m)) i) =
      ∑ k : Fin g, if (k:ℕ)<m then star (phase a true j)*phase a true i
        else star (phase a false j)*phase a false i := by
    apply Finset.sum_congr rfl
    intro k hk
    by_cases h : (k:ℕ)<m <;> simp [h]
  change (∑ k : Fin g, star (phase a (decide ((k:ℕ)<m)) j) * phase a (decide ((k:ℕ)<m)) i) = _
  rw [hsplit,Finset.sum_ite]
  have hcomp : (Finset.univ.filter (fun k : Fin g => ¬ (k:ℕ)<m)).card = g-m := by
    have := Finset.card_filter_add_card_filter_not (s := Finset.univ) (fun k : Fin g => (k:ℕ)<m)
    simp only [hf,Finset.card_univ,Fintype.card_fin] at this
    omega
  have hcomp' : (Finset.univ.filter (fun k : Fin g => m ≤ (k:ℕ))).card = g-m := by simpa only [not_lt] using hcomp
  simp [hf,hcomp']
  push_cast [Nat.cast_sub hm]
  field_simp [hg']


theorem phase_rounding (z : ℂ) (hz : Complex.normSq z = 1) :
    |z.im - (if 0 ≤ z.im then (1:ℝ) else -1)| ≤ z.re^2 := by
  have h : z.re^2 + z.im^2 = 1 := by simpa [Complex.normSq,pow_two] using hz
  have hi : |z.im| ≤ 1 := by
    apply (abs_le).2
    constructor <;> nlinarith [sq_nonneg z.re]
  by_cases hn : 0 ≤ z.im
  · rw [if_pos hn,abs_of_nonpos (by have := abs_le.mp hi; linarith)]
    have hb : z.im ≤ 1 := (abs_le.mp hi).2
    nlinarith [mul_nonneg hn (sub_nonneg.mpr hb)]
  · rw [if_neg hn,abs_of_nonneg (by have := abs_le.mp hi; linarith)]
    have hb : -1 ≤ z.im := (abs_le.mp hi).1
    nlinarith [mul_nonneg (show 0 ≤ -z.im by linarith) (show 0 ≤ z.im+1 by linarith)]

theorem finite_phase_rounding {g : ℕ} (hg : 0 < g) (z : Fin g → ℂ)
    (hz : ∀ i, Complex.normSq (z i) = 1) :
    ∃ m : ℕ, m ≤ g ∧
      |(∑ i, (z i).im)/(g:ℝ) - (2*(m:ℝ)/(g:ℝ)-1)| ≤
        (∑ i, (z i).re^2)/(g:ℝ) := by
  let S := Finset.univ.filter fun i : Fin g => 0 ≤ (z i).im
  refine ⟨S.card,by simpa [S] using Finset.card_filter_le Finset.univ (fun i : Fin g => 0 ≤ (z i).im),?_⟩
  let s : Fin g → ℝ := fun i => if 0 ≤ (z i).im then 1 else -1
  have hs : ∑ i, s i = 2*(S.card:ℝ)-(g:ℝ) := by
    have hc := Finset.card_filter_add_card_filter_not (s := Finset.univ) (fun i : Fin g => 0 ≤ (z i).im)
    have hc' : ((Finset.univ.filter fun i : Fin g => ¬ 0 ≤ (z i).im).card:ℝ) =
        (g:ℝ)-(S.card:ℝ) := by
      have hcc : S.card + (Finset.univ.filter fun i : Fin g => ¬ 0 ≤ (z i).im).card = g := by
        simpa [S] using hc
      have hccR : (S.card:ℝ) + ((Finset.univ.filter fun i : Fin g => ¬ 0 ≤ (z i).im).card:ℝ) = (g:ℝ) := by exact_mod_cast hcc
      linarith
    simp only [s,Finset.sum_ite,Finset.sum_const, nsmul_eq_mul,mul_one,mul_neg]
    change (S.card:ℝ) + _ = _
    linarith
  have hsum : |∑ i, ((z i).im - s i)| ≤ ∑ i, (z i).re^2 :=
    (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => phase_rounding (z i) (hz i))
  rw [Finset.sum_sub_distrib,hs] at hsum
  have hdiv := div_le_div_of_nonneg_right hsum (show 0 ≤ (g:ℝ) by positivity)
  have hEq : |(∑ i, (z i).im) / (g:ℝ) - (2*(S.card:ℝ)/(g:ℝ)-1)| =
      |(∑ i, (z i).im) - (2*(S.card:ℝ)-(g:ℝ))| / (g:ℝ) := by
    calc
      _ = |((∑ i, (z i).im) - (2*(S.card:ℝ)-(g:ℝ))) / (g:ℝ)| := by
        congr 1
        field_simp
      _ = _ := by rw [abs_div,abs_of_nonneg (show 0 ≤ (g:ℝ) by positivity)]
  rw [hEq]
  exact hdiv


theorem actual_coolCorr_iff (g : ℕ) (hg : 0 < g) (a w : ℝ)
    (ha : a^2 = 1/2) (hw : 0 ≤ w) (hw' : w ≤ 1) :
    (∃ A : Fin 3 → Matrix (Fin g) (Fin g) ℂ,
      (∀ i, unitary (A i)) ∧
      ∀ i j, moment (A i) (A j) = (g:ℂ)*coolCorr a w i j) ↔
      ∃ m : ℕ, m ≤ g ∧ w = (m:ℝ)/(g:ℝ) := by
  constructor
  · rintro ⟨A,hA,hGram⟩
    simpa only [Fintype.card_fin] using
      actual_coolCorr_necessity a w ha hw hw' A hA
        (by simpa only [Fintype.card_fin] using hGram)
        (by simpa only [Fintype.card_fin] using hg)
  · rintro ⟨m,hm,rfl⟩
    exact ⟨phaseWitness g m a,phaseWitness_unitary g m a ha,phaseWitness_gram g m hg hm a⟩


omit [Fintype J] in
theorem gram_linear_relation {R' C' : Type*} [Fintype R'] [Fintype C']
    (A : J → Matrix R C ℂ) (B : J → Matrix R' C' ℂ)
    (k : ℂ) (hk : k ≠ 0) (h : ∀ i j, moment (A i) (A j) = k * moment (B i) (B j))
    (i a b : J) (α β : ℂ) (hr : B i = α • B a + β • B b) :
    A i = α • A a + β • A b := by
  let inds : Fin 3 → J := ![a,b,i]
  let c : Fin 3 → ℂ := ![-α,-β,1]
  have hB : (∑ l : Fin 3, c l • B (inds l)) = 0 := by
    simp [Fin.sum_univ_succ,c,inds,hr]
  have hA := (gram_relation_transfer (A ∘ inds) (B ∘ inds) c k hk
    (fun i j => h (inds i) (inds j))).mpr hB
  simp [Fin.sum_univ_succ,c,inds] at hA
  rw [← add_assoc] at hA
  have he := eq_neg_of_add_eq_zero_right hA
  simpa [add_comm] using he

omit [Fintype J] in
theorem normalized_rank_two {R' C' : Type*} [Fintype R'] [Fintype C']
    (A : J → Matrix N N ℂ) (B : J → Matrix R' C' ℂ)
    (k : ℂ) (hk : k ≠ 0) (h : ∀ i j, moment (A i) (A j) = k * moment (B i) (B j))
    (hA : ∀ i, unitary (A i)) (a b : J) (α β : J → ℂ)
    (hr : ∀ i, B i = α i • B a + β i • B b) :
    unitary (W (A a) (A b)) ∧
      ∀ i, (A a)ᴴ * A i = α i • (1:Matrix N N ℂ) + β i • W (A a) (A b) := by
  refine ⟨W_unitary _ _ (hA a) (hA b),?_⟩
  intro i
  rw [gram_linear_relation A B k hk h i a b (α i) (β i) (hr i)]
  rw [Matrix.mul_add,Matrix.mul_smul,Matrix.mul_smul,(hA a).1]
  rfl


theorem quantitative_phase_multiplicity {g : ℕ} (hg : 0 < g) (z : Fin g → ℂ)
    (hz : ∀ i, Complex.normSq (z i) = 1) (w ε K L : ℝ)
    (hRe : (∑ i, (z i).re^2)/(g:ℝ) ≤ K*ε)
    (hIm : |(∑ i, (z i).im)/(g:ℝ) - (2*w-1)| ≤ L*ε) :
    ∃ m : ℕ, m ≤ g ∧ |w - (m:ℝ)/(g:ℝ)| ≤ ((K+L)/2)*ε := by
  obtain ⟨m,hm,h⟩ := finite_phase_rounding hg z hz
  refine ⟨m,hm,?_⟩
  let μ := (∑ i, (z i).im)/(g:ℝ)
  have h1 : |(2*w-1) - μ| ≤ L*ε := by rw [abs_sub_comm]; exact hIm
  have h2 : |μ - (2*(m:ℝ)/(g:ℝ)-1)| ≤ K*ε := h.trans hRe
  have h3 := abs_add_le ((2*w-1)-μ) (μ-(2*(m:ℝ)/(g:ℝ)-1))
  have h4 : ((2*w-1)-μ) + (μ-(2*(m:ℝ)/(g:ℝ)-1)) =
      2*(w-(m:ℝ)/(g:ℝ)) := by ring
  rw [h4,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2)] at h3
  linarith

end CoolingMoments

#print axioms CoolingMoments.moment_left_combination
#print axioms CoolingMoments.moment_right_combination
#print axioms CoolingMoments.moment_self_zero_iff
#print axioms CoolingMoments.gram_relation_transfer
#print axioms CoolingMoments.unitary_one
#print axioms CoolingMoments.unitary_mul
#print axioms CoolingMoments.unitary_star
#print axioms CoolingMoments.W_unitary
#print axioms CoolingMoments.skew_of_sum_unitary
#print axioms CoolingMoments.hermitian_idempotent_trace
#print axioms CoolingMoments.skew_unitary_square
#print axioms CoolingMoments.plusProjection_hermitian
#print axioms CoolingMoments.plusProjection_idempotent
#print axioms CoolingMoments.skew_trace_multiplicity
#print axioms CoolingMoments.qutrit_rational_weight
#print axioms CoolingMoments.weightedRows_relation
#print axioms CoolingMoments.coolCorr_10
#print axioms CoolingMoments.actual_coolCorr_necessity
#print axioms CoolingMoments.phase_unit
#print axioms CoolingMoments.coolCorr_formula
#print axioms CoolingMoments.phaseWitness_unitary
#print axioms CoolingMoments.phaseWitness_gram
#print axioms CoolingMoments.phase_rounding
#print axioms CoolingMoments.finite_phase_rounding
#print axioms CoolingMoments.actual_coolCorr_iff
#print axioms CoolingMoments.gram_linear_relation
#print axioms CoolingMoments.normalized_rank_two
#print axioms CoolingMoments.quantitative_phase_multiplicity
