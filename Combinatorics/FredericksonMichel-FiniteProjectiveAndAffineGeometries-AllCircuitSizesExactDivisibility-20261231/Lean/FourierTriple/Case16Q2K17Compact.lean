import Case16Q2K17
import LabelCert
import RowPoly
import PrimeLabels
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false
noncomputable section
namespace Case16Q2K17
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 16→R := ![(1),(X),(X^2),(X^3),(X^4),(X^5),(X^6),(X^7),(X^8),(X^9),(X^10),(X^11),(X^12),(X^13),(X^14),(X^15)]
def bmat : Fin 16→Fin 16→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1]]
def Lmat : Fin 16→Fin 16→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0],![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1]]
lemma bpoly_row (i:Fin 16) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 16),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 16 16 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=-(∑ i:Fin 16,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15):R)+(∑ i:Fin 16,bpoly i)=(2:R)*(1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15):R).natDegree=15 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14):R).natDegree=14 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14):R)-1).natDegree=14 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_mul1 : mk (X^2)*mk (X)=mk (X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow1_even : (mk (X))^2=mk (X^2) := by change (mk (X))^(1*2)=mk (X^2); rw [pow_mul,pow_one,g_sq1]
lemma g_pow1 : (mk (X))^3=mk (X^3) := by change (mk (X))^(2+1)=mk (X^3); rw [pow_succ,g_pow1_even,g_mul1]
lemma g_sq2 : (mk (X^3))^2=mk (X^6) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_mul2 : mk (X^6)*mk (X)=mk (X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow2_even : (mk (X))^6=mk (X^6) := by change (mk (X))^(3*2)=mk (X^6); rw [pow_mul,g_pow1,g_sq2]
lemma g_pow2 : (mk (X))^7=mk (X^7) := by change (mk (X))^(6+1)=mk (X^7); rw [pow_succ,g_pow2_even,g_mul2]
lemma g_sq3 : (mk (X^7))^2=mk (X^14) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_mul3 : mk (X^14)*mk (X)=mk (X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow3_even : (mk (X))^14=mk (X^14) := by change (mk (X))^(7*2)=mk (X^14); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (X))^15=mk (X^15) := by change (mk (X))^(14+1)=mk (X^15); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (X^15))^2=mk (1 + X + X^2 + X^4 + X^5 + X^10 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^14) (- 1 - X - X^2 - X^4 - X^5 - X^6 - X^10 - X^14 - X^15 - X^16 - X^20); unfold P; ring
lemma g_pow4 : (mk (X))^30=mk (1 + X + X^2 + X^4 + X^5 + X^10 + X^14 + X^15) := by change (mk (X))^(15*2)=mk (1 + X + X^2 + X^4 + X^5 + X^10 + X^14 + X^15); rw [pow_mul,g_pow3,g_sq4]
lemma g_sq5 : (mk (1 + X + X^2 + X^4 + X^5 + X^10 + X^14 + X^15))^2=mk (X + X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^12 + X^14) (X^4 + 2*X^5 + X^6 + X^7 + X^9 + X^10 + X^11 - X^13 + X^14 + 2*X^15 + X^16 + X^17 + 2*X^19 + X^20 + X^24 + X^25 + X^29); unfold P; ring
lemma g_pow5 : (mk (X))^60=mk (X + X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^15) := by change (mk (X))^(30*2)=mk (X + X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^15); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (X + X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^15))^2=mk (X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^8 + X^10 + X^14) (X^3 + X^4 + X^5 + X^7 - X^10 + X^12 + 2*X^13 + X^14 + X^15 + 2*X^16 + X^17 + 2*X^18 + X^19 + X^21 + X^22 + X^23 + 2*X^25 + X^27 + X^28); unfold P; ring
lemma g_pow6 : (mk (X))^120=mk (X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^15) := by change (mk (X))^(60*2)=mk (X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^15); rw [pow_mul,g_pow5,g_sq6]
lemma g_sq7 : (mk (X^2 + X^4 + X^6 + X^8 + X^9 + X^11 + X^15))^2=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^14) (- X^2 - X^3 - X^4 - X^5 - X^7 + X^10 + X^11 + X^12 + 2*X^13 + X^15 + 3*X^17 + 2*X^19 + X^21 + X^23 + X^24 + X^26); unfold P; ring
lemma g_pow7 : (mk (X))^240=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^14 + X^15) := by change (mk (X))^(120*2)=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^14 + X^15); rw [pow_mul,g_pow6,g_sq7]
lemma g_sq8 : (mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^14 + X^15))^2=mk (X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^12 + X^14) (- X^2 - X^3 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + X^13 + X^15 + X^16 + 3*X^17 + 2*X^18 + 2*X^19 + X^20 + X^21 + 2*X^22 + X^23 + X^24 + X^25 + X^29); unfold P; ring
lemma g_mul8 : mk (X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^14 + X^15)*mk (X)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X - X^2 - X^6); unfold P; ring
lemma g_pow8_even : (mk (X))^480=mk (X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^14 + X^15) := by change (mk (X))^(240*2)=mk (X^2 + X^3 + X^6 + X^10 + X^12 + X^13 + X^14 + X^15); rw [pow_mul,g_pow7,g_sq8]
lemma g_pow8 : (mk (X))^481=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15) := by change (mk (X))^(480+1)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15); rw [pow_succ,g_pow8_even,g_mul8]
lemma g_sq9 : (mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^11 + X^13 + X^14 + X^15))^2=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^10 + X^12 + X^14) (X + X^2 + X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9 + X^10 + X^11 + 2*X^13 + 2*X^14 + 3*X^15 + 2*X^16 + 4*X^17 + 2*X^18 + 2*X^19 + X^20 + 2*X^21 + X^22 + X^24 + X^25 + X^26 + X^27 + X^28 + X^29); unfold P; ring
lemma g_mul9 : mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^15)*mk (X)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^12 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^2); unfold P; ring
lemma g_pow9_even : (mk (X))^962=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^15) := by change (mk (X))^(481*2)=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^11 + X^13 + X^14 + X^15); rw [pow_mul,g_pow8,g_sq9]
lemma g_pow9 : (mk (X))^963=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^12 + X^14 + X^15) := by change (mk (X))^(962+1)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^12 + X^14 + X^15); rw [pow_succ,g_pow9_even,g_mul9]
lemma g_sq10 : (mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^12 + X^14 + X^15))^2=mk (1 + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^8 + X^12 + X^14) (X^2 + X^4 + 2*X^7 + X^8 + 2*X^9 + 2*X^11 + 2*X^12 + X^13 + 2*X^14 + X^15 + 3*X^16 + 3*X^17 + X^18 + 3*X^19 + X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^26 + X^27 + X^29); unfold P; ring
lemma g_mul10 : mk (1 + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15)*mk (X)=mk (1 + X^2 + X^7 + X^10 + X^11 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^2); unfold P; ring
lemma g_pow10_even : (mk (X))^1926=mk (1 + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15) := by change (mk (X))^(963*2)=mk (1 + X^5 + X^6 + X^9 + X^10 + X^12 + X^13 + X^15); rw [pow_mul,g_pow9,g_sq10]
lemma g_pow10 : (mk (X))^1927=mk (1 + X^2 + X^7 + X^10 + X^11 + X^13 + X^14) := by change (mk (X))^(1926+1)=mk (1 + X^2 + X^7 + X^10 + X^11 + X^13 + X^14); rw [pow_succ,g_pow10_even,g_mul10]
lemma g_sq11 : (mk (1 + X^2 + X^7 + X^10 + X^11 + X^13 + X^14))^2=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^6 + X^10 + X^12) (- X - X^3 - X^4 - X^5 - 2*X^6 - X^8 + X^9 - X^12 + X^13 + X^14 + X^15 + X^17 + X^20 + 2*X^21 + X^23 + 2*X^24 + X^25 + X^27); unfold P; ring
lemma g_mul11 : mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13)*mk (X)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow11_even : (mk (X))^3854=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13) := by change (mk (X))^(1927*2)=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^11 + X^12 + X^13); rw [pow_mul,g_pow10,g_sq11]
lemma g_pow11 : (mk (X))^3855=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14) := by change (mk (X))^(3854+1)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14); rw [pow_succ,g_pow11_even,g_mul11]
lemma g_final : (mk (X))^3855=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14) := g_pow11
lemma z_sq1 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^2=mk (X + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^8 + X^10 + X^12 + X^14) (X^2 + 2*X^3 + 2*X^4 + 3*X^5 + 2*X^6 + 3*X^7 + 3*X^8 + 4*X^9 + 4*X^10 + 5*X^11 + 5*X^12 + 6*X^13 + 6*X^14 + 7*X^15 + 6*X^16 + 7*X^17 + 6*X^18 + 6*X^19 + 5*X^20 + 5*X^21 + 4*X^22 + 4*X^23 + 3*X^24 + 3*X^25 + 2*X^26 + 2*X^27 + X^28 + X^29); unfold P; ring
lemma z_mul1 : mk (X + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (X^2 + X^3 + X^5 + X^6 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^4 + X^6 + X^8 + X^10 + X^13 + X^14) (- X^2 - X^3 + X^7 + X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 4*X^13 + 3*X^14 + 4*X^15 + 4*X^16 + 4*X^17 + 4*X^18 + 4*X^19 + 3*X^20 + 4*X^21 + 3*X^22 + 3*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27 + X^28); unfold P; ring
lemma z_pow1_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^2=mk (X + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(1*2)=mk (X + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15); rw [pow_mul,pow_one,z_sq1]
lemma z_pow1 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^3=mk (X^2 + X^3 + X^5 + X^6 + X^9 + X^11) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(2+1)=mk (X^2 + X^3 + X^5 + X^6 + X^9 + X^11); rw [pow_succ,z_pow1_even,z_mul1]
lemma z_sq2 : (mk (X^2 + X^3 + X^5 + X^6 + X^9 + X^11))^2=mk (X^2 + X^3 + X^7 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6) (- X^2 - X^3 + X^5 + X^8 + X^9 + 2*X^11 + X^12 + X^13 + 2*X^14 + X^15 + X^16 + X^17 + X^20); unfold P; ring
lemma z_mul2 : mk (X^2 + X^3 + X^7 + X^10)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (X^3 + X^4 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^7 + X^8 + X^9) (X^5 + X^6 + X^7 + X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^18 + X^19 + X^20 + X^21 + X^22); unfold P; ring
lemma z_pow2_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^6=mk (X^2 + X^3 + X^7 + X^10) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(3*2)=mk (X^2 + X^3 + X^7 + X^10); rw [pow_mul,z_pow1,z_sq2]
lemma z_pow2 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^7=mk (X^3 + X^4 + X^11 + X^13 + X^14 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(6+1)=mk (X^3 + X^4 + X^11 + X^13 + X^14 + X^15); rw [pow_succ,z_pow2_even,z_mul2]
lemma z_sq3 : (mk (X^3 + X^4 + X^11 + X^13 + X^14 + X^15))^2=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^10 + X^12 + X^14) (- X^2 - X^3 - X^4 - X^5 - X^6 - X^8 - X^10 - X^11 - 2*X^12 - X^13 + 2*X^17 + X^18 + X^19 - X^20 + X^24 + X^25 + X^26 + X^27 + X^28 + X^29); unfold P; ring
lemma z_mul3 : mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^15)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (1 + X^3 + X^4 + X^6 + X^10 + X^11 + X^12 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^7 + X^11 + X^13 + X^14) (- 1 - X - X^2 - X^3 - X^4 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 3*X^14 + 4*X^15 + 4*X^16 + 4*X^17 + 4*X^18 + 3*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + X^27 + X^28); unfold P; ring
lemma z_pow3_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^14=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(7*2)=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^15); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^15=mk (1 + X^3 + X^4 + X^6 + X^10 + X^11 + X^12 + X^14) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(14+1)=mk (1 + X^3 + X^4 + X^6 + X^10 + X^11 + X^12 + X^14); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (1 + X^3 + X^4 + X^6 + X^10 + X^11 + X^12 + X^14))^2=mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^8 + X^12) (- X^2 - X^5 - X^8 + X^10 + X^11 + 2*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + X^20 + X^21 + X^22 + X^23 + X^24 + X^25 + X^26); unfold P; ring
lemma z_pow4 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^30=mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(15*2)=mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13); rw [pow_mul,z_pow3,z_sq4]
lemma z_sq5 : (mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13))^2=mk (X + X^3 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^8 + X^10) (- X + 2*X^5 + X^6 + 2*X^7 + X^8 + 2*X^9 + X^11 + 3*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + X^16 + X^17 + 2*X^18 + 2*X^19 + X^20 + X^21 + X^22 + X^25); unfold P; ring
lemma z_pow5 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^60=mk (X + X^3 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(30*2)=mk (X + X^3 + X^9 + X^10 + X^11); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (X + X^3 + X^9 + X^10 + X^11))^2=mk (X^3 + X^5 + X^6 + X^7 + X^10 + X^12) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6) (- X^3 - X^5 - X^6 - X^7 - X^8 + X^11 + X^12 + X^13 + X^14 + X^19 + X^20 + X^21); unfold P; ring
lemma z_pow6 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^120=mk (X^3 + X^5 + X^6 + X^7 + X^10 + X^12) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(60*2)=mk (X^3 + X^5 + X^6 + X^7 + X^10 + X^12); rw [pow_mul,z_pow5,z_sq6]
lemma z_sq7 : (mk (X^3 + X^5 + X^6 + X^7 + X^10 + X^12))^2=mk (X^4 + X^5 + X^8 + X^9 + X^10 + X^12) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^8) (- X^4 - X^5 + X^11 + X^12 + 2*X^13 + 2*X^15 + X^16 + 2*X^17 + X^18 + X^19 + X^22); unfold P; ring
lemma z_pow7 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^240=mk (X^4 + X^5 + X^8 + X^9 + X^10 + X^12) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(120*2)=mk (X^4 + X^5 + X^8 + X^9 + X^10 + X^12); rw [pow_mul,z_pow6,z_sq7]
lemma z_sq8 : (mk (X^4 + X^5 + X^8 + X^9 + X^10 + X^12))^2=mk (1 + X + X^3 + X^5 + X^8 + X^9 + X^10 + X^14) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^8) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - X^8 - X^10 + X^12 + 2*X^13 + X^14 + X^15 + X^16 + 2*X^17 + X^18 + X^19 + X^20 + X^21 + X^22); unfold P; ring
lemma z_mul8 : mk (1 + X + X^3 + X^5 + X^8 + X^9 + X^10 + X^14)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^4 + X^8 + X^10 + X^11 + X^12 + X^13) (X^5 + X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma z_pow8_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^480=mk (1 + X + X^3 + X^5 + X^8 + X^9 + X^10 + X^14) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(240*2)=mk (1 + X + X^3 + X^5 + X^8 + X^9 + X^10 + X^14); rw [pow_mul,z_pow7,z_sq8]
lemma z_pow8 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^481=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(480+1)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15); rw [pow_succ,z_pow8_even,z_mul8]
lemma z_sq9 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14 + X^15))^2=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^12 + X^14) (X + X^3 + X^4 + X^5 + X^6 + 2*X^7 + 3*X^8 + 4*X^9 + 3*X^10 + 4*X^11 + 3*X^12 + 2*X^13 + 3*X^14 + 4*X^15 + 3*X^16 + 3*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25 + X^26 + X^29); unfold P; ring
lemma z_mul9 : mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^14 + X^15)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (1 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^6 + X^12 + X^14) (X^4 + 2*X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 3*X^10 + 3*X^11 + 2*X^12 + 3*X^13 + 3*X^14 + 4*X^15 + 4*X^16 + 4*X^17 + 3*X^18 + 4*X^19 + 3*X^20 + 3*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + 2*X^26 + 2*X^27 + X^28 + X^29); unfold P; ring
lemma z_pow9_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^962=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^14 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(481*2)=mk (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^14 + X^15); rw [pow_mul,z_pow8,z_sq9]
lemma z_pow9 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^963=mk (1 + X^12 + X^13 + X^14 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(962+1)=mk (1 + X^12 + X^13 + X^14 + X^15); rw [pow_succ,z_pow9_even,z_mul9]
lemma z_sq10 : (mk (1 + X^12 + X^13 + X^14 + X^15))^2=mk (1 + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^8 + X^10 + X^12 + X^14) (- X^2 - X^3 - X^4 - X^5 - X^6 - X^8 - X^9 - 2*X^10 - X^11 - X^14 - X^16 - X^18 - X^20 + X^25 + X^26 + 2*X^27 + X^28 + X^29); unfold P; ring
lemma z_mul10 : mk (1 + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (X + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^5 + X^9 + X^11 + X^12 + X^14) (- X + X^3 + X^4 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 4*X^14 + 4*X^15 + 4*X^16 + 4*X^17 + 4*X^18 + 4*X^19 + 3*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 3*X^24 + 2*X^25 + 2*X^26 + X^27 + X^28 + X^29); unfold P; ring
lemma z_pow10_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^1926=mk (1 + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(963*2)=mk (1 + X^2 + X^3 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15); rw [pow_mul,z_pow9,z_sq10]
lemma z_pow10 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^1927=mk (X + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(1926+1)=mk (X + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15); rw [pow_succ,z_pow10_even,z_mul10]
lemma z_sq11 : (mk (X + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^15))^2=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^10 + X^14) (- 1 - X - X^2 - X^3 - X^4 - X^6 - X^7 + X^9 + X^14 + X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + X^25 + X^26 + X^28); unfold P; ring
lemma z_mul11 : mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^15)*mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^14) (X^3 + X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + 3*X^16 + 3*X^17 + 2*X^18 + 2*X^19 + X^20 + 2*X^21 + 2*X^22 + X^23 + X^24 + X^25 + X^26); unfold P; ring
lemma z_pow11_even : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^3854=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^15) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(1927*2)=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^15); rw [pow_mul,z_pow10,z_sq11]
lemma z_pow11 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^3855=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^(3854+1)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9); rw [pow_succ,z_pow11_even,z_mul11]
lemma z_final : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^3855=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := z_pow11
lemma rm_sq1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^2=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^8 + X^10 + X^12) (- X^2 - X^3 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 3*X^20 + 2*X^21 + X^22 + X^25 + X^26 + X^27); unfold P; ring
lemma rm_pow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^2=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(1*2)=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^2=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^8 + X^10 + X^12) (- X^6 - X^7 - X^8 - X^9 - X^10 + X^11 + X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + 2*X^19 + 2*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27); unfold P; ring
lemma rm_pow2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^4=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(2*2)=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_sq3 : (mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13))^2=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^6 + X^8 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 + X^13 + X^14 + 2*X^15 + 2*X^16 + 3*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma rm_pow3 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^8=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(4*2)=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_sq4 : (mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^8) (- X^2 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 4*X^12 + 3*X^13 + 3*X^14 + 3*X^15 + 2*X^16 + 3*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + X^23); unfold P; ring
lemma rm_pow4 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^16=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(8*2)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9); rw [pow_mul,rm_pow3,rm_sq4]
lemma rm_final : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^16=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := rm_pow4
lemma rk_sq1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^2=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^8 + X^10 + X^12) (- X^2 - X^3 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 3*X^20 + 2*X^21 + X^22 + X^25 + X^26 + X^27); unfold P; ring
lemma rk_pow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^2=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(1*2)=mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (X^2 + X^3 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^2=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^6 + X^8 + X^10 + X^12) (- X^6 - X^7 - X^8 - X^9 - X^10 + X^11 + X^13 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + 2*X^19 + 2*X^20 + 3*X^21 + 3*X^22 + 3*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27); unfold P; ring
lemma rk_pow2 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^4=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(2*2)=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_sq3 : (mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13))^2=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^6 + X^8 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 + X^13 + X^14 + 2*X^15 + 2*X^16 + 3*X^17 + 3*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma rk_pow3 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^8=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(4*2)=mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_sq4 : (mk (1 + X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6 + X^8) (- X^2 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 4*X^12 + 3*X^13 + 3*X^14 + 3*X^15 + 2*X^16 + 3*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + X^23); unfold P; ring
lemma rk_mul4 : mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9)*mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^5 + X^7) (- 1 - X - X^2 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 3*X^14 + 3*X^15 + 2*X^16 + X^17 + X^18 + X^19 + X^20 + X^21 + X^22); unfold P; ring
lemma rk_pow4_even : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^16=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(8*2)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9); rw [pow_mul,rk_pow3,rk_sq4]
lemma rk_pow4 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^17=mk (1) := by change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(16+1)=mk (1); rw [pow_succ,rk_pow4_even,rk_mul4]
lemma rk_final : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^17=mk (1) := rk_pow4
lemma gp0 : (mk (X))^0=mk 1 := by simp
lemma gp1 : (mk (X))^1=mk (X) := by simp
lemma gpstep2 : mk (X)*mk (X)=mk (X^2) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp2 : (mk (X))^2=mk (X^2) := by change (mk (X))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (X^2)*mk (X)=mk (X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp3 : (mk (X))^3=mk (X^3) := by change (mk (X))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (X^3)*mk (X)=mk (X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp4 : (mk (X))^4=mk (X^4) := by change (mk (X))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (X^4)*mk (X)=mk (X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp5 : (mk (X))^5=mk (X^5) := by change (mk (X))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (X^5)*mk (X)=mk (X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp6 : (mk (X))^6=mk (X^6) := by change (mk (X))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (X^6)*mk (X)=mk (X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp7 : (mk (X))^7=mk (X^7) := by change (mk (X))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (X^7)*mk (X)=mk (X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp8 : (mk (X))^8=mk (X^8) := by change (mk (X))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (X^8)*mk (X)=mk (X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp9 : (mk (X))^9=mk (X^9) := by change (mk (X))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (X^9)*mk (X)=mk (X^10) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp10 : (mk (X))^10=mk (X^10) := by change (mk (X))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (X^10)*mk (X)=mk (X^11) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp11 : (mk (X))^11=mk (X^11) := by change (mk (X))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (X^11)*mk (X)=mk (X^12) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp12 : (mk (X))^12=mk (X^12) := by change (mk (X))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (X^12)*mk (X)=mk (X^13) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp13 : (mk (X))^13=mk (X^13) := by change (mk (X))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (X^13)*mk (X)=mk (X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp14 : (mk (X))^14=mk (X^14) := by change (mk (X))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (X^14)*mk (X)=mk (X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp15 : (mk (X))^15=mk (X^15) := by change (mk (X))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
def labels : Fin 17→Fin 17 := ![16,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
lemma rpow1 : (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^17=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 16) : (mk (bpoly i))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 3855,pow_mul,g_final]
  · change (mk (X))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 3855,pow_mul,g_final]
  · change (mk (X^2))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 3855,pow_mul,g_final]
  · change (mk (X^3))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 3855,pow_mul,g_final]
  · change (mk (X^4))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 3855,pow_mul,g_final]
  · change (mk (X^5))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 3855,pow_mul,g_final]
  · change (mk (X^6))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 3855,pow_mul,g_final]
  · change (mk (X^7))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 3855,pow_mul,g_final]
  · change (mk (X^8))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 3855,pow_mul,g_final]
  · change (mk (X^9))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 3855,pow_mul,g_final]
  · change (mk (X^10))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^10
    rw [←gp10,←pow_mul,Nat.mul_comm 10 3855,pow_mul,g_final]
  · change (mk (X^11))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^11
    rw [←gp11,←pow_mul,Nat.mul_comm 11 3855,pow_mul,g_final]
  · change (mk (X^12))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^12
    rw [←gp12,←pow_mul,Nat.mul_comm 12 3855,pow_mul,g_final]
  · change (mk (X^13))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^13
    rw [←gp13,←pow_mul,Nat.mul_comm 13 3855,pow_mul,g_final]
  · change (mk (X^14))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^14
    rw [←gp14,←pow_mul,Nat.mul_comm 14 3855,pow_mul,g_final]
  · change (mk (X^15))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^15
    rw [←gp15,←pow_mul,Nat.mul_comm 15 3855,pow_mul,g_final]
lemma label_power (i:Fin 17) : (@Fin.cons 16 (fun _=>E) (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)) (fun j=>mk (bpoly j)) i)^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15))^3855=(mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^12 + X^13 + X^14))^16
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 17=>(@Fin.cons 16 (fun _=>E) (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15)) (fun j=>mk (bpoly j)) i)^3855) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=65536) : hasProjectiveCircuitPartition K F 17 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 14 3855 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case16Q2K17
