import Case10Q4K11
import LabelCert
import RowPoly
import PrimeLabels
import NineLabels
import ExtensionWitness
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
namespace Case10Q4K11
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 10→R := ![(1),(1 + X + X^2),(1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18),(1 + X + X^3 + X^5 + X^6),(1 + X^4 + X^8),(1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10),(1 + X^2 + X^6 + X^10 + X^12),(1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14),(1 + X^8 + X^16),(1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18)]
def bmat : Fin 10→Fin 20→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,0,0,0,1,1,1,0,0,0,0,0,1,1,0,0,1,1,0],![1,1,0,1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,0,1,1,1,0,1,1,1,0,0,0,0,0,0,0,0,0],![1,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0],![1,1,0,1,1,0,1,1,1,0,1,1,0,1,1,0,0,0,0,0],![1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0],![1,1,1,0,0,0,0,0,1,1,1,0,0,0,0,0,1,1,1,0]]
def Lmat : Fin 10→Fin 20→ZMod 2 := ![![1,1,0,0,0,1,1,0,1,1,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,0,1,1,0,0,1,0,1,0,0,0,0,0,0,0,0],![0,1,1,1,0,1,1,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,1,1,0,1,0,1,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,1,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,1,1,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,1,1,0,1,0,1,0,1,1,0,0,0,0,0,0,0,0,0,0],![0,1,1,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,0,0]]
lemma bpoly_row (i:Fin 10) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 20),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 10 20 bpoly Lmat bdegree bleft
lemma zsum : mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=-(∑ i:Fin 10,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X^4 + X^5 + X^6 + X^8 + X^11 + X^12):R)+(∑ i:Fin 10,bpoly i)=(2:R)*(5 + 3*X + 2*X^2 + X^3 + 2*X^4 + 2*X^5 + 3*X^6 + X^7 + 3*X^8 + X^9 + 2*X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^18) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^4 + X^5 + X^6 + X^8 + X^11 + X^12):R).natDegree=12 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17):R).natDegree=17 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17):R)-1).natDegree=17 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (1 + X + X^2))^2=mk (1 + X^2 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X + X^2 + X^3); unfold P; ring
lemma g_pow1 : (mk (1 + X + X^2))^2=mk (1 + X^2 + X^4) := by change (mk (1 + X + X^2))^(1*2)=mk (1 + X^2 + X^4); rw [pow_mul,pow_one,g_sq1]
lemma g_sq2 : (mk (1 + X^2 + X^4))^2=mk (1 + X^4 + X^8) := by
  apply mk_pow_of_identity P _ _ 0 (X^2 + X^4 + X^6); unfold P; ring
