import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-!
Components of the projection deficit proof. The real variables represent
the inputs of each step. The graph decompositions, the analytic bounds
and the finite terminal enumeration are outside this formalization.
-/
namespace ProjectionDeficit
noncomputable section

theorem endpoint_cap (d : ℝ) (hd : 3 ≤ d) :
    (53*d-70)/(40*d^2) ≤ 89/360 := by
  have hp : 0 < d := by linarith
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith [sq_nonneg (d-3)]

theorem large_degree (d : ℝ) (hd : 7 ≤ d) :
    (53*d-70)/(40*d^2) < (1/6 - 1/200) := by
  have hp : 0 < d := by linarith
  apply (div_lt_iff₀ (by positivity)).mpr
  nlinarith [sq_nonneg (d-7)]

-- Difference between the square sums of the incoming and outgoing ports.
theorem through_flux (d I O F : ℝ) (hd : 3 ≤ d)
    (hi : I ≤ F) (ho : O ≤ F)
    (li : F ≤ (d-1)*I) (lo : F ≤ (d-1)*O) :
    |I-O|/2 ≤ (1/2-1/d)*(I+O) := by
  have hp : 0 < d := by linarith
  rw [div_le_iff₀ (by norm_num : (0:ℝ) < 2), abs_le]
  have he : (1/2-1/d)*(I+O)*2 = ((d-2)*(I+O))/d := by
    field_simp
    ring
  rw [he, ← neg_div]
  constructor
  · apply (div_le_iff₀ hp).mpr
    linarith
  · apply (le_div_iff₀ hp).mpr
    linarith

-- The integer cutoff using units of 1/720 of the residual.
theorem terminal_cutoff (h e : ℕ)
    (small : 54*h + 45*e + 182 < 601) :
    h ≤ 7 ∧ 45*e ≤ 420-54*h := by
  omega

theorem two_orientations (a b : ℝ) :
    2*(2*a*b) = (a+b)^2 - (a-b)^2 := by ring

-- Aggregate inputs: length, weighted sums of p, p² and X, energy of
-- mean resistance, tau constant, expected pair resistance.
theorem tau_identity (l p p₂ X E tau R : ℝ)
    (orient : 2*X = p₂-E)
    (polar : E = 4*tau-(l-2*p+p₂)/3-2*R) :
    X = (2*p₂-p)/3 + 2*(l/12-tau) + R := by linarith

theorem bridgeless (l p p₂ X tau R : ℝ)
    (ident : X = (2*p₂-p)/3 + 2*(l/12-tau) + R)
    (ht : tau ≤ l/12) (hr : 0 ≤ R) :
    p ≤ 2*(p-p₂) + 3*X := by linarith

theorem run (s q X z r : ℝ) (h₁ : s*q/4 - 2*z ≤ X)
    (h₂ : (z-2*r)/2 ≤ X) : s*q ≤ 20*X + 16*r := by linarith

-- Upper bound on the absolute derivative of the reciprocal square root term.
theorem slope (a b : ℝ) (hsq : b^2 = (2+a^2)^3) :
    27*a^2 ≤ b^2 := by
  have hn : 0 ≤ (a-1)^2*(a+1)^2*(a^2+8) := by positivity
  linarith only [hsq, hn]

-- For 0 ≤ x ≤ 1/2, e is the value 2^x, bounded by its chord on [0,1].
theorem branch (x e : ℝ) (hx : 0 ≤ x) (hy : x ≤ 1/2)
    (he : e ≤ 1+x) : e/2*(1+2*x) ≤ 1/2 + 2*x := by
  have ha := mul_le_mul_of_nonneg_right he (show 0 ≤ 1+2*x by positivity)
  nlinarith only [ha, mul_le_mul_of_nonneg_left hy hx]

def total : List (ℝ × ℝ) → ℝ
  | [] => 0
  | (x,e) :: xs => e/2*(1+2*x) + total xs

def mass : List (ℝ × ℝ) → ℝ
  | [] => 0
  | (x,_) :: xs => x + mass xs

theorem children (xs : List (ℝ × ℝ))
    (h : ∀ z ∈ xs, 0 ≤ z.1 ∧ z.1 ≤ 1/2 ∧ z.2 ≤ 1+z.1) :
    total xs ≤ xs.length/2 + 2*mass xs := by
  induction xs with
  | nil => simp [mass, total]
  | cons z xs ih =>
    obtain ⟨x,e⟩ := z
    obtain ⟨hx,hy,he⟩ := h (x,e) (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [total, mass, List.length_cons, Nat.cast_add, Nat.cast_one]
    linarith only [ht, branch x e hx hy he]

theorem optimizer (L n t : ℝ) (hL : 0 < L) (ht : t^2 = 3*n/2) :
    2*L/3 + n/L = 4*t/3 + 2*(L-t)^2/(3*L) := by
  field_simp
  linarith only [congrArg (fun z : ℝ => z*L) ht]

theorem coefficient (n t : ℝ) (ht : t^2 = 3*n/2) :
    (4*t/3)^2 = 8*n/3 := by linarith

-- The two triangle targets of degree two, after scaling by N^2.
theorem triangle_min (z : ℝ) :
    2*z^2/3 + 2*(z-1)^2 = 1/2 + 8*(z-3/4)^2/3 := by ring

theorem triangle_lower (z : ℝ) :
    1/2 ≤ 2*z^2/3 + 2*(z-1)^2 := by
  rw [triangle_min]
  linarith only [sq_nonneg (z-3/4)]

theorem tree_collect (n t N X A g : ℝ)
    (hn : N = 2*(n+t-1)) (hpos : 0 < N)
    (sum : g = n-2*t-1-X+8*t/N^2-((n-2*t)/2-(t-1)/3+A)
            +2*(n-2*t)/N-(N-4*t)/N^2+t/N^2) :
    n/2 - g = 2*t/3+1/3+(6*t-1)/N-13*t/N^2+A+X := by
  rw [sum]
  have ha : n = N/2-t+1 := by linarith
  rw [ha]
  field_simp
  ring

def penalty (d : ℝ) : ℝ := (d-2)*(d-3)/(6*d)
def slot (s : ℝ) : ℝ := 2*s*(32-s)/32^2

-- Cost comparison at a fixed number of slots, not the DP minimality assertion.
theorem regroup :
    2*slot 16 + 4*slot 8 + 8*slot 4 + 16*slot 2 -
    (penalty 11 + 10*(penalty 4+slot 3) + penalty 3 + slot 2)
    = 20143/8448 := by
  norm_num [penalty, slot]

end
#print axioms endpoint_cap
#print axioms large_degree
#print axioms through_flux
#print axioms terminal_cutoff
#print axioms two_orientations
#print axioms tau_identity
#print axioms bridgeless
#print axioms run
#print axioms slope
#print axioms branch
#print axioms children
#print axioms optimizer
#print axioms coefficient
#print axioms triangle_min
#print axioms triangle_lower
#print axioms tree_collect
#print axioms regroup
end ProjectionDeficit
