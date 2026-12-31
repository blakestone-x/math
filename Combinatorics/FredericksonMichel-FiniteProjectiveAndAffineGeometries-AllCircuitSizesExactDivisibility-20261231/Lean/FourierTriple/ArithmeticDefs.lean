import Mathlib.Tactic
namespace ProjectiveArithmetic

def Q (q n : ℕ) := q^n
def A (q n k : ℕ) := Q q n - (2+k^2*q^(k-2))
def B (q n k : ℕ) := Q q n - (2+k*q^(k-2))
def analyticCover (q n k : ℕ) : Bool :=
  decide (16*q^4*k^4 < Q q n) ||
  decide (0<A q n k ∧ k^4*Q q n < A q n k ^ 2) ||
  decide (0<B q n k ∧ 4*k^4*Q q n < B q n k ^ 2)
def exceptions : List (ℕ×ℕ×ℕ) :=
 [(3,4,3),(4,2,3),(4,3,4),(4,5,4),(6,2,3),(8,2,5),(8,3,8),(9,2,7),
  (12,2,7),(12,2,9),(16,2,15),(16,3,16)]
def needsCertificate (q n k:ℕ) : Bool :=
  decide (3≤n ∧ 3≤k ∧ k≤n ∧ 2≤q ∧ q<2*n) &&
  decide (k∣((Q q n-1)/(q-1))) && !(analyticCover q n k)

end ProjectiveArithmetic
#print axioms ProjectiveArithmetic.Q
#print axioms ProjectiveArithmetic.A
#print axioms ProjectiveArithmetic.B
#print axioms ProjectiveArithmetic.analyticCover
#print axioms ProjectiveArithmetic.exceptions
#print axioms ProjectiveArithmetic.needsCertificate
