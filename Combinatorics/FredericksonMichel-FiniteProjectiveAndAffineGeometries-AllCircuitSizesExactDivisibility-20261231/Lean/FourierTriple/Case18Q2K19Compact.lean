import Case18Q2K19
import LabelCert
import RowPoly
import PrimeLabels
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
namespace Case18Q2K19
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 18→R := ![(1),(X + X^2),(X^2 + X^4),(X^3 + X^4 + X^5 + X^6),(X^4 + X^8),(X^5 + X^6 + X^9 + X^10),(X^6 + X^8 + X^10 + X^12),(X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14),(X^8 + X^16),(1 + X^3 + X^9 + X^10 + X^17),(1 + X^2 + X^3 + X^5 + X^10 + X^12),(X + X^2 + X^3 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13 + X^14),(X^2 + X^5 + X^6 + X^9 + X^12 + X^16),(1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17),(1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16),(1 + X + X^2 + X^13 + X^14 + X^16 + X^17),(X^14 + X^16 + X^17),(X + X^4 + X^15 + X^16 + X^17)]
def bmat : Fin 18→Fin 18→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,1,1,0,0,1,1,0,0,0,0,0,0,0],![0,0,0,0,0,0,1,0,1,0,1,0,1,0,0,0,0,0],![0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,0,0,0],![0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0],![1,0,0,1,0,0,0,0,0,1,1,0,0,0,0,0,0,1],![1,0,1,1,0,1,0,0,0,0,1,0,1,0,0,0,0,0],![0,1,1,1,0,1,1,1,0,0,0,1,1,1,1,0,0,0],![0,0,1,0,0,1,1,0,0,1,0,0,1,0,0,0,1,0],![1,0,0,0,1,0,1,0,1,0,1,1,0,1,1,0,0,1],![1,0,1,1,1,1,1,1,1,1,1,1,0,1,1,0,1,0],![1,1,1,0,0,0,0,0,0,0,0,0,0,1,1,0,1,1],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,1,1],![0,1,0,0,1,0,0,0,0,0,0,0,0,0,0,1,1,1]]
def Lmat : Fin 18→Fin 18→ZMod 2 := ![![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0],![0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,0],![0,0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,1],![0,1,1,1,1,0,1,1,1,0,1,1,1,0,1,1,1,0],![0,1,1,0,1,0,1,1,0,1,0,0,1,0,1,1,0,1],![0,0,0,1,0,0,1,1,0,1,1,0,0,0,1,1,0,1],![0,1,1,1,1,0,0,0,1,0,0,1,0,0,0,0,1,1],![0,0,0,1,0,1,0,0,0,0,1,1,1,0,0,0,0,0],![0,0,0,0,0,1,1,0,0,0,0,0,1,0,1,1,1,0],![0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,1,0,1],![0,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,1,1],![0,0,0,1,0,1,0,1,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,0,1,1,0,0,1,1,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,1,1,1,1,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0]]
lemma bpoly_row (i:Fin 18) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 18),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 18 18 bpoly Lmat bdegree bleft
lemma zsum : mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=-(∑ i:Fin 18,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17):R)+(∑ i:Fin 18,bpoly i)=(2:R)*(3 + 2*X + 4*X^2 + 3*X^3 + 3*X^4 + 3*X^5 + 4*X^6 + 2*X^7 + 3*X^8 + 3*X^9 + 4*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + X^15 + 3*X^16 + 3*X^17) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17):R).natDegree=17 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16):R).natDegree=16 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16):R)-1).natDegree=16 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (X + X^2))^2=mk (X^2 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X^3); unfold P; ring
lemma g_mul1 : mk (X^2 + X^4)*mk (X + X^2)=mk (X^3 + X^4 + X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow1_even : (mk (X + X^2))^2=mk (X^2 + X^4) := by change (mk (X + X^2))^(1*2)=mk (X^2 + X^4); rw [pow_mul,pow_one,g_sq1]
lemma g_pow1 : (mk (X + X^2))^3=mk (X^3 + X^4 + X^5 + X^6) := by change (mk (X + X^2))^(2+1)=mk (X^3 + X^4 + X^5 + X^6); rw [pow_succ,g_pow1_even,g_mul1]
lemma g_sq2 : (mk (X^3 + X^4 + X^5 + X^6))^2=mk (X^6 + X^8 + X^10 + X^12) := by
  apply mk_pow_of_identity P _ _ 0 (X^7 + X^8 + 2*X^9 + X^10 + X^11); unfold P; ring
lemma g_pow2 : (mk (X + X^2))^6=mk (X^6 + X^8 + X^10 + X^12) := by change (mk (X + X^2))^(3*2)=mk (X^6 + X^8 + X^10 + X^12); rw [pow_mul,g_pow1,g_sq2]
lemma g_sq3 : (mk (X^6 + X^8 + X^10 + X^12))^2=mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6) (- X^2 - X^5 - X^6 - X^9 + X^14 + X^16 + 2*X^18 + X^20 + X^22); unfold P; ring
lemma g_mul3 : mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16)*mk (X + X^2)=mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^7); unfold P; ring
lemma g_pow3_even : (mk (X + X^2))^12=mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16) := by change (mk (X + X^2))^(6*2)=mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (X + X^2))^13=mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17) := by change (mk (X + X^2))^(12+1)=mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17))^2=mk (1 + X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^8 + X^10 + X^16) (- X - X^2 - X^5 + X^6 - X^7 + X^8 + X^10 + X^12 + 3*X^14 + X^15 + X^16 + 3*X^17 + 2*X^18 + X^19 + X^20 + 3*X^21 + X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^27 + X^28 + X^30 + X^31); unfold P; ring
lemma g_pow4 : (mk (X + X^2))^26=mk (1 + X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^13) := by change (mk (X + X^2))^(13*2)=mk (1 + X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^13); rw [pow_mul,g_pow3,g_sq4]
lemma g_sq5 : (mk (1 + X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^13))^2=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^14) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8) (X + X^2 + X^3 + X^7 + X^10 + X^11 + 4*X^12 + 3*X^13 + 2*X^14 + 2*X^15 + X^16 + 2*X^17 + 2*X^18 + X^19 + X^20 + X^21 + X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma g_mul5 : mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^14)*mk (X + X^2)=mk (X + X^2 + X^6 + X^13 + X^15 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^7 + X^8 + X^9 + X^10 + X^11 + X^12); unfold P; ring
lemma g_pow5_even : (mk (X + X^2))^52=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^14) := by change (mk (X + X^2))^(26*2)=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^14); rw [pow_mul,g_pow4,g_sq5]
lemma g_pow5 : (mk (X + X^2))^53=mk (X + X^2 + X^6 + X^13 + X^15 + X^16) := by change (mk (X + X^2))^(52+1)=mk (X + X^2 + X^6 + X^13 + X^15 + X^16); rw [pow_succ,g_pow5_even,g_mul5]
lemma g_sq6 : (mk (X + X^2 + X^6 + X^13 + X^15 + X^16))^2=mk (X^2 + X^4 + X^8 + X^11 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^8 + X^12 + X^14) (X^3 + X^7 - X^11 + X^16 + X^17 + X^18 + X^19 + X^21 + X^22 + X^28 + X^29 + X^31); unfold P; ring
lemma g_mul6 : mk (X^2 + X^4 + X^8 + X^11 + X^14 + X^15 + X^17)*mk (X + X^2)=mk (1 + X + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1 + X) (- 1 - X + X^16); unfold P; ring
lemma g_pow6_even : (mk (X + X^2))^106=mk (X^2 + X^4 + X^8 + X^11 + X^14 + X^15 + X^17) := by change (mk (X + X^2))^(53*2)=mk (X^2 + X^4 + X^8 + X^11 + X^14 + X^15 + X^17); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (X + X^2))^107=mk (1 + X + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17) := by change (mk (X + X^2))^(106+1)=mk (1 + X + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_sq7 : (mk (1 + X + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^2=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^6 + X^8 + X^12 + X^16) (- X^3 - X^4 + X^6 + X^7 - X^8 + 2*X^10 + X^11 + X^12 + 2*X^13 + 2*X^14 + 2*X^15 + X^16 + 2*X^17 + 3*X^18 + X^19 + X^20 + 2*X^21 + 3*X^22 + 2*X^23 + X^24 + 2*X^25 + X^26 + 2*X^27 + X^28 + X^29 + X^30 + X^32); unfold P; ring
lemma g_mul7 : mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16)*mk (X + X^2)=mk (1 + X^2 + X^4 + X^8 + X^9 + X^13 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^17); unfold P; ring
lemma g_pow7_even : (mk (X + X^2))^214=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16) := by change (mk (X + X^2))^(107*2)=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16); rw [pow_mul,g_pow6,g_sq7]
lemma g_pow7 : (mk (X + X^2))^215=mk (1 + X^2 + X^4 + X^8 + X^9 + X^13 + X^16) := by change (mk (X + X^2))^(214+1)=mk (1 + X^2 + X^4 + X^8 + X^9 + X^13 + X^16); rw [pow_succ,g_pow7_even,g_mul7]
lemma g_sq8 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^13 + X^16))^2=mk (X^3 + X^4 + X^11 + X^14 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^8 + X^14) (X^2 - X^3 + X^4 + X^6 + X^8 + X^9 + X^10 + X^12 + 2*X^13 - X^14 + X^15 + X^16 + X^17 + X^18 + X^20 + X^21 + X^22 + X^24 + X^25 + X^29); unfold P; ring
lemma g_mul8 : mk (X^3 + X^4 + X^11 + X^14 + X^16 + X^17)*mk (X + X^2)=mk (X + X^6 + X^12 + X^13 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X + X^5 + X^18); unfold P; ring
lemma g_pow8_even : (mk (X + X^2))^430=mk (X^3 + X^4 + X^11 + X^14 + X^16 + X^17) := by change (mk (X + X^2))^(215*2)=mk (X^3 + X^4 + X^11 + X^14 + X^16 + X^17); rw [pow_mul,g_pow7,g_sq8]
lemma g_pow8 : (mk (X + X^2))^431=mk (X + X^6 + X^12 + X^13 + X^15 + X^16 + X^17) := by change (mk (X + X^2))^(430+1)=mk (X + X^6 + X^12 + X^13 + X^15 + X^16 + X^17); rw [pow_succ,g_pow8_even,g_mul8]
lemma g_sq9 : (mk (X + X^6 + X^12 + X^13 + X^15 + X^16 + X^17))^2=mk (X + X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^6 + X^8 + X^12 + X^14 + X^16) (- X - X^4 - X^6 + X^7 - X^8 - X^9 - X^11 + X^13 - X^15 + 2*X^18 + X^21 + X^22 + X^23 + X^25 + X^27 + 2*X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma g_pow9 : (mk (X + X^2))^862=mk (X + X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16 + X^17) := by change (mk (X + X^2))^(431*2)=mk (X + X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16 + X^17); rw [pow_mul,g_pow8,g_sq9]
lemma g_sq10 : (mk (X + X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16 + X^17))^2=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^13 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^10 + X^12 + X^14 + X^16) (- 1 - X - X^4 + X^5 + X^6 + X^8 + X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + 2*X^15 + 2*X^16 + 3*X^17 + 3*X^18 + 2*X^19 + 3*X^20 + 2*X^21 + 2*X^22 + 3*X^23 + 2*X^24 + 3*X^25 + 2*X^26 + X^27 + X^28 + X^29 + X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma g_pow10 : (mk (X + X^2))^1724=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^13 + X^14 + X^15 + X^17) := by change (mk (X + X^2))^(862*2)=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^13 + X^14 + X^15 + X^17); rw [pow_mul,g_pow9,g_sq10]
lemma g_sq11 : (mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^13 + X^14 + X^15 + X^17))^2=mk (1 + X + X^5 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^8 + X^10 + X^12 + X^16) (X^2 + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + X^12 + X^13 + 3*X^14 + 3*X^15 + 3*X^16 + 5*X^17 + 4*X^18 + X^19 + 2*X^20 + 3*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^27 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma g_mul11 : mk (1 + X + X^5 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)*mk (X + X^2)=mk (X + X^3 + X^6 + X^8 + X^11 + X^17) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^7 + X^12 + X^13 + X^14 + X^15 + X^16); unfold P; ring
lemma g_pow11_even : (mk (X + X^2))^3448=mk (1 + X + X^5 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15) := by change (mk (X + X^2))^(1724*2)=mk (1 + X + X^5 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15); rw [pow_mul,g_pow10,g_sq11]
lemma g_pow11 : (mk (X + X^2))^3449=mk (X + X^3 + X^6 + X^8 + X^11 + X^17) := by change (mk (X + X^2))^(3448+1)=mk (X + X^3 + X^6 + X^8 + X^11 + X^17); rw [pow_succ,g_pow11_even,g_mul11]
lemma g_sq12 : (mk (X + X^3 + X^6 + X^8 + X^11 + X^17))^2=mk (X + X^2 + X^6 + X^7 + X^12) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^16) (- X + 2*X^9 + X^11 + X^12 + 2*X^14 + X^17 + X^18 + X^20 + X^23 + X^25 + X^28); unfold P; ring
lemma g_pow12 : (mk (X + X^2))^6898=mk (X + X^2 + X^6 + X^7 + X^12) := by change (mk (X + X^2))^(3449*2)=mk (X + X^2 + X^6 + X^7 + X^12); rw [pow_mul,g_pow11,g_sq12]
lemma g_sq13 : (mk (X + X^2 + X^6 + X^7 + X^12))^2=mk (X^2 + X^4 + X^6 + X^9 + X^12 + X^14) := by
  apply mk_pow_of_identity P _ _ (X^6) (X^3 - X^6 + X^7 + 2*X^8 + 2*X^13 + X^14 + X^18 + X^19); unfold P; ring
