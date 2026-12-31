import Case22Q2K23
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
namespace Case22Q2K23
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 22→R := ![(1),(1 + X),(1 + X^2),(1 + X + X^2 + X^3),(1 + X^4),(1 + X + X^4 + X^5),(1 + X^2 + X^4 + X^6),(1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7),(1 + X^8),(1 + X + X^8 + X^9),(1 + X^2 + X^8 + X^10),(1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11),(1 + X^4 + X^8 + X^12),(1 + X + X^4 + X^5 + X^8 + X^9 + X^12 + X^13),(1 + X^2 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14),(1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15),(1 + X^16),(1 + X + X^16 + X^17),(1 + X + X^8 + X^9 + X^10 + X^12 + X^18 + X^20),(1 + X + X^2 + X^3 + X^16 + X^17 + X^18 + X^19),(1 + X^4 + X^16 + X^20),(1 + X + X^4 + X^5 + X^16 + X^17 + X^20 + X^21)]
def bmat : Fin 22→Fin 22→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,1,0,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![1,1,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0],![1,0,1,0,0,0,0,0,1,0,1,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0],![1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0],![1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,0,0,0,0,0,0,0],![1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,0,0,0,0,0,0],![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0],![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0],![1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,0,0,0,0],![1,1,0,0,0,0,0,0,1,1,1,0,1,0,0,0,0,0,1,0,1,0],![1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,0,0],![1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0],![1,1,0,0,1,1,0,0,0,0,0,0,0,0,0,0,1,1,0,0,1,1]]
def Lmat : Fin 22→Fin 22→ZMod 2 := ![![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],![0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1],![0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,0],![0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0],![0,0,0,0,1,1,1,1,0,0,0,0,1,1,1,1,0,0,0,0,1,1],![0,0,0,0,0,1,0,1,0,0,0,0,0,1,0,1,0,0,0,0,0,1],![0,0,0,0,0,0,1,1,0,0,0,0,0,0,1,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,0,1,1,0,0],![0,0,0,0,0,0,0,0,0,0,1,1,0,0,1,1,0,0,1,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,0,0,1,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,1],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1]]
lemma bpoly_row (i:Fin 22) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 22),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 22 22 bpoly Lmat bdegree bleft
lemma zsum : mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=-(∑ i:Fin 22,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21):R)+(∑ i:Fin 22,bpoly i)=(2:R)*(11 + 6*X + 5*X^2 + 3*X^3 + 5*X^4 + 3*X^5 + 2*X^6 + X^7 + 5*X^8 + 3*X^9 + 3*X^10 + X^11 + 3*X^12 + X^13 + X^14 + X^15 + 3*X^16 + 2*X^17 + X^18 + X^19 + 2*X^20 + X^21) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21):R).natDegree=21 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17):R).natDegree=17 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17):R)-1).natDegree=17 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (1 + X))^2=mk (1 + X^2) := by
  apply mk_pow_of_identity P _ _ 0 (X); unfold P; ring