lemma g_mul2 : mk (1 + X^4 + X^8)*mk (1 + X + X^2)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow2_even : (mk (1 + X + X^2))^4=mk (1 + X^4 + X^8) := by change (mk (1 + X + X^2))^(2*2)=mk (1 + X^4 + X^8); rw [pow_mul,g_pow1,g_sq2]
lemma g_pow2 : (mk (1 + X + X^2))^5=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by change (mk (1 + X + X^2))^(4+1)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10); rw [pow_succ,g_pow2_even,g_mul2]
lemma g_sq3 : (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10))^2=mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 + X^4 + X^5 + 3*X^6 + 2*X^7 + 2*X^8 + 2*X^9 + 4*X^10 + 3*X^11 + 2*X^12 + 2*X^13 + 3*X^14 + 2*X^15 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma g_mul3 : mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16)*mk (1 + X + X^2)=mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11); unfold P; ring
lemma g_pow3_even : (mk (1 + X + X^2))^10=mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16) := by change (mk (1 + X + X^2))^(5*2)=mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (1 + X + X^2))^11=mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18) := by change (mk (1 + X + X^2))^(10+1)=mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18))^2=mk (1 + X^2 + X^3 + X^4 + X^6 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^10 + X^12 + X^16) (- 1 - X - X^2 - 2*X^3 - X^4 - 2*X^5 - 2*X^6 + X^9 - X^10 + X^11 - X^12 + X^13 + 2*X^18 + X^19 + X^20 - X^21 + X^22 + X^23 + 3*X^24 + X^25 + 2*X^26 + X^27 + X^28 + X^29 + X^33 + X^34 + X^35); unfold P; ring
lemma g_mul4 : mk (1 + X^2 + X^3 + X^4 + X^6 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19)*mk (1 + X + X^2)=mk (1 + X^2 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^3 + X^4 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma g_pow4_even : (mk (1 + X + X^2))^22=mk (1 + X^2 + X^3 + X^4 + X^6 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by change (mk (1 + X + X^2))^(11*2)=mk (1 + X^2 + X^3 + X^4 + X^6 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19); rw [pow_mul,g_pow3,g_sq4]
lemma g_pow4 : (mk (1 + X + X^2))^23=mk (1 + X^2 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^17 + X^18) := by change (mk (1 + X + X^2))^(22+1)=mk (1 + X^2 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^17 + X^18); rw [pow_succ,g_pow4_even,g_mul4]
lemma g_sq5 : (mk (1 + X^2 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^17 + X^18))^2=mk (X + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^16) (- X + X^2 - X^3 - X^4 - X^5 + X^7 - X^9 + X^10 + 2*X^11 + X^12 + 2*X^13 + 3*X^14 + X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^35); unfold P; ring
lemma g_pow5 : (mk (1 + X + X^2))^46=mk (X + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19) := by change (mk (1 + X + X^2))^(23*2)=mk (X + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (X + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^7 + X^8 + X^10 + X^12 + X^18) (- 1 - X - X^3 - X^4 - X^5 - X^7 - 2*X^8 - X^9 - 2*X^11 - 2*X^12 + X^14 - X^15 + X^17 - X^19 + 2*X^20 + 2*X^21 + X^23 + 3*X^24 + X^25 + X^26 + 2*X^27 + 2*X^28 + X^29 + 3*X^31 + X^32 + X^33 + 2*X^34 + X^35 + X^37); unfold P; ring
lemma g_mul6 : mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^16 + X^17 + X^18 + X^19)*mk (1 + X + X^2)=mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^2 + X^3 + X^4 + X^7 + X^8 + X^9 + X^11 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma g_pow6_even : (mk (1 + X + X^2))^92=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^16 + X^17 + X^18 + X^19) := by change (mk (1 + X + X^2))^(46*2)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^16 + X^17 + X^18 + X^19); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (1 + X + X^2))^93=mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by change (mk (1 + X + X^2))^(92+1)=mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_sq7 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^13 + X^15 + X^18) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^5 + X^6 + X^8 + X^10 + X^14 + X^16) (- X^2 - X^5 + X^8 + X^9 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + 4*X^16 + 2*X^17 + 4*X^18 + 3*X^19 + 2*X^20 + 4*X^21 + 3*X^22 + 3*X^23 + 4*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma g_pow7 : (mk (1 + X + X^2))^186=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^13 + X^15 + X^18) := by change (mk (1 + X + X^2))^(93*2)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^13 + X^15 + X^18); rw [pow_mul,g_pow6,g_sq7]
lemma g_sq8 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^13 + X^15 + X^18))^2=mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^6 + X^8 + X^12 + X^14 + X^16) (X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8 + X^9 + 2*X^10 + 2*X^11 + X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 - X^17 + 2*X^18 + 3*X^19 + X^20 + X^21 + 2*X^22 + X^23 + X^24 - X^26 + X^27 + X^28 + X^31 - X^32 + X^33 - X^34); unfold P; ring
lemma g_pow8 : (mk (1 + X + X^2))^372=mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17) := by change (mk (1 + X + X^2))^(186*2)=mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17); rw [pow_mul,g_pow7,g_sq8]
lemma g_sq9 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17))^2=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^13 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^6 + X^12 + X^14) (- 1 - X - X^6 + X^8 + 2*X^9 + X^10 + X^11 + X^13 + X^14 - X^15 + 2*X^16 + X^17 + X^18 + X^20 + X^22 + X^23 + 2*X^25 - X^26 + X^27); unfold P; ring
lemma g_pow9 : (mk (1 + X + X^2))^744=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^13 + X^18 + X^19) := by change (mk (1 + X + X^2))^(372*2)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^13 + X^18 + X^19); rw [pow_mul,g_pow8,g_sq9]
lemma g_sq10 : (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11 + X^13 + X^18 + X^19))^2=mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^5 + X^7 + X^8 + X^10 + X^18) (X^6 + X^7 + X^8 + X^10 + X^11 + 2*X^12 + X^13 + X^14 + 2*X^15 + 2*X^16 + X^17 + 2*X^18 + 2*X^19 + X^20 + 2*X^21 + 2*X^23 + 3*X^24 + X^26 + 2*X^29 + X^31 + X^32 + X^37); unfold P; ring
lemma g_mul10 : mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^14 + X^15)*mk (1 + X + X^2)=mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^12 + X^13 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^4 + X^6 + X^10 + X^11 + X^14 + X^15 + X^16); unfold P; ring
lemma g_pow10_even : (mk (1 + X + X^2))^1488=mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^14 + X^15) := by change (mk (1 + X + X^2))^(744*2)=mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^14 + X^15); rw [pow_mul,g_pow9,g_sq10]
lemma g_pow10 : (mk (1 + X + X^2))^1489=mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^12 + X^13 + X^15 + X^17) := by change (mk (1 + X + X^2))^(1488+1)=mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^12 + X^13 + X^15 + X^17); rw [pow_succ,g_pow10_even,g_mul10]
lemma g_sq11 : (mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^12 + X^13 + X^15 + X^17))^2=mk (X^3 + X^7 + X^8 + X^10 + X^13 + X^15 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^12 + X^14) (- X^3 + X^5 + X^9 + 2*X^10 + 2*X^11 + X^12 + 2*X^14 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + 4*X^20 + X^21 + 3*X^22 + 2*X^24 + 2*X^25 + X^26 + X^27 + X^28 + X^29 + X^30); unfold P; ring
lemma g_pow11 : (mk (1 + X + X^2))^2978=mk (X^3 + X^7 + X^8 + X^10 + X^13 + X^15 + X^19) := by change (mk (1 + X + X^2))^(1489*2)=mk (X^3 + X^7 + X^8 + X^10 + X^13 + X^15 + X^19); rw [pow_mul,g_pow10,g_sq11]
lemma g_sq12 : (mk (X^3 + X^7 + X^8 + X^10 + X^13 + X^15 + X^19))^2=mk (1 + X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^15 + X^16 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^4 + X^7 + X^10 + X^12 + X^14 + X^16 + X^18) (- 1 - X - X^2 - X^3 - 2*X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10 - X^11 - 2*X^12 - X^13 - X^14 - X^15 - X^16 - X^17 - 3*X^19 - X^21 + X^23 - X^24 + X^26 + X^29 - X^30 - X^36); unfold P; ring
lemma g_mul12 : mk (1 + X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^15 + X^16 + X^17 + X^18)*mk (1 + X + X^2)=mk (X^2 + X^3 + X^10 + X^14 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (- X^3 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma g_pow12_even : (mk (1 + X + X^2))^5956=mk (1 + X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^15 + X^16 + X^17 + X^18) := by change (mk (1 + X + X^2))^(2978*2)=mk (1 + X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^15 + X^16 + X^17 + X^18); rw [pow_mul,g_pow11,g_sq12]
lemma g_pow12 : (mk (1 + X + X^2))^5957=mk (X^2 + X^3 + X^10 + X^14 + X^15 + X^17) := by change (mk (1 + X + X^2))^(5956+1)=mk (X^2 + X^3 + X^10 + X^14 + X^15 + X^17); rw [pow_succ,g_pow12_even,g_mul12]
lemma g_sq13 : (mk (X^2 + X^3 + X^10 + X^14 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^15 + X^17 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^8 + X^12 + X^14) (- 1 - X - X^2 - 2*X^3 - X^4 - X^5 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - X^11 - X^12 - X^13 - X^14 - 2*X^15 - X^21 - X^22 - X^23 + X^25 - X^26 + X^27 + X^29 + X^31); unfold P; ring
lemma g_mul13 : mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^15 + X^17 + X^19)*mk (1 + X + X^2)=mk (X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X) (X^2 + X^3 + X^7 + X^8 + X^9 - X^12 + X^15 + X^17); unfold P; ring
lemma g_pow13_even : (mk (1 + X + X^2))^11914=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^15 + X^17 + X^19) := by change (mk (1 + X + X^2))^(5957*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^15 + X^17 + X^19); rw [pow_mul,g_pow12,g_sq13]
lemma g_pow13 : (mk (1 + X + X^2))^11915=mk (X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^19) := by change (mk (1 + X + X^2))^(11914+1)=mk (X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^19); rw [pow_succ,g_pow13_even,g_mul13]
lemma g_sq14 : (mk (X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^19))^2=mk (1 + X + X^3 + X^8 + X^9 + X^11 + X^13 + X^14 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^7 + X^8 + X^10 + X^14 + X^16 + X^18) (- 1 - X - X^3 - X^4 - X^5 - X^7 - 2*X^8 - 2*X^9 - X^10 - 2*X^11 - X^12 - X^13 + X^18 - X^19 + X^20 + X^21 + 2*X^22 + X^23 + 2*X^24 + X^25 + 2*X^26 + X^27 + X^29 + X^30 + X^31 + X^33 - X^34 + X^35 - X^36); unfold P; ring
lemma g_mul14 : mk (1 + X + X^3 + X^8 + X^9 + X^11 + X^13 + X^14 + X^17 + X^18 + X^19)*mk (1 + X + X^2)=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^12 + X^13 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^3 - X^6 + X^9 + X^11 + X^14 + X^15 + X^18 + X^19 + X^20); unfold P; ring
lemma g_pow14_even : (mk (1 + X + X^2))^23830=mk (1 + X + X^3 + X^8 + X^9 + X^11 + X^13 + X^14 + X^17 + X^18 + X^19) := by change (mk (1 + X + X^2))^(11915*2)=mk (1 + X + X^3 + X^8 + X^9 + X^11 + X^13 + X^14 + X^17 + X^18 + X^19); rw [pow_mul,g_pow13,g_sq14]
lemma g_pow14 : (mk (1 + X + X^2))^23831=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^12 + X^13 + X^16 + X^17) := by change (mk (1 + X + X^2))^(23830+1)=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^12 + X^13 + X^16 + X^17); rw [pow_succ,g_pow14_even,g_mul14]
lemma g_sq15 : (mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^12 + X^13 + X^16 + X^17))^2=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4 + X^14) (- X^4 - 2*X^5 - X^6 - X^7 + X^8 + X^10 + 2*X^12 + X^13 + 2*X^14 + 2*X^16 + X^17 + 3*X^18 + X^19 + X^20 + X^22 + X^23 + X^24 + 2*X^25 + X^26 + X^27 + X^28 + 2*X^29 + X^30 + X^33); unfold P; ring
lemma g_pow15 : (mk (1 + X + X^2))^47662=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18) := by change (mk (1 + X + X^2))^(23831*2)=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18); rw [pow_mul,g_pow14,g_sq15]
lemma g_sq16 : (mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18))^2=mk (X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^16) (X^2 - X^4 - X^5 + X^7 - X^9 + X^10 + 3*X^11 + 2*X^12 + X^13 + X^14 + X^15 + 2*X^16 + X^17 + 2*X^18 + 2*X^19 + X^20 + X^22 + X^23 + X^24 + 2*X^27 + X^28 + X^29 + X^35); unfold P; ring
lemma g_mul16 : mk (X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^17 + X^18 + X^19)*mk (1 + X + X^2)=mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^3 + X^7 + X^8 + X^9 + X^11 - X^13 + X^18 + X^19 + X^20); unfold P; ring
lemma g_pow16_even : (mk (1 + X + X^2))^95324=mk (X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^17 + X^18 + X^19) := by change (mk (1 + X + X^2))^(47662*2)=mk (X + X^2 + X^5 + X^6 + X^7 + X^9 + X^10 + X^17 + X^18 + X^19); rw [pow_mul,g_pow15,g_sq16]
lemma g_pow16 : (mk (1 + X + X^2))^95325=mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17) := by change (mk (1 + X + X^2))^(95324+1)=mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17); rw [pow_succ,g_pow16_even,g_mul16]
lemma g_final : (mk (1 + X + X^2))^95325=mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17) := g_pow16
lemma z_sq1 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^2=mk (X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^4) (- X^4 - X^5 - X^7 + X^10 + X^11 + X^12 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^18 + X^19 + X^20 + X^23); unfold P; ring
lemma z_pow1 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^2=mk (X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^13) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(1*2)=mk (X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^13); rw [pow_mul,pow_one,z_sq1]
lemma z_sq2 : (mk (X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^13))^2=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^15 + X^18) := by
  apply mk_pow_of_identity P _ _ (1 + X^6) (- 1 - X - X^3 - X^4 - X^5 - X^6 - X^7 + X^13 + 2*X^14 + 2*X^16 + 3*X^17 + 2*X^19 + X^20 + X^21 + 2*X^22 + X^23 + X^25); unfold P; ring
