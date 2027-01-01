import PairCofactor
open Matrix
open scoped BigOperators

namespace GraphPair
variable {R : Type*} [CommRing R]
theorem scale_exponent_positive (m s e : ℕ) (hs : s < m) (he : e ≤ 1) :
    2 ≤ 2*m+2-2*s-2*e ∧ 2 ≤ 2*m-2*s := by omega
theorem scaled_leaf_identity (m s e : ℕ) (hs : s < m) (he : e ≤ 1)
    (r z q p τ c h : R) :
    r^2*q*(r^(2*m)*p) -
      (r^(2*m+2-2*s-2*e)*τ)*(r*z)^(2*e)*((r*z)^(2*s)*c+(r^(2*m)*p)*h) =
    r^(2*m+2)*(q*p-τ*z^(2*s+2*e)*c-r^(2*m-2*s)*τ*z^(2*e)*p*h) := by
  let N := 2*m+2-2*s-2*e
  have hn : N+2*e+2*s = 2*m+2 := by dsimp [N]; omega
  have hn' : N+2*e+2*m = (2*m+2)+(2*m-2*s) := by dsimp [N]; omega
  have h1 : r^N*r^(2*e)*r^(2*s) = r^(2*m+2) := by rw [← pow_add,← pow_add,hn]
  have h2 : r^N*r^(2*e)*r^(2*m) = r^(2*m+2)*r^(2*m-2*s) := by rw [← pow_add,← pow_add,← pow_add,hn']
  have h3 : r^2*r^(2*m) = r^(2*m+2) := by rw [← pow_add,add_comm 2 (2*m)]
  change r^2*q*(r^(2*m)*p) - (r^N*τ)*(r*z)^(2*e)*((r*z)^(2*s)*c+(r^(2*m)*p)*h) = _
  rw [mul_pow,mul_pow,pow_add]
  calc
    _ = (r^2*r^(2*m))*(q*p) - (r^N*r^(2*e)*r^(2*s))*τ*(z^(2*s)*z^(2*e))*c -
      (r^N*r^(2*e)*r^(2*m))*τ*z^(2*e)*p*h := by ring
    _ = _ := by rw [h1,h2,h3]; ring
end GraphPair

#print axioms GraphPair.scale_exponent_positive
#print axioms GraphPair.scaled_leaf_identity
