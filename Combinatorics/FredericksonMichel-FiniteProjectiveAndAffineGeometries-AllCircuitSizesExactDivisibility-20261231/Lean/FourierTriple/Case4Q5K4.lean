import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case4Q5K4
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
def P : R := (2 + X + X^2 + 4*X^3 + X^4)
lemma P_degree : P.natDegree=4 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^5=mk (3 + 2*X + 3*X^2) := by
  apply mk_pow_of_identity P _ _ (1 + X) (- 1 - X - X^2 - X^3 - X^4); unfold P; ring
lemma frob1 : (mk (X:R))^(5^1)=mk (3 + 2*X + 3*X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(5^1)-X) := by
  apply coprime_of_mk_inverse P _ (4 + X + 4*X^2 + 4*X^3)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((3 + 2*X + 3*X^2)-X) (4 + X + 4*X^2 + 4*X^3) 1 (3 + 2*X) (1 + 4*X^2 + X^3 + X^4 + 2*X^5) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (3 + 2*X + 3*X^2))^5=mk (2 + 3*X + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + 4*X^3 + 3*X^5 + 3*X^6) (47 + 160*X + 458*X^2 + 787*X^3 + 1179*X^4 + 1264*X^5 + 1177*X^6 + 790*X^7 + 456*X^8 + 159*X^9 + 48*X^10); unfold P; ring
lemma frob2 : (mk (X:R))^(5^2)=mk (2 + 3*X + 3*X^3) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(5^2)-X) := by
  apply coprime_of_mk_inverse P _ (2*X + 2*X^2)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 3*X + 3*X^3)-X) (2*X + 2*X^2) 1 (2 + X) (- 1 + X^2 - X^3 + X^5) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (2 + 3*X + 3*X^3))^5=mk (1 + 4*X + 2*X^2 + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X + 3*X^2 + 2*X^3 + 3*X^4 + X^5 + 4*X^8 + 3*X^10 + 3*X^11) (5 + 45*X + 141*X^2 + 259*X^3 + 444*X^4 + 692*X^5 + 789*X^6 + 888*X^7 + 969*X^8 + 701*X^9 + 646*X^10 + 481*X^11 + 160*X^12 + 240*X^13 - 3*X^14 + 48*X^15); unfold P; ring
lemma frob3 : (mk (X:R))^(5^3)=mk (1 + 4*X + 2*X^2 + 2*X^3) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(5^3)-X) := by
  apply coprime_of_mk_inverse P _ (1 + 2*X + 4*X^2 + 3*X^3)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((1 + 4*X + 2*X^2 + 2*X^3)-X) (1 + 2*X + 4*X^2 + 3*X^3) 1 (X^2) (X + 2*X^2 + 4*X^3 + 4*X^4 + 2*X^5 + X^6) (by unfold P; ring)
  simpa only [map_one] using hh
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_small P (by rw [P_degree]; decide)
  intro e he he2
  rw [P_degree] at he2
  interval_cases e
  · exact cop1
  · exact cop2
  · exact cop3
#print axioms P_irreducible
end Case4Q5K4
