import Mathlib.Tactic

namespace PrefixBias

open Finset

theorem cube_increment (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : b-a ≤ 2) :
    b^3-a^3 ≤ 6*b^2 := by
  by_cases hba : a ≤ b
  · have h1 : a^2 ≤ b^2 := by nlinarith
    have h2 : a*b ≤ b^2 := by nlinarith
    have h3 : 0 ≤ b-a := sub_nonneg.mpr hba
    have h4 : (b-a)*(b^2+b*a+a^2) ≤ (b-a)*(3*b^2) :=
      mul_le_mul_of_nonneg_left (by linarith) h3
    have h5 : (b-a)*(3*b^2) ≤ 2*(3*b^2) :=
      mul_le_mul_of_nonneg_right h (by positivity)
    nlinarith
  · have hba' : b ≤ a := le_of_not_ge hba
    have h1 : b^3 ≤ a^3 := pow_le_pow_left₀ hb hba' 3
    nlinarith

/-- Stronger deterministic maximal inequality than the source's 512+16 sum. -/
theorem cubic_prefix (B : ℕ → ℝ) (h0 : B 0 = 0)
    (hs : ∀ k, |B (k+1)-B k| ≤ 2) :
    ∀ m, |B m|^3 ≤ 6 * ∑ k ∈ range m, B (k+1)^2 := by
  intro m
  induction m with
  | zero => simp [h0]
  | succ m ih =>
    have hstep : |B (m+1)| - |B m| ≤ 2 := by
      have hh := abs_add_le (B (m+1)-B m) (B m)
      rw [sub_add_cancel] at hh
      linarith [hs m]
    have hc := cube_increment |B m| |B (m+1)| (abs_nonneg _) (abs_nonneg _) hstep
    rw [sq_abs] at hc
    rw [sum_range_succ]
    linarith

theorem cubic_maximal (B : ℕ → ℝ) (n m : ℕ) (hm : m ≤ n)
    (h0 : B 0 = 0) (hs : ∀ k, |B (k+1)-B k| ≤ 2) :
    |B m|^3 ≤ 6*∑ k ∈ range n, B (k+1)^2 := by
  have h1 := cubic_prefix B h0 hs m
  have h2 : (∑ k ∈ range m, B (k+1)^2) ≤ ∑ k ∈ range n, B (k+1)^2 := by
    exact sum_le_sum_of_subset_of_nonneg (range_mono hm) (fun i _ _ => sq_nonneg _)
  linarith

def convolution (q : ℝ) (d : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ range m, q^(m-1-k)*d (k+1)

theorem convolution_step (q : ℝ) (d : ℕ → ℝ) (m : ℕ) :
    convolution q d (m+1) = q*convolution q d m + d (m+1) := by
  unfold convolution
  rw [sum_range_succ, mul_sum]
  have hh : (∑ k ∈ range m, q^(m+1-1-k)*d (k+1)) =
      ∑ k ∈ range m, q*(q^(m-1-k)*d (k+1)) := by
    apply sum_congr rfl
    intro k hk
    have hkm := mem_range.mp hk
    have hpow : m+1-1-k = (m-1-k)+1 := by omega
    rw [hpow, pow_succ]
    ring
  rw [hh]
  simp

theorem convolution_unique (q : ℝ) (d B : ℕ → ℝ) (h0 : B 0 = 0)
    (h : ∀ k, B (k+1)=q*B k+d (k+1)) :
    ∀ m, B m = convolution q d m := by
  intro m
  induction m with
  | zero => simp [h0,convolution]
  | succ m ih =>
    rw [h,convolution_step,ih]

theorem convolution_bound (n : ℕ) (hn : 0 < n) (d B : ℕ → ℝ)
    (h0 : B 0 = 0) (hd : ∀ k, |d (k+1)| ≤ 1)
    (h : ∀ k, B (k+1)=(1-1/(n:ℝ))*B k+d (k+1)) :
    ∀ m, |B m| ≤ n := by
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have hq : 0 ≤ 1-1/(n:ℝ) := by
    apply sub_nonneg.mpr
    exact (div_le_one (by positivity)).mpr hn'
  have hqn : (1-1/(n:ℝ))*(n:ℝ) = (n:ℝ)-1 := by
    field_simp
  intro m
  induction m with
  | zero => simp [h0]
  | succ m ih =>
    rw [h]
    calc
      _ ≤ |(1-1/(n:ℝ))*B m|+|d (m+1)| := abs_add_le _ _
      _ ≤ (1-1/(n:ℝ))*(n:ℝ)+1 := by
        rw [abs_mul,abs_of_nonneg hq]
        exact add_le_add (mul_le_mul_of_nonneg_left ih hq) (hd m)
      _ = n := by rw [hqn]; ring

theorem convolution_increment (n : ℕ) (hn : 0 < n) (d B : ℕ → ℝ)
    (h0 : B 0 = 0) (hd : ∀ k, |d (k+1)| ≤ 1)
    (h : ∀ k, B (k+1)=(1-1/(n:ℝ))*B k+d (k+1)) :
    ∀ k, |B (k+1)-B k| ≤ 2 := by
  intro k
  rw [h]
  have heq : (1-1/(n:ℝ))*B k+d (k+1)-B k = -(1/(n:ℝ))*B k+d (k+1) := by ring
  rw [heq]
  calc
    _ ≤ |-(1/(n:ℝ))*B k|+|d (k+1)| := abs_add_le _ _
    _ ≤ (1/(n:ℝ))*(n:ℝ)+1 := by
      rw [abs_mul,abs_neg,abs_of_nonneg (by positivity : 0 ≤ 1/(n:ℝ))]
      exact add_le_add (mul_le_mul_of_nonneg_left (convolution_bound n hn d B h0 hd h k) (by positivity)) (hd k)
    _ = 2 := by field_simp; ring

theorem bias_path_cubic (n m : ℕ) (hn : 0 < n) (hm : m ≤ n)
    (π U B : ℕ → ℝ) (h0 : B 0 = 0)
    (hπ : ∀ k, 0 ≤ π (k+1) ∧ π (k+1) ≤ 1)
    (hU : ∀ k, 0 ≤ U k ∧ U k ≤ n)
    (h : ∀ k, B (k+1)=(1-1/(n:ℝ))*B k+(π (k+1)-U k/n)) :
    |B m|^3 ≤ 6 * ∑ k ∈ range n, B (k+1)^2 := by
  let d : ℕ → ℝ := fun k => π k - U (k-1)/n
  have hd : ∀ k, |d (k+1)| ≤ 1 := by
    intro k
    have hU' : 0 ≤ U k/(n:ℝ) ∧ U k/(n:ℝ) ≤ 1 :=
      ⟨div_nonneg (hU k).1 (by positivity), (div_le_one (by positivity)).mpr (hU k).2⟩
    dsimp [d]
    rw [abs_le]
    constructor <;> linarith [(hπ k).1,(hπ k).2,hU'.1,hU'.2]
  have hr : ∀ k, B (k+1)=(1-1/(n:ℝ))*B k+d (k+1) := by
    intro k
    simpa [d] using h k
  exact cubic_maximal B n m hm h0 (convolution_increment n hn d B h0 hd hr)

end PrefixBias
#print axioms PrefixBias.cube_increment
#print axioms PrefixBias.cubic_prefix
#print axioms PrefixBias.cubic_maximal
#print axioms PrefixBias.convolution_step
#print axioms PrefixBias.convolution_unique
#print axioms PrefixBias.convolution_bound
#print axioms PrefixBias.convolution_increment
#print axioms PrefixBias.bias_path_cubic
