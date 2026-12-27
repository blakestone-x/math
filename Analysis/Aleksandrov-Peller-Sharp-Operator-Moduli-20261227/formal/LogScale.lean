import MatrixTest
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Floor.Semiring

/-! A single scalar rule, all sizes N, all distances h. -/
noncomputable section
namespace Separated
attribute [local instance] tab
open Real

theorem depth (N : ℕ) (hn : 1 ≤ N) (h : ℝ) (h₀ : 0 < h) (h₁ : h ≤ 1) :
    ∃ n : ℕ, 2^n ≤ N ∧ h ≤ (1/64:ℝ)^n ∧
      1 + log (min (N:ℝ) h⁻¹) ≤ 64 * ((n:ℝ) + 1) := by
  have hn' : 1 ≤ (N:ℝ) := by exact_mod_cast hn
  let a := min (N:ℝ) h⁻¹
  have ha : 1 ≤ a := le_min hn' ((one_le_inv₀ h₀).mpr h₁)
  have hl : 0 < log 64 := log_pos (by norm_num)
  let n := ⌊log a / log 64⌋₊
  have he : (n:ℝ) * log 64 ≤ log a :=
    (le_div_iff₀ hl).mp (Nat.floor_le (div_nonneg (log_nonneg ha) hl.le))
  have hb : (64:ℝ)^n ≤ a := by
    apply (log_le_log_iff (by positivity) (by linarith : 0 < a)).mp
    rw [log_pow]
    exact he
  refine ⟨n, ?_, ?_, ?_⟩
  · have eh : (2:ℝ)^n ≤ (N:ℝ) := (pow_le_pow_left₀ (by norm_num)
      (by norm_num : (2:ℝ) ≤ 64) n).trans (hb.trans (min_le_left _ _))
    exact_mod_cast eh
  · rw [one_div, inv_pow, ← inv_inv h]
    exact (inv_le_inv₀ (by positivity) (by positivity)).mpr (hb.trans (min_le_right _ _))
  · have he' : log a < ((n:ℝ) + 1)*log 64 :=
      (div_lt_iff₀ hl).mp (Nat.lt_floor_add_one _)
    have hu : log 64 ≤ 63 := by linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 64)]
    change 1 + log a ≤ _
    nlinarith [show 0 ≤ (n:ℝ) by positivity]

theorem digit (k : ℕ) :
    ∃ x : Leaf (k+1), loc (k+1) x = (1/32:ℝ)^(k+1) ∧
                           |val (k+1) x| = (1/32:ℝ)^(k+1) := by
  induction k with
  | zero =>
    exact ⟨(true,()), by norm_num [loc, bit], by norm_num [val,bit]⟩
  | succ k ih =>
    obtain ⟨x,h₁,h₂⟩ := ih
    refine ⟨(false,x), ?_, ?_⟩
    · rw [loc, h₁, pow_succ _ (k+1)]
      norm_num [bit]
      ring
    · rw [val, abs_div, show bit false = 0 from rfl, zero_sub, abs_neg, h₂,
        pow_succ _ (k+1)]
      norm_num
      ring

