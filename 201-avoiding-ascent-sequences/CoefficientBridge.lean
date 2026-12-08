import Lean

/-! Coefficientwise bridge for Guttmann--Kotěšovec (23).
    A sequence is the coefficient model of an ordinary formal series over ℤ.
    No assumption about the actual counting series is smuggled into the model. -/
namespace A202062
abbrev Series := Nat → Int

def delay (s : Nat) (f : Series) : Series :=
  fun k => if k < s then 0 else f (k-s)
def cut (j : Nat) (f : Series) : Series :=
  fun k => if k < j then 0 else f k
def eulerMinus (j : Nat) (f : Series) : Series :=
  fun k => ((k : Int) - (j : Int)) * f k
def operator (a b c : Int) (j : Nat) (f : Series) : Series :=
  fun k => a * eulerMinus j (eulerMinus j f) k +
           b * eulerMinus j f k + c * f k
def poly (a b c : Int) (n : Nat) : Int := a*(n : Int)*(n : Int)+b*(n : Int)+c
def term (a b c : Int) (j : Nat) (f : Series) : Series :=
  delay (5-j) (operator a b c j (cut j f))

theorem term_late (a b c : Int) (j n : Nat) (hj : j ≤ 5) (f : Series) :
    term a b c j f (n+5) = poly a b c n * f (n+j) := by
  have h₁ : ¬ n + 5 < 5 - j := by omega
  have h₂ : n + 5 - (5 - j) = n + j := by omega
  have h₃ : ¬ n + j < j := by omega
  have h₄ : ((n+j : Nat) : Int) - (j : Int) = (n : Int) := by omega
  simp only [term, delay, if_neg h₁, h₂, operator, eulerMinus, cut, if_neg h₃, h₄,
    poly, Int.add_mul, Int.mul_assoc]

theorem term_early (a b c : Int) (j k : Nat) (hj : j ≤ 5) (hk : k < 5) (f : Series) :
    term a b c j f k = 0 := by
  by_cases h : k < 5 - j
  · simp [term, delay, h]
  · have hh : k - (5-j) < j := by omega
    simp [term, delay, h, operator, eulerMinus, cut, hh]

def certificate (f : Series) : Series := fun k =>
  term 2 1 0 0 f k + term 6 45 60 1 f k + term (-34) (-263) (-480) 2 f k +
  term 44 421 984 3 f k + term (-20) (-235) (-684) 4 f k + term 2 31 120 5 f k

def recurrence (f : Series) (n : Nat) : Int :=
  poly 2 1 0 n * f n + poly 6 45 60 n * f (n+1) +
  poly (-34) (-263) (-480) n * f (n+2) + poly 44 421 984 n * f (n+3) +
  poly (-20) (-235) (-684) n * f (n+4) + poly 2 31 120 n * f (n+5)

theorem coefficient_bridge (f : Series) (n : Nat) :
    certificate f (n+5) = recurrence f n := by
  simp (disch := decide) [certificate, recurrence, term_late]

theorem certificate_iff (f : Series) :
    (∀ k, certificate f k = 0) ↔ (∀ n, recurrence f n = 0) := by
  constructor
  · intro h n
    rw [← coefficient_bridge]
    exact h _
  · intro h k
    by_cases h₀ : k < 5
    · simp (disch := first | assumption | decide) [certificate, term_early]
    · obtain ⟨n, rfl⟩ : ∃ n, k = n+5 := ⟨k-5, by omega⟩
      rw [coefficient_bridge, h]

theorem leading_nonzero (n : Nat) : poly 2 31 120 n ≠ 0 := by
  have t := Int.ofNat_zero_le n
  have z := Int.mul_nonneg (Int.mul_nonneg (by decide : (0:Int) ≤ 2) t) t
  unfold poly
  omega

/-- Consequently the recurrence certificate and five initials characterize
the entire sequence, without any division in ℤ. -/
theorem unique_from_five (f g : Series) (hf : ∀ n, recurrence f n = 0)
    (hg : ∀ n, recurrence g n = 0) (hinit : ∀ k, k < 5 → f k = g k) :
    f = g := by
  funext k
  induction k using Nat.strongInductionOn with
  | ind k ih =>
    by_cases h : k < 5
    · exact hinit k h
    · obtain ⟨n, rfl⟩ : ∃ n, k = n+5 := ⟨k-5, by omega⟩
      have h₀ := ih n (by omega)
      have h₁ := ih (n+1) (by omega)
      have h₂ := ih (n+2) (by omega)
      have h₃ := ih (n+3) (by omega)
      have h₄ := ih (n+4) (by omega)
      have hf' := hf n
      have hg' := hg n
      unfold recurrence at hf' hg'
      rw [h₀, h₁, h₂, h₃, h₄] at hf'
      exact Int.eq_of_mul_eq_mul_left (leading_nonzero n) (by omega)

end A202062

#print axioms A202062.certificate_iff
#print axioms A202062.unique_from_five
