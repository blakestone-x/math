import Mathlib.Tactic
namespace HamiltonScreen
def Q (q n:ℕ) := q^n
def L (q n:ℕ) := q^(n-2)
def A (q n:ℕ) := Q q n-(1+n*q^(n-1))
def cover (q n:ℕ) : Bool :=
  let k:=n+1
  decide (16*q^4*k^4<Q q n) ||
  decide ((Q q n-1)^2>Q q n*k^2 ∧ k^2*Q q n<L q n^2 ∧
    (L q n^2+k^2*Q q n)^2 > (L q n*(2*k+k^2))^2*Q q n) ||
  decide ((Q q n-1)^2>Q q n*k^2 ∧ 0<A q n ∧ (A q n)^2>n^2*k^2*Q q n)

def exceptions : List (ℕ×ℕ) :=
 [(4,2),(4,3),(4,4),(6,2),(6,3),(6,4),(6,5),(6,6),(8,8),
  (10,2),(10,3),(10,4),(10,5),(12,2),(12,3),(16,2),(18,2),(22,2)]

def needsCertificate (q n:ℕ) : Bool :=
  decide (4≤n ∧ 2≤q ∧ q<2*n) &&
  decide (n+1∣((Q q n-1)/(q-1))) && !(cover q n)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem screen (n:Fin 28) (q:Fin 54) :
    needsCertificate q n=true ↔ (n.val,q.val)∈exceptions := by
  revert n q
  decide
#print axioms screen
end HamiltonScreen
