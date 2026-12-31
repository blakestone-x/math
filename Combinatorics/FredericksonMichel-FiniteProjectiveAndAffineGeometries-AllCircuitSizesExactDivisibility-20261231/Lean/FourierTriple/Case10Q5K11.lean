import RabinCore
import CertMod
open Polynomial CircuitCertificate
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
namespace Case10Q5K11
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
def P : R := (4 + 2*X + 4*X^3 + X^4 + 2*X^5 + X^10)
lemma P_degree : P.natDegree=10 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^5=mk (X^5) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(5^1)=mk (X^5) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(5^1)-X) := by
  apply coprime_of_mk_inverse P _ (4*X + 2*X^2 + 3*X^4 + 4*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^5)-X) (4*X + 2*X^2 + 3*X^4 + 4*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9) 1 (1 + 2*X + 3*X^2 + 2*X^3 + 3*X^4) (- 1 - 2*X - 4*X^2 - 4*X^3 - 5*X^4 - 5*X^5 - 3*X^6 - 4*X^7 - 2*X^8 - X^9) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^5))^5=mk (2 + 3*X^3 + 2*X^4 + 2*X^5 + 4*X^6 + 3*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + X^8 + 4*X^9 + 3*X^10 + X^15) (- 2 - 4*X - 4*X^2 - 5*X^3 - 8*X^4 - 6*X^5 - 7*X^6 - 6*X^7 - 3*X^8 - 8*X^9 - 5*X^10 - 4*X^11 - 4*X^12 - 4*X^13 - 3*X^14 - 2*X^15 - X^16 - X^18 - X^19 - X^20); unfold P; ring
lemma frob2 : (mk (X:R))^(5^2)=mk (2 + 3*X^3 + 2*X^4 + 2*X^5 + 4*X^6 + 3*X^8 + 2*X^9) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(5^2)-X) := by
  apply coprime_of_mk_inverse P _ (4 + 3*X + 2*X^2 + X^3 + X^5 + 3*X^6 + 4*X^7)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 3*X^3 + 2*X^4 + 2*X^5 + 4*X^6 + 3*X^8 + 2*X^9)-X) (4 + 3*X + 2*X^2 + X^3 + X^5 + 3*X^6 + 4*X^7) 1 (3 + 4*X + 2*X^2 + 4*X^3 + X^4 + 3*X^5 + 3*X^6) (- 1 - 4*X - 3*X^2 - 4*X^3 - 3*X^4 - 2*X^5 - 2*X^6 + X^7 + 3*X^9 + 4*X^10 + 3*X^11 + 4*X^12 + 3*X^13 + 2*X^14 + 3*X^15 + X^16) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (2 + 3*X^3 + 2*X^4 + 2*X^5 + 4*X^6 + 3*X^8 + 2*X^9))^5=mk (2 + 4*X + 4*X^2 + 2*X^3 + 4*X^5 + X^6 + 3*X^7) := by
  apply mk_pow_of_identity P _ _ (4*X + 2*X^2 + X^3 + 3*X^4 + 2*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 2*X^9 + 4*X^10 + 4*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + 4*X^15 + 4*X^17 + 2*X^18 + X^19 + 3*X^20 + 2*X^21 + X^22 + 2*X^23 + 4*X^25 + X^26 + 2*X^28 + 3*X^29 + 4*X^30 + 2*X^35) (6 - 4*X - 4*X^2 + 46*X^3 + 26*X^4 + 26*X^5 + 201*X^6 + 184*X^7 + 297*X^8 + 752*X^9 + 744*X^10 + 1253*X^11 + 2298*X^12 + 2375*X^13 + 3743*X^14 + 5495*X^15 + 5947*X^16 + 8634*X^17 + 10843*X^18 + 11692*X^19 + 15633*X^20 + 17540*X^21 + 18631*X^22 + 22506*X^23 + 23004*X^24 + 23718*X^25 + 25983*X^26 + 24258*X^27 + 23874*X^28 + 23507*X^29 + 20252*X^30 + 18656*X^31 + 16311*X^32 + 12827*X^33 + 10918*X^34 + 8319*X^35 + 5897*X^36 + 4442*X^37 + 2882*X^38 + 1791*X^39 + 1135*X^40 + 578*X^41 + 280*X^42 + 144*X^43 + 48*X^44 + 6*X^45); unfold P; ring
