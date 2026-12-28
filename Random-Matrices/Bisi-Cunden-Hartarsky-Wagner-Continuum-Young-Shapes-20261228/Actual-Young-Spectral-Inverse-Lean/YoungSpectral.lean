import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Vandermonde
open PowerSeries Finset Classical
open scoped BigOperators
noncomputable section
namespace YoungSpectral
set_option linter.unusedSectionVars false
def input (k : ℕ) (r : ℕ → ℝ) : PowerSeries ℝ :=
  PowerSeries.mk fun j => if j = 0 then 0 else (k:ℝ)*r (j-1)
def spectralExp (k : ℕ) (r : ℕ → ℝ) : PowerSeries ℝ :=
  (PowerSeries.exp ℝ).subst (input k r)
def moment (k : ℕ) (r : ℕ → ℝ) : ℝ :=
  if k = 0 then 1 else PowerSeries.coeff (k+1) (spectralExp k r) / (k:ℝ)
@[simp] theorem input_coeff_zero (k : ℕ) (r : ℕ → ℝ) :
    PowerSeries.coeff 0 (input k r) = 0 := by simp [input]
@[simp] theorem input_coeff_succ (k j : ℕ) (r : ℕ → ℝ) :
    PowerSeries.coeff (j+1) (input k r) = (k:ℝ)*r j := by simp [input]
theorem input_hasSubst (k : ℕ) (r : ℕ → ℝ) : PowerSeries.HasSubst (input k r) := by
  apply PowerSeries.HasSubst.of_constantCoeff_zero'
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,input_coeff_zero]
theorem input_constant_zero (k : ℕ) (r : ℕ → ℝ) :
    PowerSeries.constantCoeff (input k r) = 0 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,input_coeff_zero]
theorem coefficient_power_zero {F : PowerSeries ℝ} (hF : F.constantCoeff = 0)
    {n j : ℕ} (h : n < j) : PowerSeries.coeff n (F^j) = 0 := by
  apply PowerSeries.coeff_of_lt_order
  exact (by exact_mod_cast h : (n:ℕ∞) < j).trans_le
    (PowerSeries.le_order_pow_of_constantCoeff_eq_zero j hF)