lemma g_pow1 : (mk (1 + X))^2=mk (1 + X^2) := by change (mk (1 + X))^(1*2)=mk (1 + X^2); rw [pow_mul,pow_one,g_sq1]
lemma g_sq2 : (mk (1 + X^2))^2=mk (1 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X^2); unfold P; ring
lemma g_mul2 : mk (1 + X^4)*mk (1 + X)=mk (1 + X + X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow2_even : (mk (1 + X))^4=mk (1 + X^4) := by change (mk (1 + X))^(2*2)=mk (1 + X^4); rw [pow_mul,g_pow1,g_sq2]
lemma g_pow2 : (mk (1 + X))^5=mk (1 + X + X^4 + X^5) := by change (mk (1 + X))^(4+1)=mk (1 + X + X^4 + X^5); rw [pow_succ,g_pow2_even,g_mul2]
lemma g_sq3 : (mk (1 + X + X^4 + X^5))^2=mk (1 + X^2 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ 0 (X + X^4 + 2*X^5 + X^6 + X^9); unfold P; ring
lemma g_mul3 : mk (1 + X^2 + X^8 + X^10)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow3_even : (mk (1 + X))^10=mk (1 + X^2 + X^8 + X^10) := by change (mk (1 + X))^(5*2)=mk (1 + X^2 + X^8 + X^10); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (1 + X))^11=mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X))^(10+1)=mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11))^2=mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 + 2*X^3 + X^4 + X^5 + X^8 + 2*X^9 + 3*X^10 + 4*X^11 + 3*X^12 + 2*X^13 + X^14 + X^17 + X^18 + 2*X^19 + X^20 + X^21); unfold P; ring
lemma g_pow4 : (mk (1 + X))^22=mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20) := by change (mk (1 + X))^(11*2)=mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20); rw [pow_mul,g_pow3,g_sq4]
lemma g_sq5 : (mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20))^2=mk (X^2 + X^4 + X^8 + X^10 + X^11 + X^12 + X^14 + X^15 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^10 + X^14 + X^18) (X^3 + X^5 + X^6 + X^7 + X^8 - X^11 - X^14 - X^15 + X^17 + 2*X^20 + X^21 + 3*X^22 + 2*X^24 + X^26 + X^34 + X^36 + X^38); unfold P; ring
lemma g_pow5 : (mk (1 + X))^44=mk (X^2 + X^4 + X^8 + X^10 + X^11 + X^12 + X^14 + X^15 + X^18 + X^19) := by change (mk (1 + X))^(22*2)=mk (X^2 + X^4 + X^8 + X^10 + X^11 + X^12 + X^14 + X^15 + X^18 + X^19); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (X^2 + X^4 + X^8 + X^10 + X^11 + X^12 + X^14 + X^15 + X^18 + X^19))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^14 + X^15 + X^17 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^8 + X^14 + X^16) (- 1 - X - X^2 - X^3 - X^7 - X^9 + X^10 + 2*X^12 + X^13 + X^14 + 2*X^16 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 3*X^23 + X^24 + 2*X^25 + 3*X^26 + 2*X^27 + X^28 + 3*X^29 + 2*X^30 + X^31 + X^32 + 2*X^33 + X^34 + X^37); unfold P; ring
lemma g_mul6 : mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^14 + X^15 + X^17 + X^20)*mk (1 + X)=mk (1 + X^5 + X^6 + X^8 + X^9 + X^10 + X^14 + X^16 + X^17 + X^18 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^7 + X^15); unfold P; ring
lemma g_pow6_even : (mk (1 + X))^88=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^14 + X^15 + X^17 + X^20) := by change (mk (1 + X))^(44*2)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^14 + X^15 + X^17 + X^20); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (1 + X))^89=mk (1 + X^5 + X^6 + X^8 + X^9 + X^10 + X^14 + X^16 + X^17 + X^18 + X^20 + X^21) := by change (mk (1 + X))^(88+1)=mk (1 + X^5 + X^6 + X^8 + X^9 + X^10 + X^14 + X^16 + X^17 + X^18 + X^20 + X^21); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_sq7 : (mk (1 + X^5 + X^6 + X^8 + X^9 + X^10 + X^14 + X^16 + X^17 + X^18 + X^20 + X^21))^2=mk (1 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^16 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^10 + X^12 + X^14 + X^18 + X^20) (X^5 - X^7 + X^8 + X^9 + X^10 + 2*X^14 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + 2*X^20 + X^21 + 3*X^22 + 3*X^23 + 3*X^24 + 3*X^25 + 5*X^26 + 3*X^27 + 2*X^28 + 2*X^29 + 3*X^30 + 2*X^31 + X^32 + X^33 + 2*X^34 + 2*X^35 + X^36 + 2*X^37 + 2*X^38 + X^39 + X^41); unfold P; ring
lemma g_pow7 : (mk (1 + X))^178=mk (1 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^16 + X^19 + X^21) := by change (mk (1 + X))^(89*2)=mk (1 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^16 + X^19 + X^21); rw [pow_mul,g_pow6,g_sq7]
lemma g_sq8 : (mk (1 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15 + X^16 + X^19 + X^21))^2=mk (X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^6 + X^8 + X^10 + X^16 + X^20) (- X - X^4 - X^5 - X^8 - X^9 - X^10 + 2*X^13 + X^14 + X^15 + X^18 + 2*X^19 + X^20 + 2*X^21 + 2*X^22 + X^23 + X^24 + 2*X^25 + 2*X^26 + 3*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + X^31 + 2*X^32 + X^33 + 2*X^34 + 2*X^35 + X^36 + X^37 + X^40); unfold P; ring
lemma g_pow8 : (mk (1 + X))^356=mk (X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^20 + X^21) := by change (mk (1 + X))^(178*2)=mk (X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^20 + X^21); rw [pow_mul,g_pow7,g_sq8]
lemma g_sq9 : (mk (X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^20 + X^21))^2=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^16 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^10 + X^12 + X^18 + X^20) (- 1 - X - X^3 + X^5 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + 5*X^15 + 4*X^16 + 5*X^17 + 5*X^18 + 3*X^19 + 4*X^20 + 5*X^21 + 5*X^22 + 4*X^23 + 4*X^24 + 5*X^25 + 5*X^26 + 4*X^27 + 4*X^28 + 3*X^29 + 3*X^30 + 3*X^31 + 2*X^32 + 2*X^33 + X^34 + X^35 + X^36 + 2*X^37 + X^38 + X^41); unfold P; ring
lemma g_pow9 : (mk (1 + X))^712=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^16 + X^19 + X^21) := by change (mk (1 + X))^(356*2)=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^16 + X^19 + X^21); rw [pow_mul,g_pow8,g_sq9]
lemma g_sq10 : (mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^16 + X^19 + X^21))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^17 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^6 + X^10 + X^16 + X^20) (X^3 - X^5 + X^6 + X^7 + 2*X^8 + 2*X^9 + X^11 + X^12 + 2*X^13 + 4*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + 4*X^19 + 2*X^20 + 2*X^21 + 4*X^22 + X^23 + 3*X^24 + 2*X^25 + X^26 + 4*X^27 + X^28 + 2*X^29 + 2*X^30 + 2*X^32 + X^33 + X^34 + 2*X^35 + X^37 + X^40); unfold P; ring
lemma g_pow10 : (mk (1 + X))^1424=mk (X + X^2 + X^4 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^17 + X^20 + X^21) := by change (mk (1 + X))^(712*2)=mk (X + X^2 + X^4 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^17 + X^20 + X^21); rw [pow_mul,g_pow9,g_sq10]
lemma g_sq11 : (mk (X + X^2 + X^4 + X^5 + X^7 + X^10 + X^11 + X^12 + X^14 + X^17 + X^20 + X^21))^2=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^18 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^12 + X^18 + X^20) (- 1 - X + X^5 + X^6 + X^8 + 2*X^9 + 2*X^11 + 2*X^12 + X^13 + 2*X^14 + 3*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 3*X^21 + 4*X^22 + 2*X^23 + 3*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + 2*X^28 + X^29 + X^30 + 3*X^31 + 2*X^32 + X^33 + X^34 + X^35 + X^37 + X^38 + X^41); unfold P; ring
lemma g_mul11 : mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^18 + X^19 + X^21)*mk (1 + X)=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^12 + X^15 + X^18 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^4 + X^7 + X^8 + X^13 + X^14 + X^19); unfold P; ring
lemma g_pow11_even : (mk (1 + X))^2848=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^18 + X^19 + X^21) := by change (mk (1 + X))^(1424*2)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^18 + X^19 + X^21); rw [pow_mul,g_pow10,g_sq11]
lemma g_pow11 : (mk (1 + X))^2849=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^12 + X^15 + X^18 + X^20 + X^21) := by change (mk (1 + X))^(2848+1)=mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^12 + X^15 + X^18 + X^20 + X^21); rw [pow_succ,g_pow11_even,g_mul11]
lemma g_sq12 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^12 + X^15 + X^18 + X^20 + X^21))^2=mk (1 + X + X^3 + X^4 + X^6 + X^8 + X^9 + X^10 + X^12 + X^14 + X^15 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^8 + X^14 + X^18 + X^20) (- 1 - X + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^10 + 3*X^11 + 3*X^12 + 3*X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 3*X^17 + 2*X^18 + X^19 + 3*X^20 + 4*X^21 + 3*X^22 + 4*X^23 + 3*X^24 + 2*X^25 + 3*X^26 + 3*X^27 + X^28 + 2*X^29 + 3*X^30 + 2*X^31 + 2*X^32 + 2*X^33 + X^35 + X^36 + X^38 + X^39 + X^41); unfold P; ring
lemma g_pow12 : (mk (1 + X))^5698=mk (1 + X + X^3 + X^4 + X^6 + X^8 + X^9 + X^10 + X^12 + X^14 + X^15 + X^19 + X^21) := by change (mk (1 + X))^(2849*2)=mk (1 + X + X^3 + X^4 + X^6 + X^8 + X^9 + X^10 + X^12 + X^14 + X^15 + X^19 + X^21); rw [pow_mul,g_pow11,g_sq12]
lemma g_sq13 : (mk (1 + X + X^3 + X^4 + X^6 + X^8 + X^9 + X^10 + X^12 + X^14 + X^15 + X^19 + X^21))^2=mk (1 + X^3 + X^7 + X^9 + X^12 + X^17 + X^18 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6 + X^8 + X^16 + X^20) (X + 2*X^4 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + 3*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + 4*X^15 + 3*X^16 + X^17 + 4*X^18 + 3*X^19 + 3*X^20 + 2*X^21 + 4*X^22 + 3*X^23 + 3*X^24 + 3*X^25 + X^26 + 3*X^27 + X^28 + 3*X^29 + X^30 + 2*X^31 + 2*X^33 + X^34 + X^35 + X^36 + X^40); unfold P; ring
lemma g_mul13 : mk (1 + X^3 + X^7 + X^9 + X^12 + X^17 + X^18 + X^21)*mk (1 + X)=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^17 + X^19 + X^21) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^18); unfold P; ring
lemma g_pow13_even : (mk (1 + X))^11396=mk (1 + X^3 + X^7 + X^9 + X^12 + X^17 + X^18 + X^21) := by change (mk (1 + X))^(5698*2)=mk (1 + X^3 + X^7 + X^9 + X^12 + X^17 + X^18 + X^21); rw [pow_mul,g_pow12,g_sq13]
lemma g_pow13 : (mk (1 + X))^11397=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^17 + X^19 + X^21) := by change (mk (1 + X))^(11396+1)=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^17 + X^19 + X^21); rw [pow_succ,g_pow13_even,g_mul13]
lemma g_sq14 : (mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^17 + X^19 + X^21))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^13 + X^14 + X^17 + X^18 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^12 + X^16 + X^20) (- X^2 - X^3 - X^4 - X^5 + X^7 + X^10 + 2*X^11 + X^12 + X^13 + X^14 + 2*X^15 + 3*X^16 + 2*X^17 + X^18 + 2*X^19 + 3*X^20 + 2*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + 2*X^28 + 3*X^29 + 2*X^30 + 2*X^31 + X^32 + X^33 + X^34 + X^36 + X^38 + X^40); unfold P; ring
lemma g_mul14 : mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^13 + X^14 + X^17 + X^18 + X^21)*mk (1 + X)=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^12 + X^15 + X^17 + X^19 + X^21) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X + X^3 + X^4 + X^5 + X^6 + X^13 + X^14 + X^18); unfold P; ring
lemma g_pow14_even : (mk (1 + X))^22794=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^13 + X^14 + X^17 + X^18 + X^21) := by change (mk (1 + X))^(11397*2)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^12 + X^13 + X^14 + X^17 + X^18 + X^21); rw [pow_mul,g_pow13,g_sq14]
lemma g_pow14 : (mk (1 + X))^22795=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^12 + X^15 + X^17 + X^19 + X^21) := by change (mk (1 + X))^(22794+1)=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^12 + X^15 + X^17 + X^19 + X^21); rw [pow_succ,g_pow14_even,g_mul14]
lemma g_sq15 : (mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^12 + X^15 + X^17 + X^19 + X^21))^2=mk (1 + X^3 + X^4 + X^8 + X^9 + X^12 + X^13 + X^14 + X^17 + X^18 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^8 + X^12 + X^16 + X^20) (X + X^2 + X^7 + X^8 + 2*X^9 + 2*X^10 + X^11 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + 3*X^19 + X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + X^25 + 2*X^26 + 2*X^27 + 2*X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^33 + X^34 + 2*X^36 + X^38 + X^40); unfold P; ring
lemma g_pow15 : (mk (1 + X))^45590=mk (1 + X^3 + X^4 + X^8 + X^9 + X^12 + X^13 + X^14 + X^17 + X^18 + X^20 + X^21) := by change (mk (1 + X))^(22795*2)=mk (1 + X^3 + X^4 + X^8 + X^9 + X^12 + X^13 + X^14 + X^17 + X^18 + X^20 + X^21); rw [pow_mul,g_pow14,g_sq15]
lemma g_sq16 : (mk (1 + X^3 + X^4 + X^8 + X^9 + X^12 + X^13 + X^14 + X^17 + X^18 + X^20 + X^21))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^12 + X^14 + X^18 + X^20) (- X^2 - X^5 + X^8 + X^9 + X^11 + 2*X^12 + X^13 + 2*X^16 + 4*X^17 + 2*X^18 - X^19 + 2*X^20 + 4*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 3*X^25 + 3*X^26 + 2*X^27 + X^28 + 3*X^29 + 3*X^30 + 2*X^31 + 2*X^32 + 2*X^33 + 2*X^34 + 2*X^35 + X^37 + 2*X^38 + X^39 + X^41); unfold P; ring
lemma g_pow16 : (mk (1 + X))^91180=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20 + X^21) := by change (mk (1 + X))^(45590*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20 + X^21); rw [pow_mul,g_pow15,g_sq16]
lemma g_sq17 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20 + X^21))^2=mk (1 + X^2 + X^3 + X^5 + X^7 + X^9 + X^11 + X^14 + X^17 + X^18 + X^19 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8 + X^10 + X^16 + X^18 + X^20) (X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^10 + X^11 + 3*X^12 + 2*X^13 + 2*X^14 + 4*X^15 + 4*X^16 + 3*X^17 + 3*X^18 + 4*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 5*X^23 + 4*X^24 + 3*X^25 + 3*X^26 + 4*X^27 + 4*X^28 + 3*X^29 + X^30 + 2*X^31 + 2*X^32 + 3*X^33 + 3*X^34 + 3*X^35 + 2*X^36 + X^37 + X^39 + X^40 + X^41); unfold P; ring
lemma g_mul17 : mk (1 + X^2 + X^3 + X^5 + X^7 + X^9 + X^11 + X^14 + X^17 + X^18 + X^19 + X^20 + X^21)*mk (1 + X)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^3 + X^18 + X^19 + X^20 + X^21); unfold P; ring
lemma g_pow17_even : (mk (1 + X))^182360=mk (1 + X^2 + X^3 + X^5 + X^7 + X^9 + X^11 + X^14 + X^17 + X^18 + X^19 + X^20 + X^21) := by change (mk (1 + X))^(91180*2)=mk (1 + X^2 + X^3 + X^5 + X^7 + X^9 + X^11 + X^14 + X^17 + X^18 + X^19 + X^20 + X^21); rw [pow_mul,g_pow16,g_sq17]
lemma g_pow17 : (mk (1 + X))^182361=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17) := by change (mk (1 + X))^(182360+1)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17); rw [pow_succ,g_pow17_even,g_mul17]
lemma g_final : (mk (1 + X))^182361=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17) := g_pow17
lemma z_sq1 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^2=mk (X^2 + X^3 + X^4 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^17 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^8 + X^10 + X^12 + X^16 + X^18 + X^20) (- X^2 - X^3 + X^5 + X^7 - X^9 + X^10 + X^11 + X^12 + X^13 + 2*X^14 + 2*X^15 + 2*X^17 + 3*X^18 + 2*X^19 + 3*X^20 + 2*X^21 + 4*X^22 + 3*X^23 + 4*X^24 + 4*X^25 + 3*X^26 + 3*X^27 + 3*X^28 + 4*X^29 + 2*X^30 + 3*X^31 + 2*X^32 + 2*X^33 + X^34 + 2*X^35 + 3*X^36 + 2*X^37 + X^38 + X^39 + X^40 + X^41); unfold P; ring
lemma z_pow1 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^2=mk (X^2 + X^3 + X^4 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^17 + X^19 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(1*2)=mk (X^2 + X^3 + X^4 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^17 + X^19 + X^21); rw [pow_mul,pow_one,z_sq1]
lemma z_sq2 : (mk (X^2 + X^3 + X^4 + X^6 + X^8 + X^9 + X^11 + X^12 + X^13 + X^17 + X^19 + X^21))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^13 + X^17 + X^18 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^12 + X^16 + X^20) (- 1 - X - X^2 - X^3 + X^6 + X^7 + X^8 + X^9 + 2*X^10 + 2*X^11 + 2*X^12 + X^13 + 3*X^14 + 4*X^15 + 2*X^16 + 2*X^17 + X^18 + 3*X^19 + 2*X^20 + 3*X^21 + 2*X^22 + 4*X^23 + 2*X^24 + 4*X^25 + X^26 + 2*X^27 + 2*X^28 + 2*X^29 + 3*X^30 + X^31 + 2*X^32 + X^33 + X^34 + X^36 + X^38 + X^40); unfold P; ring
lemma z_mul2 : mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^13 + X^17 + X^18 + X^20 + X^21)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (X^2 + X^4 + X^7 + X^8 + X^10 + X^13) := by
  apply mk_mul_of_identity P _ _ _ (X^4 + X^7 + X^9 + X^10 + X^12 + X^14 + X^16 + X^20) (X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + 2*X^11 + X^12 + X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 3*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 4*X^22 + 4*X^23 + 2*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + X^32 + 2*X^33 + X^34 + X^35 + X^36 + 2*X^37 + X^38 + X^39 + X^40 + X^41); unfold P; ring