lemma z_mul2 : mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^15 + X^18)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (1 + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^16 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^5 + X^8 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - X^10 + X^11 + X^12 + X^15 + 2*X^16 + X^17 + X^18 + X^19 + X^20 - X^21 + X^22 + X^23 + X^24 + X^26 - X^28); unfold P; ring
lemma z_pow2_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^4=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^15 + X^18) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(2*2)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^14 + X^15 + X^18); rw [pow_mul,z_pow1,z_sq2]
lemma z_pow2 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^5=mk (1 + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^16 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(4+1)=mk (1 + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^16 + X^19); rw [pow_succ,z_pow2_even,z_mul2]
lemma z_sq3 : (mk (1 + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^16 + X^19))^2=mk (1 + X^5 + X^6 + X^7 + X^11 + X^14 + X^15 + X^16 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^7 + X^10 + X^14 + X^16 + X^18) (X^2 + 2*X^12 + X^13 - X^14 - X^15 + X^16 + X^17 - 2*X^19 + 2*X^21 + X^26 - X^28 + X^29 - X^34 + X^35 - X^36); unfold P; ring
lemma z_mul3 : mk (1 + X^5 + X^6 + X^7 + X^11 + X^14 + X^15 + X^16 + X^18 + X^19)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^15 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^4 + X^5 + X^7 + X^8 + X^11) (- X^2 - X^3 - X^5 - X^6 - 2*X^7 - 2*X^8 - X^9 - X^14 - X^16 + X^18 + X^19 + X^21 + X^22 + X^23 + X^24 + X^26 + X^27 + X^30); unfold P; ring
lemma z_pow3_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^10=mk (1 + X^5 + X^6 + X^7 + X^11 + X^14 + X^15 + X^16 + X^18 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(5*2)=mk (1 + X^5 + X^6 + X^7 + X^11 + X^14 + X^15 + X^16 + X^18 + X^19); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^11=mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^15 + X^16 + X^17 + X^18 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(10+1)=mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^15 + X^16 + X^17 + X^18 + X^19); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^15 + X^16 + X^17 + X^18 + X^19))^2=mk (X^3 + X^4 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^5 + X^6 + X^7 + X^14 + X^18) (- X^3 - X^4 - X^6 - 2*X^7 - X^8 - X^12 - X^15 - X^16 + 2*X^20 + 2*X^21 + 2*X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + X^31 + X^32 + 2*X^33 + 2*X^34 + 2*X^35 + X^36 + X^37); unfold P; ring
lemma z_mul4 : mk (X^3 + X^4 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18 + X^19)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X^2 + X^7 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^4 + X^7 + X^8 + X^11) (- X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^11 - 2*X^12 - X^13 + X^15 + X^17 + 2*X^18 + X^19 + X^20 + 2*X^21 + X^22 + X^23 + 2*X^24 + X^25 + X^26 + X^27 + X^30); unfold P; ring
lemma z_pow4_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^22=mk (X^3 + X^4 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(11*2)=mk (X^3 + X^4 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18 + X^19); rw [pow_mul,z_pow3,z_sq4]
lemma z_pow4 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^23=mk (X^2 + X^7 + X^11 + X^12 + X^13 + X^14) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(22+1)=mk (X^2 + X^7 + X^11 + X^12 + X^13 + X^14); rw [pow_succ,z_pow4_even,z_mul4]
lemma z_sq5 : (mk (X^2 + X^7 + X^11 + X^12 + X^13 + X^14))^2=mk (1 + X + X^3 + X^4 + X^7 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^8) (- 1 - X - X^3 - X^4 - X^5 - X^7 - X^8 - X^9 - X^11 - X^12 + X^14 + X^15 - X^17 + X^19 + X^21 + X^23 + X^24 + 2*X^25 + X^26 + X^27); unfold P; ring
lemma z_pow5 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^46=mk (1 + X + X^3 + X^4 + X^7 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(23*2)=mk (1 + X + X^3 + X^4 + X^7 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (1 + X + X^3 + X^4 + X^7 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18))^2=mk (1 + X + X^3 + X^6 + X^9 + X^11 + X^12 + X^14 + X^19) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^5 + X^6 + X^8 + X^10 + X^12 + X^16) (X^4 - 2*X^6 + X^7 - X^9 - X^13 + X^14 + X^16 + X^17 + 4*X^18 + 2*X^20 + X^21 + X^22 + X^23 + 2*X^25 + 2*X^27 + X^29 + X^31 + X^32 + X^33 + X^34 + X^35); unfold P; ring
lemma z_mul6 : mk (1 + X + X^3 + X^6 + X^9 + X^11 + X^12 + X^14 + X^19)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^8 + X^9 + X^10 + X^11) (- X^2 - X^3 - X^10 - X^11 - X^13 - X^14 + X^17 + X^18 + X^23 + X^24 + X^25 - X^28 - X^29); unfold P; ring
lemma z_pow6_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^92=mk (1 + X + X^3 + X^6 + X^9 + X^11 + X^12 + X^14 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(46*2)=mk (1 + X + X^3 + X^6 + X^9 + X^11 + X^12 + X^14 + X^19); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^93=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(92+1)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17 + X^19); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_sq7 : (mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16 + X^17 + X^19))^2=mk (1 + X + X^7 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^7 + X^8 + X^10 + X^12 + X^16 + X^18) (- 1 - X - X^3 - X^4 + X^6 + X^9 + 2*X^10 + X^11 + X^12 + 2*X^13 + 3*X^14 + 2*X^15 + 2*X^16 + 3*X^17 + 5*X^18 + 4*X^19 + 4*X^20 + 5*X^21 + 4*X^22 + 4*X^23 + 4*X^24 + 3*X^25 + 3*X^26 + 3*X^27 + X^28 + 3*X^29 + 2*X^30 + 2*X^31 + 2*X^32 + 2*X^33 + X^34 + X^35); unfold P; ring
lemma z_pow7 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^186=mk (1 + X + X^7 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(93*2)=mk (1 + X + X^7 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17); rw [pow_mul,z_pow6,z_sq7]
lemma z_sq8 : (mk (1 + X + X^7 + X^8 + X^9 + X^10 + X^11 + X^15 + X^16 + X^17))^2=mk (1 + X + X^3 + X^5 + X^7 + X^9 + X^13 + X^14 + X^15 + X^16 + X^19) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^8 + X^10 + X^14) (- X^3 - X^4 - X^5 - X^6 + X^8 + X^9 + X^10 + X^11 - 2*X^13 - X^14 + 3*X^16 + 3*X^17 + 3*X^18 + X^20 + X^22 + X^23 + 3*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + X^31 + X^32 + X^33); unfold P; ring
lemma z_pow8 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^372=mk (1 + X + X^3 + X^5 + X^7 + X^9 + X^13 + X^14 + X^15 + X^16 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(186*2)=mk (1 + X + X^3 + X^5 + X^7 + X^9 + X^13 + X^14 + X^15 + X^16 + X^19); rw [pow_mul,z_pow7,z_sq8]
lemma z_sq9 : (mk (1 + X + X^3 + X^5 + X^7 + X^9 + X^13 + X^14 + X^15 + X^16 + X^19))^2=mk (1 + X^3 + X^5 + X^8 + X^12 + X^14 + X^15 + X^18) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^14 + X^16 + X^18) (X + X^4 + X^6 + X^8 + X^9 + 2*X^10 - X^11 + X^12 + X^13 + 2*X^14 + X^15 + 3*X^16 + X^17 + X^18 + X^19 + 2*X^20 + X^21 + 2*X^22 + X^23 + 2*X^24 + X^26 + 2*X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^33 + X^35 - X^36); unfold P; ring
lemma z_pow9 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^744=mk (1 + X^3 + X^5 + X^8 + X^12 + X^14 + X^15 + X^18) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(372*2)=mk (1 + X^3 + X^5 + X^8 + X^12 + X^14 + X^15 + X^18); rw [pow_mul,z_pow8,z_sq9]
lemma z_sq10 : (mk (1 + X^3 + X^5 + X^8 + X^12 + X^14 + X^15 + X^18))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^6 + X^12 + X^14 + X^16) (- X^2 - X^4 - X^5 - X^6 - 2*X^7 + X^8 - 2*X^9 - X^10 - X^14 - X^16 + X^18 + X^20 + X^23 - X^24 - X^25 + X^26 + X^27 + X^29 + X^30 + X^33 - X^34); unfold P; ring
lemma z_mul10 : mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (1 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15 + X^17 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^4 + X^7) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^7 + X^8 + X^11 + X^13 + X^14 + 2*X^15 + X^16 + X^17 + X^18 + X^20 + X^21 + X^23 + X^26); unfold P; ring
lemma z_pow10_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^1488=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(744*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15); rw [pow_mul,z_pow9,z_sq10]
lemma z_pow10 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^1489=mk (1 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15 + X^17 + X^18 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(1488+1)=mk (1 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15 + X^17 + X^18 + X^19); rw [pow_succ,z_pow10_even,z_mul10]
lemma z_sq11 : (mk (1 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^15 + X^17 + X^18 + X^19))^2=mk (1 + X + X^4 + X^6 + X^7 + X^9 + X^12 + X^14 + X^15 + X^16 + X^17 + X^19) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^12 + X^14 + X^18) (- X - X^2 - X^3 - 2*X^4 - X^5 - 3*X^6 - 2*X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - 2*X^13 - X^15 - X^16 + X^17 + X^19 + X^20 + X^22 + 3*X^24 + X^25 + 2*X^26 + 2*X^27 + 2*X^28 + 3*X^29 + 2*X^31 + X^32 + 2*X^33 + X^34 + X^35 + X^36 + X^37); unfold P; ring
lemma z_pow11 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^2978=mk (1 + X + X^4 + X^6 + X^7 + X^9 + X^12 + X^14 + X^15 + X^16 + X^17 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(1489*2)=mk (1 + X + X^4 + X^6 + X^7 + X^9 + X^12 + X^14 + X^15 + X^16 + X^17 + X^19); rw [pow_mul,z_pow10,z_sq11]
lemma z_sq12 : (mk (1 + X + X^4 + X^6 + X^7 + X^9 + X^12 + X^14 + X^15 + X^16 + X^17 + X^19))^2=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^14 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^18) (- 2*X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - 2*X^11 - X^12 + X^13 + X^15 + 2*X^16 + 2*X^18 + X^19 + X^20 + 2*X^21 + 3*X^23 + X^24 + X^25 + 2*X^26 + X^28 + 2*X^29 + 3*X^31 + X^32 + 2*X^33 + X^34 + X^35); unfold P; ring
lemma z_mul12 : mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^14 + X^17)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (1 + X + X^5 + X^6 + X^17 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^7 + X^8 + X^9) (- 1 - X - X^3 - X^4 - X^5 - X^6 - X^8 + X^11 + X^13 + X^14 + 2*X^15 + 2*X^16 + X^18 + X^19 + 2*X^22 - X^27); unfold P; ring
lemma z_pow12_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^5956=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^14 + X^17) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(2978*2)=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^14 + X^17); rw [pow_mul,z_pow11,z_sq12]
lemma z_pow12 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^5957=mk (1 + X + X^5 + X^6 + X^17 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(5956+1)=mk (1 + X + X^5 + X^6 + X^17 + X^19); rw [pow_succ,z_pow12_even,z_mul12]
lemma z_sq13 : (mk (1 + X + X^5 + X^6 + X^17 + X^19))^2=mk (X^4 + X^9 + X^14 + X^17 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^7 + X^10 + X^16 + X^18) (- X^3 - 2*X^4 + X^6 - X^8 - X^9 - X^10 - X^12 - X^13 - X^14 - X^15 - X^16 - 2*X^19 - 2*X^21 + X^24 - X^27 - X^28 - X^30); unfold P; ring
lemma z_mul13 : mk (X^4 + X^9 + X^14 + X^17 + X^19)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X + X^8 + X^10 + X^11 + X^13 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^6 + X^7 + X^10 + X^11) (- X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - 2*X^7 - X^8 - 2*X^10 - 3*X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^19 + X^25); unfold P; ring
lemma z_pow13_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^11914=mk (X^4 + X^9 + X^14 + X^17 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(5957*2)=mk (X^4 + X^9 + X^14 + X^17 + X^19); rw [pow_mul,z_pow12,z_sq13]
lemma z_pow13 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^11915=mk (X + X^8 + X^10 + X^11 + X^13 + X^16 + X^17) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(11914+1)=mk (X + X^8 + X^10 + X^11 + X^13 + X^16 + X^17); rw [pow_succ,z_pow13_even,z_mul13]
lemma z_sq14 : (mk (X + X^8 + X^10 + X^11 + X^13 + X^16 + X^17))^2=mk (X + X^2 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^16 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^14) (- X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 + X^9 - X^10 - X^13 - X^15 + X^18 + X^21 + 2*X^24 + X^25 + X^26 + 2*X^27 + X^28 + X^29 + X^30 + X^33); unfold P; ring
lemma z_mul14 : mk (X + X^2 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^16 + X^17 + X^18)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^5 + X^7 + X^8 + X^10) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^8 - X^9 - X^10 - X^11 + X^14 + X^16 + X^17 + 2*X^18 + X^20 + X^21 + 2*X^22 + X^23 + 2*X^24 + X^29); unfold P; ring
lemma z_pow14_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^23830=mk (X + X^2 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^16 + X^17 + X^18) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(11915*2)=mk (X + X^2 + X^6 + X^8 + X^10 + X^11 + X^12 + X^13 + X^16 + X^17 + X^18); rw [pow_mul,z_pow13,z_sq14]
lemma z_pow14 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^23831=mk (X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^16) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(23830+1)=mk (X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^16); rw [pow_succ,z_pow14_even,z_mul14]
lemma z_sq15 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^16))^2=mk (X + X^2 + X^3 + X^8 + X^12 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^6 + X^8 + X^10 + X^12) (- X - X^2 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 - X^13 + X^14 - X^15 + X^17 + X^18 - X^20 + X^25 - X^26 - X^28 - X^30); unfold P; ring
lemma z_pow15 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^47662=mk (X + X^2 + X^3 + X^8 + X^12 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(23831*2)=mk (X + X^2 + X^3 + X^8 + X^12 + X^15); rw [pow_mul,z_pow14,z_sq15]
lemma z_sq16 : (mk (X + X^2 + X^3 + X^8 + X^12 + X^15))^2=mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6 + X^8 + X^10) (X^4 - X^6 - X^7 - X^8 - X^11 - X^12 + X^16 - X^19 - X^22 + X^23 - X^26 + X^27 - X^28); unfold P; ring
lemma z_mul16 : mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^16 + X^17 + X^18 + X^19)*mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) (- X - X^2 - X^4 - 2*X^5 - 2*X^6 - X^7 - X^8 - X^9 - X^10 - X^13 + X^17 - X^19 + X^20 + X^22 + X^23 + X^24 + X^28 + X^30); unfold P; ring
lemma z_pow16_even : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^95324=mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^16 + X^17 + X^18 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(47662*2)=mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^16 + X^17 + X^18 + X^19); rw [pow_mul,z_pow15,z_sq16]
lemma z_pow16 : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^95325=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^(95324+1)=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19); rw [pow_succ,z_pow16_even,z_mul16]
lemma z_final : (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^95325=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := z_pow16
lemma rm_sq1 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^2=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14) (- X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10 - 2*X^11 - X^13 - 2*X^15 - X^17 + 2*X^19 + X^20 - X^21 + X^23 + X^25 - X^26 + X^27 - X^28 + X^29 - X^32); unfold P; ring
lemma rm_pow1 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^2=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(1*2)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17))^2=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^8 + X^12 + X^14) (- 1 - X - X^3 - 2*X^4 - X^5 - X^9 + X^10 + X^11 + X^12 + 2*X^14 + X^16 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + 3*X^22 + X^23 + X^24 + 2*X^25 + X^26 + X^28 + X^29 + X^31); unfold P; ring
lemma rm_mul2 : mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19)*mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^7 + X^9 + X^10 + X^15 + X^16) (- X^3 - X^4 - X^5 - X^7 - X^8 - X^9 - X^10 - X^12 - X^14 - X^15 + 2*X^17 - X^19 + X^21 + X^22 + 2*X^23 + X^24 + X^25 + 2*X^26 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma rm_pow2_even : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^4=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(2*2)=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_pow2 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^5=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(4+1)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19); rw [pow_succ,rm_pow2_even,rm_mul2]
lemma rm_sq3 : (mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19))^2=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^5 + X^7 + X^8 + X^18) (- X - X^2 - X^4 - 2*X^5 - X^6 - X^8 - X^9 + X^11 + 2*X^12 + X^13 + 2*X^14 + 3*X^15 + 2*X^16 + 4*X^17 + 4*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 5*X^22 + 4*X^23 + 3*X^24 + 2*X^25 + 3*X^26 + 3*X^27 + 3*X^28 + 2*X^29 + X^30 + 2*X^31 + 2*X^32 + 2*X^33 + X^34 + X^37); unfold P; ring
lemma rm_pow3 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^10=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(5*2)=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_final : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^10=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := rm_pow3
lemma rk_sq1 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^2=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14) (- X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10 - 2*X^11 - X^13 - 2*X^15 - X^17 + 2*X^19 + X^20 - X^21 + X^23 + X^25 - X^26 + X^27 - X^28 + X^29 - X^32); unfold P; ring
lemma rk_pow1 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^2=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(1*2)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15 + X^17))^2=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^8 + X^12 + X^14) (- 1 - X - X^3 - 2*X^4 - X^5 - X^9 + X^10 + X^11 + X^12 + 2*X^14 + X^16 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + 3*X^22 + X^23 + X^24 + 2*X^25 + X^26 + X^28 + X^29 + X^31); unfold P; ring
lemma rk_mul2 : mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19)*mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^7 + X^9 + X^10 + X^15 + X^16) (- X^3 - X^4 - X^5 - X^7 - X^8 - X^9 - X^10 - X^12 - X^14 - X^15 + 2*X^17 - X^19 + X^21 + X^22 + 2*X^23 + X^24 + X^25 + 2*X^26 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma rk_pow2_even : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^4=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(2*2)=mk (1 + X + X^4 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^5=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(4+1)=mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_sq3 : (mk (X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19))^2=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^5 + X^7 + X^8 + X^18) (- X - X^2 - X^4 - 2*X^5 - X^6 - X^8 - X^9 + X^11 + 2*X^12 + X^13 + 2*X^14 + 3*X^15 + 2*X^16 + 4*X^17 + 4*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 5*X^22 + 4*X^23 + 3*X^24 + 2*X^25 + 3*X^26 + 3*X^27 + 3*X^28 + 2*X^29 + X^30 + 2*X^31 + 2*X^32 + 2*X^33 + X^34 + X^37); unfold P; ring
lemma rk_mul3 : mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19)*mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^5 + X^8 + X^10 + X^13 + X^14 + X^16) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - 2*X^6 - X^9 - X^10 - X^13 - X^14 + X^15 - 2*X^17 + X^18 - X^20 + X^26 - X^28 + X^29 - X^34); unfold P; ring
lemma rk_pow3_even : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^10=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(5*2)=mk (X + X^2 + X^5 + X^6 + X^8 + X^9 + X^13 + X^16 + X^19); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^11=mk (1) := by change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(10+1)=mk (1); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_final : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^11=mk (1) := rk_pow3
lemma gp0 : (mk (1 + X + X^2))^0=mk 1 := by simp
lemma gp1 : (mk (1 + X + X^2))^1=mk (1 + X + X^2) := by simp
lemma gpstep2 : mk (1 + X + X^2)*mk (1 + X + X^2)=mk (1 + X^2 + X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3); unfold P; ring
lemma gp2 : (mk (1 + X + X^2))^2=mk (1 + X^2 + X^4) := by change (mk (1 + X + X^2))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (1 + X^2 + X^4)*mk (1 + X + X^2)=mk (1 + X + X^3 + X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^4); unfold P; ring
lemma gp3 : (mk (1 + X + X^2))^3=mk (1 + X + X^3 + X^5 + X^6) := by change (mk (1 + X + X^2))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (1 + X + X^3 + X^5 + X^6)*mk (1 + X + X^2)=mk (1 + X^4 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^5 + X^6 + X^7); unfold P; ring
lemma gp4 : (mk (1 + X + X^2))^4=mk (1 + X^4 + X^8) := by change (mk (1 + X + X^2))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (1 + X^4 + X^8)*mk (1 + X + X^2)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp5 : (mk (1 + X + X^2))^5=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by change (mk (1 + X + X^2))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10)*mk (1 + X + X^2)=mk (1 + X^2 + X^6 + X^10 + X^12) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11); unfold P; ring
lemma gp6 : (mk (1 + X + X^2))^6=mk (1 + X^2 + X^6 + X^10 + X^12) := by change (mk (1 + X + X^2))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (1 + X^2 + X^6 + X^10 + X^12)*mk (1 + X + X^2)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^12); unfold P; ring
lemma gp7 : (mk (1 + X + X^2))^7=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14) := by change (mk (1 + X + X^2))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14)*mk (1 + X + X^2)=mk (1 + X^8 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma gp8 : (mk (1 + X + X^2))^8=mk (1 + X^8 + X^16) := by change (mk (1 + X + X^2))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (1 + X^8 + X^16)*mk (1 + X + X^2)=mk (1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp9 : (mk (1 + X + X^2))^9=mk (1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18) := by change (mk (1 + X + X^2))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18)*mk (1 + X + X^2)=mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^2 - X^5 + X^10 + X^11 + X^17 + X^18 + X^19); unfold P; ring
lemma gp10 : (mk (1 + X + X^2))^10=mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16) := by change (mk (1 + X + X^2))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^16)*mk (1 + X + X^2)=mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11); unfold P; ring
lemma gp11 : (mk (1 + X + X^2))^11=mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18) := by change (mk (1 + X + X^2))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^16 + X^17 + X^18)*mk (1 + X + X^2)=mk (1 + X^2 + X^3 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^7 + X^8 + X^10 + X^17 + X^18 + X^19); unfold P; ring
lemma gp12 : (mk (1 + X + X^2))^12=mk (1 + X^2 + X^3 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^16) := by change (mk (1 + X + X^2))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (1 + X^2 + X^3 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^16)*mk (1 + X + X^2)=mk (1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2 + X^3 + X^4 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16); unfold P; ring
lemma gp13 : (mk (1 + X + X^2))^13=mk (1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18) := by change (mk (1 + X + X^2))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
def labels : Fin 11→Fin 11 := ![10,0,1,2,3,4,5,6,7,8,9]
lemma rpow1 : (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^11=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 10) : (mk (bpoly i))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 95325,pow_mul,g_final]
  · change (mk (1 + X + X^2))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 95325,pow_mul,g_final]
  · change (mk (1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^2
    rw [←gp13,←pow_mul,Nat.mul_comm 13 95325,pow_mul,g_final]
    change (mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(11+2)=_
    rw [pow_add,rpow1,one_mul]
  · change (mk (1 + X + X^3 + X^5 + X^6))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 95325,pow_mul,g_final]
  · change (mk (1 + X^4 + X^8))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 95325,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 95325,pow_mul,g_final]
  · change (mk (1 + X^2 + X^6 + X^10 + X^12))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 95325,pow_mul,g_final]
  · change (mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 95325,pow_mul,g_final]
  · change (mk (1 + X^8 + X^16))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 95325,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 95325,pow_mul,g_final]
