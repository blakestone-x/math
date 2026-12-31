import ArslanAllMake
import ArslanAllMin
namespace ArslanCert
open ArslanTwo

def MakespanBound (c : ℝ) : Prop :=
  ∀ (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool), Nonnegative x n → Decreasing x n →
    LPT x l n → Justified x j n → high x l n≤c*high x j n

def MinloadBound (c : ℝ) : Prop :=
  ∀ (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool), Nonnegative x n → Decreasing x n →
    LPT x l n → Justified x j n → low x j n≤c*low x l n

theorem makespan_best_constant (c : ℝ) (h : MakespanBound c) : (11/10:ℝ)≤c := by
  have he := h 6 exampleSize exampleL exampleJ example_valid.1 example_valid.2.1
    example_valid.2.2.1 example_valid.2.2.2
  rw [example_loads.1,example_loads.2.2.1] at he
  linarith

theorem minload_best_constant (c : ℝ) (h : MinloadBound c) : (10/9:ℝ)≤c := by
  have he := h 6 exampleSize exampleL exampleJ example_valid.1 example_valid.2.1
    example_valid.2.2.1 example_valid.2.2.2
  rw [example_loads.2.2.2,example_loads.2.1] at he
  linarith

/-- Unconditional all-length two-player makespan sharp factor. -/
theorem makespan_sharp_unconditional : MakespanBound (11/10:ℝ) ∧
    ∀ c : ℝ, MakespanBound c → (11/10:ℝ)≤c :=
  ⟨sharp_makespan,makespan_best_constant⟩

/-- Unconditional all-length two-player minimum-load sharp factor. -/
theorem minload_sharp_unconditional : MinloadBound (10/9:ℝ) ∧
    ∀ c : ℝ, MinloadBound c → (10/9:ℝ)≤c :=
  ⟨sharp_minload,minload_best_constant⟩

end ArslanCert
#print axioms ArslanCert.makespan_best_constant
#print axioms ArslanCert.minload_best_constant
#print axioms ArslanCert.makespan_sharp_unconditional
#print axioms ArslanCert.minload_sharp_unconditional
