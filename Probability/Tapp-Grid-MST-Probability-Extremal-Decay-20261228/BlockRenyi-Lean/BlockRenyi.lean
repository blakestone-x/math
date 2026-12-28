import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

set_option linter.unusedSectionVars false
open Finset
open scoped BigOperators
namespace BlockRenyi

variable {Y : Type*} [Fintype Y] [DecidableEq Y]

noncomputable def Psum (a : ℝ) (p : Y → ℝ) : ℝ := ∑ y, p y ^ a

noncomputable def Ent (a : ℝ) (p : Y → ℝ) : ℝ :=
  Real.log (Psum a p) / (1-a)

noncomputable def supp (p : Y → ℝ) : Finset Y := by
  classical exact univ.filter (fun y => 0 < p y)

theorem sum_supp (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) :
    ∑ y ∈ supp p, p y = ∑ y, p y := by
  classical
  apply sum_subset (filter_subset ..)
  intro y h hy
  have hh : ¬ 0 < p y := by simpa [supp] using hy
  exact le_antisymm (le_of_not_gt hh) (hp y)

theorem power_sum_supp (a : ℝ) (ha : 0 < a) (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) :
    ∑ y ∈ supp p, p y ^ a = Psum a p := by
  classical
  apply sum_subset (filter_subset ..)
  intro y h hy
  have hh : ¬ 0 < p y := by simpa [supp] using hy
  rw [le_antisymm (le_of_not_gt hh) (hp y),Real.zero_rpow ha.ne']

theorem normalized_power_lower_high (a : ℝ) (ha : 1 ≤ a)
    (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hs : ∑ y, p y = 1)
    (D : ℕ) (hD : (supp p).card ≤ D) :
    (D : ℝ) ^ (1-a) ≤ Psum a p := by
  classical
  let S := supp p
  have hS : (∑ y ∈ S, p y) = 1 := (sum_supp p hp).trans hs
  have hN : S.card ≠ 0 := by
    intro hn
    have he := card_eq_zero.mp hn
    rw [he,sum_empty] at hS
    norm_num at hS
  let N : ℝ := S.card
  have hNp : 0 < N := by
    dsimp [N]; exact_mod_cast Nat.pos_of_ne_zero hN
  have hw : ∑ y ∈ S, N⁻¹ = 1 := by
    simp [N, hNp.ne']
  have hj := (convexOn_rpow ha).map_sum_le
    (t := S) (w := fun _ => N⁻¹) (p := p)
    (fun _ _ => inv_nonneg.mpr hNp.le) hw (fun y _ => hp y)
  simp only [smul_eq_mul, ← mul_sum, hS, mul_one] at hj
  have hh : N ^ (1-a) ≤ ∑ y ∈ S, p y ^ a := by
    have hh' := (le_div_iff₀ hNp).mp (by simpa [div_eq_mul_inv, mul_comm, one_div] using hj :
      (N⁻¹)^a ≤ (∑ y ∈ S, p y ^ a)/N)
    have hpow : (N⁻¹)^a * N = N^(1-a) := by
      rw [Real.inv_rpow hNp.le, ← Real.rpow_neg hNp.le]
      calc
        N^(-a) * N = N^(-a) * N^(1:ℝ) := by rw [Real.rpow_one]
        _ = N^(1-a) := by rw [← Real.rpow_add hNp]; congr 1; ring
    rw [hpow] at hh'
    exact hh'
  have hND : N ≤ (D : ℝ) := by dsimp [N,S]; exact_mod_cast hD
  have hpow := Real.rpow_le_rpow_of_nonpos hNp hND (by linarith : 1-a ≤ 0)
  exact hpow.trans (hh.trans_eq (power_sum_supp a (by linarith) p hp))

theorem normalized_power_upper_low (a : ℝ) (ha : 0 < a) (ha1 : a ≤ 1)
    (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hs : ∑ y, p y = 1)
    (D : ℕ) (hD : (supp p).card ≤ D) :
    Psum a p ≤ (D : ℝ) ^ (1-a) := by
  classical
  let S := supp p
  have hS : (∑ y ∈ S, p y) = 1 := (sum_supp p hp).trans hs
  have hN : S.card ≠ 0 := by
    intro hn
    have he := card_eq_zero.mp hn
    rw [he,sum_empty] at hS
    norm_num at hS
  let N : ℝ := S.card
  have hNp : 0 < N := by
    dsimp [N]; exact_mod_cast Nat.pos_of_ne_zero hN
  have hw : ∑ y ∈ S, N⁻¹ = 1 := by
    simp [N, hNp.ne']
  have hj := (Real.concaveOn_rpow ha.le ha1).le_map_sum
    (t := S) (w := fun _ => N⁻¹) (p := p)
    (fun _ _ => inv_nonneg.mpr hNp.le) hw (fun y _ => hp y)
  simp only [smul_eq_mul, ← mul_sum, hS, mul_one] at hj
  have hh : (∑ y ∈ S, p y ^ a) ≤ N ^ (1-a) := by
    have hh' := (div_le_iff₀ hNp).mp (by simpa [div_eq_mul_inv, mul_comm, one_div] using hj :
      (∑ y ∈ S, p y ^ a)/N ≤ (N⁻¹)^a)
    have hpow : (N⁻¹)^a * N = N^(1-a) := by
      rw [Real.inv_rpow hNp.le, ← Real.rpow_neg hNp.le]
      calc
        N^(-a) * N = N^(-a) * N^(1:ℝ) := by rw [Real.rpow_one]
        _ = N^(1-a) := by rw [← Real.rpow_add hNp]; congr 1; ring
    rw [hpow] at hh'
    exact hh'
  have hND : N ≤ (D : ℝ) := by dsimp [N,S]; exact_mod_cast hD
  have hpow := Real.rpow_le_rpow hNp.le hND (by linarith : 0 ≤ 1-a)
  exact (power_sum_supp a ha p hp).symm.le.trans (hh.trans hpow)

theorem normalized_power_upper_high (a : ℝ) (ha : 1 ≤ a)
    (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hs : ∑ y, p y = 1) :
    Psum a p ≤ 1 := by
  rw [← hs]
  apply sum_le_sum
  intro y hy
  have hpy : p y ≤ 1 := by
    rw [← hs]
    exact single_le_sum (fun z _ => hp z) (mem_univ y)
  simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_ge' (hp y) hpy
    (by norm_num : 0 ≤ (1:ℝ)) ha

theorem normalized_power_lower_low (a : ℝ) (ha : 0 < a) (ha1 : a ≤ 1)
    (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hs : ∑ y, p y = 1) :
    1 ≤ Psum a p := by
  rw [← hs]
  apply sum_le_sum
  intro y hy
  have hpy : p y ≤ 1 := by
    rw [← hs]
    exact single_le_sum (fun z _ => hp z) (mem_univ y)
  simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_ge' (hp y) hpy ha.le ha1

theorem row_power_bounds (a : ℝ) (ha : 0 < a)
    (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (D : ℕ) (hD : (supp p).card ≤ D) :
    let M := ∑ y, p y
    (1 ≤ a → (D : ℝ)^(1-a)*M^a ≤ Psum a p ∧ Psum a p ≤ M^a) ∧
    (a ≤ 1 → M^a ≤ Psum a p ∧ Psum a p ≤ (D : ℝ)^(1-a)*M^a) := by
  classical
  dsimp only
  let M : ℝ := ∑ y, p y
  have hM : 0 ≤ M := sum_nonneg fun y _ => hp y
  by_cases h0 : M = 0
  · have hp0 (y : Y) : p y = 0 := by
      have hh : p y ≤ M := single_le_sum (fun z _ => hp z) (mem_univ y)
      rw [h0] at hh
      exact le_antisymm hh (hp y)
    have hs0 : Psum a p = 0 := by simp [Psum,hp0,Real.zero_rpow ha.ne']
    change (1 ≤ a → (D : ℝ)^(1-a)*M^a ≤ Psum a p ∧ Psum a p ≤ M^a) ∧
      (a ≤ 1 → M^a ≤ Psum a p ∧ Psum a p ≤ (D : ℝ)^(1-a)*M^a)
    simp [h0,hs0,Real.zero_rpow ha.ne']
  · have hMp : 0 < M := lt_of_le_of_ne hM (Ne.symm h0)
    let q : Y → ℝ := fun y => p y / M
    have hq (y : Y) : 0 ≤ q y := div_nonneg (hp y) hM
    have hqs : ∑ y, q y = 1 := by
      simp only [q, div_eq_mul_inv, ← sum_mul]
      change M * M⁻¹ = 1
      exact mul_inv_cancel₀ h0
    have hqS : supp q = supp p := by
      ext y
      simp [supp,q,hMp]
    have hqD : (supp q).card ≤ D := by simpa [hqS] using hD
    have hP : Psum a p = M^a * Psum a q := by
      rw [Psum,Psum,mul_sum]
      apply sum_congr rfl
      intro y hy
      rw [show p y = M*q y by dsimp [q]; field_simp]
      exact Real.mul_rpow hM (hq y)
    have hMa : 0 ≤ M^a := Real.rpow_nonneg hM _
    change (1 ≤ a → (D : ℝ)^(1-a)*M^a ≤ Psum a p ∧ Psum a p ≤ M^a) ∧
      (a ≤ 1 → M^a ≤ Psum a p ∧ Psum a p ≤ (D : ℝ)^(1-a)*M^a)
    rw [hP]
    constructor
    · intro ha1
      have h1 := mul_le_mul_of_nonneg_left (normalized_power_lower_high a ha1 q hq hqs D hqD) hMa
      have h2 := mul_le_mul_of_nonneg_left (normalized_power_upper_high a ha1 q hq hqs) hMa
      exact ⟨by simpa [mul_comm] using h1, by simpa using h2⟩
    · intro ha1
      have h1 := mul_le_mul_of_nonneg_left (normalized_power_lower_low a ha ha1 q hq hqs) hMa
      have h2 := mul_le_mul_of_nonneg_left (normalized_power_upper_low a ha ha1 q hq hqs D hqD) hMa
      exact ⟨by simpa using h1, by simpa [mul_comm] using h2⟩

theorem Psum_pos (a : ℝ) (_ha : 0 < a) (p : Y → ℝ)
    (hp : ∀ y, 0 ≤ p y) (hs : ∑ y, p y = 1) :
    0 < Psum a p := by
  classical
  have h : ∃ y, 0 < p y := by
    by_contra h
    push Not at h
    have hz : ∀ y, p y = 0 := fun y => le_antisymm (h y) (hp y)
    simp [hz] at hs
  obtain ⟨y,hy⟩ := h
  have hs' : p y ^ a ≤ Psum a p := single_le_sum
    (fun z _ => Real.rpow_nonneg (hp z) _) (mem_univ y)
  exact (Real.rpow_pos_of_pos hy a).trans_le hs'

theorem logDiv_bounds (a D T S : ℝ) (ha : a ≠ 1) (hD : 0 < D)
    (hT : 0 < T) (hS : 0 < S)
    (hHigh : 1 ≤ a → D^(1-a)*T ≤ S ∧ S ≤ T)
    (hLow : a ≤ 1 → T ≤ S ∧ S ≤ D^(1-a)*T) :
    0 ≤ Real.log S/(1-a) - Real.log T/(1-a) ∧
    Real.log S/(1-a) - Real.log T/(1-a) ≤ Real.log D := by
  have hDpow : 0 < D^(1-a) := Real.rpow_pos_of_pos hD _
  have hprod : 0 < D^(1-a)*T := mul_pos hDpow hT
  have hlog : Real.log (D^(1-a)*T) = (1-a)*Real.log D + Real.log T := by
    rw [Real.log_mul hDpow.ne' hT.ne',Real.log_rpow hD]
  rw [← sub_div]
  rcases lt_or_gt_of_ne ha with hl | hh
  · have hden : 0 < 1-a := by linarith
    have h1 := Real.log_le_log hT (hLow hl.le).1
    have h2 := Real.log_le_log hS (hLow hl.le).2
    rw [hlog] at h2
    constructor
    · exact div_nonneg (by linarith) hden.le
    · apply (div_le_iff₀ hden).2
      linarith
  · have hden : 1-a < 0 := by linarith
    have h1 := Real.log_le_log hS (hHigh hh.le).2
    have h2 := Real.log_le_log hprod (hHigh hh.le).1
    rw [hlog] at h2
    constructor
    · exact div_nonneg_of_nonpos (by linarith) hden.le
    · apply (div_le_iff_of_neg hden).2
      linarith

variable {X : Type*} [Fintype X] [DecidableEq X]

noncomputable def rowMarginal (p : X → Y → ℝ) (x : X) : ℝ := ∑ y, p x y
noncomputable def colMarginal (p : X → Y → ℝ) (y : Y) : ℝ := ∑ x, p x y
noncomputable def joint (p : X → Y → ℝ) (z : X × Y) : ℝ := p z.1 z.2

theorem joint_Psum (a : ℝ) (p : X → Y → ℝ) :
    Psum a (joint p) = ∑ x, Psum a (p x) := by
  simp only [Psum,joint,Fintype.sum_prod_type]

theorem joint_sum (p : X → Y → ℝ) :
    ∑ z, joint p z = ∑ x, rowMarginal p x := by
  simp [joint,rowMarginal,Fintype.sum_prod_type]

theorem joint_entropy_row (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1)
    (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1)
    (D : ℕ) (hD : 0 < D) (hRow : ∀ x, (supp (p x)).card ≤ D) :
    0 ≤ Ent a (joint p) - Ent a (rowMarginal p) ∧
    Ent a (joint p) - Ent a (rowMarginal p) ≤ Real.log D := by
  have hT : 0 < Psum a (rowMarginal p) :=
    Psum_pos a ha _ (fun x => sum_nonneg fun y _ => hp x y) hn
  have hS : 0 < Psum a (joint p) :=
    Psum_pos a ha _ (fun z => hp z.1 z.2) ((joint_sum p).trans hn)
  unfold Ent
  apply logDiv_bounds a D _ _ ha1 (by exact_mod_cast hD) hT hS
  · intro h
    rw [joint_Psum,Psum,mul_sum]
    constructor
    · exact sum_le_sum fun x _ => ((row_power_bounds a ha (p x) (hp x) D (hRow x)).1 h).1
    · exact sum_le_sum fun x _ => ((row_power_bounds a ha (p x) (hp x) D (hRow x)).1 h).2
  · intro h
    rw [joint_Psum,Psum,mul_sum]
    constructor
    · exact sum_le_sum fun x _ => ((row_power_bounds a ha (p x) (hp x) D (hRow x)).2 h).1
    · exact sum_le_sum fun x _ => ((row_power_bounds a ha (p x) (hp x) D (hRow x)).2 h).2

theorem joint_transpose_Psum (a : ℝ) (p : X → Y → ℝ) :
    Psum a (joint p) = Psum a (joint (fun y x => p x y)) := by
  rw [joint_Psum,joint_Psum]
  simp only [Psum]
  exact sum_comm

theorem joint_entropy_support_comparison (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1)
    (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1)
    (DX DY : ℕ) (hDX : 0 < DX) (hDY : 0 < DY)
    (hRow : ∀ x, (supp (p x)).card ≤ DY)
    (hCol : ∀ y, (supp (fun x => p x y)).card ≤ DX) :
    -Real.log DY ≤ Ent a (rowMarginal p) - Ent a (colMarginal p) ∧
    Ent a (rowMarginal p) - Ent a (colMarginal p) ≤ Real.log DX := by
  have hx := joint_entropy_row a ha ha1 p hp hn DY hDY hRow
  have hy := joint_entropy_row a ha ha1 (fun y x => p x y)
    (fun y x => hp x y) (sum_comm.trans hn) DX hDX hCol
  have hswap : Ent a (joint (fun y x => p x y)) = Ent a (joint p) := by
    unfold Ent
    rw [← joint_transpose_Psum]
  change 0 ≤ Ent a (joint (fun y x => p x y)) - Ent a (colMarginal p) ∧
    Ent a (joint (fun y x => p x y)) - Ent a (colMarginal p) ≤ Real.log DX at hy
  rw [hswap] at hy
  constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]

theorem product_Psum (a : ℝ) (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y) :
    Psum a (fun z : X × Y => p z.1*q z.2) = Psum a p * Psum a q := by
  simp only [Psum,Fintype.sum_prod_type,Real.mul_rpow (hp _) (hq _),← mul_sum,← sum_mul]

theorem product_entropy (a : ℝ) (ha : 0 < a) (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y)
    (hpn : ∑ x, p x = 1) (hqn : ∑ y, q y = 1) :
    Ent a (fun z : X × Y => p z.1*q z.2) = Ent a p + Ent a q := by
  unfold Ent
  rw [product_Psum a p q hp hq,Real.log_mul (Psum_pos a ha p hp hpn).ne'
    (Psum_pos a ha q hq hqn).ne', add_div]

noncomputable def Shannon (p : Y → ℝ) : ℝ := ∑ y, Real.negMulLog (p y)

theorem shannon_supp (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) :
    ∑ y ∈ supp p, Real.negMulLog (p y) = Shannon p := by
  classical
  apply sum_subset (filter_subset ..)
  intro y h hy
  have hh : ¬ 0 < p y := by simpa [supp] using hy
  rw [le_antisymm (le_of_not_gt hh) (hp y),Real.negMulLog_zero]

theorem shannon_normalized_bounds (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y)
    (hs : ∑ y, p y = 1) (D : ℕ) (hD : (supp p).card ≤ D) :
    0 ≤ Shannon p ∧ Shannon p ≤ Real.log D := by
  classical
  constructor
  · apply sum_nonneg
    intro y hy
    apply Real.negMulLog_nonneg (hp y)
    rw [← hs]
    exact single_le_sum (fun z _ => hp z) (mem_univ y)
  · let S := supp p
    have hS : (∑ y ∈ S, p y) = 1 := (sum_supp p hp).trans hs
    have hN : S.card ≠ 0 := by
      intro hn
      have he := card_eq_zero.mp hn
      rw [he,sum_empty] at hS
      norm_num at hS
    let N : ℝ := S.card
    have hNp : 0 < N := by
      dsimp [N]; exact_mod_cast Nat.pos_of_ne_zero hN
    have hw : ∑ y ∈ S, N⁻¹ = 1 := by simp [N,hNp.ne']
    have hj := Real.concaveOn_negMulLog.le_map_sum
      (t := S) (w := fun _ => N⁻¹) (p := p)
      (fun _ _ => inv_nonneg.mpr hNp.le) hw (fun y _ => hp y)
    simp only [smul_eq_mul, ← mul_sum,hS,mul_one] at hj
    rw [shannon_supp p hp] at hj
    have hJ : Shannon p / N ≤ Real.negMulLog N⁻¹ := by
      simpa [div_eq_mul_inv,mul_comm] using hj
    have hJ' := (div_le_iff₀ hNp).1 hJ
    have hEq : Real.negMulLog N⁻¹ * N = Real.log N := by
      simp only [Real.negMulLog,Real.log_inv]
      field_simp
    rw [hEq] at hJ'
    have hND : N ≤ (D : ℝ) := by dsimp [N,S]; exact_mod_cast hD
    exact hJ'.trans (Real.log_le_log hNp hND)

theorem shannon_row_bounds (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (D : ℕ)
    (hD : (supp p).card ≤ D) :
    let M := ∑ y, p y
    0 ≤ Shannon p - Real.negMulLog M ∧
    Shannon p - Real.negMulLog M ≤ M * Real.log D := by
  classical
  let M : ℝ := ∑ y, p y
  have hM : 0 ≤ M := sum_nonneg fun y _ => hp y
  by_cases h0 : M = 0
  · have hp0 (y : Y) : p y = 0 := by
      have hh : p y ≤ M := single_le_sum (fun z _ => hp z) (mem_univ y)
      rw [h0] at hh
      exact le_antisymm hh (hp y)
    change 0 ≤ Shannon p - Real.negMulLog M ∧
      Shannon p - Real.negMulLog M ≤ M*Real.log D
    simp [Shannon,hp0,h0]
  · have hMp : 0 < M := lt_of_le_of_ne hM (Ne.symm h0)
    let q : Y → ℝ := fun y => p y / M
    have hq (y : Y) : 0 ≤ q y := div_nonneg (hp y) hM
    have hqs : ∑ y, q y = 1 := by
      simp only [q, div_eq_mul_inv, ← sum_mul]
      change M * M⁻¹ = 1
      exact mul_inv_cancel₀ h0
    have hqS : supp q = supp p := by
      ext y
      simp [supp,q,hMp]
    have hqD : (supp q).card ≤ D := by simpa [hqS] using hD
    have hP : Shannon p = Real.negMulLog M + M * Shannon q := by
      calc
        Shannon p = ∑ y, Real.negMulLog (M*q y) := by
          apply sum_congr rfl
          intro y hy
          congr 1
          dsimp [q]
          field_simp
        _ = Real.negMulLog M + M*Shannon q := by
          simp only [Real.negMulLog_mul,sum_add_distrib,← sum_mul,← mul_sum,hqs,one_mul,Shannon]
    change 0 ≤ Shannon p - Real.negMulLog M ∧
      Shannon p - Real.negMulLog M ≤ M*Real.log D
    rw [hP,add_sub_cancel_left]
    have h := shannon_normalized_bounds q hq hqs D hqD
    exact ⟨mul_nonneg hM h.1,mul_le_mul_of_nonneg_left h.2 hM⟩

theorem joint_shannon (p : X → Y → ℝ) :
    Shannon (joint p) = ∑ x, Shannon (p x) := by
  simp [Shannon,joint,Fintype.sum_prod_type]

theorem joint_shannon_row (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1)
    (D : ℕ) (hRow : ∀ x, (supp (p x)).card ≤ D) :
    0 ≤ Shannon (joint p) - Shannon (rowMarginal p) ∧
    Shannon (joint p) - Shannon (rowMarginal p) ≤ Real.log D := by
  rw [joint_shannon,Shannon,← sum_sub_distrib]
  constructor
  · exact sum_nonneg fun x _ => (shannon_row_bounds (p x) (hp x) D (hRow x)).1
  · have h := sum_le_sum (s := (univ : Finset X)) (fun x _ =>
      (shannon_row_bounds (p x) (hp x) D (hRow x)).2)
    simp only [← sum_mul,hn,one_mul] at h
    exact h

theorem joint_shannon_transpose (p : X → Y → ℝ) :
    Shannon (joint p) = Shannon (joint (fun y x => p x y)) := by
  rw [joint_shannon,joint_shannon]
  simp only [Shannon]
  exact sum_comm

theorem joint_shannon_support_comparison (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1)
    (DX DY : ℕ) (hRow : ∀ x, (supp (p x)).card ≤ DY)
    (hCol : ∀ y, (supp (fun x => p x y)).card ≤ DX) :
    -Real.log DY ≤ Shannon (rowMarginal p) - Shannon (colMarginal p) ∧
    Shannon (rowMarginal p) - Shannon (colMarginal p) ≤ Real.log DX := by
  have hx := joint_shannon_row p hp hn DY hRow
  have hy := joint_shannon_row (fun y x => p x y) (fun y x => hp x y)
    (sum_comm.trans hn) DX hCol
  change 0 ≤ Shannon (joint (fun y x => p x y)) - Shannon (colMarginal p) ∧
    Shannon (joint (fun y x => p x y)) - Shannon (colMarginal p) ≤ Real.log DX at hy
  rw [← joint_shannon_transpose] at hy
  constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]

theorem product_shannon (p : X → ℝ) (q : Y → ℝ)
    (hpn : ∑ x, p x = 1) (hqn : ∑ y, q y = 1) :
    Shannon (fun z : X × Y => p z.1*q z.2) = Shannon p + Shannon q := by
  simp only [Shannon,Fintype.sum_prod_type,Real.negMulLog_mul,sum_add_distrib,← sum_mul,
    ← mul_sum,hpn,hqn,one_mul]

/-- Order zero entropy counts positive atoms. -/
noncomputable def EntZero (p : Y → ℝ) : ℝ := Real.log (supp p).card

theorem support_card_eq_indicators (p : Y → ℝ) :
    (supp p).card = ∑ y, if 0 < p y then 1 else 0 := by
  classical simp [supp,sum_boole]

theorem joint_support_card (p : X → Y → ℝ) :
    (supp (joint p)).card = ∑ x, (supp (p x)).card := by
  classical
  simp only [support_card_eq_indicators,joint,Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x hx
  apply sum_congr rfl
  intro y hy
  by_cases h : 0 < p x y <;> simp [h]

theorem marginal_pos_iff (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y) (x : X) :
    0 < rowMarginal p x ↔ 0 < (supp (p x)).card := by
  classical
  rw [card_pos]
  constructor
  · intro h
    by_contra h0
    rw [not_nonempty_iff_eq_empty] at h0
    have hsum := sum_supp (p x) (hp x)
    rw [h0,sum_empty] at hsum
    change 0 < ∑ y, p x y at h
    linarith
  · rintro ⟨y,hy⟩
    have hpy : 0 < p x y := by simpa [supp] using hy
    exact hpy.trans_le (single_le_sum (fun z _ => hp x z) (mem_univ y))

theorem joint_support_bounds (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (D : ℕ) (hRow : ∀ x, (supp (p x)).card ≤ D) :
    (supp (rowMarginal p)).card ≤ (supp (joint p)).card ∧
    (supp (joint p)).card ≤ D*(supp (rowMarginal p)).card := by
  classical
  rw [joint_support_card,support_card_eq_indicators,mul_sum]
  constructor
  · apply sum_le_sum
    intro x hx
    by_cases h : 0 < rowMarginal p x
    · simp only [h,if_true]
      exact (marginal_pos_iff p hp x).1 h
    · simp [h]
  · apply sum_le_sum
    intro x hx
    by_cases h : 0 < rowMarginal p x
    · simpa [h] using hRow x
    · have hh : ¬ 0 < (supp (p x)).card := fun hc => h ((marginal_pos_iff p hp x).2 hc)
      have hz : (supp (p x)).card = 0 := by omega
      simp [h,hz]

theorem support_card_pos (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hn : ∑ y, p y = 1) :
    0 < (supp p).card := by
  by_contra h
  have h0 : (supp p).card = 0 := by omega
  have hs := sum_supp p hp
  rw [card_eq_zero.mp h0,sum_empty,hn] at hs
  norm_num at hs

theorem joint_zero_entropy_row (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1) (D : ℕ) (hD : 0 < D)
    (hRow : ∀ x, (supp (p x)).card ≤ D) :
    0 ≤ EntZero (joint p) - EntZero (rowMarginal p) ∧
    EntZero (joint p) - EntZero (rowMarginal p) ≤ Real.log D := by
  have h := joint_support_bounds p hp D hRow
  have hT : 0 < ((supp (rowMarginal p)).card : ℝ) := by
    exact_mod_cast support_card_pos (rowMarginal p) (fun x => sum_nonneg fun y _ => hp x y) hn
  have hS : 0 < ((supp (joint p)).card : ℝ) := by
    exact_mod_cast support_card_pos (joint p) (fun z => hp z.1 z.2) ((joint_sum p).trans hn)
  have h1 := Real.log_le_log hT (by exact_mod_cast h.1 :
    ((supp (rowMarginal p)).card : ℝ) ≤ (supp (joint p)).card)
  have h2 := Real.log_le_log hS (by exact_mod_cast h.2 :
    ((supp (joint p)).card : ℝ) ≤ (D : ℝ)*(supp (rowMarginal p)).card)
  rw [Real.log_mul (by exact_mod_cast (Nat.ne_of_gt hD)) hT.ne'] at h2
  unfold EntZero
  constructor <;> linarith

theorem joint_support_transpose (p : X → Y → ℝ) :
    (supp (joint p)).card = (supp (joint (fun y x => p x y))).card := by
  rw [joint_support_card,joint_support_card]
  simp only [support_card_eq_indicators]
  exact sum_comm

theorem joint_zero_entropy_support_comparison (p : X → Y → ℝ)
    (hp : ∀ x y, 0 ≤ p x y) (hn : ∑ x, ∑ y, p x y = 1)
    (DX DY : ℕ) (hDX : 0 < DX) (hDY : 0 < DY)
    (hRow : ∀ x, (supp (p x)).card ≤ DY)
    (hCol : ∀ y, (supp (fun x => p x y)).card ≤ DX) :
    -Real.log DY ≤ EntZero (rowMarginal p) - EntZero (colMarginal p) ∧
    EntZero (rowMarginal p) - EntZero (colMarginal p) ≤ Real.log DX := by
  have hx := joint_zero_entropy_row p hp hn DY hDY hRow
  have hy := joint_zero_entropy_row (fun y x => p x y) (fun y x => hp x y)
    (sum_comm.trans hn) DX hDX hCol
  change 0 ≤ EntZero (joint (fun y x => p x y)) - EntZero (colMarginal p) ∧
    EntZero (joint (fun y x => p x y)) - EntZero (colMarginal p) ≤ Real.log DX at hy
  have hswap : EntZero (joint (fun y x => p x y)) = EntZero (joint p) := by
    unfold EntZero
    rw [← joint_support_transpose]
  rw [hswap] at hy
  constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]

theorem product_support_card (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (_hq : ∀ y, 0 ≤ q y) :
    (supp (fun z : X×Y => p z.1*q z.2)).card = (supp p).card*(supp q).card := by
  classical
  have he : supp (fun z : X×Y => p z.1*q z.2) = (supp p) ×ˢ (supp q) := by
    ext z
    simp only [supp,mem_filter,mem_univ,true_and,mem_product]
    rw [mul_pos_iff]
    exact ⟨fun h => h.elim id (fun hn => False.elim ((not_lt_of_ge (hp _)) hn.1)),
      Or.inl⟩
  rw [he,card_product]

theorem product_entropy_zero (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y)
    (hpn : ∑ x, p x = 1) (hqn : ∑ y, q y = 1) :
    EntZero (fun z : X×Y => p z.1*q z.2) = EntZero p + EntZero q := by
  have h1 : ((supp p).card : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt (support_card_pos p hp hpn))
  have h2 : ((supp q).card : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt (support_card_pos q hq hqn))
  unfold EntZero
  rw [product_support_card p q hp hq,Nat.cast_mul,Real.log_mul h1 h2]

section Infinity
variable [Nonempty X] [Nonempty Y]

noncomputable def Peak (p : Y → ℝ) : ℝ := univ.sup' univ_nonempty p
noncomputable def EntInf (p : Y → ℝ) : ℝ := -Real.log (Peak p)

theorem le_peak (p : Y → ℝ) (y : Y) : p y ≤ Peak p :=
  le_sup' p (mem_univ y)

theorem peak_le (p : Y → ℝ) (u : ℝ) (h : ∀ y, p y ≤ u) :
    Peak p ≤ u := Finset.sup'_le _ _ (fun y _ => h y)

theorem peak_attained (p : Y → ℝ) : ∃ y, Peak p = p y := by
  obtain ⟨y,_,hy⟩ := exists_mem_eq_sup' univ_nonempty p
  exact ⟨y,hy⟩

theorem peak_pos (p : Y → ℝ) (hp : ∀ y, 0 ≤ p y) (hn : ∑ y, p y = 1) :
    0 < Peak p := by
  by_contra h
  have hz (y : Y) : p y = 0 := le_antisymm ((le_peak p y).trans (not_lt.mp h)) (hp y)
  simp [hz] at hn

theorem joint_peak_bounds (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (D : ℕ) (hRow : ∀ x, (supp (p x)).card ≤ D) :
    Peak (joint p) ≤ Peak (rowMarginal p) ∧
    Peak (rowMarginal p) ≤ (D:ℝ)*Peak (joint p) := by
  constructor
  · apply peak_le
    intro z
    exact (single_le_sum (fun y _ => hp z.1 y) (mem_univ z.2)).trans (le_peak (rowMarginal p) z.1)
  · have hP : 0 ≤ Peak (joint p) := by
      obtain ⟨z,hz⟩ := peak_attained (joint p)
      exact hz.symm ▸ hp z.1 z.2
    apply peak_le
    intro x
    calc
      rowMarginal p x = ∑ y ∈ supp (p x), p x y := (sum_supp (p x) (hp x)).symm
      _ ≤ ∑ y ∈ supp (p x), Peak (joint p) := sum_le_sum (fun y _ => le_peak (joint p) (x,y))
      _ = (supp (p x)).card * Peak (joint p) := by simp
      _ ≤ (D:ℝ)*Peak (joint p) := mul_le_mul_of_nonneg_right (by exact_mod_cast hRow x) hP

theorem joint_infty_entropy_row (p : X → Y → ℝ) (hp : ∀ x y, 0 ≤ p x y)
    (hn : ∑ x, ∑ y, p x y = 1) (D : ℕ) (hD : 0 < D)
    (hRow : ∀ x, (supp (p x)).card ≤ D) :
    0 ≤ EntInf (joint p) - EntInf (rowMarginal p) ∧
    EntInf (joint p) - EntInf (rowMarginal p) ≤ Real.log D := by
  have h := joint_peak_bounds p hp D hRow
  have hT : 0 < Peak (rowMarginal p) :=
    peak_pos (rowMarginal p) (fun x => sum_nonneg fun y _ => hp x y) hn
  have hS : 0 < Peak (joint p) :=
    peak_pos (joint p) (fun z => hp z.1 z.2) ((joint_sum p).trans hn)
  have h1 := Real.log_le_log hS h.1
  have h2 := Real.log_le_log hT h.2
  rw [Real.log_mul (by exact_mod_cast Nat.ne_of_gt hD) hS.ne'] at h2
  unfold EntInf
  constructor <;> linarith

theorem joint_peak_transpose (p : X → Y → ℝ) :
    Peak (joint p) = Peak (joint (fun y x => p x y)) := by
  apply le_antisymm
  · apply peak_le
    intro z
    exact le_peak (joint (fun y x => p x y)) (z.2,z.1)
  · apply peak_le
    intro z
    exact le_peak (joint p) (z.2,z.1)

theorem joint_infty_entropy_support_comparison (p : X → Y → ℝ)
    (hp : ∀ x y, 0 ≤ p x y) (hn : ∑ x, ∑ y, p x y = 1)
    (DX DY : ℕ) (hDX : 0 < DX) (hDY : 0 < DY)
    (hRow : ∀ x, (supp (p x)).card ≤ DY)
    (hCol : ∀ y, (supp (fun x => p x y)).card ≤ DX) :
    -Real.log DY ≤ EntInf (rowMarginal p) - EntInf (colMarginal p) ∧
    EntInf (rowMarginal p) - EntInf (colMarginal p) ≤ Real.log DX := by
  have hx := joint_infty_entropy_row p hp hn DY hDY hRow
  have hy := joint_infty_entropy_row (fun y x => p x y) (fun y x => hp x y)
    (sum_comm.trans hn) DX hDX hCol
  change 0 ≤ EntInf (joint (fun y x => p x y)) - EntInf (colMarginal p) ∧
    EntInf (joint (fun y x => p x y)) - EntInf (colMarginal p) ≤ Real.log DX at hy
  have hswap : EntInf (joint (fun y x => p x y)) = EntInf (joint p) := by
    unfold EntInf
    rw [← joint_peak_transpose]
  rw [hswap] at hy
  constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]

theorem product_peak (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y) :
    Peak (fun z : X×Y => p z.1*q z.2) = Peak p*Peak q := by
  obtain ⟨x,hx⟩ := peak_attained p
  obtain ⟨y,hy⟩ := peak_attained q
  apply le_antisymm
  · apply peak_le
    intro z
    exact mul_le_mul (le_peak p z.1) (le_peak q z.2) (hq _) (hx.symm ▸ hp x)
  · rw [hx,hy]
    exact le_peak (fun z : X×Y => p z.1*q z.2) (x,y)

theorem product_entropy_infty (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y)
    (hpn : ∑ x, p x = 1) (hqn : ∑ y, q y = 1) :
    EntInf (fun z : X×Y => p z.1*q z.2) = EntInf p + EntInf q := by
  unfold EntInf
  rw [product_peak p q hp hq,Real.log_mul (peak_pos p hp hpn).ne' (peak_pos q hq hqn).ne']
  ring

end Infinity
section Forest
variable {E : Type*} [Fintype E] [DecidableEq E]

/-- Actual block forest relation: the global internal forest is kept by
the isolated local forests; local has no crossing edges. -/
def BlockRelation (cross X Y : Finset E) : Prop :=
  X \ cross ⊆ Y ∧ Disjoint Y cross ∧ (Y \ X).card ≤ cross.card

theorem internal_eq_inter (cross X Y : Finset E)
    (hsub : X \ cross ⊆ Y) (hdis : Disjoint Y cross) :
    Y ∩ X = X \ cross := by
  ext e
  simp only [mem_inter,mem_sdiff]
  constructor
  · rintro ⟨he, hx⟩
    refine ⟨hx, ?_⟩
    exact fun hc => disjoint_left.mp hdis he hc
  · rintro ⟨hx,hc⟩
    exact ⟨hsub (mem_sdiff.mpr ⟨hx,hc⟩),hx⟩

/-- Forest cardinalities on the same vertex set and monotonicity of component
counts imply the exact deletion budget used by the entropy proof. -/
theorem block_relation_from_cardinalities (cross X Y : Finset E)
    (V cG cL : ℕ) (hcG : cG ≤ cL) (hcL : cL ≤ V)
    (hX : X.card = V-cG) (hY : Y.card = V-cL)
    (hsub : X \ cross ⊆ Y) (hdis : Disjoint Y cross) :
    BlockRelation cross X Y ∧
      (Y \ X).card + cL = (X ∩ cross).card + cG := by
  have hYX := card_inter_add_card_sdiff Y X
  have hXC := card_inter_add_card_sdiff X cross
  rw [internal_eq_inter cross X Y hsub hdis,hY] at hYX
  rw [hX] at hXC
  have hcross := card_le_card (inter_subset_right : X ∩ cross ⊆ cross)
  have hdiff : (Y \ X).card + cL = (X ∩ cross).card + cG := by omega
  exact ⟨⟨hsub,hdis,by omega⟩, hdiff⟩

/-- The finite family of ≤B extra/deleted edges. -/
def budgetSets (B : ℕ) : Finset (Finset E) :=
  (range (B+1)).biUnion (fun j => (univ : Finset E).powersetCard j)

theorem mem_budgetSets (B : ℕ) (A : Finset E) :
    A ∈ budgetSets B ↔ A.card ≤ B := by
  simp only [budgetSets,mem_biUnion,mem_range,mem_powersetCard_univ]
  constructor
  · rintro ⟨j,hj,hA⟩; omega
  · intro h; exact ⟨A.card,by omega,rfl⟩

theorem budgetSets_card (B : ℕ) :
    (budgetSets (E:=E) B).card =
      ∑ j ∈ range (B+1), Nat.choose (Fintype.card E) j := by
  rw [budgetSets,card_biUnion]
  · simp [card_powersetCard]
  · intro i hi j hj hij
    rw [Function.onFun,disjoint_left]
    intro A hAi hAj
    exact hij ((mem_powersetCard_univ.1 hAi).symm.trans (mem_powersetCard_univ.1 hAj))

theorem budgetSets_pos (B : ℕ) : 0 < (budgetSets (E:=E) B).card := by
  rw [card_pos]
  exact ⟨∅,(mem_budgetSets B ∅).2 (by simp)⟩

theorem left_reconstruct (cross X Y : Finset E) (h : BlockRelation cross X Y) :
    Y = (X \ cross) ∪ (Y \ X) := by
  ext e
  have hi := internal_eq_inter cross X Y h.1 h.2.1
  have he : e ∈ X \ cross ↔ e ∈ Y ∧ e ∈ X := by
    rw [← hi,mem_inter]
  simp only [mem_union]
  rw [he,mem_sdiff]
  tauto

theorem right_reconstruct (cross X Y : Finset E) (h : BlockRelation cross X Y) :
    X = (Y \ (Y \ X)) ∪ (X ∩ cross) := by
  ext e
  simp only [mem_union,mem_sdiff,mem_inter]
  constructor
  · intro hx
    by_cases hc : e ∈ cross
    · exact Or.inr ⟨hx,hc⟩
    · exact Or.inl ⟨h.1 (mem_sdiff.2 ⟨hx,hc⟩),fun hh => hh.2 hx⟩
  · intro he
    tauto

theorem block_row_support (cross : Finset E) (p : Finset E → Finset E → ℝ)
    (h : ∀ X Y, 0 < p X Y → BlockRelation cross X Y) (X : Finset E) :
    (supp (p X)).card ≤ (budgetSets (E:=E) cross.card).card := by
  classical
  let S := supp (p X)
  let f := fun Y : Finset E => Y \ X
  have hrel (Y : Finset E) (hy : Y ∈ S) : BlockRelation cross X Y :=
    h X Y (by simpa [S,supp] using hy)
  have hinj : Set.InjOn f S := by
    intro A ha B hb hab
    rw [left_reconstruct cross X A (hrel A ha),left_reconstruct cross X B (hrel B hb)]
    exact congrArg (fun C => (X \ cross) ∪ C) hab
  rw [← card_image_of_injOn hinj]
  apply card_le_card
  intro A ha
  obtain ⟨Y,hy,rfl⟩ := mem_image.1 ha
  exact (mem_budgetSets cross.card (f Y)).2 (hrel Y hy).2.2

theorem block_col_support (cross : Finset E) (p : Finset E → Finset E → ℝ)
    (h : ∀ X Y, 0 < p X Y → BlockRelation cross X Y) (Y : Finset E) :
    (supp (fun X => p X Y)).card ≤
      (budgetSets (E:=E) cross.card).card * 2^cross.card := by
  classical
  let S := supp (fun X => p X Y)
  let f := fun X : Finset E => (Y \ X,X ∩ cross)
  have hrel (X : Finset E) (hx : X ∈ S) : BlockRelation cross X Y :=
    h X Y (by simpa [S,supp] using hx)
  have hinj : Set.InjOn f S := by
    intro A ha B hb hab
    rw [right_reconstruct cross A Y (hrel A ha),right_reconstruct cross B Y (hrel B hb)]
    exact congrArg (fun ij : Finset E × Finset E => (Y \ ij.1) ∪ ij.2) hab
  rw [← card_image_of_injOn hinj,← card_powerset,← card_product]
  apply card_le_card
  intro A ha
  obtain ⟨X,hx,rfl⟩ := mem_image.1 ha
  exact mem_product.2 ⟨(mem_budgetSets cross.card (Y \ X)).2 (hrel X hx).2.2,
    mem_powerset.2 inter_subset_right⟩

end Forest
/-- All nonnegative orders, with three literal endpoints/special orders. -/
inductive Order where
  | zero
  | positive (a : ℝ) (ha : 0 < a) (h1 : a ≠ 1)
  | one
  | infinity

noncomputable def entropy [Nonempty Y] (o : Order) (p : Y → ℝ) : ℝ :=
  match o with
  | .zero => EntZero p
  | .positive a _ _ => Ent a p
  | .one => Shannon p
  | .infinity => EntInf p

theorem entropy_support_comparison [Nonempty X] [Nonempty Y]
    (o : Order) (p : X → Y → ℝ)
    (hp : ∀ x y, 0 ≤ p x y) (hn : ∑ x, ∑ y, p x y = 1)
    (DX DY : ℕ) (hDX : 0 < DX) (hDY : 0 < DY)
    (hRow : ∀ x, (supp (p x)).card ≤ DY)
    (hCol : ∀ y, (supp (fun x => p x y)).card ≤ DX) :
    -Real.log DY ≤ entropy o (rowMarginal p) - entropy o (colMarginal p) ∧
    entropy o (rowMarginal p) - entropy o (colMarginal p) ≤ Real.log DX := by
  cases o with
  | zero =>
    exact joint_zero_entropy_support_comparison p hp hn DX DY hDX hDY hRow hCol
  | positive a ha h1 =>
    exact joint_entropy_support_comparison a ha h1 p hp hn DX DY hDX hDY hRow hCol
  | one =>
    exact joint_shannon_support_comparison p hp hn DX DY hRow hCol
  | infinity =>
    exact joint_infty_entropy_support_comparison p hp hn DX DY hDX hDY hRow hCol

theorem entropy_product [Nonempty X] [Nonempty Y]
    (o : Order) (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hq : ∀ y, 0 ≤ q y)
    (hpn : ∑ x, p x = 1) (hqn : ∑ y, q y = 1) :
    entropy o (fun z : X×Y => p z.1*q z.2) = entropy o p + entropy o q := by
  cases o with
  | zero => exact product_entropy_zero p q hp hq hpn hqn
  | positive a ha h1 => exact product_entropy a ha p q hp hq hpn hqn
  | one => exact product_shannon p q hpn hqn
  | infinity => exact product_entropy_infty p q hp hq hpn hqn


/-- Relabeling by an injection, including zero-probability outcomes outside
the image, preserves each entropy. -/
theorem entropy_embed [Nonempty X] [Nonempty Y] (o : Order)
    (f : X ↪ Y) (p : X → ℝ) (q : Y → ℝ)
    (hp : ∀ x, 0 ≤ p x)
    (hmap : ∀ x, q (f x) = p x)
    (hout : ∀ y, y ∉ Set.range f → q y = 0) :
    entropy o q = entropy o p := by
  classical
  have hsum (F : ℝ → ℝ) (hF : F 0 = 0) :
      ∑ y, F (q y) = ∑ x, F (p x) := by
    calc
      ∑ y, F (q y) = ∑ y ∈ univ.image f, F (q y) := by
        symm
        apply sum_subset (subset_univ _)
        intro y _ hy
        have hnot : y ∉ Set.range f := by simpa using hy
        rw [hout y hnot,hF]
      _ = ∑ x, F (p x) := by
        rw [sum_image (fun a _ b _ h => f.injective h)]
        simp [hmap]
  cases o with
  | zero =>
    have he : supp q = (supp p).image f := by
      ext y
      constructor
      · intro hy
        have hq : 0 < q y := by simpa [supp] using hy
        have hr : y ∈ Set.range f := by
          by_contra h; rw [hout y h] at hq; linarith
        obtain ⟨x,rfl⟩ := hr
        exact mem_image.2 ⟨x,by simpa [supp,hmap] using hy,rfl⟩
      · rintro hy
        obtain ⟨x,hx,rfl⟩ := mem_image.1 hy
        simpa [supp,hmap] using hx
    simp only [entropy,EntZero,he,card_image_of_injective _ f.injective]
  | positive a ha hn =>
    simp only [entropy,Ent,Psum]
    rw [hsum (fun x => x^a) (Real.zero_rpow ha.ne')]
  | one =>
    simp only [entropy,Shannon]
    exact hsum Real.negMulLog Real.negMulLog_zero
  | infinity =>
    have hP : Peak q = Peak p := by
      apply le_antisymm
      · apply peak_le
        intro y
        by_cases hr : y ∈ Set.range f
        · obtain ⟨x,rfl⟩ := hr
          rw [hmap]
          exact le_peak p x
        · rw [hout y hr]
          obtain ⟨x,hx⟩ := peak_attained p
          rw [hx]
          exact hp x
      · apply peak_le
        intro x
        rw [← hmap x]
        exact le_peak q (f x)
    simp [entropy,EntInf,hP]

/-- Independent local laws combined by an actual injective outcome encoding,
with no artificial entropy identity assumption. -/
theorem entropy_encoded_product {A B C : Type*}
    [Fintype A] [Fintype B] [Fintype C]
    [DecidableEq A] [DecidableEq B] [DecidableEq C]
    [Nonempty A] [Nonempty B] [Nonempty C]
    (o : Order) (enc : A×B ↪ C)
    (f : A → ℝ) (g : B → ℝ) (q : C → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ b, 0 ≤ g b)
    (hfn : ∑ a, f a = 1) (hgn : ∑ b, g b = 1)
    (hmap : ∀ z, q (enc z) = f z.1*g z.2)
    (hout : ∀ y, y ∉ Set.range enc → q y = 0) :
    entropy o q = entropy o f + entropy o g := by
  rw [entropy_embed o enc (fun z => f z.1*g z.2) q (fun z => mul_nonneg (hf _) (hg _))
    hmap hout,entropy_product o f g hf hg hfn hgn]

section ForestEntropy
variable {E : Type*} [Fintype E] [DecidableEq E]

/-- Finite block forest support theorem, uniformly for every nonnegative
order. X (row marginal) is the global forest, Y (column marginal) is the
isolated block union. The actual edge-set relation is required on support. -/
theorem block_entropy_all_orders (o : Order) (cross : Finset E)
    (p : Finset E → Finset E → ℝ) (hp : ∀ X Y, 0 ≤ p X Y)
    (hn : ∑ X, ∑ Y, p X Y = 1)
    (h : ∀ X Y, 0 < p X Y → BlockRelation cross X Y) :
    |entropy o (rowMarginal p) - entropy o (colMarginal p)| ≤
      (cross.card:ℝ)*Real.log 2 +
        Real.log (∑ j ∈ range (cross.card+1), Nat.choose (Fintype.card E) j : ℕ) := by
  let D : ℕ := (budgetSets (E:=E) cross.card).card
  have hD : 0 < D := budgetSets_pos cross.card
  have h2 : 0 < 2^cross.card := by positivity
  have hs := entropy_support_comparison o p hp hn (D*2^cross.card) D
    (Nat.mul_pos hD h2) hD (block_row_support cross p h) (block_col_support cross p h)
  have hd : (D:ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hD
  have hpow : (2:ℝ)^cross.card ≠ 0 := by positivity
  rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Real.log_mul hd hpow,Real.log_pow] at hs
  have hnon : 0 ≤ (cross.card:ℝ)*Real.log 2 := mul_nonneg (by positivity) (Real.log_nonneg (by norm_num))
  have hd' : D = ∑ j ∈ range (cross.card+1), Nat.choose (Fintype.card E) j :=
    budgetSets_card cross.card
  rw [← hd']
  exact abs_le.2 ⟨by linarith [hs.1],by linarith [hs.2]⟩


/-- Sharp elementary binomial-support estimate, in its logarithmic form. -/
theorem log_budget_bound (E B : ℕ) (hB : 0 < B) (hBE : B ≤ E) :
    Real.log (∑ j ∈ range (B+1), Nat.choose E j : ℕ) ≤
      (B:ℝ)*(1+Real.log ((E:ℝ)/B)) := by
  let z : ℝ := (B:ℝ)/E
  have hEr : 0 < (E:ℝ) := by exact_mod_cast (hB.trans_le hBE)
  have hBr : 0 < (B:ℝ) := by exact_mod_cast hB
  have hz : 0 < z := div_pos hBr hEr
  have hz1 : z ≤ 1 := (div_le_one hEr).2 (by exact_mod_cast hBE)
  let S : ℕ := ∑ j ∈ range (B+1), Nat.choose E j
  have hS : 0 < (S:ℝ) := by
    have hS1 : 1 ≤ S := by
      simpa [S] using (single_le_sum (s := range (B+1)) (f := Nat.choose E)
        (fun j _ => Nat.zero_le _) (a := 0) (by simp))
    exact_mod_cast (Nat.zero_lt_of_lt hS1)
  have hpow : (S:ℝ)*z^B ≤ (1+z)^E := by
    calc
      (S:ℝ)*z^B = ∑ j ∈ range (B+1), (Nat.choose E j:ℝ)*z^B := by
        simp [S,sum_mul]
      _ ≤ ∑ j ∈ range (B+1), (Nat.choose E j:ℝ)*z^j := by
        apply sum_le_sum
        intro j hj
        exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one hz.le hz1
          (by simpa using hj : j ≤ B)) (by positivity)
      _ ≤ ∑ j ∈ range (E+1), (Nat.choose E j:ℝ)*z^j := by
        exact sum_le_sum_of_subset_of_nonneg (range_mono (by omega))
          (fun j _ _ => by positivity)
      _ = (1+z)^E := by
        rw [show (1+z)=z+1 by ring,add_pow]
        simp [mul_comm]
  have hlog := Real.log_le_log (mul_pos hS (pow_pos hz _)) hpow
  rw [Real.log_mul hS.ne' (pow_pos hz _).ne',Real.log_pow,Real.log_pow] at hlog
  have hlog1 : Real.log (1+z) ≤ z := by
    have hh := Real.log_le_sub_one_of_pos (show 0 < 1+z by positivity)
    linarith
  have hEz : (E:ℝ)*z = B := by
    dsimp [z]
    field_simp
  have hlog2 := mul_le_mul_of_nonneg_left hlog1 hEr.le
  rw [hEz] at hlog2
  have hzlog : Real.log z = -Real.log ((E:ℝ)/B) := by
    dsimp [z]
    rw [Real.log_div hBr.ne' hEr.ne',Real.log_div hEr.ne' hBr.ne']
    ring
  rw [hzlog] at hlog
  change Real.log (S:ℝ) ≤ (B:ℝ)*(1+Real.log ((E:ℝ)/B))
  linarith

theorem block_entropy_explicit_bound (o : Order) (cross : Finset E)
    (p : Finset E → Finset E → ℝ) (hp : ∀ X Y, 0 ≤ p X Y)
    (hn : ∑ X, ∑ Y, p X Y = 1)
    (h : ∀ X Y, 0 < p X Y → BlockRelation cross X Y) (hB : 0 < cross.card) :
    |entropy o (rowMarginal p) - entropy o (colMarginal p)| ≤
      (cross.card:ℝ)*Real.log (2*Real.exp 1*(Fintype.card E:ℝ)/cross.card) := by
  have hmain := block_entropy_all_orders o cross p hp hn h
  have hBE : cross.card ≤ Fintype.card E := by
    simpa using card_le_card (subset_univ cross)
  have hbound := log_budget_bound (Fintype.card E) cross.card hB hBE
  have hb : (cross.card:ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hB
  have he : (Fintype.card E:ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt (hB.trans_le hBE)
  rw [Real.log_div (by positivity) hb,Real.log_mul (by positivity) he,
    Real.log_mul (by norm_num) (Real.exp_pos 1).ne',Real.log_exp]
  rw [Real.log_div he hb] at hbound
  linarith

theorem block_entropy_no_cross (o : Order)
    (p : Finset E → Finset E → ℝ) (hp : ∀ X Y, 0 ≤ p X Y)
    (hn : ∑ X, ∑ Y, p X Y = 1)
    (h : ∀ X Y, 0 < p X Y → BlockRelation ∅ X Y) :
    entropy o (rowMarginal p) = entropy o (colMarginal p) := by
  have hmain := block_entropy_all_orders o ∅ p hp hn h
  exact sub_eq_zero.mp (by simpa using hmain)

/-- Actual union of disjoint edge-block subforests is injective as an encoding
of the two local outcome coordinates. -/
def unionEncoding (A B : Finset E) (h : Disjoint A B) :
    (↥A.powerset × ↥B.powerset) ↪ Finset E where
  toFun z := z.1.val ∪ z.2.val
  inj' := by
    rintro ⟨a,b⟩ ⟨c,d⟩ he
    have ha : a.val ⊆ A := mem_powerset.1 a.prop
    have hb : b.val ⊆ B := mem_powerset.1 b.prop
    have hc : c.val ⊆ A := mem_powerset.1 c.prop
    have hd : d.val ⊆ B := mem_powerset.1 d.prop
    change a.val ∪ b.val = c.val ∪ d.val at he
    have h1 : a.val = c.val := by
      ext e
      constructor
      · intro hx
        have hu : e ∈ c.val ∪ d.val := he ▸ mem_union_left _ hx
        exact (mem_union.1 hu).resolve_right (fun he => disjoint_left.mp h (ha hx) (hd he))
      · intro hx
        have hu : e ∈ a.val ∪ b.val := he.symm ▸ mem_union_left _ hx
        exact (mem_union.1 hu).resolve_right (fun he => disjoint_left.mp h (hc hx) (hb he))
    have h2 : b.val = d.val := by
      ext e
      constructor
      · intro hx
        have hu : e ∈ c.val ∪ d.val := he ▸ mem_union_right _ hx
        exact (mem_union.1 hu).resolve_left (fun he => disjoint_left.mp h (hc he) (hb hx))
      · intro hx
        have hu : e ∈ a.val ∪ b.val := he.symm ▸ mem_union_right _ hx
        exact (mem_union.1 hu).resolve_left (fun he => disjoint_left.mp h (ha he) (hd hx))
    exact Prod.ext (Subtype.ext h1) (Subtype.ext h2)

instance powersetNonempty (A : Finset E) : Nonempty ↥A.powerset :=
  ⟨⟨∅,mem_powerset.2 (empty_subset _)⟩⟩

/-- Independent disjoint-block laws (zero outside the union encoding) have
exactly additive entropy, at every nonnegative order. -/
theorem entropy_disjoint_union (o : Order) (A B : Finset E) (h : Disjoint A B)
    (f : ↥A.powerset → ℝ) (g : ↥B.powerset → ℝ) (q : Finset E → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ b, 0 ≤ g b)
    (hfn : ∑ a, f a = 1) (hgn : ∑ b, g b = 1)
    (hmap : ∀ a b, q (a.val ∪ b.val) = f a*g b)
    (hout : ∀ y, y ∉ Set.range (unionEncoding A B h) → q y = 0) :
    entropy o q = entropy o f + entropy o g := by
  apply entropy_encoded_product o (unionEncoding A B h) f g q hf hg hfn hgn
  · rintro ⟨a,b⟩
    exact hmap a b
  · exact hout

end ForestEntropy
end BlockRenyi

#print axioms BlockRenyi.Psum
#print axioms BlockRenyi.Ent
#print axioms BlockRenyi.supp
#print axioms BlockRenyi.sum_supp
#print axioms BlockRenyi.power_sum_supp
#print axioms BlockRenyi.normalized_power_lower_high
#print axioms BlockRenyi.normalized_power_upper_low
#print axioms BlockRenyi.normalized_power_upper_high
#print axioms BlockRenyi.normalized_power_lower_low
#print axioms BlockRenyi.row_power_bounds
#print axioms BlockRenyi.Psum_pos
#print axioms BlockRenyi.logDiv_bounds
#print axioms BlockRenyi.rowMarginal
#print axioms BlockRenyi.colMarginal
#print axioms BlockRenyi.joint
#print axioms BlockRenyi.joint_Psum
#print axioms BlockRenyi.joint_sum
#print axioms BlockRenyi.joint_entropy_row
#print axioms BlockRenyi.joint_transpose_Psum
#print axioms BlockRenyi.joint_entropy_support_comparison
#print axioms BlockRenyi.product_Psum
#print axioms BlockRenyi.product_entropy
#print axioms BlockRenyi.Shannon
#print axioms BlockRenyi.shannon_supp
#print axioms BlockRenyi.shannon_normalized_bounds
#print axioms BlockRenyi.shannon_row_bounds
#print axioms BlockRenyi.joint_shannon
#print axioms BlockRenyi.joint_shannon_row
#print axioms BlockRenyi.joint_shannon_transpose
#print axioms BlockRenyi.joint_shannon_support_comparison
#print axioms BlockRenyi.product_shannon
#print axioms BlockRenyi.EntZero
#print axioms BlockRenyi.support_card_eq_indicators
#print axioms BlockRenyi.joint_support_card
#print axioms BlockRenyi.marginal_pos_iff
#print axioms BlockRenyi.joint_support_bounds
#print axioms BlockRenyi.support_card_pos
#print axioms BlockRenyi.joint_zero_entropy_row
#print axioms BlockRenyi.joint_support_transpose
#print axioms BlockRenyi.joint_zero_entropy_support_comparison
#print axioms BlockRenyi.product_support_card
#print axioms BlockRenyi.product_entropy_zero
#print axioms BlockRenyi.Peak
#print axioms BlockRenyi.EntInf
#print axioms BlockRenyi.le_peak
#print axioms BlockRenyi.peak_le
#print axioms BlockRenyi.peak_attained
#print axioms BlockRenyi.peak_pos
#print axioms BlockRenyi.joint_peak_bounds
#print axioms BlockRenyi.joint_infty_entropy_row
#print axioms BlockRenyi.joint_peak_transpose
#print axioms BlockRenyi.joint_infty_entropy_support_comparison
#print axioms BlockRenyi.product_peak
#print axioms BlockRenyi.product_entropy_infty
#print axioms BlockRenyi.BlockRelation
#print axioms BlockRenyi.internal_eq_inter
#print axioms BlockRenyi.block_relation_from_cardinalities
#print axioms BlockRenyi.budgetSets
#print axioms BlockRenyi.mem_budgetSets
#print axioms BlockRenyi.budgetSets_card
#print axioms BlockRenyi.budgetSets_pos
#print axioms BlockRenyi.left_reconstruct
#print axioms BlockRenyi.right_reconstruct
#print axioms BlockRenyi.block_row_support
#print axioms BlockRenyi.block_col_support
#print axioms BlockRenyi.Order
#print axioms BlockRenyi.entropy
#print axioms BlockRenyi.entropy_support_comparison
#print axioms BlockRenyi.entropy_product
#print axioms BlockRenyi.entropy_embed
#print axioms BlockRenyi.entropy_encoded_product
#print axioms BlockRenyi.block_entropy_all_orders
#print axioms BlockRenyi.log_budget_bound
#print axioms BlockRenyi.block_entropy_explicit_bound
#print axioms BlockRenyi.block_entropy_no_cross
#print axioms BlockRenyi.unionEncoding
#print axioms BlockRenyi.powersetNonempty
#print axioms BlockRenyi.entropy_disjoint_union
