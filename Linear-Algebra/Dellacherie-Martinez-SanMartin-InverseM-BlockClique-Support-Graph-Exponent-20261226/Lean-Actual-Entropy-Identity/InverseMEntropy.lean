import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

open scoped BigOperators
open Finset

namespace InverseMEntropy

noncomputable section
set_option linter.unusedSectionVars false

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Normalized negative off-diagonal row and column weights. -/
def rowWeight (K : Matrix I I ℝ) (i k : I) : ℝ :=
  (if k = i then 1 else 0) - K i k / K i i

def colWeight (K : Matrix I I ℝ) (j l : I) : ℝ :=
  (if l = j then 1 else 0) - K l j / K j j

def EntrywisePositive (A : Matrix I I ℝ) : Prop := ∀ i j, 0 < A i j

def ZPrecision (K : Matrix I I ℝ) : Prop :=
  (∀ i, 0 < K i i) ∧ (∀ i j, i ≠ j → K i j ≤ 0)

theorem rowWeight_nonneg (K : Matrix I I ℝ) (hz : ZPrecision K) (i k : I) :
    0 ≤ rowWeight K i k := by
  by_cases h : k = i
  · subst k
    simp [rowWeight, (hz.1 i).ne']
  · simp [rowWeight,h,div_nonpos_of_nonpos_of_nonneg (hz.2 i k (Ne.symm h)) (hz.1 i).le]

theorem colWeight_nonneg (K : Matrix I I ℝ) (hz : ZPrecision K) (j l : I) :
    0 ≤ colWeight K j l := by
  by_cases h : l = j
  · subst l
    simp [colWeight, (hz.1 j).ne']
  · simp [colWeight,h,div_nonpos_of_nonpos_of_nonneg (hz.2 l j h) (hz.1 j).le]

theorem rowWeight_zero_missing (K : Matrix I I ℝ) {i j : I}
    (hij : i ≠ j) (hk : K i j = 0) : rowWeight K i j = 0 := by
  simp [rowWeight,hij.symm,hk]

theorem colWeight_zero_missing (K : Matrix I I ℝ) {i j : I}
    (hij : i ≠ j) (hk : K i j = 0) : colWeight K j i = 0 := by
  simp [colWeight,hij,hk]

theorem row_decomposition (K A : Matrix I I ℝ) (hK : K*A = 1)
    (_hz : ZPrecision K) {i l : I} (hil : i ≠ l) :
    ∑ k, rowWeight K i k * A k l = A i l := by
  have h0 : ∑ k, K i k * A k l = 0 := by
    have := congrArg (fun M : Matrix I I ℝ => M i l) hK
    simpa [Matrix.mul_apply, Matrix.one_apply, hil] using this
  calc
    (∑ k, rowWeight K i k * A k l) =
      (∑ k, (if k=i then (1:ℝ) else 0) * A k l) -
      (∑ k, (K i k / K i i) * A k l) := by
        simp only [rowWeight,sub_mul,Finset.sum_sub_distrib]
    _ = A i l - (∑ k, K i k * A k l) / K i i := by
      congr 1
      · simp [ite_mul]
      · rw [Finset.sum_div]
        apply Finset.sum_congr rfl
        intro k hk
        ring
    _ = A i l := by rw [h0,zero_div,sub_zero]

theorem col_decomposition (K A : Matrix I I ℝ) (hA : A*K = 1)
    (_hz : ZPrecision K) {k j : I} (hkj : k ≠ j) :
    ∑ l, colWeight K j l * A k l = A k j := by
  have h0 : ∑ l, A k l * K l j = 0 := by
    have := congrArg (fun M : Matrix I I ℝ => M k j) hA
    simpa [Matrix.mul_apply, Matrix.one_apply, hkj] using this
  calc
    (∑ l, colWeight K j l * A k l) =
      (∑ l, (if l=j then (1:ℝ) else 0) * A k l) -
      (∑ l, (K l j / K j j) * A k l) := by
        simp only [colWeight,sub_mul,Finset.sum_sub_distrib]
    _ = A k j - (∑ l, A k l * K l j) / K j j := by
      congr 1
      · simp [ite_mul]
      · rw [Finset.sum_div]
        apply Finset.sum_congr rfl
        intro l hl
        ring
    _ = A k j := by rw [h0,zero_div,sub_zero]

def joint (K A : Matrix I I ℝ) (i j k l : I) : ℝ :=
  rowWeight K i k * colWeight K j l * A k l / A i j

def rowMarg (K A : Matrix I I ℝ) (i j k : I) : ℝ :=
  rowWeight K i k * A k j / A i j

def colMarg (K A : Matrix I I ℝ) (i j l : I) : ℝ :=
  colWeight K j l * A i l / A i j

variable (K A : Matrix I I ℝ) (i j : I)

theorem joint_rows (hA : A*K = 1) (hz : ZPrecision K) (hij : i≠j)
    (hKij : K i j=0) (k : I) :
    ∑ l, joint K A i j k l = rowMarg K A i j k := by
  by_cases hk : k=j
  · subst k
    simp [joint,rowMarg,rowWeight_zero_missing K hij hKij]
  · unfold joint rowMarg
    rw [← Finset.sum_div]
    calc
      (∑ l, rowWeight K i k * colWeight K j l * A k l) / A i j =
          (rowWeight K i k * ∑ l, colWeight K j l * A k l) / A i j := by
        rw [mul_sum]
        congr 1
        apply sum_congr rfl
        intro l hl
        ring
      _ = _ := by rw [col_decomposition K A hA hz hk]

theorem joint_cols (hK : K*A = 1) (hz : ZPrecision K) (hij : i≠j)
    (hKij : K i j=0) (l : I) :
    ∑ k, joint K A i j k l = colMarg K A i j l := by
  by_cases hl : l=i
  · subst l
    simp [joint,colMarg,colWeight_zero_missing K hij hKij]
  · unfold joint colMarg
    rw [← Finset.sum_div]
    calc
      (∑ k, rowWeight K i k * colWeight K j l * A k l) / A i j =
          (colWeight K j l * ∑ k, rowWeight K i k * A k l) / A i j := by
        rw [mul_sum]
        congr 1
        apply sum_congr rfl
        intro k hk
        ring
      _ = _ := by rw [row_decomposition K A hK hz (Ne.symm hl)]

theorem rowMarg_sum (hK : K*A=1) (hz : ZPrecision K) (hij : i≠j)
    (hp : EntrywisePositive A) : ∑ k,rowMarg K A i j k = 1 := by
  unfold rowMarg
  rw [←Finset.sum_div,row_decomposition K A hK hz hij,div_self (hp i j).ne']

theorem colMarg_sum (hA : A*K=1) (hz : ZPrecision K) (hij : i≠j)
    (hp : EntrywisePositive A) : ∑ l,colMarg K A i j l = 1 := by
  unfold colMarg
  rw [←Finset.sum_div,col_decomposition K A hA hz hij,div_self (hp i j).ne']

/-- Entropy at the normalized matrix product, actual log terms. -/
def mutualInfo (K A : Matrix I I ℝ) (i j : I) : ℝ :=
  ∑ k, ∑ l, joint K A i j k l *
    Real.log (joint K A i j k l / (rowMarg K A i j k * colMarg K A i j l))

/-- Pointwise Gibbs bound and equality at precisely equal arguments. -/
theorem gibbs_term (w z : ℝ) (hw : 0<w) (hz : 0<z) :
    w-z ≤ w*Real.log (w/z) := by
  have h := Real.log_le_sub_one_of_pos (div_pos hz hw)
  have hlog : Real.log (z/w) = -Real.log (w/z) := by
    rw [Real.log_div hz.ne' hw.ne',Real.log_div hw.ne' hz.ne']
    ring
  rw [hlog] at h
  have hh := mul_le_mul_of_nonneg_left h hw.le
  field_simp at hh
  nlinarith

theorem gibbs_term_strict (w z : ℝ) (hw : 0<w) (hz : 0<z) (hne : w≠z) :
    w-z < w*Real.log (w/z) := by
  have hz' : z/w ≠ 1 := by intro h; apply hne; field_simp at h; linarith
  have h := Real.log_lt_sub_one_of_pos (div_pos hz hw) hz'
  have hlog : Real.log (z/w) = -Real.log (w/z) := by
    rw [Real.log_div hz.ne' hw.ne',Real.log_div hw.ne' hz.ne']
    ring
  rw [hlog] at h
  have hh := mul_lt_mul_of_pos_left h hw
  field_simp at hh
  nlinarith

theorem joint_nonneg (hz : ZPrecision K) (hp : EntrywisePositive A) (k l : I) :
    0 ≤ joint K A i j k l :=
  div_nonneg (mul_nonneg (mul_nonneg (rowWeight_nonneg K hz _ _) (colWeight_nonneg K hz _ _))
    (hp _ _).le) (hp _ _).le

theorem rowMarg_nonneg (hz : ZPrecision K) (hp : EntrywisePositive A) (k : I) :
    0 ≤ rowMarg K A i j k :=
  div_nonneg (mul_nonneg (rowWeight_nonneg K hz _ _) (hp _ _).le) (hp _ _).le

theorem colMarg_nonneg (hz : ZPrecision K) (hp : EntrywisePositive A) (l : I) :
    0 ≤ colMarg K A i j l :=
  div_nonneg (mul_nonneg (colWeight_nonneg K hz _ _) (hp _ _).le) (hp _ _).le

theorem joint_positive (hz : ZPrecision K) (hp : EntrywisePositive A)
    (k l : I) (hk : rowWeight K i k ≠ 0) (hl : colWeight K j l ≠ 0) :
    0 < joint K A i j k l := by
  exact div_pos (mul_pos (mul_pos (lt_of_le_of_ne (rowWeight_nonneg K hz _ _) (Ne.symm hk))
    (lt_of_le_of_ne (colWeight_nonneg K hz _ _) (Ne.symm hl))) (hp _ _)) (hp _ _)

theorem marg_product_positive (hz : ZPrecision K) (hp : EntrywisePositive A)
    (k l : I) (hk : rowWeight K i k ≠ 0) (hl : colWeight K j l ≠ 0) :
    0 < rowMarg K A i j k * colMarg K A i j l := by
  apply mul_pos
  · exact div_pos (mul_pos (lt_of_le_of_ne (rowWeight_nonneg K hz _ _) (Ne.symm hk)) (hp _ _)) (hp _ _)
  · exact div_pos (mul_pos (lt_of_le_of_ne (colWeight_nonneg K hz _ _) (Ne.symm hl)) (hp _ _)) (hp _ _)

theorem joint_total (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    ∑ k, ∑ l, joint K A i j k l = 1 := by
  rw [←rowMarg_sum K A i j hK hz hij hp]
  congr 1
  ext k
  exact joint_rows K A i j hA hz hij hKij k

theorem marg_product_total (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hp : EntrywisePositive A) :
    ∑ k, ∑ l, rowMarg K A i j k * colMarg K A i j l = 1 := by
  simp_rw [←Finset.mul_sum, colMarg_sum K A i j hA hz hij hp,mul_one,
    rowMarg_sum K A i j hK hz hij hp]

def gapTerm (K A : Matrix I I ℝ) (i j k l : I) : ℝ :=
  joint K A i j k l *
      Real.log (joint K A i j k l / (rowMarg K A i j k * colMarg K A i j l))
    - (joint K A i j k l - rowMarg K A i j k * colMarg K A i j l)

theorem gapTerm_nonneg (hz : ZPrecision K) (hp : EntrywisePositive A) (k l : I) :
    0 ≤ gapTerm K A i j k l := by
  by_cases hk : rowWeight K i k = 0
  · simp [gapTerm,joint,rowMarg,hk]
  by_cases hl : colWeight K j l = 0
  · simp [gapTerm,joint,colMarg,hl]
  exact sub_nonneg.mpr (gibbs_term _ _
    (joint_positive K A i j hz hp k l hk hl)
    (marg_product_positive K A i j hz hp k l hk hl))

theorem gapTerm_pos (hz : ZPrecision K) (hp : EntrywisePositive A) (k l : I)
    (hne : joint K A i j k l ≠ rowMarg K A i j k * colMarg K A i j l) :
    0 < gapTerm K A i j k l := by
  have hk : rowWeight K i k ≠ 0 := by
    intro h
    apply hne
    simp [joint,rowMarg,h]
  have hl : colWeight K j l ≠ 0 := by
    intro h
    apply hne
    simp [joint,colMarg,h]
  exact sub_pos.mpr (gibbs_term_strict _ _
    (joint_positive K A i j hz hp k l hk hl)
    (marg_product_positive K A i j hz hp k l hk hl) hne)

theorem entropy_eq_sum_gap (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    mutualInfo K A i j = ∑ k, ∑ l, gapTerm K A i j k l := by
  unfold mutualInfo gapTerm
  simp only [Finset.sum_sub_distrib, joint_total K A i j hK hA hz hij hKij hp,
    marg_product_total K A i j hK hA hz hij hp, sub_self, sub_zero]

theorem entropy_nonneg (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    0 ≤ mutualInfo K A i j := by
  rw [entropy_eq_sum_gap K A i j hK hA hz hij hKij hp]
  exact sum_nonneg (fun k _ => sum_nonneg (fun l _ => gapTerm_nonneg K A i j hz hp k l))

theorem entropy_positive_of_not_independent (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A)
    (k l : I) (hne : joint K A i j k l ≠ rowMarg K A i j k * colMarg K A i j l) :
    0 < mutualInfo K A i j := by
  rw [entropy_eq_sum_gap K A i j hK hA hz hij hKij hp]
  have hin : 0 < ∑ l, gapTerm K A i j k l :=
    (Finset.sum_pos_iff_of_nonneg (fun l _ => gapTerm_nonneg K A i j hz hp k l)).mpr
      ⟨l,mem_univ _,gapTerm_pos K A i j hz hp k l hne⟩
  exact (Finset.sum_pos_iff_of_nonneg
    (fun k _ => sum_nonneg (fun l _ => gapTerm_nonneg K A i j hz hp k l))).mpr
      ⟨k,mem_univ _,hin⟩

theorem independence_forces_rank_one_entry (hp : EntrywisePositive A) (k l : I)
    (hk : rowWeight K i k ≠ 0) (hl : colWeight K j l ≠ 0)
    (hind : joint K A i j k l = rowMarg K A i j k * colMarg K A i j l) :
    A i j * A k l = A k j * A i l := by
  unfold joint rowMarg colMarg at hind
  field_simp [(hp i j).ne'] at hind
  simpa [mul_comm (A i j) (A k l)] using hind

/-- Any nonzero minor in the support rectangle makes mutual information strictly positive. -/
theorem entropy_positive_of_minor (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A)
    (k₁ k₂ l₁ l₂ : I)
    (hk₁ : rowWeight K i k₁ ≠ 0) (hk₂ : rowWeight K i k₂ ≠ 0)
    (hl₁ : colWeight K j l₁ ≠ 0) (hl₂ : colWeight K j l₂ ≠ 0)
    (hminor : A k₁ l₁ * A k₂ l₂ ≠ A k₁ l₂ * A k₂ l₁) :
    0 < mutualInfo K A i j := by
  by_contra! hn
  have hind (k l : I) : joint K A i j k l = rowMarg K A i j k * colMarg K A i j l := by
    by_contra h
    exact (not_lt_of_ge hn) (entropy_positive_of_not_independent K A i j hK hA hz hij hKij hp k l h)
  have h11 := independence_forces_rank_one_entry K A i j hp k₁ l₁ hk₁ hl₁ (hind k₁ l₁)
  have h12 := independence_forces_rank_one_entry K A i j hp k₁ l₂ hk₁ hl₂ (hind k₁ l₂)
  have h21 := independence_forces_rank_one_entry K A i j hp k₂ l₁ hk₂ hl₁ (hind k₂ l₁)
  have h22 := independence_forces_rank_one_entry K A i j hp k₂ l₂ hk₂ hl₂ (hind k₂ l₂)
  apply hminor
  apply (mul_left_cancel₀ (pow_ne_zero 2 (hp i j).ne'))
  calc
    A i j ^ 2 * (A k₁ l₁ * A k₂ l₂) =
        (A i j * A k₁ l₁) * (A i j * A k₂ l₂) := by ring
    _ = (A k₁ j * A i l₁) * (A k₂ j * A i l₂) := by rw [h11,h22]
    _ = (A k₁ j * A i l₂) * (A k₂ j * A i l₁) := by ring
    _ = A i j ^ 2 * (A k₁ l₂ * A k₂ l₁) := by rw [←h12,←h21]; ring

/-- The entropy log ratio at a support pair is the cross-product log. -/
theorem joint_log_identity (_hz : ZPrecision K) (hp : EntrywisePositive A) (k l : I) :
    joint K A i j k l *
      Real.log (joint K A i j k l / (rowMarg K A i j k * colMarg K A i j l)) =
    joint K A i j k l *
      (Real.log (A i j) + Real.log (A k l) - Real.log (A k j) - Real.log (A i l)) := by
  by_cases hk : rowWeight K i k = 0
  · simp [joint,hk]
  by_cases hl : colWeight K j l = 0
  · simp [joint,hl]
  have eq : joint K A i j k l / (rowMarg K A i j k * colMarg K A i j l) =
      (A i j * A k l) / (A k j * A i l) := by
    unfold joint rowMarg colMarg
    field_simp [hk,hl,(hp i j).ne',(hp k j).ne',(hp i l).ne']
  rw [eq,Real.log_div (mul_ne_zero (hp _ _).ne' (hp _ _).ne')
    (mul_ne_zero (hp _ _).ne' (hp _ _).ne'),
    Real.log_mul (hp _ _).ne' (hp _ _).ne',
    Real.log_mul (hp _ _).ne' (hp _ _).ne']
  ring

theorem entropy_expansion (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    mutualInfo K A i j = Real.log (A i j)
      + (∑ k,∑ l,joint K A i j k l * Real.log (A k l))
      - (∑ k,rowMarg K A i j k * Real.log (A k j))
      - (∑ l,colMarg K A i j l * Real.log (A i l)) := by
  unfold mutualInfo
  simp_rw [joint_log_identity K A i j hz hp,mul_sub,mul_add,Finset.sum_sub_distrib,Finset.sum_add_distrib]
  have hh : (∑ k, ∑ l,joint K A i j k l * Real.log (A i j)) = Real.log (A i j) := by
    simp_rw [←Finset.sum_mul,joint_total K A i j hK hA hz hij hKij hp,one_mul]
  rw [hh]
  have hh2 : (∑ k, ∑ l,joint K A i j k l * Real.log (A k j)) =
      ∑ k,rowMarg K A i j k * Real.log (A k j) := by
    simp_rw [←Finset.sum_mul,joint_rows K A i j hA hz hij hKij]
  rw [hh2]
  have hh3 : (∑ k, ∑ l,joint K A i j k l * Real.log (A i l)) =
      ∑ l,colMarg K A i j l * Real.log (A i l) := by
    rw [Finset.sum_comm]
    simp_rw [←Finset.sum_mul,joint_cols K A i j hK hz hij hKij]
  rw [hh3]

/-- Exact matrix multiplication row formula, for arbitrary right-hand vector. -/
theorem row_linear (hz : ZPrecision K) (f : I → ℝ) :
    ∑ k, K i k * f k =
      K i i * (f i - ∑ k, rowWeight K i k * f k) := by
  have hh (k : I) : K i k = K i i * ((if k=i then 1 else 0) - rowWeight K i k) := by
    unfold rowWeight
    field_simp [(hz.1 i).ne']
    ring
  calc
    (∑ k,K i k*f k) =
      ∑ k, K i i * ((if k=i then 1 else 0) * f k - rowWeight K i k*f k) := by
        apply sum_congr rfl
        intro k hk
        rw [hh k]
        ring
    _ = _ := by rw [←Finset.mul_sum,Finset.sum_sub_distrib]; simp [ite_mul]

theorem col_linear (hz : ZPrecision K) (f : I → ℝ) :
    ∑ l, K l j * f l =
      K j j * (f j - ∑ l, colWeight K j l * f l) := by
  have hh (l : I) : K l j = K j j * ((if l=j then 1 else 0) - colWeight K j l) := by
    unfold colWeight
    field_simp [(hz.1 j).ne']
    ring
  calc
    (∑ l,K l j*f l) =
      ∑ l, K j j * ((if l=j then 1 else 0) * f l - colWeight K j l*f l) := by
        apply sum_congr rfl
        intro l hl
        rw [hh l]
        ring
    _ = _ := by rw [←Finset.mul_sum,Finset.sum_sub_distrib]; simp [ite_mul]

def logWeighted (A : Matrix I I ℝ) : Matrix I I ℝ :=
  fun k l => A k l * Real.log (A k l)

/-- Actual sandwich at a zero edge, not just an abstract probability matrix. -/
theorem sandwich_expansion (hz : ZPrecision K) (B : Matrix I I ℝ) :
    (K*B*K) i j = K i i * K j j *
      (B i j - (∑ k, rowWeight K i k*B k j)
        - (∑ l,colWeight K j l*B i l)
        + (∑ k,∑ l,rowWeight K i k*colWeight K j l*B k l)) := by
  rw [Matrix.mul_apply]
  simp_rw [mul_comm ((K*B) i _), col_linear K j hz]
  simp_rw [Matrix.mul_apply, row_linear K i hz]
  have hsum : (∑ l,colWeight K j l * (K i i * (B i l - ∑ k,rowWeight K i k*B k l))) =
      K i i * ((∑ l,colWeight K j l*B i l) -
        ∑ k,∑ l,rowWeight K i k*colWeight K j l*B k l) := by
    calc
      _ = ∑ l, K i i * (colWeight K j l*B i l -
            ∑ k,rowWeight K i k*colWeight K j l*B k l) := by
        apply sum_congr rfl
        intro l hl
        have hs : (∑ k,rowWeight K i k*colWeight K j l*B k l) =
            colWeight K j l * (∑ k,rowWeight K i k*B k l) := by
          rw [mul_sum]
          apply sum_congr rfl
          intro k hk
          ring
        rw [hs]
        ring
      _ = _ := by
        rw [←Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_comm
          (f:=fun l k => rowWeight K i k*colWeight K j l*B k l)]
  rw [hsum]
  ring

theorem weighted_entropy_sandwich (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    (K * logWeighted A * K) i j =
      K i i * K j j * A i j * mutualInfo K A i j := by
  rw [sandwich_expansion K i j hz, entropy_expansion K A i j hK hA hz hij hKij hp]
  have hrow : (∑ k,rowWeight K i k * logWeighted A k j) =
      A i j * (∑ k,rowMarg K A i j k * Real.log (A k j)) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    unfold rowMarg logWeighted
    field_simp [(hp i j).ne']
  have hcol : (∑ l,colWeight K j l * logWeighted A i l) =
      A i j * (∑ l,colMarg K A i j l * Real.log (A i l)) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro l hl
    unfold colMarg logWeighted
    field_simp [(hp i j).ne']
  have hdouble : (∑ k,∑ l,rowWeight K i k*colWeight K j l*logWeighted A k l) =
      A i j * (∑ k,∑ l,joint K A i j k l * Real.log (A k l)) := by
    simp_rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    apply sum_congr rfl
    intro l hl
    unfold joint logWeighted
    field_simp [(hp i j).ne']
  rw [hrow,hcol,hdouble]
  unfold logWeighted
  ring

/-- Matrix vector field for inverse Hadamard powers, evaluated at inverse pair.
The analytic differentiation of the inverse matrix is separate. -/
def powerField (K A : Matrix I I ℝ) (t : ℝ) (i j : I) : ℝ :=
  - (K * logWeighted A * K) i j / t

theorem powerField_formula (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) (t : ℝ) :
    powerField K A t i j = - (K i i * K j j * A i j / t) * mutualInfo K A i j := by
  rw [powerField,weighted_entropy_sandwich K A i j hK hA hz hij hKij hp]
  ring

theorem powerField_nonpos (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) (t : ℝ) (ht : 0<t) :
    powerField K A t i j ≤ 0 := by
  rw [powerField_formula K A i j hK hA hz hij hKij hp t]
  exact mul_nonpos_of_nonpos_of_nonneg
    (neg_nonpos.mpr (div_nonneg (mul_nonneg (mul_nonneg (hz.1 i).le (hz.1 j).le)
      (hp i j).le) ht.le))
    (entropy_nonneg K A i j hK hA hz hij hKij hp)

theorem powerField_strict_of_minor (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) (t : ℝ) (ht : 0<t)
    (k₁ k₂ l₁ l₂ : I)
    (hk₁ : rowWeight K i k₁ ≠ 0) (hk₂ : rowWeight K i k₂ ≠ 0)
    (hl₁ : colWeight K j l₁ ≠ 0) (hl₂ : colWeight K j l₂ ≠ 0)
    (hminor : A k₁ l₁ * A k₂ l₂ ≠ A k₁ l₂ * A k₂ l₁) :
    powerField K A t i j < 0 := by
  rw [powerField_formula K A i j hK hA hz hij hKij hp t]
  exact mul_neg_of_neg_of_pos (neg_neg_of_pos (div_pos (mul_pos (mul_pos (hz.1 i) (hz.1 j))
    (hp i j)) ht))
    (entropy_positive_of_minor K A i j hK hA hz hij hKij hp k₁ k₂ l₁ l₂ hk₁ hk₂ hl₁ hl₂ hminor)

theorem entropy_zero_iff_independent (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) :
    mutualInfo K A i j = 0 ↔
      ∀ k l, joint K A i j k l = rowMarg K A i j k * colMarg K A i j l := by
  constructor
  · intro h k l
    by_contra hne
    have hh := entropy_positive_of_not_independent K A i j hK hA hz hij hKij hp k l hne
    rw [h] at hh
    exact (lt_irrefl 0) hh
  · intro h
    unfold mutualInfo
    apply Finset.sum_eq_zero
    intro k hk
    apply Finset.sum_eq_zero
    intro l hl
    by_cases h0 : rowMarg K A i j k * colMarg K A i j l = 0
    · simp [h k l,h0]
    · rw [h k l,div_self h0,Real.log_one,mul_zero]

theorem rowWeight_pos_of_neg (hz : ZPrecision K) {k : I} (hn : K i k < 0) :
    0 < rowWeight K i k := by
  have hki : k ≠ i := by intro h; subst k; linarith [hz.1 i]
  simp only [rowWeight,hki,if_false,zero_sub,neg_pos]
  exact div_neg_of_neg_of_pos hn (hz.1 i)

theorem colWeight_pos_of_neg (hz : ZPrecision K) {l : I} (hn : K l j < 0) :
    0 < colWeight K j l := by
  have hlj : l ≠ j := by intro h; subst l; linarith [hz.1 j]
  simp only [colWeight,hlj,if_false,zero_sub,neg_pos]
  exact div_neg_of_neg_of_pos hn (hz.1 j)

/-- Strict fill vector-field criterion in terms of actual precision edges and
an actual covariance minor. The alternate-path Schur argument gives this
minor in the main mathematical manuscript. -/
theorem powerField_strict_of_edges (hK : K*A=1) (hA : A*K=1) (hz : ZPrecision K)
    (hij : i≠j) (hKij : K i j=0) (hp : EntrywisePositive A) (t : ℝ) (ht : 0<t)
    (a b c : I) (hia : K i a < 0) (hib : K i b < 0)
    (haj : K a j < 0) (hcj : K c j < 0)
    (hminor : A a a * A b c ≠ A a c * A b a) :
    powerField K A t i j < 0 :=
  powerField_strict_of_minor K A i j hK hA hz hij hKij hp t ht a b a c
    (rowWeight_pos_of_neg K i hz hia).ne' (rowWeight_pos_of_neg K i hz hib).ne'
    (colWeight_pos_of_neg K j hz haj).ne' (colWeight_pos_of_neg K j hz hcj).ne' hminor

#print axioms rowWeight_nonneg
#print axioms colWeight_nonneg
#print axioms rowWeight_zero_missing
#print axioms colWeight_zero_missing
#print axioms row_decomposition
#print axioms col_decomposition
#print axioms joint_rows
#print axioms joint_cols
#print axioms rowMarg_sum
#print axioms colMarg_sum
#print axioms gibbs_term
#print axioms gibbs_term_strict
#print axioms joint_nonneg
#print axioms rowMarg_nonneg
#print axioms colMarg_nonneg
#print axioms joint_positive
#print axioms marg_product_positive
#print axioms joint_total
#print axioms marg_product_total
#print axioms gapTerm_nonneg
#print axioms gapTerm_pos
#print axioms entropy_eq_sum_gap
#print axioms entropy_nonneg
#print axioms entropy_positive_of_not_independent
#print axioms independence_forces_rank_one_entry
#print axioms entropy_positive_of_minor
#print axioms joint_log_identity
#print axioms entropy_expansion
#print axioms row_linear
#print axioms col_linear
#print axioms sandwich_expansion
#print axioms weighted_entropy_sandwich
#print axioms powerField_formula
#print axioms powerField_nonpos
#print axioms powerField_strict_of_minor
#print axioms entropy_zero_iff_independent
#print axioms rowWeight_pos_of_neg
#print axioms colWeight_pos_of_neg
#print axioms powerField_strict_of_edges

end
end InverseMEntropy