lemma z_pow2_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^4=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^13 + X^17 + X^18 + X^20 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(2*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^13 + X^17 + X^18 + X^20 + X^21); rw [pow_mul,z_pow1,z_sq2]
lemma z_pow2 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^5=mk (X^2 + X^4 + X^7 + X^8 + X^10 + X^13) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(4+1)=mk (X^2 + X^4 + X^7 + X^8 + X^10 + X^13); rw [pow_succ,z_pow2_even,z_mul2]
lemma z_sq3 : (mk (X^2 + X^4 + X^7 + X^8 + X^10 + X^13))^2=mk (X^5 + X^8 + X^14 + X^16 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^4) (- X^5 + X^6 + X^9 + X^10 + X^11 + 2*X^12 + X^14 + 2*X^15 + 2*X^17 + X^18 + X^20 + X^21 + X^23); unfold P; ring
lemma z_mul3 : mk (X^5 + X^8 + X^14 + X^16 + X^20)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (1 + X^2 + X^4 + X^7 + X^11 + X^12 + X^15 + X^20) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^17 + X^18 + X^19) (- 1 - X - X^2 - X^4 - X^5 - X^6 - X^7 + X^10 - X^12 + X^16 + X^17 + X^21 + X^22 + X^23 + 2*X^24 + 2*X^25 + X^26 + X^28 + X^29 + X^30 + X^31 + X^32 + X^33 + X^35 + X^36 + X^37); unfold P; ring
lemma z_pow3_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^10=mk (X^5 + X^8 + X^14 + X^16 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(5*2)=mk (X^5 + X^8 + X^14 + X^16 + X^20); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^11=mk (1 + X^2 + X^4 + X^7 + X^11 + X^12 + X^15 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(10+1)=mk (1 + X^2 + X^4 + X^7 + X^11 + X^12 + X^15 + X^20); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (1 + X^2 + X^4 + X^7 + X^11 + X^12 + X^15 + X^20))^2=mk (X + X^2 + X^3 + X^4 + X^9 + X^14 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^8 + X^18) (- X - X^3 + X^4 + X^6 + X^7 + 2*X^11 + X^12 + X^13 + X^14 + 2*X^15 + X^16 + X^17 + X^19 + X^20 + 2*X^22 + X^23 + X^24 + X^26 + 2*X^27 + X^31 + X^32 + X^35); unfold P; ring
lemma z_pow4 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^22=mk (X + X^2 + X^3 + X^4 + X^9 + X^14 + X^18 + X^19) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(11*2)=mk (X + X^2 + X^3 + X^4 + X^9 + X^14 + X^18 + X^19); rw [pow_mul,z_pow3,z_sq4]
lemma z_sq5 : (mk (X + X^2 + X^3 + X^4 + X^9 + X^14 + X^18 + X^19))^2=mk (X^2 + X^4 + X^7 + X^8 + X^14 + X^15 + X^16 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^14 + X^16) (X^3 + X^4 + 2*X^5 + X^6 + X^10 + X^11 + X^12 + X^13 - X^14 + X^18 + X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^27 + X^28 + X^32 + X^33 + X^37); unfold P; ring
lemma z_pow5 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^44=mk (X^2 + X^4 + X^7 + X^8 + X^14 + X^15 + X^16 + X^17 + X^18) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(22*2)=mk (X^2 + X^4 + X^7 + X^8 + X^14 + X^15 + X^16 + X^17 + X^18); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (X^2 + X^4 + X^7 + X^8 + X^14 + X^15 + X^16 + X^17 + X^18))^2=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^8 + X^10 + X^12 + X^14) (- X^7 - X^13 + X^16 + X^17 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + X^29 + X^30 + 2*X^31 + 2*X^32 + 2*X^33 + X^34 + X^35); unfold P; ring
lemma z_mul6 : mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^8 + X^9 + X^10 + X^11 + X^15) (- 1 - X - X^3 - X^4 - X^10 + X^12 + X^13 + 2*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 3*X^21 + 2*X^22 + 3*X^23 + 3*X^24 + 3*X^25 + 3*X^26 + 3*X^27 + 3*X^28 + 2*X^29 + 2*X^30 + 2*X^31 + 2*X^32 + X^33 + X^34 + X^35 + X^36); unfold P; ring
lemma z_pow6_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^88=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(44*2)=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^89=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^20 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(88+1)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^20 + X^21); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_sq7 : (mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^20 + X^21))^2=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^14 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^18 + X^20) (X + X^4 + X^6 + 2*X^7 + X^8 + 2*X^9 + 4*X^10 + 2*X^11 + 2*X^12 + 5*X^13 + 3*X^14 + 3*X^15 + 4*X^16 + 3*X^17 + 2*X^18 + 2*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + X^28 + X^29 + 2*X^30 + X^31 + X^32 + 2*X^33 + 2*X^34 + X^35 + X^41); unfold P; ring
lemma z_pow7 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^178=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^14 + X^19 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(89*2)=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^14 + X^19 + X^21); rw [pow_mul,z_pow6,z_sq7]
lemma z_sq8 : (mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^12 + X^14 + X^19 + X^21))^2=mk (1 + X^2 + X^3 + X^7 + X^8 + X^10 + X^14 + X^17 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6 + X^16 + X^20) (- X^2 + X^4 + X^5 + X^7 + 2*X^8 + X^9 + X^10 + 2*X^11 + 3*X^12 + X^13 + X^14 + 2*X^15 + X^16 + X^17 + X^18 + 3*X^19 + X^21 + 2*X^22 + X^23 + 2*X^24 + X^25 + 3*X^26 + X^27 + X^28 + X^29 + X^31 + 2*X^33 + X^35 + X^40); unfold P; ring
lemma z_pow8 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^356=mk (1 + X^2 + X^3 + X^7 + X^8 + X^10 + X^14 + X^17 + X^20 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(178*2)=mk (1 + X^2 + X^3 + X^7 + X^8 + X^10 + X^14 + X^17 + X^20 + X^21); rw [pow_mul,z_pow7,z_sq8]
lemma z_sq9 : (mk (1 + X^2 + X^3 + X^7 + X^8 + X^10 + X^14 + X^17 + X^20 + X^21))^2=mk (1 + X^4 + X^7 + X^12 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^12 + X^18 + X^20) (X^2 + X^3 + X^5 + X^8 + X^9 + 3*X^10 + X^11 + X^14 + X^15 + X^16 + 3*X^17 + 2*X^20 + X^21 + 2*X^22 + 2*X^23 + 3*X^24 + X^25 + 2*X^27 + 2*X^28 + X^29 + X^30 + 2*X^31 + X^34 + X^35 + X^37 + X^38 + X^41); unfold P; ring
lemma z_pow9 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^712=mk (1 + X^4 + X^7 + X^12 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(356*2)=mk (1 + X^4 + X^7 + X^12 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21); rw [pow_mul,z_pow8,z_sq9]
lemma z_sq10 : (mk (1 + X^4 + X^7 + X^12 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^15 + X^16 + X^17 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^10 + X^14 + X^16 + X^20) (- X^2 - X^3 - X^5 - X^6 - X^10 + X^12 + X^13 + X^14 - X^15 + X^16 + 2*X^18 + 2*X^19 + X^20 + X^21 + X^22 + 2*X^23 + 3*X^25 + 2*X^26 + X^27 + 2*X^28 + X^29 + 2*X^30 + 2*X^31 + 2*X^32 + 2*X^33 + 2*X^34 + 2*X^35 + 2*X^37 + X^39 + X^40); unfold P; ring
lemma z_pow10 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^1424=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^15 + X^16 + X^17 + X^20 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(712*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^15 + X^16 + X^17 + X^20 + X^21); rw [pow_mul,z_pow9,z_sq10]
lemma z_sq11 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^11 + X^15 + X^16 + X^17 + X^20 + X^21))^2=mk (X + X^4 + X^6 + X^9 + X^11 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X^8 + X^10 + X^12 + X^18 + X^20) (- X + X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 3*X^8 + 2*X^9 + 4*X^10 + 3*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + 4*X^15 + 3*X^16 + 4*X^17 + 3*X^18 + 3*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 5*X^23 + 4*X^24 + 4*X^25 + 4*X^26 + 4*X^27 + 3*X^28 + X^29 + X^30 + 3*X^31 + 2*X^32 + X^33 + X^35 + 2*X^36 + 2*X^37 + X^38 + X^41); unfold P; ring
lemma z_mul11 : mk (X + X^4 + X^6 + X^9 + X^11 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (1 + X^2 + X^4 + X^5 + X^10 + X^11 + X^12 + X^13 + X^14 + X^18) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4 + X^7 + X^9 + X^10 + X^11 + X^14 + X^15 + X^16 + X^19 + X^20) (- 1 - X - X^2 - X^4 - X^5 + X^6 + X^9 - X^10 + X^13 + X^14 + 2*X^16 + X^17 + 2*X^18 + 2*X^19 + X^20 + 4*X^21 + 2*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 3*X^26 + 2*X^27 + 3*X^28 + 2*X^29 + 3*X^30 + 2*X^31 + X^32 + 2*X^33 + 2*X^34 + 2*X^35 + X^36 + X^37 + X^38 + X^39 + X^40); unfold P; ring
lemma z_pow11_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^2848=mk (X + X^4 + X^6 + X^9 + X^11 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(1424*2)=mk (X + X^4 + X^6 + X^9 + X^11 + X^13 + X^14 + X^16 + X^18 + X^19 + X^21); rw [pow_mul,z_pow10,z_sq11]
lemma z_pow11 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^2849=mk (1 + X^2 + X^4 + X^5 + X^10 + X^11 + X^12 + X^13 + X^14 + X^18) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(2848+1)=mk (1 + X^2 + X^4 + X^5 + X^10 + X^11 + X^12 + X^13 + X^14 + X^18); rw [pow_succ,z_pow11_even,z_mul11]
lemma z_sq12 : (mk (1 + X^2 + X^4 + X^5 + X^10 + X^11 + X^12 + X^13 + X^14 + X^18))^2=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^10 + X^14 + X^15 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^6 + X^14) (- X - X^3 + X^4 + X^9 + X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 2*X^17 + 3*X^18 + X^19 + X^20 + X^21 + 2*X^22 + 3*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27 + X^28 + X^29 + X^30 + X^31 + X^32); unfold P; ring
lemma z_pow12 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^5698=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^10 + X^14 + X^15 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(2849*2)=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^10 + X^14 + X^15 + X^20); rw [pow_mul,z_pow11,z_sq12]
lemma z_sq13 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^10 + X^14 + X^15 + X^20))^2=mk (X^2 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^8 + X^18) (X^3 + X^4 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 2*X^12 + 3*X^13 + X^14 + 3*X^15 + 3*X^16 + 3*X^17 + X^18 + 2*X^20 + 3*X^21 + 3*X^22 + 2*X^23 + X^24 + 2*X^25 + X^26 + X^27 + X^28 + X^29 + X^30 + X^34 + X^35); unfold P; ring
lemma z_mul13 : mk (X^2 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^19 + X^20)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^10 + X^13 + X^15 + X^16 + X^17 + X^21) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^17 + X^19) (- 1 - X - X^2 - X^8 + X^11 + 2*X^12 + X^14 + X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 4*X^24 + 3*X^25 + 3*X^26 + 3*X^27 + 4*X^28 + 3*X^29 + 2*X^30 + 2*X^31 + X^32 + 2*X^33 + X^34 + 2*X^35 + X^36 + X^37 + X^38 + X^39 + X^40); unfold P; ring
lemma z_pow13_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^11396=mk (X^2 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^19 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(5698*2)=mk (X^2 + X^4 + X^7 + X^8 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^19 + X^20); rw [pow_mul,z_pow12,z_sq13]
lemma z_pow13 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^11397=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^10 + X^13 + X^15 + X^16 + X^17 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(11396+1)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^10 + X^13 + X^15 + X^16 + X^17 + X^21); rw [pow_succ,z_pow13_even,z_mul13]
lemma z_sq14 : (mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^10 + X^13 + X^15 + X^16 + X^17 + X^21))^2=mk (1 + X^5 + X^9 + X^11 + X^13 + X^14 + X^21) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^8 + X^10 + X^12 + X^20) (X^2 + X^4 + 2*X^6 + 2*X^7 + X^8 + X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14 + 3*X^15 + 2*X^16 + 4*X^17 + 2*X^18 + 3*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 4*X^23 + X^24 + 2*X^25 + 2*X^26 + 2*X^27 + 2*X^28 + X^29 + X^30 + 2*X^31 + X^32 + X^33 + X^34 + X^36 + X^37 + X^38); unfold P; ring
lemma z_mul14 : mk (1 + X^5 + X^9 + X^11 + X^13 + X^14 + X^21)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (1 + X + X^2 + X^5 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^17 + X^18 + X^20) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11 + X^13 + X^14 + X^15 + X^16 + X^18 + X^19 + X^20) (- 1 - X - X^4 - X^5 - X^6 - X^9 + X^16 + X^17 + X^19 + 2*X^21 + X^22 + 2*X^23 + 2*X^24 + X^25 + 2*X^26 + X^28 + 2*X^29 + 2*X^30 + X^31 + X^32 + X^33 + X^34); unfold P; ring
lemma z_pow14_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^22794=mk (1 + X^5 + X^9 + X^11 + X^13 + X^14 + X^21) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(11397*2)=mk (1 + X^5 + X^9 + X^11 + X^13 + X^14 + X^21); rw [pow_mul,z_pow13,z_sq14]
lemma z_pow14 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^22795=mk (1 + X + X^2 + X^5 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^17 + X^18 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(22794+1)=mk (1 + X + X^2 + X^5 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^17 + X^18 + X^20); rw [pow_succ,z_pow14_even,z_mul14]
lemma z_sq15 : (mk (1 + X + X^2 + X^5 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^17 + X^18 + X^20))^2=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8 + X^12 + X^14 + X^18) (X + X^2 + X^9 + 3*X^10 + 2*X^11 + X^12 + 2*X^13 + 3*X^14 + 3*X^15 + 2*X^16 + 4*X^17 + 4*X^18 + 3*X^19 + 4*X^20 + 3*X^21 + 5*X^22 + 4*X^23 + 2*X^24 + 4*X^25 + 3*X^26 + 4*X^27 + 3*X^28 + 3*X^29 + 3*X^30 + 2*X^31 + 3*X^32 + 2*X^33 + X^34 + 2*X^35 + X^37 + X^38); unfold P; ring
lemma z_pow15 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^45590=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(22795*2)=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20); rw [pow_mul,z_pow14,z_sq15]
lemma z_sq16 : (mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^19 + X^20))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8 + X^10 + X^16 + X^18) (- X^2 - X^4 + X^6 + X^8 + X^9 + 2*X^10 + X^11 + 3*X^12 + 4*X^13 + 3*X^14 + 5*X^15 + 4*X^16 + 3*X^17 + 4*X^18 + 5*X^19 + 5*X^20 + 5*X^21 + 6*X^22 + 5*X^23 + 4*X^24 + 5*X^25 + 4*X^26 + 4*X^27 + 4*X^28 + 4*X^29 + 2*X^30 + 2*X^31 + 2*X^32 + 2*X^33 + 2*X^34 + 2*X^35 + X^36 + X^39); unfold P; ring
lemma z_pow16 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^91180=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^19 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(45590*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^19 + X^20); rw [pow_mul,z_pow15,z_sq16]
lemma z_sq17 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^19 + X^20))^2=mk (X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^17 + X^19) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^12 + X^16 + X^18) (- X + X^4 + 2*X^5 + X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 2*X^10 + 4*X^11 + 3*X^12 + 2*X^13 + 4*X^14 + 3*X^15 + 4*X^16 + 3*X^17 + 2*X^18 + 4*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 3*X^25 + 3*X^26 + 2*X^27 + 3*X^28 + 2*X^29 + X^30 + 3*X^31 + X^32 + X^33 + X^34 + X^36 + X^37 + X^39); unfold P; ring
lemma z_mul17 : mk (X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^17 + X^19)*mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17 + X^18) (- X - X^2 - X^3 + X^5 + X^6 - X^8 + X^9 + X^10 + X^11 + 2*X^12 + 2*X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 3*X^20 + 3*X^21 + 5*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + 2*X^28 + 3*X^29 + X^30 + 2*X^31 + X^32 + 2*X^33 + 2*X^34 + X^35 + X^36 + X^38); unfold P; ring
lemma z_pow17_even : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^182360=mk (X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^17 + X^19) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(91180*2)=mk (X + X^2 + X^3 + X^4 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^17 + X^19); rw [pow_mul,z_pow16,z_sq17]
lemma z_pow17 : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^182361=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^(182360+1)=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20); rw [pow_succ,z_pow17_even,z_mul17]
lemma z_final : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^182361=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := z_pow17
lemma rm_sq1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^8 + X^12) (- 1 - X - X^2 - X^3 + X^8 + X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 3*X^13 + 4*X^14 + 4*X^15 + 5*X^16 + 5*X^17 + 4*X^18 + 6*X^19 + 4*X^20 + 5*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 3*X^25 + 3*X^26 + 2*X^27 + X^28 + 2*X^29 + X^31 + X^32); unfold P; ring
lemma rm_pow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(1*2)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20))^2=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^10 + X^14 + X^18) (X + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 3*X^10 + 2*X^11 + 2*X^12 + 4*X^13 + 3*X^14 + 2*X^15 + 5*X^16 + 4*X^17 + 3*X^18 + 3*X^19 + 5*X^20 + 3*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + X^28 + 2*X^29 + 2*X^30 + X^31 + X^32 + X^33 + 2*X^34 + X^36 + X^38); unfold P; ring
lemma rm_mul2 : mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^5 + X^6 + X^8 + X^11 + X^13 + X^14 + X^15) (- X - X^5 + X^7 + X^9 + 2*X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 4*X^17 + 2*X^18 + 4*X^19 + 3*X^20 + 3*X^21 + 4*X^22 + 2*X^23 + 3*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^34); unfold P; ring
lemma rm_pow2_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^4=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(2*2)=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_pow2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^5=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(4+1)=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18); rw [pow_succ,rm_pow2_even,rm_mul2]
lemma rm_sq3 : (mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18))^2=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^12 + X^14) (- 1 - X - X^3 + X^5 - X^7 + 2*X^9 + X^10 + X^12 + 2*X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 3*X^23 + 2*X^25 + 3*X^26 + X^27 + X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^35); unfold P; ring
lemma rm_mul3 : mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^13) (- 1 - X - X^4 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 3*X^12 + 2*X^13 + 3*X^14 + 4*X^15 + 3*X^16 + 4*X^17 + 5*X^18 + 3*X^19 + 5*X^20 + 4*X^21 + 4*X^22 + 4*X^23 + 4*X^24 + 3*X^25 + 2*X^26 + 3*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma rm_pow3_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^10=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(5*2)=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_pow3 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^11=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(10+1)=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19); rw [pow_succ,rm_pow3_even,rm_mul3]
lemma rm_sq4 : (mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19))^2=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^10 + X^12 + X^16) (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + 2*X^11 + 2*X^12 + X^13 + 2*X^14 + X^15 + X^16 + 2*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 3*X^21 + X^22 + 3*X^23 + X^24 + 2*X^26 + 2*X^27 + 2*X^28 + 2*X^29 + X^30 + X^31 + X^33 + X^35 + X^36); unfold P; ring
lemma rm_pow4 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^22=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(11*2)=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20); rw [pow_mul,rm_pow3,rm_sq4]
lemma rm_final : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^22=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := rm_pow4
lemma rk_sq1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^8 + X^12) (- 1 - X - X^2 - X^3 + X^8 + X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 3*X^13 + 4*X^14 + 4*X^15 + 5*X^16 + 5*X^17 + 4*X^18 + 6*X^19 + 4*X^20 + 5*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 3*X^25 + 3*X^26 + 2*X^27 + X^28 + 2*X^29 + X^31 + X^32); unfold P; ring
lemma rk_pow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^2=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(1*2)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10 + X^13 + X^14 + X^16 + X^18 + X^20))^2=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^10 + X^14 + X^18) (X + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 3*X^10 + 2*X^11 + 2*X^12 + 4*X^13 + 3*X^14 + 2*X^15 + 5*X^16 + 4*X^17 + 3*X^18 + 3*X^19 + 5*X^20 + 3*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + 3*X^27 + X^28 + 2*X^29 + 2*X^30 + X^31 + X^32 + X^33 + 2*X^34 + X^36 + X^38); unfold P; ring
lemma rk_mul2 : mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^5 + X^6 + X^8 + X^11 + X^13 + X^14 + X^15) (- X - X^5 + X^7 + X^9 + 2*X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 4*X^17 + 2*X^18 + 4*X^19 + 3*X^20 + 3*X^21 + 4*X^22 + 2*X^23 + 3*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^34); unfold P; ring
lemma rk_pow2_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^4=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(2*2)=mk (1 + X^2 + X^5 + X^7 + X^8 + X^10 + X^11 + X^12 + X^15 + X^19 + X^20); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^5=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(4+1)=mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_sq3 : (mk (X + X^4 + X^5 + X^8 + X^9 + X^11 + X^12 + X^14 + X^17 + X^18))^2=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^12 + X^14) (- 1 - X - X^3 + X^5 - X^7 + 2*X^9 + X^10 + X^12 + 2*X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 3*X^22 + 3*X^23 + 2*X^25 + 3*X^26 + X^27 + X^28 + 2*X^29 + X^30 + X^31 + X^32 + X^35); unfold P; ring
lemma rk_mul3 : mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^13) (- 1 - X - X^4 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 3*X^12 + 2*X^13 + 3*X^14 + 4*X^15 + 3*X^16 + 4*X^17 + 5*X^18 + 3*X^19 + 5*X^20 + 4*X^21 + 4*X^22 + 4*X^23 + 4*X^24 + 3*X^25 + 2*X^26 + 3*X^27 + 2*X^28 + 2*X^29 + 2*X^30 + X^31 + X^32 + X^33); unfold P; ring
lemma rk_pow3_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^10=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(5*2)=mk (1 + X + X^3 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^18); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^11=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(10+1)=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_sq4 : (mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^16 + X^17 + X^19))^2=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^10 + X^12 + X^16) (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + 2*X^11 + 2*X^12 + X^13 + 2*X^14 + X^15 + X^16 + 2*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 3*X^21 + X^22 + 3*X^23 + X^24 + 2*X^26 + 2*X^27 + 2*X^28 + 2*X^29 + X^30 + X^31 + X^33 + X^35 + X^36); unfold P; ring
lemma rk_mul4 : mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^8 + X^11 + X^13 + X^15) (- 1 - X - X^2 + X^5 + X^6 + X^7 + X^8 + X^9 + 2*X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + 3*X^16 + 3*X^17 + 5*X^18 + 4*X^19 + 4*X^20 + 4*X^21 + 4*X^22 + 3*X^23 + 3*X^24 + 4*X^25 + 3*X^26 + 3*X^27 + 3*X^28 + 2*X^29 + X^30 + 2*X^31 + X^32 + X^34); unfold P; ring
lemma rk_pow4_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^22=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(11*2)=mk (X + X^3 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20); rw [pow_mul,rk_pow3,rk_sq4]
lemma rk_pow4 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^23=mk (1) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(22+1)=mk (1); rw [pow_succ,rk_pow4_even,rk_mul4]
lemma rk_final : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^23=mk (1) := rk_pow4
lemma gp0 : (mk (1 + X))^0=mk 1 := by simp
lemma gp1 : (mk (1 + X))^1=mk (1 + X) := by simp
lemma gpstep2 : mk (1 + X)*mk (1 + X)=mk (1 + X^2) := by
  apply mk_mul_of_identity P _ _ _ 0 (X); unfold P; ring