theorem exp_coefficient_finite (k n : ℕ) (r : ℕ → ℝ) :
    PowerSeries.coeff n (spectralExp k r) =
      ∑ j ∈ Finset.range (n+1),
        PowerSeries.coeff j (PowerSeries.exp ℝ) *
        PowerSeries.coeff n (input k r ^j) := by
  unfold spectralExp
  rw [PowerSeries.coeff_subst' (input_hasSubst k r)]
  simp only [smul_eq_mul]
  apply finsum_eq_sum_of_support_subset
  intro j hj
  rw [Finset.mem_coe,Finset.mem_range]
  by_contra h
  have hh : n < j := by omega
  apply hj
  change PowerSeries.coeff j (PowerSeries.exp ℝ) * PowerSeries.coeff n (input k r ^ j) = 0
  rw [coefficient_power_zero (input_constant_zero k r) hh,mul_zero]
theorem coeff_pow_agree_upto (F G : PowerSeries ℝ) (n : ℕ)
    (h : ∀ i ≤ n, PowerSeries.coeff i F = PowerSeries.coeff i G) (j : ℕ) :
    ∀ i ≤ n, PowerSeries.coeff i (F^j) = PowerSeries.coeff i (G^j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    intro i hi
    rw [pow_succ,pow_succ,PowerSeries.coeff_mul,PowerSeries.coeff_mul]
    apply Finset.sum_congr rfl
    intro p hp
    have hp' := Finset.mem_antidiagonal.mp hp
    rw [ih p.1 (by omega),h p.2 (by omega)]
theorem coeff_high_power_agree (F G : PowerSeries ℝ) (n : ℕ)
    (hF : F.constantCoeff = 0) (hG : G.constantCoeff = 0)
    (h : ∀ i < n, PowerSeries.coeff i F = PowerSeries.coeff i G)
    (j : ℕ) (hj : 2 ≤ j) : PowerSeries.coeff n (F^j) = PowerSeries.coeff n (G^j) := by
  obtain ⟨l,rfl⟩ : ∃ l, j = l+2 := ⟨j-2,by omega⟩
  rw [show l+2 = (l+1)+1 by omega,pow_succ F (l+1),pow_succ G (l+1),PowerSeries.coeff_mul,PowerSeries.coeff_mul]
  apply Finset.sum_congr rfl
  intro p hp
  have hs := Finset.mem_antidiagonal.mp hp
  by_cases h0 : p.1 = 0
  · simp [h0,PowerSeries.coeff_zero_eq_constantCoeff_apply,hF,hG]
  · by_cases h1 : p.2 = 0
    · rw [h1,PowerSeries.coeff_zero_eq_constantCoeff_apply,PowerSeries.coeff_zero_eq_constantCoeff_apply,
        hF,hG,mul_zero,mul_zero]
    · have hp1 : p.1 < n := by omega
      have hp2 : p.2 < n := by omega
      have hh := coeff_pow_agree_upto F G (n-1) (fun i hi => h i (by omega)) (l+1)
      rw [hh p.1 (by omega),h p.2 hp2]
theorem input_agree_below (k n : ℕ) (r s : ℕ → ℝ)
    (h : ∀ j < n, r j = s j) :
    ∀ i < n+1, PowerSeries.coeff i (input k r) = PowerSeries.coeff i (input k s) := by
  intro i hi
  cases i with
  | zero => simp
  | succ j =>
    rw [input_coeff_succ,input_coeff_succ,h j (by omega)]
theorem spectralExp_triangular (k n : ℕ) (r s : ℕ → ℝ)
    (h : ∀ j < n, r j = s j) :
    PowerSeries.coeff (n+1) (spectralExp k r) -
      PowerSeries.coeff (n+1) (spectralExp k s) = (k:ℝ)*(r n-s n) := by
  rw [exp_coefficient_finite,exp_coefficient_finite,← Finset.sum_sub_distrib]
  rw [Finset.sum_eq_single 1]
  · simp [PowerSeries.coeff_exp,input_coeff_succ]
    ring
  · intro j hj hne
    by_cases hj0 : j=0
    · subst j
      simp
    · have hj2 : 2 ≤ j := by omega
      rw [coeff_high_power_agree _ _ _ (input_constant_zero k r) (input_constant_zero k s)
        (input_agree_below k n r s h) j hj2,sub_self]
  · simp
theorem moment_triangular (k : ℕ) (hk : 0 < k) (r s : ℕ → ℝ)
    (h : ∀ j < k, r j = s j) : moment k r - moment k s = r k-s k := by
  unfold moment
  rw [if_neg hk.ne',if_neg hk.ne',← sub_div,spectralExp_triangular k k r s h]
  field_simp

def correction (k : ℕ) (r : ℕ → ℝ) : ℝ :=
  moment k (fun j => if j < k then r j else 0)
theorem moment_decomposition (k : ℕ) (hk : 0 < k) (r : ℕ → ℝ) :
    moment k r = r k + correction k r := by
  have h := moment_triangular k hk r (fun j => if j < k then r j else 0)
    (fun j hj => by simp [hj])
  unfold correction
  simp at h
  linarith
theorem correction_congr (k : ℕ) (r s : ℕ → ℝ) (h : ∀ j < k, r j = s j) :
    correction k r = correction k s := by
  unfold correction
  congr 1
  funext j
  by_cases hj : j < k <;> simp [hj,h j]
theorem moment_prefix_eq (k : ℕ) (r s : ℕ → ℝ) (h : ∀ j ≤ k, r j = s j) :
    moment k r = moment k s := by
  by_cases hk : k=0
  · subst k; simp [moment]
  · have hh := moment_triangular k (Nat.pos_of_ne_zero hk) r s
      (fun j hj => h j hj.le)
    rw [h k le_rfl,sub_self] at hh
    exact sub_eq_zero.mp hh
theorem moment_injective_fixed_zero (r s : ℕ → ℝ) (h0 : r 0 = s 0)
    (h : ∀ k, moment k r = moment k s) : r = s := by
  funext k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hk : k=0
    · simpa [hk] using h0
    · have hh := moment_triangular k (Nat.pos_of_ne_zero hk) r s ih
      rw [h k,sub_self] at hh
      exact (sub_eq_zero.mp hh.symm)
def recover (z : ℝ) (m : ℕ → ℝ) (k : ℕ) : ℝ :=
  if _h : k=0 then z
  else m k - correction k (fun j => if _hj : j < k then recover z m j else 0)
termination_by k
theorem recover_zero (z : ℝ) (m : ℕ → ℝ) : recover z m 0 = z := by rw [recover]; simp
theorem recover_succ (z : ℝ) (m : ℕ → ℝ) (k : ℕ) :
    recover z m (k+1) = m (k+1) - correction (k+1)
      (fun j => if j < k+1 then recover z m j else 0) := by
  rw [recover]
  simp
theorem recover_left_inverse (r : ℕ → ℝ) :
    recover (r 0) (fun k => moment k r) = r := by
  funext k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hk : k=0
    · subst k; rw [recover_zero]
    · rw [recover]
      simp only [hk,dite_eq_ite,if_false]
      have hcon : correction k (fun j => if j < k then recover (r 0) (fun k => moment k r) j else 0) =
          correction k r := by
        apply correction_congr
        intro j hj
        simp [hj,ih j hj]
      rw [hcon,moment_decomposition k (Nat.pos_of_ne_zero hk)]
      ring
theorem recover_right_inverse (z : ℝ) (m : ℕ → ℝ) (hm : m 0=1) :
    (fun k => moment k (recover z m)) = m := by
  funext k
  by_cases hk : k=0
  · subst k; simp [moment,hm]
  · rw [moment_decomposition k (Nat.pos_of_ne_zero hk)]
    have hr : recover z m k = m k - correction k (fun j => if j < k then recover z m j else 0) := by
      rw [recover]
      simp only [hk,dite_eq_ite,if_false]
    rw [hr]
    have hh : correction k (fun j => if j < k then recover z m j else 0) =
      correction k (recover z m) := by
      apply correction_congr
      intro j hj
      simp [hj]
    rw [hh]
    ring

def deltaZero : ℕ → ℝ := fun j => if j=0 then 1 else 0
theorem delta_input (k : ℕ) : input k deltaZero = PowerSeries.monomial 1 (k:ℝ) := by
  ext j
  cases j with
  | zero => rw [input_coeff_zero,PowerSeries.coeff_monomial]; simp
  | succ j =>
    cases j with
    | zero => simp [deltaZero]
    | succ j => rw [input_coeff_succ,PowerSeries.coeff_monomial]; simp [deltaZero]
theorem triangle_moment (k : ℕ) (hk : 0 < k) :
    moment k deltaZero = (k:ℝ)^k / ((k+1).factorial:ℝ) := by
  unfold moment
  rw [if_neg hk.ne',exp_coefficient_finite]
  simp_rw [delta_input,PowerSeries.monomial_pow]
  rw [Finset.sum_eq_single (k+1)]
  · simp only [mul_one,PowerSeries.coeff_monomial,ite_true,PowerSeries.coeff_exp,
      map_div₀,map_one,map_natCast]
    rw [pow_succ]
    field_simp
  · intro j _ hj
    have hne : k+1 ≠ j := hj.symm
    simp [PowerSeries.coeff_monomial,hne]
  · simp

section Histogram
variable {L q : ℕ}
def column (height : Fin L → ℕ) (i : Fin q) : ℕ :=
  (Finset.univ.filter (fun j : Fin L => i.val+1 ≤ height j)).card
theorem column_threshold (height : Fin L → ℕ) (hmono : Antitone height)
    (i : Fin q) (j : Fin L) :
    j.val+1 ≤ column height i ↔ i.val+1 ≤ height j := by
  unfold column
  constructor
  · intro h
    by_contra hn
    have hsub : (Finset.univ.filter (fun j' : Fin L => i.val+1 ≤ height j')) ⊆
        Finset.univ.filter (fun j' : Fin L => j' < j) := by
      intro j' hj'
      simp only [Finset.mem_filter,Finset.mem_univ,true_and] at *
      by_contra hj
      have hle : j ≤ j' := le_of_not_gt hj
      have hh := hmono hle
      omega
    have hc := Finset.card_le_card hsub
    have he : (Finset.univ.filter (fun j' : Fin L => j' < j)).card = j.val := by
      have hE : (Finset.univ.filter (fun j' : Fin L => j' < j)) = Finset.Iio j := by
        ext x; simp
      rw [hE,Fin.card_Iio]
    rw [he] at hc
    omega
  · intro h
    have hsub : Finset.Iic j ⊆ Finset.univ.filter (fun j' : Fin L => i.val+1 ≤ height j') := by
      intro j' hj'
      simp only [Finset.mem_Iic] at hj'
      simp only [Finset.mem_filter,Finset.mem_univ,true_and]
      exact h.trans (hmono hj')
    have hc := Finset.card_le_card hsub
    rw [Fin.card_Iic] at hc
    exact hc
theorem histogram_conjugacy (height : Fin L → ℕ) (hmono : Antitone height)
    (hbound : ∀ j, height j ≤ q) (j : Fin L) :
    (Finset.univ.filter (fun i : Fin q => j.val+1 ≤ column height i)).card = height j := by
  have he : (Finset.univ.filter (fun i : Fin q => j.val+1 ≤ column height i)) =
      Finset.univ.filter (fun i : Fin q => i.val < height j) := by
    ext i
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,column_threshold height hmono]
    omega
  rw [he]
  have he' : (Finset.univ.filter (fun i : Fin q => i.val < height j)).card = height j := by
    rw [← Finset.card_range (height j)]
    apply Finset.card_bij (fun (i : Fin q) _ => i.val)
      (t := Finset.range (height j))
    · intro i hi
      simpa using hi
    · intro i _ i' _ h
      exact Fin.ext h
    · intro m hm
      have hm' := Finset.mem_range.mp hm
      let i : Fin q := ⟨m,hm'.trans_le (hbound j)⟩
      exact ⟨i,by simp [i,hm'],rfl⟩
  exact he'
theorem normalized_histogram_survival (hq : 0 < q) (height : Fin L → ℕ)
    (hmono : Antitone height) (hbound : ∀ j, height j ≤ q) (j : Fin L) :
    (∑ i : Fin q, if (j.val+1:ℝ)/(q:ℝ) ≤ (column height i:ℝ)/(q:ℝ)
      then (1:ℝ)/(q:ℝ) else 0) = (height j:ℝ)/(q:ℝ) := by
  have hp : (0:ℝ) < q := by exact_mod_cast hq
  have he (i : Fin q) : (j.val+1:ℝ)/(q:ℝ) ≤ (column height i:ℝ)/(q:ℝ) ↔
      j.val+1 ≤ column height i := by
    rw [div_le_div_iff_of_pos_right hp]
    exact_mod_cast (Iff.rfl : j.val+1 ≤ column height i ↔ j.val+1 ≤ column height i)
  simp_rw [he,← Finset.sum_filter]
  rw [Finset.sum_const,histogram_conjugacy height hmono hbound,nsmul_eq_mul]
  ring

def multiplicity (height : Fin L → ℕ) (h : ℕ) : ℕ :=
  (Finset.univ.filter (fun j : Fin L => height j = h)).card
theorem column_cumulative (height : Fin L → ℕ) (hbound : ∀ j, height j ≤ q) (i : Fin q) :
    column height i = ∑ h ∈ Finset.Icc (i.val+1) q, multiplicity height h := by
  unfold column multiplicity
  rw [Finset.sum_card_fiberwise_eq_card_filter]
  congr 1
  ext j
  simp [Finset.mem_Icc,hbound j]
def heightExtended (height : Fin L → ℕ) (j : ℕ) : ℕ :=
  if h : j < L then height ⟨j,h⟩ else 0
theorem column_le_length (height : Fin L → ℕ) (i : Fin q) :
    column height i ≤ L := by
  unfold column
  exact (Finset.card_filter_le _ _).trans_eq (by simp)
theorem exact_floor_survival (hq : 0 < q) (height : Fin L → ℕ)
    (hmono : Antitone height) (hbound : ∀ j, height j ≤ q)
    (t : ℝ) (ht : 0 ≤ t) :
    (∑ i : Fin q, if t < (column height i:ℝ)/(q:ℝ)
      then (1:ℝ)/(q:ℝ) else 0) =
      (heightExtended height ⌊(q:ℝ)*t⌋₊ : ℝ)/(q:ℝ) := by
  have hp : (0:ℝ) < q := by exact_mod_cast hq
  let m := ⌊(q:ℝ)*t⌋₊
  have he (i : Fin q) : t < (column height i:ℝ)/(q:ℝ) ↔ m+1 ≤ column height i := by
    rw [lt_div_iff₀ hp,mul_comm t,← Nat.floor_lt (mul_nonneg hp.le ht)]
    omega
  simp_rw [he,← Finset.sum_filter]
  rw [Finset.sum_const,nsmul_eq_mul]
  by_cases hm : m < L
  · let j : Fin L := ⟨m,hm⟩
    have hc := histogram_conjugacy height hmono hbound (q:=q) j
    change (Finset.univ.filter (fun i : Fin q => m+1 ≤ column height i)).card =
      height j at hc
    rw [hc]
    change (height j:ℝ)*(1/(q:ℝ)) = (heightExtended height m:ℝ)/(q:ℝ)
    simp [heightExtended,hm,j,div_eq_mul_inv]
  · have hzero : (Finset.univ.filter (fun i : Fin q => m+1 ≤ column height i)) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro i hi
      have hc := Finset.mem_filter.mp hi |>.2
      have hL := column_le_length height i
      omega
    rw [hzero,Finset.card_empty,Nat.cast_zero,zero_mul]
    change 0 = (heightExtended height m:ℝ)/(q:ℝ)
    simp [heightExtended,hm]
end Histogram

theorem spectralExp_constant (k : ℕ) (r : ℕ → ℝ) :
    PowerSeries.coeff 0 (spectralExp k r) = 1 := by
  rw [exp_coefficient_finite]
  simp
theorem spectralExp_differential (k : ℕ) (r : ℕ → ℝ) :
    PowerSeries.derivative ℝ (spectralExp k r) =
      spectralExp k r * PowerSeries.derivative ℝ (input k r) := by
  unfold spectralExp
  rw [PowerSeries.derivative_subst ℝ (input_hasSubst k r),PowerSeries.derivative_exp]
theorem spectralExp_recurrence (k n : ℕ) (r : ℕ → ℝ) :
    ((n+1:ℕ):ℝ) * PowerSeries.coeff (n+1) (spectralExp k r) =
      ∑ ij ∈ Finset.antidiagonal n,
        PowerSeries.coeff ij.1 (spectralExp k r) *
          (((ij.2+1:ℕ):ℝ) * ((k:ℝ)*r ij.2)) := by
  have h := congrArg (PowerSeries.coeff n) (spectralExp_differential k r)
  rw [PowerSeries.coeff_derivative,PowerSeries.coeff_mul] at h
  simp only [PowerSeries.coeff_derivative,input_coeff_succ] at h
  rw [mul_comm] at h
  push_cast
  rw [h]
  apply Finset.sum_congr rfl
  intro ij _
  ring
theorem moment_prefix_inverse (r s : ℕ → ℝ) (n : ℕ)
    (h0 : r 0 = s 0) (h : ∀ k ≤ n, moment k r = moment k s) :
    ∀ k ≤ n, r k = s k := by
  intro k hk
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hz : k=0
    · simpa [hz] using h0
    · have ht := moment_triangular k (Nat.pos_of_ne_zero hz) r s
        (fun j hj => ih j hj (hj.le.trans hk))
      rw [h k hk,sub_self] at ht
      exact sub_eq_zero.mp ht.symm
section FiniteAtoms
def atomMoments {n : ℕ} (a w : Fin n → ℝ) (k : ℕ) : ℝ :=
  ∑ i : Fin n, w i * a i ^ k
theorem atom_moments_unique {n : ℕ} (a w w' : Fin n → ℝ) (ha : Function.Injective a)
    (h : ∀ k : Fin n, atomMoments a w k.val = atomMoments a w' k.val) :
    w = w' := by
  have he : w-w' = 0 := by
    apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero ha
    intro k
    simp only [Pi.sub_apply,sub_mul,Finset.sum_sub_distrib]
    exact sub_eq_zero.mpr (h k)
  funext i
  exact sub_eq_zero.mp (congrFun he i)
theorem finite_spectral_atom_inverse {n : ℕ} (a w w' : Fin n → ℝ) (ha : Function.Injective a)
    (h0 : atomMoments a w 0 = atomMoments a w' 0)
    (h : ∀ k : Fin n, moment k.val (atomMoments a w) = moment k.val (atomMoments a w')) :
    w = w' := by
  apply atom_moments_unique a w w' ha
  intro k
  apply moment_prefix_inverse (atomMoments a w) (atomMoments a w') (n-1) h0
  · intro j hj
    have hjn : j < n := by have := k.isLt; omega
    exact h ⟨j,hjn⟩
  · have := k.isLt
    omega
end FiniteAtoms

def uniformMoments (j : ℕ) : ℝ := 1/((j+1:ℕ):ℝ)
def uniformCoeff (k n : ℕ) : ℝ := PowerSeries.coeff n (spectralExp k uniformMoments)
theorem uniform_recurrence (k n : ℕ) :
    ((n+1:ℕ):ℝ) * uniformCoeff k (n+1) =
      (k:ℝ)*∑ i ∈ range (n+1), uniformCoeff k i := by
  have h := spectralExp_recurrence k n uniformMoments
  change ((n+1:ℕ):ℝ) * uniformCoeff k (n+1) =
    ∑ ij ∈ Finset.antidiagonal n, uniformCoeff k ij.1 *
      (((ij.2+1:ℕ):ℝ) * ((k:ℝ)*uniformMoments ij.2)) at h
  have hterm (j : ℕ) : ((j+1:ℕ):ℝ)*((k:ℝ)*uniformMoments j) = k := by
    unfold uniformMoments
    field_simp
  simp_rw [hterm] at h
  rw [h,Finset.mul_sum,Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  apply Finset.sum_congr rfl
  intro i _
  ring
theorem uniform_first_order (k n : ℕ) :
    ((n+1:ℕ):ℝ)*uniformCoeff k (n+1) =
      ((k+n:ℕ):ℝ)*uniformCoeff k n := by
  cases n with
  | zero =>
    simpa using uniform_recurrence k 0
  | succ n =>
    have h := uniform_recurrence k (n+1)
    have hprev := uniform_recurrence k n
    rw [Finset.sum_range_succ] at h
    push_cast at *
    linarith [show (k:ℝ)*(∑ i ∈ range (n+1), uniformCoeff k i +
      uniformCoeff k (n+1)) = (k:ℝ)*∑ i ∈ range (n+1), uniformCoeff k i +
      (k:ℝ)*uniformCoeff k (n+1) by ring]
theorem uniform_coeff_factorial (k n : ℕ) (hk : 0 < k) :
    uniformCoeff k n = ((k+n-1).factorial:ℝ) /
      (((k-1).factorial:ℝ)*(n.factorial:ℝ)) := by
  induction n with
  | zero =>
    unfold uniformCoeff
    rw [spectralExp_constant]
    simp [Nat.factorial_ne_zero]
  | succ n ih =>
    have h := uniform_first_order k n
    rw [ih] at h
    have hN : k+n+1-1 = (k+n-1)+1 := by omega
    rw [show k+(n+1)-1 = k+n+1-1 by omega,hN,Nat.factorial_succ,Nat.factorial_succ]
    have hnn : (k+n-1+1:ℕ) = k+n := by omega
    rw [hnn]
    push_cast at *
    have hn : (0:ℝ) < n+1 := by positivity
    apply (eq_div_iff (by positivity : (((k-1).factorial:ℝ) *
      (((n:ℝ)+1)*(n.factorial:ℝ))) ≠ 0)).mpr
    field_simp at h
    nlinarith
theorem square_uniform_moment (k : ℕ) (hk : 0 < k) :
    moment k uniformMoments = ((2*k).factorial:ℝ) /
      ((k.factorial:ℝ)*((k+1).factorial:ℝ)) := by
  unfold moment
  rw [if_neg hk.ne']
  change uniformCoeff k (k+1)/(k:ℝ) = _
  rw [uniform_coeff_factorial k (k+1) hk,show k+(k+1)-1 = 2*k by omega]
  have hkfact : (k.factorial:ℝ) = (k:ℝ)*((k-1).factorial:ℝ) := by
    have h := Nat.factorial_succ (k-1)
    rw [show k-1+1 = k by omega] at h
    exact_mod_cast h
  rw [hkfact]
  field_simp
end YoungSpectral

#print axioms YoungSpectral.input_coeff_zero
#print axioms YoungSpectral.input_coeff_succ
#print axioms YoungSpectral.input_hasSubst
#print axioms YoungSpectral.input_constant_zero
#print axioms YoungSpectral.coefficient_power_zero
#print axioms YoungSpectral.exp_coefficient_finite
#print axioms YoungSpectral.coeff_pow_agree_upto
#print axioms YoungSpectral.coeff_high_power_agree
#print axioms YoungSpectral.input_agree_below
#print axioms YoungSpectral.spectralExp_triangular
#print axioms YoungSpectral.moment_triangular
#print axioms YoungSpectral.moment_decomposition
#print axioms YoungSpectral.correction_congr
#print axioms YoungSpectral.moment_prefix_eq
#print axioms YoungSpectral.moment_injective_fixed_zero
#print axioms YoungSpectral.recover_zero
#print axioms YoungSpectral.recover_succ
#print axioms YoungSpectral.recover_left_inverse
#print axioms YoungSpectral.recover_right_inverse
#print axioms YoungSpectral.delta_input
#print axioms YoungSpectral.triangle_moment
#print axioms YoungSpectral.column_threshold
#print axioms YoungSpectral.histogram_conjugacy
#print axioms YoungSpectral.normalized_histogram_survival
#print axioms YoungSpectral.column_cumulative
#print axioms YoungSpectral.column_le_length
#print axioms YoungSpectral.exact_floor_survival
#print axioms YoungSpectral.spectralExp_constant
#print axioms YoungSpectral.spectralExp_differential
#print axioms YoungSpectral.spectralExp_recurrence
#print axioms YoungSpectral.moment_prefix_inverse
#print axioms YoungSpectral.atom_moments_unique
#print axioms YoungSpectral.finite_spectral_atom_inverse
#print axioms YoungSpectral.uniform_recurrence
#print axioms YoungSpectral.uniform_first_order
#print axioms YoungSpectral.uniform_coeff_factorial
#print axioms YoungSpectral.square_uniform_moment