lemma frob3 : (mk (X:R))^(5^3)=mk (2 + 4*X + 4*X^2 + 2*X^3 + 4*X^5 + X^6 + 3*X^7) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma frob4_aux : (mk (2 + 4*X + 4*X^2 + 2*X^3 + 4*X^5 + X^6 + 3*X^7))^5=mk (2 + 4*X^2 + 3*X^3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (4*X^2 + X^3 + 2*X^4 + 3*X^6 + 3*X^7 + X^9 + 3*X^10 + 4*X^12 + 2*X^13 + X^14 + 2*X^15 + 4*X^16 + 3*X^18 + 2*X^19 + 3*X^25) (6 + 64*X + 316*X^2 + 1053*X^3 + 2558*X^4 + 4872*X^5 + 7756*X^6 + 11049*X^7 + 15102*X^8 + 20348*X^9 + 26503*X^10 + 32381*X^11 + 37002*X^12 + 40602*X^13 + 43821*X^14 + 46608*X^15 + 47737*X^16 + 46539*X^17 + 43523*X^18 + 39729*X^19 + 36037*X^20 + 31540*X^21 + 26733*X^22 + 21278*X^23 + 16569*X^24 + 12750*X^25 + 9302*X^26 + 7066*X^27 + 4223*X^28 + 3171*X^29 + 1451*X^30 + 1245*X^31 + 450*X^32 + 378*X^33 + 81*X^34 + 48*X^35); unfold P; ring
lemma frob4 : (mk (X:R))^(5^4)=mk (2 + 4*X^2 + 3*X^3 + 4*X^5) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma frob5_aux : (mk (2 + 4*X^2 + 3*X^3 + 4*X^5))^5=mk (3 + 4*X) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^2 + 3*X^3 + X^4 + 3*X^5 + 2*X^6 + 4*X^8 + X^9 + 2*X^10 + 4*X^15) (5 - 2*X + 62*X^2 + 44*X^3 + 253*X^4 + 443*X^5 + 650*X^6 + 1661*X^7 + 1753*X^8 + 3283*X^9 + 4489*X^10 + 4539*X^11 + 7456*X^12 + 6492*X^13 + 7331*X^14 + 8620*X^15 + 5502*X^16 + 6980*X^17 + 4988*X^18 + 2911*X^19 + 3582*X^20 + 1152*X^21 + 1024*X^22 + 768*X^23 + 204*X^25); unfold P; ring
lemma frob5 : (mk (X:R))^(5^5)=mk (3 + 4*X) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(5^5)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + 4*X^2 + X^4 + X^5 + 4*X^6 + X^7 + 4*X^8 + X^9)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((3 + 4*X)-X) (1 + X + 4*X^2 + X^4 + X^5 + 4*X^6 + X^7 + 4*X^8 + X^9) 1 (3) (- 2 + 3*X^2 + 3*X^6 + 3*X^7 + 3*X^8 + 3*X^9) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob6_aux : (mk (3 + 4*X))^5=mk (3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ 0 (48 + 324*X + 864*X^2 + 1152*X^3 + 768*X^4 + 204*X^5); unfold P; ring
lemma frob6 : (mk (X:R))^(5^6)=mk (3 + 4*X^5) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma frob7_aux : (mk (3 + 4*X^5))^5=mk (1 + 2*X^3 + 3*X^4 + 3*X^5 + X^6 + 2*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + X + 2*X^2 + 3*X^3 + X^4 + 2*X^6 + 4*X^8 + X^9 + 2*X^10 + 4*X^15) (46 - 2*X - 2*X^2 - 6*X^3 - 4*X^4 + 320*X^5 - 5*X^6 - 3*X^7 - 5*X^8 - 5*X^9 + 861*X^10 - 5*X^11 - 2*X^12 - 4*X^13 - X^14 + 1148*X^15 - 2*X^16 - 4*X^18 - X^19 + 766*X^20 + 204*X^25); unfold P; ring
lemma frob7 : (mk (X:R))^(5^7)=mk (1 + 2*X^3 + 3*X^4 + 3*X^5 + X^6 + 2*X^8 + 3*X^9) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (1 + 2*X^3 + 3*X^4 + 3*X^5 + X^6 + 2*X^8 + 3*X^9))^5=mk (1 + X + X^2 + 3*X^3 + X^5 + 4*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (X + 3*X^2 + 4*X^3 + 2*X^4 + 3*X^5 + X^6 + 2*X^7 + X^8 + 3*X^9 + X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + X^15 + X^17 + 3*X^18 + 4*X^19 + 2*X^20 + 3*X^21 + 4*X^22 + 3*X^23 + X^25 + 4*X^26 + 3*X^28 + 2*X^29 + X^30 + 3*X^35) (- X - 3*X^2 - 3*X^3 - X^4 - 3*X^5 + 2*X^6 + 18*X^7 + 38*X^8 + 58*X^9 + 97*X^10 + 205*X^11 + 354*X^12 + 493*X^13 + 687*X^14 + 1084*X^15 + 1682*X^16 + 2268*X^17 + 2761*X^18 + 3522*X^19 + 4807*X^20 + 6099*X^21 + 6822*X^22 + 7334*X^23 + 8422*X^24 + 9920*X^25 + 10587*X^26 + 10028*X^27 + 9520*X^28 + 9909*X^29 + 10149*X^30 + 9043*X^31 + 7191*X^32 + 6082*X^33 + 5827*X^34 + 5117*X^35 + 3593*X^36 + 2298*X^37 + 1813*X^38 + 1607*X^39 + 1112*X^40 + 507*X^41 + 225*X^42 + 216*X^43 + 162*X^44 + 48*X^45); unfold P; ring
lemma frob8 : (mk (X:R))^(5^8)=mk (1 + X + X^2 + 3*X^3 + X^5 + 4*X^6 + 2*X^7) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma frob9_aux : (mk (1 + X + X^2 + 3*X^3 + X^5 + 4*X^6 + 2*X^7))^5=mk (1 + X^2 + 2*X^3 + X^5) := by
  apply mk_pow_of_identity P _ _ (X^2 + 4*X^3 + 3*X^4 + 2*X^6 + 2*X^7 + 4*X^9 + 2*X^10 + X^12 + 3*X^13 + 4*X^14 + 3*X^15 + X^16 + 2*X^18 + 3*X^19 + 2*X^25) (X + 2*X^2 + 5*X^3 + 17*X^4 + 39*X^5 + 78*X^6 + 139*X^7 + 232*X^8 + 392*X^9 + 589*X^10 + 849*X^11 + 1254*X^12 + 1640*X^13 + 2114*X^14 + 2817*X^15 + 3327*X^16 + 3898*X^17 + 4684*X^18 + 4987*X^19 + 5274*X^20 + 5813*X^21 + 5678*X^22 + 5333*X^23 + 5278*X^24 + 4662*X^25 + 3803*X^26 + 3418*X^27 + 2830*X^28 + 1847*X^29 + 1212*X^30 + 960*X^31 + 640*X^32 + 272*X^33 + 64*X^34 + 6*X^35); unfold P; ring
lemma frob9 : (mk (X:R))^(5^9)=mk (1 + X^2 + 2*X^3 + X^5) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (1 + X^2 + 2*X^3 + X^5))^5=mk (X) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 2*X^5 + 3*X^6 + X^8 + 4*X^9 + 3*X^10 + X^15) (- 3 - 5*X - 3*X^2 - 4*X^3 - 6*X^4 + X^5 + 3*X^6 + 10*X^7 + 29*X^8 + 22*X^9 + 44*X^10 + 58*X^11 + 50*X^12 + 73*X^13 + 59*X^14 + 54*X^15 + 57*X^16 + 32*X^17 + 31*X^18 + 17*X^19 + 8*X^20 + 8*X^21 + X^22 + 2*X^23); unfold P; ring
lemma frob10 : (mk (X:R))^(5^10)=mk (X) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_divisors P (by rw [P_degree]; decide)
  · rw [P_degree,←AdjoinRoot.mk_eq_zero,map_sub,map_pow,frob10,sub_self]
  · intro e he he2 hd
    rw [P_degree] at he2 hd
    interval_cases e
    · exact cop1
    · exact cop2
    · norm_num at hd
    · norm_num at hd
    · exact cop5
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
#print axioms P_irreducible
end Case10Q5K11