theorem scalar_test (g : ℝ → ℝ) (hg : ∀ n, ∀ x : Leaf n, g (loc n x) = val n x / 2)
    (h : ℝ) (h₀ : 0 < h) (h₁ : h ≤ 1) :
    ∃ t : ℝ, 0 ≤ t ∧ t ≤ h ∧ h/64 ≤ |g t - g 0| := by
  have ex := exists_pow_lt_of_lt_one h₀ (by norm_num : (1/32:ℝ) < 1)
  have hu := Nat.find_spec ex
  generalize he : Nat.find ex = j at hu
  cases j with
  | zero => simp only [pow_zero] at hu; linarith
  | succ k =>
    have hle : h ≤ (1/32:ℝ)^k :=
      le_of_not_gt (Nat.find_min ex (show k < Nat.find ex by rw [he]; omega))
    obtain ⟨x,ht,hv⟩ := digit k
    refine ⟨(1/32:ℝ)^(k+1), by positivity, hu.le, ?_⟩
    have hz : g 0 = 0 := by simpa [loc,val] using hg 0 ()
    rw [← ht, hg, hz, sub_zero, abs_div, hv, pow_succ, abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith

def diff {ι : Type} (U : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) (a b v : ι → ℝ) : ι → ℝ :=
  U (a * U.symm v) - b * v

def target (N : ℕ) (h : ℝ) := h * (1 + log (min (N:ℝ) h⁻¹)) / 4096

theorem finite_test :
    ∃ g : ℝ → ℝ,
      (∀ s t : ℝ, |g s - g t| ≤ |s - t|) ∧
      (∀ s : ℝ, 1/2 ≤ |s| → g s = 0) ∧
      ∀ N : ℕ, 1 ≤ N → ∀ h : ℝ, 0 < h → h ≤ 1 →
        ∃ n : ℕ, 2^n ≤ N ∧
        ∃ (a b : V n) (U : V n ≃ₗ[ℝ] V n),
            (∀ x, |a x| ≤ 1 ∧ |b x| ≤ 1) ∧
            (∀ v, ms (U v) = ms v) ∧
            (∀ v, ms (diff U a b v) ≤ h^2 * ms v) ∧
            ∃ v, 0 < ms v ∧
              (target N h)^2 * ms v ≤ ms (diff U (g ∘ a) (g ∘ b) v) := by
  obtain ⟨g,hg₁,hg₂,hg⟩ := scalar_extension
  refine ⟨g,hg₁,hg₂, ?_⟩
  intro N hn h h₀ h₁
  obtain ⟨n,hn₁,hn₂,hn₃⟩ := depth N hn h h₀ h₁
  have hp : 0 ≤ target N h := by
    have hp' := log_nonneg (le_min (show (1:ℝ) ≤ N by exact_mod_cast hn)
      ((one_le_inv₀ h₀).mpr h₁))
    unfold target
    positivity
  by_cases e : n = 0
  · subst n
    obtain ⟨t,ht₁,ht₂,ht₃⟩ := scalar_test g hg h h₀ h₁
    refine ⟨0, hn₁, (fun _ => t), (fun _ => 0), LinearEquiv.refl ℝ (V 0),
      (fun _ => ⟨by rw [abs_of_nonneg ht₁]; linarith, by norm_num⟩), fun _ => rfl,
      ?_, (fun _ => 1), ?_, ?_⟩
    · intro v
      change (t * v () - 0 * v ())^2 ≤ h^2 * (v ())^2
      rw [zero_mul, sub_zero, mul_pow]
      exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht₁ ht₂ _) (sq_nonneg _)
    · change (0:ℝ) < 1^2
      norm_num
    · change (target N h)^2 * 1^2 ≤ (g t * 1 - g 0 * 1)^2
      simp only [one_pow, mul_one]
      apply sq_le_sq.mpr
      rw [abs_of_nonneg hp]
      apply le_trans _ ht₃
      unfold target
      norm_num at hn₃
      nlinarith
  · refine ⟨n, hn₁, loc n, loc n, rot n h, ?_, orthogonal n h, loc_upper n h, ?_⟩
    · intro x
      constructor <;> linarith [(size n x).1]
    obtain ⟨v, hv, hv'⟩ := val_lower n h h₀.le hn₂ (g ∘ loc n) (hg n)
    refine ⟨v, hv, le_trans ?_ hv'⟩
    apply mul_le_mul_of_nonneg_right _ hv.le
    apply pow_le_pow_left₀ hp
    have hn' : (1:ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr e
    unfold target
    nlinarith [mul_le_mul_of_nonneg_left hn₃ h₀.le]

theorem sum_av (n : ℕ) (f : V n) : ∑ x, f x = 2^n * av n f := by
  induction n with
  | zero =>
    change ∑ x : Unit, f x = _
    erw [Fintype.sum_unique]
    norm_num [av]
  | succ n ih =>
    change ∑ x : Bool × Leaf n, f x = _
    erw [Fintype.sum_prod_type (fun x : Bool × Leaf n => f x), Fintype.sum_bool,
      ih (fun y => f (true,y)), ih (fun y => f (false,y)), av, pow_succ]
    ring

section Padding
variable {n k N : ℕ} (e : (Leaf n ⊕ Fin k) ≃ Fin N)

def splitVec : (Fin N → ℝ) ≃ₗ[ℝ] (V n × (Fin k → ℝ)) where
  toFun f := (fun x => f (e (.inl x)), fun y => f (e (.inr y)))
  invFun z := (Sum.elim z.1 z.2) ∘ e.symm
  left_inv f := by
    funext i
    obtain ⟨x,rfl⟩ := e.surjective i
    cases x <;> simp
  right_inv z := by simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem split_sq (v : Fin N → ℝ) :
    ∑ i, (v i)^2 = 2^n * ms (splitVec e v).1 + ∑ j, ((splitVec e v).2 j)^2 := by
  rw [← e.sum_comp (fun i => (v i)^2), Fintype.sum_sum_type, sum_av]
  rfl

def bigU (U : V n ≃ₗ[ℝ] V n) : (Fin N → ℝ) ≃ₗ[ℝ] (Fin N → ℝ) :=
  ((splitVec e).trans (U.prodCongr (LinearEquiv.refl ℝ _))).trans (splitVec e).symm

theorem split_U (U : V n ≃ₗ[ℝ] V n) (v : Fin N → ℝ) :
    splitVec e (bigU e U v) = (U (splitVec e v).1, (splitVec e v).2) := by
  simp [bigU]

theorem split_Uinv (U : V n ≃ₗ[ℝ] V n) (v : Fin N → ℝ) :
    splitVec e ((bigU e U).symm v) = (U.symm (splitVec e v).1, (splitVec e v).2) := by
  obtain ⟨u,rfl⟩ := (bigU e U).surjective v
  rw [LinearEquiv.symm_apply_apply, split_U]
  simp

theorem split_mul (v z : Fin N → ℝ) :
    splitVec e (v * z) = ((splitVec e v).1 * (splitVec e z).1,
      (splitVec e v).2 * (splitVec e z).2) := rfl

