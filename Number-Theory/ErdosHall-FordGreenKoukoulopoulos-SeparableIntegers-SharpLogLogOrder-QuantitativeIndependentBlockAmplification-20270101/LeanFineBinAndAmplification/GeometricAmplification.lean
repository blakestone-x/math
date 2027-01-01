import BlockAmplification
import Mathlib.Analysis.SpecialFunctions.Pow.Real
open Finset MeasureTheory ProbabilityTheory
namespace ErdosHall
noncomputable section
def geometricBlock (D α : ℝ) (j : ℕ) : Finset ℕ :=
    Finset.Ioc ⌊D ^ (α ^ (j+1))⌋₊ ⌊D ^ (α ^ j)⌋₊
theorem geometric_blocks_disjoint (D α : ℝ) (hD : 1 ≤ D) (hα : 0 < α) (hα1 : α ≤ 1) :
    Pairwise (fun i j => Disjoint (geometricBlock D α i) (geometricBlock D α j)) := by
  have H : Antitone (fun i : ℕ => ⌊D ^ (α^i)⌋₊) := by
    intro i j hij
    apply Nat.floor_mono
    apply Real.rpow_le_rpow_of_exponent_le hD
    rw [←Real.rpow_natCast,←Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_ge hα hα1 (by exact_mod_cast hij)
  intro i j hij
  rw [Finset.disjoint_left]
  intro k hki hkj
  rw [geometricBlock,Finset.mem_Ioc] at hki hkj
  rcases lt_or_gt_of_ne hij with he|he
  · have hle : i + 1 ≤ j := by omega
    have h := H hle
    dsimp only at h
    omega
  · have hle : j + 1 ≤ i := by omega
    have h := H hle
    dsimp only at h
    omega
theorem floor_geometric_ratio (r α : ℝ) (hr : 0 < r) (hr1 : r ≤ 1) (hα : 0 < α) (hα1 : α < 1) :
    let m := ⌊Real.log r / Real.log α⌋₊
    α^(m+1)<r ∧ r≤α^m := by
  dsimp
  let t := Real.log r / Real.log α
  have hlogα : Real.log α < 0 := Real.log_neg hα hα1
  have ht : 0 ≤ t := div_nonneg_of_nonpos (Real.log_nonpos hr.le hr1) hlogα.le
  have h₁ := Nat.floor_le ht
  have h₂ := Nat.lt_floor_add_one t
  have hE : t*Real.log α = Real.log r := div_mul_cancel₀ _ hlogα.ne
  have hlow : ((⌊t⌋₊:ℝ)+1)*Real.log α < Real.log r := by
    rw [←hE]
    exact mul_lt_mul_of_neg_right h₂ hlogα
  have hhigh : Real.log r ≤ (⌊t⌋₊:ℝ)*Real.log α := by
    rw [←hE]
    exact mul_le_mul_of_nonpos_right h₁ hlogα.le
  constructor
  · apply (Real.log_lt_log_iff (by positivity) hr).mp
    rw [Real.log_pow,Nat.cast_add,Nat.cast_one]
    exact hlow
  · apply (Real.log_le_log_iff hr (by positivity)).mp
    rw [Real.log_pow]
    exact hhigh
theorem geometric_block_contained (I D α : ℝ) (hI : 1 < I) (hID : I ≤ D)
    (hα : 0 < α) (hα1 : α < 1) (m j : ℕ) (hj : j<m)
    (hm : Real.log I / Real.log D ≤ α^m) :
    geometricBlock D α j ⊆ Finset.Ioc ⌊I⌋₊ ⌊D⌋₊ := by
  have hD : 1 < D := hI.trans_le hID
  have hlogD := Real.log_pos hD
  have hIlo : I ≤ D^(α^(j+1)) := by
    apply (Real.log_le_log_iff (by positivity) (by positivity)).mp
    rw [Real.log_rpow (by positivity)]
    have h := (div_le_iff₀ hlogD).mp hm
    have ht : α^m ≤ α^(j+1) := by
      rw [←Real.rpow_natCast,←Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_ge hα hα1.le (by exact_mod_cast (show j+1≤m by omega))
    exact h.trans (mul_le_mul_of_nonneg_right ht hlogD.le)
  have hDhi : D^(α^j) ≤ D := by
    calc
      D^(α^j) ≤ D^(1:ℝ) := Real.rpow_le_rpow_of_exponent_le hD.le (pow_le_one₀ hα.le hα1.le)
      _ = D := Real.rpow_one D
  intro k hk
  rw [geometricBlock, Finset.mem_Ioc] at hk
  rw [Finset.mem_Ioc]
  exact ⟨(Nat.floor_mono hIlo).trans_lt hk.1, hk.2.trans (Nat.floor_mono hDhi)⟩
theorem geometric_failure_rate (r α b : ℝ) (hr : 0 < r) (hr1 : r≤1) (hα : 0 < α)
    (hα1 : α<1) (hb : 0 < b) :
    let m := ⌊Real.log r / Real.log α⌋₊
    (α^b)^m ≤ (α^b)⁻¹ * r^b := by
  dsimp
  let m := ⌊Real.log r / Real.log α⌋₊
  have h := (floor_geometric_ratio r α hr hr1 hα hα1).1
  have hpow := Real.rpow_le_rpow (by positivity : 0 ≤ α^(m+1)) h.le hb.le
  rw [pow_succ,Real.mul_rpow (by positivity) hα.le,←Real.rpow_natCast,←Real.rpow_mul hα.le,
    mul_comm (m:ℝ) b,Real.rpow_mul hα.le,Real.rpow_natCast] at hpow
  have ha : 0 < α^b := by positivity
  apply (le_div_iff₀ ha).mpr at hpow
  simpa [div_eq_mul_inv,mul_comm] using hpow
theorem geometric_block_amplification_rate {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Set Ω)
    (hZ : ∀ j, MeasurableSet (Z j)) (hind : iIndepSet Z μ)
    (I D α b : ℝ) (hI : 1 < I) (hID : I ≤ D) (hα : 0 < α) (hα1 : α<1) (hb : 0 < b)
    (hfailure : ∀ j < ⌊Real.log (Real.log I / Real.log D) / Real.log α⌋₊,
      μ (blockFailure Z (geometricBlock D α j)) ≤ ENNReal.ofReal (α^b)) :
    μ (blockFailure Z (Finset.Ioc ⌊I⌋₊ ⌊D⌋₊)) ≤
      ENNReal.ofReal ((α^b)⁻¹ * (Real.log I / Real.log D)^b) := by
  let r := Real.log I / Real.log D
  let m := ⌊Real.log r / Real.log α⌋₊
  have hD : 1 < D := hI.trans_le hID
  have hr : 0 < r := div_pos (Real.log_pos hI) (Real.log_pos hD)
  have hr1 : r≤1 := (div_le_one (Real.log_pos hD)).mpr (Real.log_le_log (by positivity) hID)
  have hm := (floor_geometric_ratio r α hr hr1 hα hα1).2
  have hB := block_amplification μ Z (geometricBlock D α) (Finset.Ioc ⌊I⌋₊ ⌊D⌋₊)
    (Finset.range m) hZ hind ((geometric_blocks_disjoint D α hD.le hα hα1.le).set_pairwise _)
    (fun j hj => geometric_block_contained I D α hI hID hα hα1 m j (Finset.mem_range.mp hj) hm)
    (ENNReal.ofReal (α^b)) (fun j hj => hfailure j (Finset.mem_range.mp hj))
  rw [Finset.card_range, ← ENNReal.ofReal_pow (by positivity)] at hB
  exact hB.trans (ENNReal.ofReal_le_ofReal (geometric_failure_rate r α b hr hr1 hα hα1 hb))
theorem fine_block_contains_fgk_interval (D α c : ℝ) (j : ℕ)
    (hD : 1 < D) (hα : 0 < α) (hac : α < c)
    (hU : 2 ≤ D^(α^j))
    (hlarge : 2^c < (D^(α^j))^(c-α)) :
    let N := ⌊D^(α^j)⌋₊
    Finset.Icc ⌈(N:ℝ)^c⌉₊ N ⊆ geometricBlock D α j := by
  dsimp
  let U := D^(α^j)
  let N := ⌊U⌋₊
  have hc : 0 < c := hα.trans hac
  have hu : 0 < U := by positivity
  have Hf := Nat.lt_floor_add_one U
  have hNU : U/2 ≤ (N:ℝ) := by dsimp [N]; linarith
  have hpow := Real.rpow_le_rpow (show 0 ≤ U/2 by positivity) hNU hc.le
  rw [Real.div_rpow hu.le (by norm_num : (0:ℝ)≤2)] at hpow
  have hαU : U^α < (N:ℝ)^c := by
    have h1 : U^α * 2^c < U^c := by
      calc
        U^α * 2^c < U^α * U^(c-α) := mul_lt_mul_of_pos_left hlarge (by positivity)
        _ = U^c := by rw [←Real.rpow_add hu]; congr 1; ring
    have := (lt_div_iff₀ (by positivity : 0 < (2:ℝ)^c)).mpr h1
    exact this.trans_le hpow
  have hL : D^(α^(j+1))=U^α := by
    rw [pow_succ,Real.rpow_mul (by positivity : 0 ≤ D)]
  intro k hk
  rw [Finset.mem_Icc] at hk
  rw [geometricBlock,Finset.mem_Ioc,hL]
  have hk' : (N:ℝ)^c ≤ k := (Nat.le_ceil _).trans (by exact_mod_cast hk.1)
  exact ⟨(Nat.floor_lt (by positivity)).2 (hαU.trans_le hk'),hk.2⟩
theorem FGK_amplification_from_individual_block_threshold {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Set Ω)
    (hZ : ∀ j, MeasurableSet (Z j)) (hind : iIndepSet Z μ)
    (I D α c b : ℝ) (N₀ : ℕ) (hI : 1 < I) (hID : I ≤ D) (hα : 0 < α)
    (hα1 : α < 1) (hac : α<c) (hb : 0<b) (hI2 : 2≤I) (hI0 : (N₀:ℝ)≤I)
    (hlarge : 2^c < I^(c-α))
    (hFGK : ∀ N ≥ N₀, μ (blockFailure Z (Finset.Icc ⌈(N:ℝ)^c⌉₊ N)) ≤ ENNReal.ofReal (α^b)) :
    μ (blockFailure Z (Finset.Ioc ⌊I⌋₊ ⌊D⌋₊)) ≤ ENNReal.ofReal ((α^b)⁻¹ * (Real.log I / Real.log D)^b) := by
  apply geometric_block_amplification_rate μ Z hZ hind I D α b hI hID hα hα1 hb
  intro j hj
  let r := Real.log I / Real.log D
  let m := ⌊Real.log r / Real.log α⌋₊
  have hD : 1 < D := hI.trans_le hID
  have hr : 0 < r := div_pos (Real.log_pos hI) (Real.log_pos hD)
  have hr1 : r≤1 := (div_le_one (Real.log_pos hD)).mpr (Real.log_le_log (by positivity) hID)
  have hm := (floor_geometric_ratio r α hr hr1 hα hα1).2
  have hjm : j ≤ m := by dsimp [m,r]; omega
  have hiU : I ≤ D^(α^j) := by
    apply (Real.log_le_log_iff (by positivity) (by positivity)).mp
    rw [Real.log_rpow (by positivity)]
    have h := (div_le_iff₀ (Real.log_pos hD)).mp hm
    have ht : α^m ≤ α^j := by
      rw [←Real.rpow_natCast,←Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_ge hα hα1.le (by exact_mod_cast hjm)
    exact h.trans (mul_le_mul_of_nonneg_right ht (Real.log_pos hD).le)
  have hN₀ : N₀ ≤ ⌊D^(α^j)⌋₊ := (Nat.le_floor_iff (by positivity)).mpr (hI0.trans hiU)
  have hL := hlarge.trans_le (Real.rpow_le_rpow (by positivity : 0 ≤ I) hiU (sub_nonneg.mpr hac.le))
  have hsub := fine_block_contains_fgk_interval D α c j hD hα hac (hI2.trans hiU) hL
  exact (measure_mono (blockFailure_antitone Z hsub)).trans (hFGK _ hN₀)
end
end ErdosHall

#print axioms ErdosHall.geometricBlock
#print axioms ErdosHall.geometric_blocks_disjoint
#print axioms ErdosHall.floor_geometric_ratio
#print axioms ErdosHall.geometric_block_contained
#print axioms ErdosHall.geometric_failure_rate
#print axioms ErdosHall.geometric_block_amplification_rate
#print axioms ErdosHall.fine_block_contains_fgk_interval
#print axioms ErdosHall.FGK_amplification_from_individual_block_threshold