lemma g_mul13 : mk (X^2 + X^4 + X^6 + X^9 + X^12 + X^14)*mk (X + X^2)=mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow13_even : (mk (X + X^2))^13796=mk (X^2 + X^4 + X^6 + X^9 + X^12 + X^14) := by change (mk (X + X^2))^(6898*2)=mk (X^2 + X^4 + X^6 + X^9 + X^12 + X^14); rw [pow_mul,g_pow12,g_sq13]
lemma g_pow13 : (mk (X + X^2))^13797=mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) := by change (mk (X + X^2))^(13796+1)=mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16); rw [pow_succ,g_pow13_even,g_mul13]
lemma g_final : (mk (X + X^2))^13797=mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) := g_pow13
lemma z_sq1 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^5 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^6 + X^8 + X^12 + X^16) (- 1 - X - X^2 - X^3 + X^9 + X^10 + 2*X^12 + 2*X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + 2*X^27 + X^28 + X^29 + X^30 + X^32); unfold P; ring
lemma z_mul1 : mk (1 + X + X^2 + X^3 + X^5 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^9 + X^11 + X^13) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^7 + X^10 + X^12 + X^14 + X^15) (- 1 - X + X^7 + X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + 2*X^14 + 2*X^15 + 2*X^16 + 3*X^17 + 3*X^18 + X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + X^25 + 2*X^26 + X^27 + X^28 + X^29 + X^31); unfold P; ring
lemma z_pow1_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^5 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(1*2)=mk (1 + X + X^2 + X^3 + X^5 + X^8 + X^9 + X^11 + X^14 + X^15 + X^16); rw [pow_mul,pow_one,z_sq1]
lemma z_pow1 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^3=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^9 + X^11 + X^13) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(2+1)=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^9 + X^11 + X^13); rw [pow_succ,z_pow1_even,z_mul1]
lemma z_sq2 : (mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^9 + X^11 + X^13))^2=mk (X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^8) (X - X^3 + 2*X^5 + 2*X^6 + X^8 + 3*X^9 + 2*X^10 + X^11 + 2*X^12 + 3*X^13 + 3*X^14 + 2*X^15 + X^16 + 3*X^17 + X^18 + 2*X^19 + X^20 + X^21 + X^22 + X^24); unfold P; ring
lemma z_pow2 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^6=mk (X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(3*2)=mk (X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16); rw [pow_mul,z_pow1,z_sq2]
lemma z_sq3 : (mk (X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16))^2=mk (X^2 + X^5 + X^7 + X^8 + X^9 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^14) (- X^2 + X^6 + X^10 + X^11 + X^12 + 2*X^13 + 3*X^14 + 2*X^15 + X^16 + 2*X^18 + 2*X^19 + X^20 + X^21 + X^22 + 2*X^23 + X^26 + X^27 + X^28); unfold P; ring
lemma z_mul3 : mk (X^2 + X^5 + X^7 + X^8 + X^9 + X^17)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^6 + X^7 + X^9 + X^11 + X^12 + X^14 + X^16) (- 1 - X - X^3 - X^4 - X^6 - X^7 + X^8 + X^11 + X^14 + X^15 + X^17 + X^18 + X^19 + 2*X^20 + X^21 + X^22 + X^23 + X^24 + X^26); unfold P; ring
lemma z_pow3_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^12=mk (X^2 + X^5 + X^7 + X^8 + X^9 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(6*2)=mk (X^2 + X^5 + X^7 + X^8 + X^9 + X^17); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^13=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(12+1)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^17); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^17))^2=mk (1 + X + X^5 + X^7 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^6 + X^8 + X^12 + X^14 + X^16) (X^3 + X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + 3*X^10 + 3*X^11 + 3*X^12 + 4*X^13 + 3*X^14 + 3*X^15 + 5*X^16 + 5*X^17 + 5*X^18 + 3*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 4*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + 3*X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma z_pow4 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^26=mk (1 + X + X^5 + X^7 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(13*2)=mk (1 + X + X^5 + X^7 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17); rw [pow_mul,z_pow3,z_sq4]
lemma z_sq5 : (mk (1 + X + X^5 + X^7 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17))^2=mk (X + X^3 + X^5 + X^7 + X^10 + X^12 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^4 + X^12 + X^14 + X^16) (- X^3 - X^4 + X^6 + X^8 + X^9 + 2*X^10 + 2*X^11 + X^12 + X^14 + X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + 2*X^25 + 3*X^26 + 2*X^27 + X^28 + X^31 + X^32 + X^33); unfold P; ring
lemma z_mul5 : mk (X + X^3 + X^5 + X^7 + X^10 + X^12 + X^15 + X^16 + X^17)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^5 + X^11 + X^13 + X^15 + X^16) (- 1 - X^2 - X^5 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + 3*X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + 2*X^27 + X^28 + X^29 + X^30 + X^32); unfold P; ring
lemma z_pow5_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^52=mk (X + X^3 + X^5 + X^7 + X^10 + X^12 + X^15 + X^16 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(26*2)=mk (X + X^3 + X^5 + X^7 + X^10 + X^12 + X^15 + X^16 + X^17); rw [pow_mul,z_pow4,z_sq5]
lemma z_pow5 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^53=mk (1 + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(52+1)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14); rw [pow_succ,z_pow5_even,z_mul5]
lemma z_sq6 : (mk (1 + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14))^2=mk (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^11 + X^12 + X^13 + X^16) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8 + X^10) (X^4 + X^6 + 2*X^8 + 3*X^10 + X^11 + 3*X^12 + 2*X^13 + 4*X^14 + 3*X^15 + 4*X^16 + 3*X^17 + 4*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27); unfold P; ring
lemma z_mul6 : mk (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^11 + X^12 + X^13 + X^16)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^7 + X^9 + X^10 + X^12 + X^13 + X^15) (- 1 - X + X^8 + X^9 + X^11 + X^12 + X^13 + 2*X^14 + 2*X^15 + X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + X^25 + 2*X^26 + X^28 + X^29); unfold P; ring
lemma z_pow6_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^106=mk (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^11 + X^12 + X^13 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(53*2)=mk (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^11 + X^12 + X^13 + X^16); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^107=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^15 + X^16 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(106+1)=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^15 + X^16 + X^17); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_sq7 : (mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^15 + X^16 + X^17))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^13 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^6 + X^10 + X^12 + X^14 + X^16) (X^2 - X^4 + X^5 + X^6 + 2*X^7 + 3*X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 3*X^13 + 4*X^14 + 3*X^15 + 5*X^16 + 5*X^17 + 4*X^18 + 3*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 5*X^23 + 3*X^24 + 3*X^25 + 3*X^26 + 2*X^27 + 2*X^28 + 2*X^29 + X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma z_mul7 : mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^13 + X^15 + X^17)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X^5 + X^8 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^5 + X^8 + X^11 + X^12 + X^16) (- 1 + X^4 + X^6 + X^7 + 2*X^9 + 2*X^10 + X^11 + X^12 + 2*X^13 + X^14 + 2*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + X^25 + X^26 + X^27 + X^28 + X^30 + X^32); unfold P; ring
lemma z_pow7_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^214=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^13 + X^15 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(107*2)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^13 + X^15 + X^17); rw [pow_mul,z_pow6,z_sq7]
lemma z_pow7 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^215=mk (1 + X^5 + X^8 + X^12 + X^13 + X^14) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(214+1)=mk (1 + X^5 + X^8 + X^12 + X^13 + X^14); rw [pow_succ,z_pow7_even,z_mul7]
lemma z_sq8 : (mk (1 + X^5 + X^8 + X^12 + X^13 + X^14))^2=mk (1 + X^6 + X^8 + X^9 + X^11 + X^13 + X^16) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^8 + X^10) (X^5 - X^6 - X^9 - X^11 + X^12 + X^13 + X^14 + X^17 + X^18 + X^19 + X^20 + X^21 + X^22 + X^25 + X^26 + X^27); unfold P; ring
lemma z_mul8 : mk (1 + X^6 + X^8 + X^9 + X^11 + X^13 + X^16)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^4 + X^5 + X^7 + X^10 + X^11 + X^12 + X^13 + X^15) (- X^4 - X^5 - X^7 + X^9 + X^12 + X^15 + X^16 + X^17 + 2*X^18 + 2*X^19 + X^20 + 2*X^21 + X^22 + 2*X^23 + X^24 + X^25 + 2*X^26 + X^28); unfold P; ring
lemma z_pow8_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^430=mk (1 + X^6 + X^8 + X^9 + X^11 + X^13 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(215*2)=mk (1 + X^6 + X^8 + X^9 + X^11 + X^13 + X^16); rw [pow_mul,z_pow7,z_sq8]
lemma z_pow8 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^431=mk (X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(430+1)=mk (X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^17); rw [pow_succ,z_pow8_even,z_mul8]
lemma z_sq9 : (mk (X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^17))^2=mk (X + X^6 + X^7 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^8 + X^10 + X^12 + X^16) (- X - X^4 + X^9 + X^10 + X^14 + 3*X^17 + 3*X^18 + X^19 + 3*X^20 + 3*X^21 + X^22 + X^23 + 2*X^24 + X^25 + X^26 + X^27 + 2*X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma z_pow9 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^862=mk (X + X^6 + X^7 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(431*2)=mk (X + X^6 + X^7 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16); rw [pow_mul,z_pow8,z_sq9]
lemma z_sq10 : (mk (X + X^6 + X^7 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2=mk (X^4 + X^5 + X^7 + X^8 + X^10 + X^11 + X^13 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^8 + X^10 + X^12 + X^14) (- X^4 - X^5 - X^10 + X^12 + X^14 + 2*X^16 + 2*X^17 + X^18 + X^19 + 2*X^20 + 3*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + 2*X^27 + X^28 + 2*X^29 + X^30 + X^31); unfold P; ring
lemma z_pow10 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^1724=mk (X^4 + X^5 + X^7 + X^8 + X^10 + X^11 + X^13 + X^15 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(862*2)=mk (X^4 + X^5 + X^7 + X^8 + X^10 + X^11 + X^13 + X^15 + X^17); rw [pow_mul,z_pow9,z_sq10]
lemma z_sq11 : (mk (X^4 + X^5 + X^7 + X^8 + X^10 + X^11 + X^13 + X^15 + X^17))^2=mk (X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^8 + X^12 + X^16) (- X - X^2 - X^4 - X^5 - X^7 + X^9 + X^12 + X^13 + X^14 + 2*X^15 + X^16 + 2*X^17 + 3*X^18 + X^19 + 2*X^20 + 3*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27 + 2*X^28 + X^30 + X^32); unfold P; ring
lemma z_mul11 : mk (X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^14) (- 1 - X^2 - X^5 - X^6 + X^8 + X^11 + X^12 + X^13 + 2*X^14 + X^15 + X^16 + 3*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + X^25 + X^26 + 2*X^27 + X^28 + X^29); unfold P; ring
lemma z_pow11_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^3448=mk (X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(1724*2)=mk (X + X^2 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15); rw [pow_mul,z_pow10,z_sq11]
lemma z_pow11 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^3449=mk (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(3448+1)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16); rw [pow_succ,z_pow11_even,z_mul11]
lemma z_sq12 : (mk (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16))^2=mk (X^2 + X^3 + X^5 + X^7 + X^11 + X^12 + X^13 + X^14 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^8 + X^10 + X^14) (- X^3 + X^4 + 2*X^6 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + X^12 + 2*X^13 + 2*X^14 + 4*X^15 + 4*X^16 + X^17 + 3*X^18 + 3*X^19 + 3*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + 2*X^27 + X^29 + X^30); unfold P; ring
lemma z_pow12 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^6898=mk (X^2 + X^3 + X^5 + X^7 + X^11 + X^12 + X^13 + X^14 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(3449*2)=mk (X^2 + X^3 + X^5 + X^7 + X^11 + X^12 + X^13 + X^14 + X^17); rw [pow_mul,z_pow11,z_sq12]
lemma z_sq13 : (mk (X^2 + X^3 + X^5 + X^7 + X^11 + X^12 + X^13 + X^14 + X^17))^2=mk (X + X^4 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^16) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^6 + X^8 + X^10 + X^16) (- X - X^4 + X^5 + X^10 - X^11 + X^12 + 2*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + X^27 + X^28 + X^29 + X^30 + X^31); unfold P; ring
lemma z_mul13 : mk (X + X^4 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^16)*mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^15) (- X - X^2 - X^5 - X^8 + X^10 + X^11 - X^12 + X^13 + 2*X^14 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + X^25 + 2*X^26 + X^28 + X^29 + X^31); unfold P; ring
lemma z_pow13_even : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^13796=mk (X + X^4 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^16) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(6898*2)=mk (X + X^4 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^16); rw [pow_mul,z_pow12,z_sq13]
lemma z_pow13 : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^13797=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^(13796+1)=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17); rw [pow_succ,z_pow13_even,z_mul13]
lemma z_final : (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^13797=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := z_pow13
lemma rm_sq1 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^8 + X^10 + X^12 + X^14) (- X^2 - X^4 - X^5 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 3*X^14 + 2*X^15 + 3*X^16 + 3*X^17 + 5*X^18 + 5*X^19 + 4*X^20 + 5*X^21 + 3*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 2*X^27 + X^28 + 2*X^29 + X^30 + X^31); unfold P; ring
lemma rm_pow1 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(1*2)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17))^2=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^8 + X^12 + X^14 + X^16) (- X - X^4 + X^6 + X^8 + 2*X^9 + X^10 + X^11 + X^12 + 2*X^13 + X^15 + 2*X^17 + 3*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + X^26 + X^27 + 2*X^28 + X^29 + X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma rm_pow2 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^4=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(2*2)=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_sq3 : (mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17))^2=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^12 + X^14 + X^16) (- X - X^4 - X^7 + X^8 + 2*X^11 + X^14 + X^17 + 2*X^18 + X^20 + 2*X^21 + X^22 + X^23 + X^24 + X^25 + 2*X^26 + 2*X^27 + X^28 + X^31 + X^32 + X^33); unfold P; ring
lemma rm_mul3 : mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17)*mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^15) (- X + X^11 + X^12 + X^14 + X^15 + X^16 + X^17 + 2*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + X^24 + X^25 + X^26 + X^27 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma rm_pow3_even : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^8=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(4*2)=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_pow3 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^9=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(8+1)=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17); rw [pow_succ,rm_pow3_even,rm_mul3]
lemma rm_sq4 : (mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17))^2=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^8 + X^10 + X^12 + X^14 + X^16) (- X - X^4 + X^6 - X^7 - X^8 + X^9 - X^11 + 2*X^16 + 2*X^18 + X^19 + X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + 2*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma rm_pow4 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^18=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(9*2)=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17); rw [pow_mul,rm_pow3,rm_sq4]
lemma rm_final : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^18=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := rm_pow4
lemma rk_sq1 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^8 + X^10 + X^12 + X^14) (- X^2 - X^4 - X^5 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 3*X^14 + 2*X^15 + 3*X^16 + 3*X^17 + 5*X^18 + 5*X^19 + 4*X^20 + 5*X^21 + 3*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 2*X^27 + X^28 + 2*X^29 + X^30 + X^31); unfold P; ring
lemma rk_pow1 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(1*2)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^11 + X^13 + X^15 + X^16 + X^17))^2=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^8 + X^12 + X^14 + X^16) (- X - X^4 + X^6 + X^8 + 2*X^9 + X^10 + X^11 + X^12 + 2*X^13 + X^15 + 2*X^17 + 3*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + X^26 + X^27 + 2*X^28 + X^29 + X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma rk_pow2 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^4=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(2*2)=mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_sq3 : (mk (X + X^4 + X^7 + X^10 + X^11 + X^15 + X^16 + X^17))^2=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^12 + X^14 + X^16) (- X - X^4 - X^7 + X^8 + 2*X^11 + X^14 + X^17 + 2*X^18 + X^20 + 2*X^21 + X^22 + X^23 + X^24 + X^25 + 2*X^26 + 2*X^27 + X^28 + X^31 + X^32 + X^33); unfold P; ring
lemma rk_mul3 : mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17)*mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^15) (- X + X^11 + X^12 + X^14 + X^15 + X^16 + X^17 + 2*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + X^24 + X^25 + X^26 + X^27 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma rk_pow3_even : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^8=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(4*2)=mk (X + X^5 + X^7 + X^8 + X^12 + X^15 + X^16 + X^17); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^9=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(8+1)=mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_sq4 : (mk (X + X^5 + X^8 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17))^2=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^8 + X^10 + X^12 + X^14 + X^16) (- X - X^4 + X^6 - X^7 - X^8 + X^9 - X^11 + 2*X^16 + 2*X^18 + X^19 + X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + 2*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma rk_mul4 : mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17)*mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15) (- 1 - X^3 + X^5 + X^8 + X^11 + X^12 + X^13 + X^14 + 2*X^15 + 3*X^16 + 3*X^17 + 3*X^18 + 3*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + 2*X^27 + 2*X^28 + X^29 + X^30 + X^31); unfold P; ring
lemma rk_pow4_even : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^18=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(9*2)=mk (X + X^2 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17); rw [pow_mul,rk_pow3,rk_sq4]
lemma rk_pow4 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^19=mk (1) := by change (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(18+1)=mk (1); rw [pow_succ,rk_pow4_even,rk_mul4]
lemma rk_final : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^19=mk (1) := rk_pow4
lemma gp0 : (mk (X + X^2))^0=mk 1 := by simp
lemma gp1 : (mk (X + X^2))^1=mk (X + X^2) := by simp
lemma gpstep2 : mk (X + X^2)*mk (X + X^2)=mk (X^2 + X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3); unfold P; ring
lemma gp2 : (mk (X + X^2))^2=mk (X^2 + X^4) := by change (mk (X + X^2))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (X^2 + X^4)*mk (X + X^2)=mk (X^3 + X^4 + X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp3 : (mk (X + X^2))^3=mk (X^3 + X^4 + X^5 + X^6) := by change (mk (X + X^2))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (X^3 + X^4 + X^5 + X^6)*mk (X + X^2)=mk (X^4 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^5 + X^6 + X^7); unfold P; ring
lemma gp4 : (mk (X + X^2))^4=mk (X^4 + X^8) := by change (mk (X + X^2))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (X^4 + X^8)*mk (X + X^2)=mk (X^5 + X^6 + X^9 + X^10) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp5 : (mk (X + X^2))^5=mk (X^5 + X^6 + X^9 + X^10) := by change (mk (X + X^2))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (X^5 + X^6 + X^9 + X^10)*mk (X + X^2)=mk (X^6 + X^8 + X^10 + X^12) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^7 + X^11); unfold P; ring
lemma gp6 : (mk (X + X^2))^6=mk (X^6 + X^8 + X^10 + X^12) := by change (mk (X + X^2))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (X^6 + X^8 + X^10 + X^12)*mk (X + X^2)=mk (X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp7 : (mk (X + X^2))^7=mk (X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by change (mk (X + X^2))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14)*mk (X + X^2)=mk (X^8 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma gp8 : (mk (X + X^2))^8=mk (X^8 + X^16) := by change (mk (X + X^2))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (X^8 + X^16)*mk (X + X^2)=mk (1 + X^3 + X^9 + X^10 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3); unfold P; ring
lemma gp9 : (mk (X + X^2))^9=mk (1 + X^3 + X^9 + X^10 + X^17) := by change (mk (X + X^2))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (1 + X^3 + X^9 + X^10 + X^17)*mk (X + X^2)=mk (1 + X^2 + X^3 + X^5 + X^10 + X^12) := by
  apply mk_mul_of_identity P _ _ _ (1 + X) (- 1 - X^3 + X^11); unfold P; ring
lemma gp10 : (mk (X + X^2))^10=mk (1 + X^2 + X^3 + X^5 + X^10 + X^12) := by change (mk (X + X^2))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (1 + X^2 + X^3 + X^5 + X^10 + X^12)*mk (X + X^2)=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^4); unfold P; ring
lemma gp11 : (mk (X + X^2))^11=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13 + X^14) := by change (mk (X + X^2))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13 + X^14)*mk (X + X^2)=mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3 + X^4 + X^7 + X^8 + X^13 + X^14 + X^15); unfold P; ring
lemma gp12 : (mk (X + X^2))^12=mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16) := by change (mk (X + X^2))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16)*mk (X + X^2)=mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^7); unfold P; ring
lemma gp13 : (mk (X + X^2))^13=mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17) := by change (mk (X + X^2))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17)*mk (X + X^2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1 + X) (- 1 - X^3 - X^4 + X^12 + X^15); unfold P; ring
lemma gp14 : (mk (X + X^2))^14=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16) := by change (mk (X + X^2))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16)*mk (X + X^2)=mk (1 + X + X^2 + X^13 + X^14 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^15); unfold P; ring
lemma gp15 : (mk (X + X^2))^15=mk (1 + X + X^2 + X^13 + X^14 + X^16 + X^17) := by change (mk (X + X^2))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
lemma gpstep16 : mk (1 + X + X^2 + X^13 + X^14 + X^16 + X^17)*mk (X + X^2)=mk (X^14 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^2 + X^3 + X^15 + X^18); unfold P; ring
lemma gp16 : (mk (X + X^2))^16=mk (X^14 + X^16 + X^17) := by change (mk (X + X^2))^(15+1)=_; rw [pow_succ,gp15,gpstep16]
lemma gpstep17 : mk (X^14 + X^16 + X^17)*mk (X + X^2)=mk (X + X^4 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X - X^4 + X^18); unfold P; ring
lemma gp17 : (mk (X + X^2))^17=mk (X + X^4 + X^15 + X^16 + X^17) := by change (mk (X + X^2))^(16+1)=_; rw [pow_succ,gp16,gpstep17]
def labels : Fin 19→Fin 19 := ![18,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]
lemma rpow1 : (mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^19=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 18) : (mk (bpoly i))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 13797,pow_mul,g_final]
  · change (mk (X + X^2))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 13797,pow_mul,g_final]
  · change (mk (X^2 + X^4))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 13797,pow_mul,g_final]
  · change (mk (X^3 + X^4 + X^5 + X^6))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 13797,pow_mul,g_final]
  · change (mk (X^4 + X^8))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 13797,pow_mul,g_final]
  · change (mk (X^5 + X^6 + X^9 + X^10))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 13797,pow_mul,g_final]
  · change (mk (X^6 + X^8 + X^10 + X^12))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 13797,pow_mul,g_final]
  · change (mk (X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 13797,pow_mul,g_final]
  · change (mk (X^8 + X^16))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 13797,pow_mul,g_final]
  · change (mk (1 + X^3 + X^9 + X^10 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 13797,pow_mul,g_final]
  · change (mk (1 + X^2 + X^3 + X^5 + X^10 + X^12))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^10
    rw [←gp10,←pow_mul,Nat.mul_comm 10 13797,pow_mul,g_final]
  · change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13 + X^14))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^11
    rw [←gp11,←pow_mul,Nat.mul_comm 11 13797,pow_mul,g_final]
  · change (mk (X^2 + X^5 + X^6 + X^9 + X^12 + X^16))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^12
    rw [←gp12,←pow_mul,Nat.mul_comm 12 13797,pow_mul,g_final]
  · change (mk (1 + X^4 + X^6 + X^8 + X^10 + X^11 + X^13 + X^14 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^13
    rw [←gp13,←pow_mul,Nat.mul_comm 13 13797,pow_mul,g_final]
  · change (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^14
    rw [←gp14,←pow_mul,Nat.mul_comm 14 13797,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^13 + X^14 + X^16 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^15
    rw [←gp15,←pow_mul,Nat.mul_comm 15 13797,pow_mul,g_final]
  · change (mk (X^14 + X^16 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^16
    rw [←gp16,←pow_mul,Nat.mul_comm 16 13797,pow_mul,g_final]
  · change (mk (X + X^4 + X^15 + X^16 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^17
    rw [←gp17,←pow_mul,Nat.mul_comm 17 13797,pow_mul,g_final]
lemma label_power (i:Fin 19) : (@Fin.cons 18 (fun _=>E) (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)) (fun j=>mk (bpoly j)) i)^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17))^13797=(mk (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16))^18
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 19=>(@Fin.cons 18 (fun _=>E) (mk (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^15 + X^17)) (fun j=>mk (bpoly j)) i)^13797) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=262144) : hasProjectiveCircuitPartition K F 19 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 16 13797 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case18Q2K19