lemma label_power (i:Fin 11) : (@Fin.cons 10 (fun _=>E) (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)) (fun j=>mk (bpoly j)) i)^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12))^95325=(mk (X^2 + X^6 + X^7 + X^10 + X^12 + X^13 + X^17))^10
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 11=>(@Fin.cons 10 (fun _=>E) (mk (X^4 + X^5 + X^6 + X^8 + X^11 + X^12)) (fun j=>mk (bpoly j)) i)^95325) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
def beta : E := mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10)
def pp : Fin 20→R := ![(1),(1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10),(1 + X + X^2),(1 + X^2 + X^3 + X^8 + X^9 + X^12),(1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18),(1 + X + X^2 + X^5 + X^6 + X^10 + X^12 + X^14 + X^18 + X^19),(1 + X + X^3 + X^5 + X^6),(1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16),(1 + X^4 + X^8),(1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^17 + X^18),(1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10),(X + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^17 + X^18),(1 + X^2 + X^6 + X^10 + X^12),(1 + X^3 + X^7 + X^10 + X^13 + X^15 + X^17 + X^18),(1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14),(X^2 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^16 + X^18),(1 + X^8 + X^16),(1 + X + X^2 + X^5 + X^7 + X^9 + X^12 + X^17 + X^18 + X^19),(1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18),(1 + X + X^8 + X^11 + X^12 + X^14 + X^17)]
def ppMat : Fin 20→Fin 20→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,0,1,1,0,0,1,1,0,0,0,0,0,0,0,0,0],![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,1,1,0,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0],![1,1,0,0,0,1,1,1,0,0,0,0,0,1,1,0,0,1,1,0],![1,1,1,0,0,1,1,0,0,0,1,0,1,0,1,0,0,0,1,1],![1,1,0,1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,0,1,0,1,1,1,1,1,1,1,0,1,1,0,1,0,0,0],![1,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,1,0,0,1,1,1,1,1,0,0,0,0,0,1,1,0],![1,1,1,0,1,1,1,0,1,1,1,0,0,0,0,0,0,0,0,0],![0,1,1,0,0,1,1,1,0,0,1,1,1,1,0,0,0,1,1,0],![1,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0],![1,0,0,1,0,0,0,1,0,0,1,0,0,1,0,1,0,1,1,0],![1,1,0,1,1,0,1,1,1,0,1,1,0,1,1,0,0,0,0,0],![0,0,1,0,0,0,0,1,1,0,1,1,0,1,1,0,1,0,1,0],![1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0],![1,1,1,0,0,1,0,1,0,1,0,0,1,0,0,0,0,1,1,1],![1,1,1,0,0,0,0,0,1,1,1,0,0,0,0,0,1,1,1,0],![1,1,0,0,0,0,0,0,1,0,0,1,1,0,1,0,0,1,0,0]]
def ppInv : Fin 20→Fin 20→ZMod 2 := ![![1,0,1,1,0,1,1,0,1,1,0,1,1,1,0,1,0,0,0,1],![0,0,0,1,0,1,0,0,0,1,0,1,0,1,1,1,0,0,1,1],![0,0,1,0,1,0,0,1,1,0,1,1,0,0,1,0,1,1,1,0],![0,1,1,0,0,1,0,1,0,0,1,1,0,1,1,0,0,1,0,1],![0,0,0,0,1,1,1,1,1,1,1,1,0,1,1,1,1,1,1,1],![0,1,1,0,0,0,1,1,0,1,0,1,0,0,0,0,0,0,1,1],![0,0,0,0,1,1,0,0,1,1,0,0,0,0,0,1,1,1,0,1],![0,1,1,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,0],![0,1,1,1,1,0,0,0,0,0,1,0,0,0,0,1,0,1,0,1],![0,1,1,0,0,0,1,0,0,1,0,1,0,1,0,0,0,0,1,0],![0,1,1,1,0,0,0,1,0,1,0,0,1,1,0,0,0,0,1,0],![0,0,0,0,1,1,1,0,1,1,1,0,0,0,0,1,1,1,1,0],![0,0,0,0,0,1,1,0,0,1,1,0,1,0,0,1,0,1,1,1],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0],![0,1,1,0,0,0,1,1,0,0,1,1,1,0,0,1,0,1,0,1],![0,0,0,0,1,1,1,0,1,1,1,0,0,1,1,0,1,0,0,0],![0,0,0,0,1,1,1,1,1,0,0,0,1,1,1,1,0,1,0,0],![0,1,1,0,0,0,1,1,0,1,0,1,0,0,0,0,0,0,1,0],![0,1,1,0,1,1,0,1,1,0,1,0,0,1,0,1,1,0,0,0],![0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1]]
lemma pp_row (i:Fin 20) : pp i=rowPoly (ppMat i) := by fin_cases i <;> simp [pp,ppMat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma ppdegree : ∀ i,(pp i).natDegree<P.natDegree := by intro i; rw [pp_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma ppcoeff : ∀ i (j:Fin 20),(pp i).coeff j=ppMat i j := by intro i j; rw [pp_row,rowPoly_coeff]
lemma ppleft : ∀ i j,(∑ l,ppInv i l*(pp j).coeff l)=if i=j then 1 else 0 := by simp_rw [ppcoeff]; decide
lemma ppindep : LinearIndependent (ZMod 2) (fun i=>mk (pp i)) := linearIndependent_mk_of_left_inverse P P_monic 20 20 pp ppInv ppdegree ppleft
lemma betaq_sq1 : (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^2=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 + X^3 + X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^10 + 3*X^11 + 2*X^12 + X^13 + X^14 + 2*X^15 + X^16 + X^19); unfold P; ring
lemma betaq_pow1 : (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^2=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) := by change (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^(1*2)=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10); rw [pow_mul,pow_one,betaq_sq1]
lemma betaq_sq2 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X + X^4 + X^6 + 2*X^7 + 2*X^8 + X^10 + 3*X^11 + 2*X^12 + X^13 + X^14 + 2*X^15 + X^16 + X^19); unfold P; ring
lemma betaq_pow2 : (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^4=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) := by change (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^(2*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10); rw [pow_mul,betaq_pow1,betaq_sq2]
lemma betaq_final : (mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^4=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) := betaq_pow2
lemma beta_fixed : beta^4=beta := by exact betaq_final
lemma prod_eq (i:Fin 10) (j:Fin 2) : mk (pp (finProdFinEquiv (i,j)))=mk (bpoly i)*beta^(j:ℕ) := by
  fin_cases i <;> fin_cases j
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10)=mk (1)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X^2 + X^3 + X^8 + X^9 + X^12)=mk (1 + X + X^2)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^5 + X^6 + X^10 + X^12 + X^14 + X^18 + X^19)=mk (1 + X + X^5 + X^6 + X^7 + X^13 + X^14 + X^17 + X^18)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X + X^8) (X^3 + X^6 + 2*X^7 + X^8 + X^9 + X^10 + X^11 + X^14 + 2*X^15 + 2*X^16 + X^17 + X^18 + X^19 + X^20 + X^22 + 2*X^23 + X^24 + X^27); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16)=mk (1 + X + X^3 + X^5 + X^6)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + 2*X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^15); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^17 + X^18)=mk (1 + X^4 + X^8)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ 0 (X^5 + X^6 + X^9 + X^10 + X^13 + X^14); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X + X^2 + X^5 + X^6 + X^7 + X^10 + X^11 + X^12 + X^13 + X^17 + X^18)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1) (X^2 + X^3 + X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 2*X^9 + 3*X^10 + 3*X^11 + X^12 + X^13 + 2*X^14 + 2*X^15 + X^16 + X^19); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X^3 + X^7 + X^10 + X^13 + X^15 + X^17 + X^18)=mk (1 + X^2 + X^6 + X^10 + X^12)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X + X^2) (X^8 + X^9 + X^11 + 2*X^12 + X^15 + X^16); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X^2 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14 + X^16 + X^18)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^13 + X^14)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X + X^4) (X^3 + 2*X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^19 + X^20 + X^23); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^5 + X^7 + X^9 + X^12 + X^17 + X^18 + X^19)=mk (1 + X^8 + X^16)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X^3 + X^4 + X^5 + X^6) (- X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^12 - X^15 - X^23 - X^24); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^8 + X^11 + X^12 + X^14 + X^17)=mk (1 + X + X^2 + X^8 + X^9 + X^10 + X^16 + X^17 + X^18)*(mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X + X^3 + X^5 + X^6 + X^8) (X^2 + X^3 - X^6 - X^8 + X^10 + X^11 + X^16 + 2*X^18 + 2*X^19 + X^20 + X^22 + X^27); unfold P; ring
lemma prod_indep : LinearIndependent (ZMod 2) (fun ij:Fin 10×Fin 2=>mk (bpoly ij.1)*beta^(ij.2:ℕ)) := by
  convert ppindep.comp (fun ij:Fin 10×Fin 2=>finProdFinEquiv ij) (finProdFinEquiv : Fin 10×Fin 2 ≃ Fin (10*2)).injective using 1
  ext ij; exact (prod_eq ij.1 ij.2).symm
lemma hbnonzero : ∀ i:Fin 10,mk (bpoly i)≠0 := bindep.ne_zero
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=4) (hF:Fintype.card F=1048576) : hasProjectiveCircuitPartition K F 11 := by
  exact extension_witness_partition (K:=K) (F:=F) P P_irreducible 2 (by decide) hK (by norm_num [P_degree,hF]) 8 95325 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ hbnonzero beta (by rw [hK]; exact beta_fixed) prod_indep _ zsum zne labels_inj
#print axioms case_partition
end Case10Q4K11