lemma gp2 : (mk (1 + X))^2=mk (1 + X^2) := by change (mk (1 + X))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (1 + X^2)*mk (1 + X)=mk (1 + X + X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp3 : (mk (1 + X))^3=mk (1 + X + X^2 + X^3) := by change (mk (1 + X))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (1 + X + X^2 + X^3)*mk (1 + X)=mk (1 + X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3); unfold P; ring
lemma gp4 : (mk (1 + X))^4=mk (1 + X^4) := by change (mk (1 + X))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (1 + X^4)*mk (1 + X)=mk (1 + X + X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp5 : (mk (1 + X))^5=mk (1 + X + X^4 + X^5) := by change (mk (1 + X))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (1 + X + X^4 + X^5)*mk (1 + X)=mk (1 + X^2 + X^4 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^5); unfold P; ring
lemma gp6 : (mk (1 + X))^6=mk (1 + X^2 + X^4 + X^6) := by change (mk (1 + X))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (1 + X^2 + X^4 + X^6)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp7 : (mk (1 + X))^7=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7) := by change (mk (1 + X))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7)*mk (1 + X)=mk (1 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7); unfold P; ring
lemma gp8 : (mk (1 + X))^8=mk (1 + X^8) := by change (mk (1 + X))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (1 + X^8)*mk (1 + X)=mk (1 + X + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp9 : (mk (1 + X))^9=mk (1 + X + X^8 + X^9) := by change (mk (1 + X))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (1 + X + X^8 + X^9)*mk (1 + X)=mk (1 + X^2 + X^8 + X^10) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^9); unfold P; ring
lemma gp10 : (mk (1 + X))^10=mk (1 + X^2 + X^8 + X^10) := by change (mk (1 + X))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (1 + X^2 + X^8 + X^10)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp11 : (mk (1 + X))^11=mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11)*mk (1 + X)=mk (1 + X^4 + X^8 + X^12) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^9 + X^10 + X^11); unfold P; ring
lemma gp12 : (mk (1 + X))^12=mk (1 + X^4 + X^8 + X^12) := by change (mk (1 + X))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (1 + X^4 + X^8 + X^12)*mk (1 + X)=mk (1 + X + X^4 + X^5 + X^8 + X^9 + X^12 + X^13) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp13 : (mk (1 + X))^13=mk (1 + X + X^4 + X^5 + X^8 + X^9 + X^12 + X^13) := by change (mk (1 + X))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (1 + X + X^4 + X^5 + X^8 + X^9 + X^12 + X^13)*mk (1 + X)=mk (1 + X^2 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^5 + X^9 + X^13); unfold P; ring
lemma gp14 : (mk (1 + X))^14=mk (1 + X^2 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14) := by change (mk (1 + X))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (1 + X^2 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp15 : (mk (1 + X))^15=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15) := by change (mk (1 + X))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
lemma gpstep16 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)*mk (1 + X)=mk (1 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma gp16 : (mk (1 + X))^16=mk (1 + X^16) := by change (mk (1 + X))^(15+1)=_; rw [pow_succ,gp15,gpstep16]
lemma gpstep17 : mk (1 + X^16)*mk (1 + X)=mk (1 + X + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp17 : (mk (1 + X))^17=mk (1 + X + X^16 + X^17) := by change (mk (1 + X))^(16+1)=_; rw [pow_succ,gp16,gpstep17]
lemma gpstep18 : mk (1 + X + X^16 + X^17)*mk (1 + X)=mk (1 + X^2 + X^16 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^17); unfold P; ring
lemma gp18 : (mk (1 + X))^18=mk (1 + X^2 + X^16 + X^18) := by change (mk (1 + X))^(17+1)=_; rw [pow_succ,gp17,gpstep18]
lemma gpstep19 : mk (1 + X^2 + X^16 + X^18)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp19 : (mk (1 + X))^19=mk (1 + X + X^2 + X^3 + X^16 + X^17 + X^18 + X^19) := by change (mk (1 + X))^(18+1)=_; rw [pow_succ,gp18,gpstep19]
lemma gpstep20 : mk (1 + X + X^2 + X^3 + X^16 + X^17 + X^18 + X^19)*mk (1 + X)=mk (1 + X^4 + X^16 + X^20) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^17 + X^18 + X^19); unfold P; ring
lemma gp20 : (mk (1 + X))^20=mk (1 + X^4 + X^16 + X^20) := by change (mk (1 + X))^(19+1)=_; rw [pow_succ,gp19,gpstep20]
lemma gpstep21 : mk (1 + X^4 + X^16 + X^20)*mk (1 + X)=mk (1 + X + X^4 + X^5 + X^16 + X^17 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp21 : (mk (1 + X))^21=mk (1 + X + X^4 + X^5 + X^16 + X^17 + X^20 + X^21) := by change (mk (1 + X))^(20+1)=_; rw [pow_succ,gp20,gpstep21]
lemma gpstep22 : mk (1 + X + X^4 + X^5 + X^16 + X^17 + X^20 + X^21)*mk (1 + X)=mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^5 + X^17 + X^21); unfold P; ring
lemma gp22 : (mk (1 + X))^22=mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20) := by change (mk (1 + X))^(21+1)=_; rw [pow_succ,gp21,gpstep22]
lemma gpstep23 : mk (X + X^2 + X^4 + X^6 + X^16 + X^18 + X^20)*mk (1 + X)=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^2); unfold P; ring
lemma gp23 : (mk (1 + X))^23=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21) := by change (mk (1 + X))^(22+1)=_; rw [pow_succ,gp22,gpstep23]
lemma gpstep24 : mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21)*mk (1 + X)=mk (1 + X^2 + X^3 + X^8 + X^16) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^4 + X^5 + X^6 + X^7 + X^17 + X^18 + X^19 + X^20 + X^21); unfold P; ring
lemma gp24 : (mk (1 + X))^24=mk (1 + X^2 + X^3 + X^8 + X^16) := by change (mk (1 + X))^(23+1)=_; rw [pow_succ,gp23,gpstep24]
lemma gpstep25 : mk (1 + X^2 + X^3 + X^8 + X^16)*mk (1 + X)=mk (1 + X + X^2 + X^4 + X^8 + X^9 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3); unfold P; ring
lemma gp25 : (mk (1 + X))^25=mk (1 + X + X^2 + X^4 + X^8 + X^9 + X^16 + X^17) := by change (mk (1 + X))^(24+1)=_; rw [pow_succ,gp24,gpstep25]
lemma gpstep26 : mk (1 + X + X^2 + X^4 + X^8 + X^9 + X^16 + X^17)*mk (1 + X)=mk (1 + X^3 + X^4 + X^5 + X^8 + X^10 + X^16 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^9 + X^17); unfold P; ring
lemma gp26 : (mk (1 + X))^26=mk (1 + X^3 + X^4 + X^5 + X^8 + X^10 + X^16 + X^18) := by change (mk (1 + X))^(25+1)=_; rw [pow_succ,gp25,gpstep26]
lemma gpstep27 : mk (1 + X^3 + X^4 + X^5 + X^8 + X^10 + X^16 + X^18)*mk (1 + X)=mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10 + X^11 + X^16 + X^17 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^4 + X^5); unfold P; ring
lemma gp27 : (mk (1 + X))^27=mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10 + X^11 + X^16 + X^17 + X^18 + X^19) := by change (mk (1 + X))^(26+1)=_; rw [pow_succ,gp26,gpstep27]
lemma gpstep28 : mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10 + X^11 + X^16 + X^17 + X^18 + X^19)*mk (1 + X)=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^12 + X^16 + X^20) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^9 + X^10 + X^11 + X^17 + X^18 + X^19); unfold P; ring
lemma gp28 : (mk (1 + X))^28=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^12 + X^16 + X^20) := by change (mk (1 + X))^(27+1)=_; rw [pow_succ,gp27,gpstep28]
lemma gpstep29 : mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^12 + X^16 + X^20)*mk (1 + X)=mk (1 + X + X^2 + X^5 + X^6 + X^9 + X^12 + X^13 + X^16 + X^17 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3 + X^4 + X^7 + X^8); unfold P; ring
lemma gp29 : (mk (1 + X))^29=mk (1 + X + X^2 + X^5 + X^6 + X^9 + X^12 + X^13 + X^16 + X^17 + X^20 + X^21) := by change (mk (1 + X))^(28+1)=_; rw [pow_succ,gp28,gpstep29]
lemma gpstep30 : mk (1 + X + X^2 + X^5 + X^6 + X^9 + X^12 + X^13 + X^16 + X^17 + X^20 + X^21)*mk (1 + X)=mk (X + X^3 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^20) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^2 + X^6 + X^13 + X^17 + X^21); unfold P; ring
lemma gp30 : (mk (1 + X))^30=mk (X + X^3 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^20) := by change (mk (1 + X))^(29+1)=_; rw [pow_succ,gp29,gpstep30]
lemma gpstep31 : mk (X + X^3 + X^5 + X^7 + X^9 + X^10 + X^12 + X^14 + X^16 + X^18 + X^20)*mk (1 + X)=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^10); unfold P; ring
lemma gp31 : (mk (1 + X))^31=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21) := by change (mk (1 + X))^(30+1)=_; rw [pow_succ,gp30,gpstep31]
lemma gpstep32 : mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21)*mk (1 + X)=mk (1 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21); unfold P; ring
lemma gp32 : (mk (1 + X))^32=mk (1 + X^10 + X^11) := by change (mk (1 + X))^(31+1)=_; rw [pow_succ,gp31,gpstep32]
lemma gpstep33 : mk (1 + X^10 + X^11)*mk (1 + X)=mk (1 + X + X^10 + X^12) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^11); unfold P; ring
lemma gp33 : (mk (1 + X))^33=mk (1 + X + X^10 + X^12) := by change (mk (1 + X))^(32+1)=_; rw [pow_succ,gp32,gpstep33]
lemma gpstep34 : mk (1 + X + X^10 + X^12)*mk (1 + X)=mk (1 + X^2 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_mul_of_identity P _ _ _ 0 (X); unfold P; ring
lemma gp34 : (mk (1 + X))^34=mk (1 + X^2 + X^10 + X^11 + X^12 + X^13) := by change (mk (1 + X))^(33+1)=_; rw [pow_succ,gp33,gpstep34]
lemma gpstep35 : mk (1 + X^2 + X^10 + X^11 + X^12 + X^13)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^10 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^11 + X^12 + X^13); unfold P; ring
lemma gp35 : (mk (1 + X))^35=mk (1 + X + X^2 + X^3 + X^10 + X^14) := by change (mk (1 + X))^(34+1)=_; rw [pow_succ,gp34,gpstep35]
lemma gpstep36 : mk (1 + X + X^2 + X^3 + X^10 + X^14)*mk (1 + X)=mk (1 + X^4 + X^10 + X^11 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3); unfold P; ring
lemma gp36 : (mk (1 + X))^36=mk (1 + X^4 + X^10 + X^11 + X^14 + X^15) := by change (mk (1 + X))^(35+1)=_; rw [pow_succ,gp35,gpstep36]
lemma gpstep37 : mk (1 + X^4 + X^10 + X^11 + X^14 + X^15)*mk (1 + X)=mk (1 + X + X^4 + X^5 + X^10 + X^12 + X^14 + X^16) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^11 + X^15); unfold P; ring
lemma gp37 : (mk (1 + X))^37=mk (1 + X + X^4 + X^5 + X^10 + X^12 + X^14 + X^16) := by change (mk (1 + X))^(36+1)=_; rw [pow_succ,gp36,gpstep37]
lemma gpstep38 : mk (1 + X + X^4 + X^5 + X^10 + X^12 + X^14 + X^16)*mk (1 + X)=mk (1 + X^2 + X^4 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^5); unfold P; ring
lemma gp38 : (mk (1 + X))^38=mk (1 + X^2 + X^4 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17) := by change (mk (1 + X))^(37+1)=_; rw [pow_succ,gp37,gpstep38]
lemma gpstep39 : mk (1 + X^2 + X^4 + X^6 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17)*mk (1 + X)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^18) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma gp39 : (mk (1 + X))^39=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^18) := by change (mk (1 + X))^(38+1)=_; rw [pow_succ,gp38,gpstep39]
lemma gpstep40 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^18)*mk (1 + X)=mk (1 + X^8 + X^10 + X^11 + X^18 + X^19) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7); unfold P; ring
lemma gp40 : (mk (1 + X))^40=mk (1 + X^8 + X^10 + X^11 + X^18 + X^19) := by change (mk (1 + X))^(39+1)=_; rw [pow_succ,gp39,gpstep40]
lemma gpstep41 : mk (1 + X^8 + X^10 + X^11 + X^18 + X^19)*mk (1 + X)=mk (1 + X + X^8 + X^9 + X^10 + X^12 + X^18 + X^20) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^11 + X^19); unfold P; ring
lemma gp41 : (mk (1 + X))^41=mk (1 + X + X^8 + X^9 + X^10 + X^12 + X^18 + X^20) := by change (mk (1 + X))^(40+1)=_; rw [pow_succ,gp40,gpstep41]
def labels : Fin 23→Fin 23 := ![22,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21]
lemma rpow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^23=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 22) : (mk (bpoly i))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 182361,pow_mul,g_final]
  · change (mk (1 + X))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 182361,pow_mul,g_final]
  · change (mk (1 + X^2))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 182361,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^3))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 182361,pow_mul,g_final]
  · change (mk (1 + X^4))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 182361,pow_mul,g_final]
  · change (mk (1 + X + X^4 + X^5))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 182361,pow_mul,g_final]
  · change (mk (1 + X^2 + X^4 + X^6))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 182361,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 182361,pow_mul,g_final]
  · change (mk (1 + X^8))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 182361,pow_mul,g_final]
  · change (mk (1 + X + X^8 + X^9))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 182361,pow_mul,g_final]
  · change (mk (1 + X^2 + X^8 + X^10))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^10
    rw [←gp10,←pow_mul,Nat.mul_comm 10 182361,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^11
    rw [←gp11,←pow_mul,Nat.mul_comm 11 182361,pow_mul,g_final]
  · change (mk (1 + X^4 + X^8 + X^12))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^12
    rw [←gp12,←pow_mul,Nat.mul_comm 12 182361,pow_mul,g_final]
  · change (mk (1 + X + X^4 + X^5 + X^8 + X^9 + X^12 + X^13))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^13
    rw [←gp13,←pow_mul,Nat.mul_comm 13 182361,pow_mul,g_final]
  · change (mk (1 + X^2 + X^4 + X^6 + X^8 + X^10 + X^12 + X^14))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^14
    rw [←gp14,←pow_mul,Nat.mul_comm 14 182361,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^15
    rw [←gp15,←pow_mul,Nat.mul_comm 15 182361,pow_mul,g_final]
  · change (mk (1 + X^16))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^16
    rw [←gp16,←pow_mul,Nat.mul_comm 16 182361,pow_mul,g_final]
  · change (mk (1 + X + X^16 + X^17))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^17
    rw [←gp17,←pow_mul,Nat.mul_comm 17 182361,pow_mul,g_final]
  · change (mk (1 + X + X^8 + X^9 + X^10 + X^12 + X^18 + X^20))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^18
    rw [←gp41,←pow_mul,Nat.mul_comm 41 182361,pow_mul,g_final]
    change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(23+18)=_
    rw [pow_add,rpow1,one_mul]
  · change (mk (1 + X + X^2 + X^3 + X^16 + X^17 + X^18 + X^19))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^19
    rw [←gp19,←pow_mul,Nat.mul_comm 19 182361,pow_mul,g_final]
  · change (mk (1 + X^4 + X^16 + X^20))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^20
    rw [←gp20,←pow_mul,Nat.mul_comm 20 182361,pow_mul,g_final]
  · change (mk (1 + X + X^4 + X^5 + X^16 + X^17 + X^20 + X^21))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^21
    rw [←gp21,←pow_mul,Nat.mul_comm 21 182361,pow_mul,g_final]
lemma label_power (i:Fin 23) : (@Fin.cons 22 (fun _=>E) (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)) (fun j=>mk (bpoly j)) i)^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21))^182361=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^14 + X^15 + X^17))^22
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 23=>(@Fin.cons 22 (fun _=>E) (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^12 + X^15 + X^16 + X^17 + X^19 + X^20 + X^21)) (fun j=>mk (bpoly j)) i)^182361) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=4194304) : hasProjectiveCircuitPartition K F 23 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 20 182361 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case22Q2K23
