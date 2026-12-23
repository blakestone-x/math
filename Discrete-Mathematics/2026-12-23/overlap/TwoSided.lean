import Band
import Erdos36LowerBound

/-! Combine the new finite upper bounds with the existing finite lower
bound from hhmm-umr/erdos-36-lower-bound at f6e6945ff01d8a3170f05c0c16c5d9737f861df8. -/
namespace OverlapBand
open Erdos36

def roundedLower (n : ℕ) := (38058*n + 99999)/100000

theorem lower (n : ℕ) (hn : 1 ≤ n) : roundedLower n ≤ M n := by
  have h := minOverlap_lower_bound n hn
  unfold MinOverlapQuotient at h
  have hn' : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have h' : (38058 : ℝ) * n ≤ M n * (100000 : ℝ) :=
    (div_le_div_iff₀ (by norm_num) hn').mp h
  have h'' : 38058 * n ≤ M n * 100000 := by exact_mod_cast h'
  unfold roundedLower
  omega

theorem band (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 121) (hg : n ∉ gaps) :
    M n = roundedLower n ∨ M n = roundedLower n + 1 := by
  have hl := lower n hn
  have hu : M n ≤ roundedLower n + 1 := upper n hn hm hg
  omega

theorem continuous_band (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 96) :
    M n = roundedLower n ∨ M n = roundedLower n + 1 := by
  have hl := lower n hn
  have hu : M n ≤ roundedLower n + 1 := continuous_upper n hn hm
  omega

#print axioms lower
#print axioms band
#print axioms continuous_band
end OverlapBand