def pad (a : V n) : Fin N → ℝ := (splitVec e).symm (a,0)

theorem split_pad (a : V n) : splitVec e (pad e a) = (a,0) :=
  LinearEquiv.apply_symm_apply _ _

theorem split_pad_g (g : ℝ → ℝ) (a : V n) :
    splitVec e (g ∘ pad e a) = (g ∘ a, fun _ => g 0) := by
  have : splitVec e (g ∘ pad e a) = (g ∘ (splitVec e (pad e a)).1,
       g ∘ (splitVec e (pad e a)).2) := rfl
  rw [this, split_pad]
  rfl

theorem diff_sq (U : V n ≃ₗ[ℝ] V n) (g : ℝ → ℝ) (a b : V n) (v : Fin N → ℝ) :
    ∑ i, (diff (bigU e U) (g ∘ pad e a) (g ∘ pad e b) v i)^2 =
      2^n * ms (diff U (g ∘ a) (g ∘ b) (splitVec e v).1) := by
  rw [split_sq e]
  unfold diff
  rw [map_sub, split_U, split_mul, split_mul, split_pad_g, split_pad_g, split_Uinv]
  simp

theorem pad_sq (a : V n) : ∑ i, (pad e a i)^2 = 2^n * ms a := by
  rw [split_sq e, split_pad]
  simp

theorem pad_small (a : V n) (ha : ∀ x, |a x| ≤ 1) (i : Fin N) : |pad e a i| ≤ 1 := by
  obtain ⟨x,rfl⟩ := e.surjective i
  change |Sum.elim a (0 : Fin k → ℝ) (e.symm (e x))| ≤ 1
  rw [e.symm_apply_apply]
  cases x with
  | inl x => exact ha x
  | inr y => norm_num

end Padding

/-- For all dimensions and scales, orthogonally diagonalized matrices A and B with
spectra in [-1,1], with ‖A−B‖ ≤ h but ‖g(A)−g(B)‖ ≥ h(1 + log(min N (1/h)))/4096.
The operator norm tests are expressed as inequalities of sums of coordinate squares.
Here diff U a b v is U(diag(a)(U⁻¹ v)) − diag(b)v. -/
theorem sharp_log_lower :
    ∃ g : ℝ → ℝ,
      (∀ s t : ℝ, |g s - g t| ≤ |s - t|) ∧
      (∀ s : ℝ, 1/2 ≤ |s| → g s = 0) ∧
      ∀ N : ℕ, 1 ≤ N → ∀ h : ℝ, 0 < h → h ≤ 1 →
        ∃ (a b : Fin N → ℝ) (U : (Fin N → ℝ) ≃ₗ[ℝ] (Fin N → ℝ)),
          (∀ i, |a i| ≤ 1 ∧ |b i| ≤ 1) ∧
          (∀ v, ∑ i, (U v i)^2 = ∑ i, (v i)^2) ∧
          (∀ v, ∑ i, (diff U a b v i)^2 ≤ h^2 * ∑ i, (v i)^2) ∧
          ∃ v : Fin N → ℝ, 0 < ∑ i, (v i)^2 ∧
            (h * (1 + log (min (N:ℝ) h⁻¹)) / 4096)^2 * ∑ i, (v i)^2 ≤
                ∑ i, (diff U (g ∘ a) (g ∘ b) v i)^2 := by
  obtain ⟨g, hl, hs, hg⟩ := finite_test
  refine ⟨g, hl, hs, ?_⟩
  intro N hn h h₀ h₁
  obtain ⟨n, hN, a, b, U, he, hu, hx, v, hv, hy⟩ := hg N hn h h₀ h₁
  let e : (Leaf n ⊕ Fin (N - 2^n)) ≃ Fin N :=
    Fintype.equivOfCardEq (by simp [Fintype.card_sum, leaves, Nat.add_sub_of_le hN])
  refine ⟨pad e a, pad e b, bigU e U, fun i =>
    ⟨pad_small e a (fun x => (he x).1) i, pad_small e b (fun x => (he x).2) i⟩,
    ?_, ?_, pad e v, ?_, ?_⟩
  · intro z
    rw [split_sq e, split_sq e z, split_U]
    simp only [hu]
  · intro z
    have hd := diff_sq e U id a b z
    simp only [Function.id_comp] at hd
    rw [hd, split_sq e z]
    calc
      _ ≤ 2^n * (h^2 * ms (splitVec e z).1) :=
        mul_le_mul_of_nonneg_left (hx _) (by positivity)
      _ = h^2 * (2^n * ms (splitVec e z).1) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (le_add_of_nonneg_right
        (Finset.sum_nonneg fun _ _ => sq_nonneg _)) (sq_nonneg _)
  · rw [pad_sq]
    positivity
  · rw [pad_sq, diff_sq, split_pad, mul_left_comm]
    exact mul_le_mul_of_nonneg_left hy (by positivity)

#print axioms depth
#print axioms scalar_test
#print axioms finite_test
#print axioms sharp_log_lower
end Separated
