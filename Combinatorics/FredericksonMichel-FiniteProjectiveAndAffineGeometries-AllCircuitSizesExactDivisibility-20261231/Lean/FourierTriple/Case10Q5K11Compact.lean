import Case10Q5K11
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
namespace Case10Q5K11
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 10→R := ![(1),(4 + 2*X),(1 + X + 4*X^2),(4 + X + 3*X^2 + 3*X^3),(1 + 2*X + 4*X^2 + 3*X^3 + X^4),(4 + 2*X^5),(1 + 3*X + 3*X^5 + 4*X^6),(4 + 4*X + X^2 + 2*X^5 + 2*X^6 + 3*X^7),(1 + 4*X + 2*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + X^7 + X^8),(4 + 2*X + 4*X^2 + 4*X^3 + 2*X^4 + X^5 + 3*X^6 + 3*X^7 + X^9)]
def bmat : Fin 10→Fin 10→ZMod 5 := ![![1,0,0,0,0,0,0,0,0,0],![4,2,0,0,0,0,0,0,0,0],![1,1,4,0,0,0,0,0,0,0],![4,1,3,3,0,0,0,0,0,0],![1,2,4,3,1,0,0,0,0,0],![4,0,0,0,0,2,0,0,0,0],![1,3,0,0,0,3,4,0,0,0],![4,4,1,0,0,2,2,3,0,0],![1,4,2,2,0,3,2,1,1,0],![4,2,4,4,2,1,3,3,0,1]]
def Lmat : Fin 10→Fin 10→ZMod 5 := ![![1,3,4,2,1,3,4,2,1,3],![0,3,3,1,4,0,4,4,3,1],![0,0,4,1,1,0,0,2,3,2],![0,0,0,2,4,0,0,0,1,4],![0,0,0,0,1,0,0,0,0,3],![0,0,0,0,0,3,4,2,1,4],![0,0,0,0,0,0,4,4,3,1],![0,0,0,0,0,0,0,2,3,4],![0,0,0,0,0,0,0,0,1,0],![0,0,0,0,0,0,0,0,0,1]]
lemma bpoly_row (i:Fin 10) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial,C_ofNat] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 10),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 5) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 10 10 bpoly Lmat bdegree bleft
lemma zsum : mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=-(∑ i:Fin 10,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9):R)+(∑ i:Fin 10,bpoly i)=(5:R)*(5 + 4*X + 4*X^2 + 3*X^3 + X^4 + 3*X^5 + 3*X^6 + 2*X^7 + X^8 + X^9) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (5:R)=0 := CharP.cast_eq_zero R 5
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9):R).natDegree=9 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8):R).natDegree=8 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8):R)-1).natDegree=8 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (4 + 2*X))^2=mk (1 + X + 4*X^2) := by
  apply mk_pow_of_identity P _ _ 0 (3 + 3*X); unfold P; ring
lemma g_mul1 : mk (1 + X + 4*X^2)*mk (4 + 2*X)=mk (4 + X + 3*X^2 + 3*X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 3*X^2 + X^3); unfold P; ring
lemma g_pow1_even : (mk (4 + 2*X))^2=mk (1 + X + 4*X^2) := by change (mk (4 + 2*X))^(1*2)=mk (1 + X + 4*X^2); rw [pow_mul,pow_one,g_sq1]
lemma g_pow1 : (mk (4 + 2*X))^3=mk (4 + X + 3*X^2 + 3*X^3) := by change (mk (4 + 2*X))^(2+1)=mk (4 + X + 3*X^2 + 3*X^3); rw [pow_succ,g_pow1_even,g_mul1]
lemma g_sq2 : (mk (4 + X + 3*X^2 + 3*X^3))^2=mk (1 + 3*X + 3*X^5 + 4*X^6) := by
  apply mk_pow_of_identity P _ _ 0 (3 + X + 5*X^2 + 6*X^3 + 3*X^4 + 3*X^5 + X^6); unfold P; ring
lemma g_pow2 : (mk (4 + 2*X))^6=mk (1 + 3*X + 3*X^5 + 4*X^6) := by change (mk (4 + 2*X))^(3*2)=mk (1 + 3*X + 3*X^5 + 4*X^6); rw [pow_mul,g_pow1,g_sq2]
lemma g_sq3 : (mk (1 + 3*X + 3*X^5 + 4*X^6))^2=mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + X^2) (- 3 - 4*X - X^2 - 4*X^3 - 4*X^4 - 2*X^5 + 3*X^6 + 4*X^7 + X^10 + 4*X^11 + 3*X^12); unfold P; ring
lemma g_mul3 : mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7)*mk (4 + 2*X)=mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7); unfold P; ring
lemma g_pow3_even : (mk (4 + 2*X))^12=mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by change (mk (4 + 2*X))^(6*2)=mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (4 + 2*X))^13=mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8) := by change (mk (4 + 2*X))^(12+1)=mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8))^2=mk (2*X^3 + 3*X^5 + X^7 + 4*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + 2*X^3 + 3*X^4 + X^5 + X^6) (X^2 + 3*X^5 + X^6 + 3*X^7 + 5*X^8 + 6*X^9 + 9*X^10 + 6*X^11 + 8*X^12 + 2*X^13 + 5*X^14 + 3*X^15 + 3*X^16); unfold P; ring
lemma g_mul4 : mk (2*X^3 + 3*X^5 + X^7 + 4*X^8 + 3*X^9)*mk (4 + 2*X)=mk (1 + 3*X + 4*X^3 + 3*X^4 + X^6 + 4*X^7 + 3*X^8) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X + 2*X^5 + X^6 + 3*X^8 + 4*X^9 + X^10); unfold P; ring
lemma g_pow4_even : (mk (4 + 2*X))^26=mk (2*X^3 + 3*X^5 + X^7 + 4*X^8 + 3*X^9) := by change (mk (4 + 2*X))^(13*2)=mk (2*X^3 + 3*X^5 + X^7 + 4*X^8 + 3*X^9); rw [pow_mul,g_pow3,g_sq4]
lemma g_pow4 : (mk (4 + 2*X))^27=mk (1 + 3*X + 4*X^3 + 3*X^4 + X^6 + 4*X^7 + 3*X^8) := by change (mk (4 + 2*X))^(26+1)=mk (1 + 3*X + 4*X^3 + 3*X^4 + X^6 + 4*X^7 + 3*X^8); rw [pow_succ,g_pow4_even,g_mul4]
lemma g_sq5 : (mk (1 + 3*X + 4*X^3 + 3*X^4 + X^6 + 4*X^7 + 3*X^8))^2=mk (2 + 4*X + 3*X^2 + 4*X^3 + 3*X^6 + X^7 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (1 + 4*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6) (- 1 - 2*X^2 - 4*X^3 + 3*X^4 - 4*X^5 - 5*X^6 + 2*X^7 + 3*X^8 + 5*X^10 + 8*X^11 + 3*X^12 + X^13 + 4*X^14 + 4*X^15 + X^16); unfold P; ring
lemma g_pow5 : (mk (4 + 2*X))^54=mk (2 + 4*X + 3*X^2 + 4*X^3 + 3*X^6 + X^7 + 2*X^9) := by change (mk (4 + 2*X))^(27*2)=mk (2 + 4*X + 3*X^2 + 4*X^3 + 3*X^6 + X^7 + 2*X^9); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (2 + 4*X + 3*X^2 + 4*X^3 + 3*X^6 + X^7 + 2*X^9))^2=mk (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + X^2 + 3*X^3 + X^4 + 2*X^5 + 4*X^6 + 4*X^8) (3*X^2 + 4*X^3 + 3*X^4 + X^5 - 3*X^6 + 2*X^7 - X^8 + 2*X^9 + 3*X^10 - 3*X^11 + 4*X^12 - X^13 + 2*X^15); unfold P; ring
lemma g_pow6 : (mk (4 + 2*X))^108=mk (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7) := by change (mk (4 + 2*X))^(54*2)=mk (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7); rw [pow_mul,g_pow5,g_sq6]
lemma g_sq7 : (mk (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7))^2=mk (3 + 3*X^2 + X^3 + X^5 + 2*X^6 + 4*X^7) := by
  apply mk_pow_of_identity P _ _ (3 + X + X^2 + 3*X^3 + X^4) (- 3 - 2*X - X^2 - 3*X^3 + 2*X^5 + X^6 + 3*X^7 + 6*X^8 + 4*X^9 + 5*X^10 + X^11 + 3*X^12 + X^13); unfold P; ring
lemma g_pow7 : (mk (4 + 2*X))^216=mk (3 + 3*X^2 + X^3 + X^5 + 2*X^6 + 4*X^7) := by change (mk (4 + 2*X))^(108*2)=mk (3 + 3*X^2 + X^3 + X^5 + 2*X^6 + 4*X^7); rw [pow_mul,g_pow6,g_sq7]
lemma g_sq8 : (mk (3 + 3*X^2 + X^3 + X^5 + 2*X^6 + 4*X^7))^2=mk (3 + X + 2*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + 2*X^2 + X^3 + X^4) (- 2 - 5*X - 4*X^3 - 4*X^4 - 2*X^5 - X^6 + 4*X^7 + 2*X^8 + 5*X^9 + X^10 + 2*X^12 + 3*X^13 + 3*X^14); unfold P; ring
lemma g_mul8 : mk (3 + X + 2*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7 + X^8 + X^9)*mk (4 + 2*X)=mk (4 + X + 4*X^3 + 4*X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (2) (X + 2*X^2 + 2*X^4 + 3*X^6 + 2*X^7 + X^8 + X^9); unfold P; ring
lemma g_pow8_even : (mk (4 + 2*X))^432=mk (3 + X + 2*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7 + X^8 + X^9) := by change (mk (4 + 2*X))^(216*2)=mk (3 + X + 2*X^2 + 2*X^3 + 3*X^4 + 4*X^6 + X^7 + X^8 + X^9); rw [pow_mul,g_pow7,g_sq8]
lemma g_pow8 : (mk (4 + 2*X))^433=mk (4 + X + 4*X^3 + 4*X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9) := by change (mk (4 + 2*X))^(432+1)=mk (4 + X + 4*X^3 + 4*X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9); rw [pow_succ,g_pow8_even,g_mul8]
lemma g_sq9 : (mk (4 + X + 4*X^3 + 4*X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9))^2=mk (1 + 2*X^2 + X^3 + 4*X^4 + 3*X^5 + X^6 + 3*X^7 + 4*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + 4*X^3 + X^5 + 2*X^7 + X^8) (3 - X^2 + 3*X^3 + 4*X^4 + 3*X^5 + X^6 + 7*X^7 + 4*X^8 + 6*X^9 + 4*X^10 + 4*X^11 + 4*X^12 + 2*X^13 + 2*X^14 + X^15 + X^16); unfold P; ring
lemma g_pow9 : (mk (4 + 2*X))^866=mk (1 + 2*X^2 + X^3 + 4*X^4 + 3*X^5 + X^6 + 3*X^7 + 4*X^8 + X^9) := by change (mk (4 + 2*X))^(433*2)=mk (1 + 2*X^2 + X^3 + 4*X^4 + 3*X^5 + X^6 + 3*X^7 + 4*X^8 + X^9); rw [pow_mul,g_pow8,g_sq9]
lemma g_sq10 : (mk (1 + 2*X^2 + X^3 + 4*X^4 + 3*X^5 + X^6 + 3*X^7 + 4*X^8 + X^9))^2=mk (4 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 2*X^6 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + X + X^2 + X^3 + 3*X^4 + X^5 + 2*X^6 + 3*X^7 + X^8) (- 3 - 2*X - X^2 - 4*X^3 - 2*X^4 - 3*X^5 - X^7 + 3*X^8 + 4*X^9 + 4*X^10 + 6*X^11 + 9*X^12 + 7*X^13 + 4*X^14 + 5*X^15 + 4*X^16 + X^17); unfold P; ring
lemma g_mul10 : mk (4 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 2*X^6 + 3*X^9)*mk (4 + 2*X)=mk (2 + X + 2*X^2 + 3*X^3 + X^4 + X^5 + X^6 + 4*X^7 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (2 + X + 2*X^2 + 3*X^3 + 2*X^4 + 3*X^5 + 3*X^6 + 2*X^9 + X^10); unfold P; ring
lemma g_pow10_even : (mk (4 + 2*X))^1732=mk (4 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 2*X^6 + 3*X^9) := by change (mk (4 + 2*X))^(866*2)=mk (4 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 2*X^6 + 3*X^9); rw [pow_mul,g_pow9,g_sq10]
lemma g_pow10 : (mk (4 + 2*X))^1733=mk (2 + X + 2*X^2 + 3*X^3 + X^4 + X^5 + X^6 + 4*X^7 + 2*X^9) := by change (mk (4 + 2*X))^(1732+1)=mk (2 + X + 2*X^2 + 3*X^3 + X^4 + X^5 + X^6 + 4*X^7 + 2*X^9); rw [pow_succ,g_pow10_even,g_mul10]
lemma g_sq11 : (mk (2 + X + 2*X^2 + 3*X^3 + X^4 + X^5 + X^6 + 4*X^7 + 2*X^9))^2=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^6 + 3*X^7 + 4*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + 4*X^3 + 4*X^5 + X^6 + 4*X^8) (- 1 - 3*X^3 - 2*X^5 - 3*X^6 + 3*X^7 - 5*X^8 + 3*X^9 + 4*X^10 + 3*X^12 + 4*X^14 + 3*X^16); unfold P; ring
lemma g_mul11 : mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^6 + 3*X^7 + 4*X^8 + X^9)*mk (4 + 2*X)=mk (1 + 3*X + 4*X^2 + X^3 + 4*X^5 + X^6 + 2*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (2) (- 1 - X + X^3 + 4*X^4 + 3*X^6 + 4*X^7 + 4*X^8 + 2*X^9); unfold P; ring
lemma g_pow11_even : (mk (4 + 2*X))^3466=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^6 + 3*X^7 + 4*X^8 + X^9) := by change (mk (4 + 2*X))^(1733*2)=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^6 + 3*X^7 + 4*X^8 + X^9); rw [pow_mul,g_pow10,g_sq11]
lemma g_pow11 : (mk (4 + 2*X))^3467=mk (1 + 3*X + 4*X^2 + X^3 + 4*X^5 + X^6 + 2*X^8 + 2*X^9) := by change (mk (4 + 2*X))^(3466+1)=mk (1 + 3*X + 4*X^2 + X^3 + 4*X^5 + X^6 + 2*X^8 + 2*X^9); rw [pow_succ,g_pow11_even,g_mul11]
lemma g_sq12 : (mk (1 + 3*X + 4*X^2 + X^3 + 4*X^5 + X^6 + 2*X^8 + 2*X^9))^2=mk (1 + 2*X + 4*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + 3*X^3 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8) (3*X^2 + 2*X^3 + 2*X^4 - X^5 - 3*X^6 + 3*X^7 - 5*X^8 - 2*X^9 + 4*X^10 - X^12 + X^13 + 4*X^14 + X^17); unfold P; ring
lemma g_mul12 : mk (1 + 2*X + 4*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + X^8)*mk (4 + 2*X)=mk (4 + 4*X^2 + X^3 + X^4 + 4*X^6 + 3*X^7 + 4*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X + 3*X^3 + 3*X^4 + 4*X^5 + 4*X^6 + X^7); unfold P; ring
lemma g_pow12_even : (mk (4 + 2*X))^6934=mk (1 + 2*X + 4*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + X^8) := by change (mk (4 + 2*X))^(3467*2)=mk (1 + 2*X + 4*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + X^8); rw [pow_mul,g_pow11,g_sq12]
lemma g_pow12 : (mk (4 + 2*X))^6935=mk (4 + 4*X^2 + X^3 + X^4 + 4*X^6 + 3*X^7 + 4*X^8 + 2*X^9) := by change (mk (4 + 2*X))^(6934+1)=mk (4 + 4*X^2 + X^3 + X^4 + 4*X^6 + 3*X^7 + 4*X^8 + 2*X^9); rw [pow_succ,g_pow12_even,g_mul12]
lemma g_sq13 : (mk (4 + 4*X^2 + X^3 + X^4 + 4*X^6 + 3*X^7 + 4*X^8 + 2*X^9))^2=mk (4*X + 3*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + 3*X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (4 + 2*X + 2*X^2 + X^4 + 3*X^6 + X^7 + 4*X^8) (- 4*X + 4*X^2 - 3*X^3 + X^4 - 3*X^5 + 4*X^6 + X^7 + 9*X^8 + 5*X^9 + 7*X^10 + X^11 + 4*X^12 + 4*X^13 + 8*X^14 + 8*X^15 + 5*X^16 + 3*X^17); unfold P; ring
lemma g_mul13 : mk (4*X + 3*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + 3*X^7 + X^8 + X^9)*mk (4 + 2*X)=mk (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (2) (- 2 + 2*X + X^2 + 3*X^4 + 2*X^5 + 3*X^6 + 3*X^7 + 2*X^8 + X^9); unfold P; ring
lemma g_pow13_even : (mk (4 + 2*X))^13870=mk (4*X + 3*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + 3*X^7 + X^8 + X^9) := by change (mk (4 + 2*X))^(6935*2)=mk (4*X + 3*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + 3*X^7 + X^8 + X^9); rw [pow_mul,g_pow12,g_sq13]
lemma g_pow13 : (mk (4 + 2*X))^13871=mk (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^7 + X^9) := by change (mk (4 + 2*X))^(13870+1)=mk (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^7 + X^9); rw [pow_succ,g_pow13_even,g_mul13]
lemma g_sq14 : (mk (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^7 + X^9))^2=mk (1 + 4*X + X^2 + 3*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X^3 + 2*X^4 + X^5 + X^6 + X^8) (- 1 + 3*X^2 + X^3 + 2*X^4 + 6*X^5 + 6*X^6 + 8*X^7 + 9*X^8 + 8*X^9 + 9*X^10 + 6*X^11 + 8*X^12 + 3*X^13 + 3*X^14 + X^15 + X^16); unfold P; ring
lemma g_mul14 : mk (1 + 4*X + X^2 + 3*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9)*mk (4 + 2*X)=mk (X + 2*X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 4*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (3*X + 2*X^2 + 2*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9 + X^10); unfold P; ring
lemma g_pow14_even : (mk (4 + 2*X))^27742=mk (1 + 4*X + X^2 + 3*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9) := by change (mk (4 + 2*X))^(13871*2)=mk (1 + 4*X + X^2 + 3*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 3*X^9); rw [pow_mul,g_pow13,g_sq14]
lemma g_pow14 : (mk (4 + 2*X))^27743=mk (X + 2*X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 4*X^8 + X^9) := by change (mk (4 + 2*X))^(27742+1)=mk (X + 2*X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 4*X^8 + X^9); rw [pow_succ,g_pow14_even,g_mul14]
lemma g_sq15 : (mk (X + 2*X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 4*X^8 + X^9))^2=mk (1 + X + 2*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^7 + X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + 3*X^6 + 3*X^7 + X^8) (- 1 - 3*X - 3*X^2 - 3*X^3 - 4*X^4 - 4*X^5 - 4*X^6 - 4*X^7 - 2*X^8 + 2*X^10 + 3*X^12 + 4*X^13 + 4*X^14 + 2*X^15 + 3*X^16 + X^17); unfold P; ring
lemma g_pow15 : (mk (4 + 2*X))^55486=mk (1 + X + 2*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^7 + X^8 + 2*X^9) := by change (mk (4 + 2*X))^(27743*2)=mk (1 + X + 2*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^7 + X^8 + 2*X^9); rw [pow_mul,g_pow14,g_sq15]
lemma g_sq16 : (mk (1 + X + 2*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^7 + X^8 + 2*X^9))^2=mk (3*X + X^2 + 2*X^3 + 4*X^4 + 3*X^6 + X^7 + 2*X^8 + 4*X^9) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + 4*X^2 + X^3 + 3*X^5 + 2*X^6 + 4*X^7 + 4*X^8) (- 3 - 5*X - 4*X^2 - 4*X^3 - 2*X^4 - 4*X^5 - 2*X^6 - 3*X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + 4*X^14 + X^15 + 3*X^16); unfold P; ring
lemma g_mul16 : mk (3*X + X^2 + 2*X^3 + 4*X^4 + 3*X^6 + X^7 + 2*X^8 + 4*X^9)*mk (4 + 2*X)=mk (3 + X + 3*X^3 + 2*X^4 + 2*X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (3) (- 3 + X + 2*X^2 - X^3 + 3*X^4 + 2*X^6 + 2*X^7 + 2*X^8 + 4*X^9 + X^10); unfold P; ring
lemma g_pow16_even : (mk (4 + 2*X))^110972=mk (3*X + X^2 + 2*X^3 + 4*X^4 + 3*X^6 + X^7 + 2*X^8 + 4*X^9) := by change (mk (4 + 2*X))^(55486*2)=mk (3*X + X^2 + 2*X^3 + 4*X^4 + 3*X^6 + X^7 + 2*X^8 + 4*X^9); rw [pow_mul,g_pow15,g_sq16]
lemma g_pow16 : (mk (4 + 2*X))^110973=mk (3 + X + 3*X^3 + 2*X^4 + 2*X^5 + 2*X^6) := by change (mk (4 + 2*X))^(110972+1)=mk (3 + X + 3*X^3 + 2*X^4 + 2*X^5 + 2*X^6); rw [pow_succ,g_pow16_even,g_mul16]
lemma g_sq17 : (mk (3 + X + 3*X^3 + 2*X^4 + 2*X^5 + 2*X^6))^2=mk (1 + 4*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + 4*X^2) (- 2*X - 5*X^2 - 2*X^5 + 3*X^6 + X^7 + 3*X^8 + 4*X^9 + 2*X^10 + X^11); unfold P; ring
lemma g_pow17 : (mk (4 + 2*X))^221946=mk (1 + 4*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by change (mk (4 + 2*X))^(110973*2)=mk (1 + 4*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8); rw [pow_mul,g_pow16,g_sq17]
lemma g_sq18 : (mk (1 + 4*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8))^2=mk (2 + 4*X + 2*X^2 + 4*X^3 + X^4 + 3*X^5 + 3*X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + 4*X^4 + X^5 + X^6) (- 1 - 2*X - 2*X^3 + 4*X^6 + 5*X^7 + 4*X^8 + 7*X^9 + 5*X^10 + 5*X^11 + 5*X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma g_pow18 : (mk (4 + 2*X))^443892=mk (2 + 4*X + 2*X^2 + 4*X^3 + X^4 + 3*X^5 + 3*X^6) := by change (mk (4 + 2*X))^(221946*2)=mk (2 + 4*X + 2*X^2 + 4*X^3 + X^4 + 3*X^5 + 3*X^6); rw [pow_mul,g_pow17,g_sq18]
lemma g_sq19 : (mk (2 + 4*X + 2*X^2 + 4*X^3 + X^4 + 3*X^5 + 3*X^6))^2=mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (3*X + 4*X^2) (4*X^3 + 5*X^4 + 3*X^5 + 9*X^6 + 7*X^7 + 7*X^8 + 6*X^9 + 3*X^10 + 3*X^11 + X^12); unfold P; ring
lemma g_pow19 : (mk (4 + 2*X))^887784=mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8) := by change (mk (4 + 2*X))^(443892*2)=mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8); rw [pow_mul,g_pow18,g_sq19]
lemma g_final : (mk (4 + 2*X))^887784=mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8) := g_pow19
lemma z_sq1 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^2=mk (4 + 3*X^3 + 2*X^4 + 2*X^6 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (4 + 3*X + 3*X^4 + X^5 + 2*X^7 + X^8) (- 4 - 4*X - X^2 - 3*X^3 - 4*X^4 - X^5 + 3*X^6 + 3*X^7 + 7*X^8 + 10*X^9 + 12*X^10 + 15*X^11 + 15*X^12 + 14*X^13 + 14*X^14 + 11*X^15 + 8*X^16 + 6*X^17 + 3*X^18); unfold P; ring
lemma z_mul1 : mk (4 + 3*X^3 + 2*X^4 + 2*X^6 + X^7 + X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (4*X^2 + 3*X^3 + 3*X^4 + 2*X^5 + X^6 + 3*X^7 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (X + 3*X^2 + 2*X^3 + X^5 + 2*X^6 + 4*X^7 + 4*X^8) (- 2*X^2 - X^3 + X^5 + X^6 - X^7 + X^8 + 5*X^9 + X^10 + X^11 + 4*X^12 + 2*X^13 + 3*X^14 + 3*X^15 + X^16); unfold P; ring
lemma z_pow1_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^2=mk (4 + 3*X^3 + 2*X^4 + 2*X^6 + X^7 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(1*2)=mk (4 + 3*X^3 + 2*X^4 + 2*X^6 + X^7 + X^9); rw [pow_mul,pow_one,z_sq1]
lemma z_pow1 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^3=mk (4*X^2 + 3*X^3 + 3*X^4 + 2*X^5 + X^6 + 3*X^7 + 2*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(2+1)=mk (4*X^2 + 3*X^3 + 3*X^4 + 2*X^5 + X^6 + 3*X^7 + 2*X^9); rw [pow_succ,z_pow1_even,z_mul1]
lemma z_sq2 : (mk (4*X^2 + 3*X^3 + 3*X^4 + 2*X^5 + X^6 + 3*X^7 + 2*X^9))^2=mk (3 + 2*X + X^3 + 3*X^4 + X^5 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 3*X + X^2 + 2*X^4 + 4*X^5 + 2*X^6 + 4*X^8) (- 3 - 4*X - 2*X^2 - 3*X^3 - 2*X^4 - 2*X^5 + 2*X^6 + 4*X^7 - X^8 + 3*X^9 + 3*X^10 + 3*X^11 + 4*X^12 + 2*X^13 + 3*X^14 + 2*X^16); unfold P; ring
lemma z_pow2 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^6=mk (3 + 2*X + X^3 + 3*X^4 + X^5 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(3*2)=mk (3 + 2*X + X^3 + 3*X^4 + X^5 + 3*X^9); rw [pow_mul,z_pow1,z_sq2]
lemma z_sq3 : (mk (3 + 2*X + X^3 + 3*X^4 + X^5 + 3*X^9))^2=mk (2 + 3*X^2 + 4*X^4 + 3*X^5 + 3*X^7 + 4*X^8 + 4*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X + 2*X^2 + X^4 + 4*X^8) (- 1 - 2*X - 3*X^2 - 2*X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 + 2*X^9 + 2*X^10 - 4*X^11 + 2*X^13 + X^14 + X^18); unfold P; ring
lemma z_mul3 : mk (2 + 3*X^2 + 4*X^4 + 3*X^5 + 3*X^7 + 4*X^8 + 4*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (3 + 2*X + 4*X^2 + 2*X^4 + 3*X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (3 + X + 2*X^2 + 2*X^3 + 3*X^4 + 2*X^7 + X^8) (- 3 - 2*X - 2*X^2 - 3*X^3 - 3*X^4 + 2*X^6 + 2*X^7 + 5*X^8 + 8*X^9 + 10*X^10 + 11*X^11 + 10*X^12 + 12*X^13 + 10*X^14 + 8*X^15 + 8*X^16 + 6*X^17 + 3*X^18); unfold P; ring
lemma z_pow3_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^12=mk (2 + 3*X^2 + 4*X^4 + 3*X^5 + 3*X^7 + 4*X^8 + 4*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(6*2)=mk (2 + 3*X^2 + 4*X^4 + 3*X^5 + 3*X^7 + 4*X^8 + 4*X^9); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^13=mk (3 + 2*X + 4*X^2 + 2*X^4 + 3*X^6 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(12+1)=mk (3 + 2*X + 4*X^2 + 2*X^4 + 3*X^6 + X^9); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (3 + 2*X + 4*X^2 + 2*X^4 + 3*X^6 + X^9))^2=mk (3 + 3*X + 3*X^2 + X^3 + 4*X^4 + 3*X^6 + 4*X^7 + X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + 3*X^2 + 2*X^3 + X^5 + X^8) (- 2 - 3*X + X^2 - 3*X^3 - 4*X^5 + 2*X^6 + 3*X^8 + 2*X^10 + X^12 + X^15); unfold P; ring
lemma z_mul4 : mk (3 + 3*X + 3*X^2 + X^3 + 4*X^4 + 3*X^6 + 4*X^7 + X^8 + 3*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (2 + 4*X + 4*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 3*X^9) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X^3 + 3*X^5 + 4*X^6 + X^7 + 2*X^8) (- 2 - X + X^2 + 3*X^4 + 3*X^5 + 2*X^6 + 7*X^7 + 5*X^8 + 9*X^9 + 10*X^10 + 8*X^11 + 11*X^12 + 9*X^13 + 8*X^14 + 8*X^15 + 5*X^16 + 3*X^17 + 2*X^18); unfold P; ring
lemma z_pow4_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^26=mk (3 + 3*X + 3*X^2 + X^3 + 4*X^4 + 3*X^6 + 4*X^7 + X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(13*2)=mk (3 + 3*X + 3*X^2 + X^3 + 4*X^4 + 3*X^6 + 4*X^7 + X^8 + 3*X^9); rw [pow_mul,z_pow3,z_sq4]
lemma z_pow4 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^27=mk (2 + 4*X + 4*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(26+1)=mk (2 + 4*X + 4*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 3*X^9); rw [pow_succ,z_pow4_even,z_mul4]
lemma z_sq5 : (mk (2 + 4*X + 4*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 3*X^9))^2=mk (4 + 3*X + X^2 + 2*X^4 + X^7 + 3*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + 3*X^2 + X^3 + X^4 + 4*X^5 + 2*X^6 + 4*X^7 + 4*X^8) (X + 3*X^2 + 6*X^3 + 4*X^4 + X^6 - X^8 + 7*X^9 + 8*X^10 + 4*X^11 + 2*X^12 + 3*X^13 + 4*X^14 + 2*X^15 + 4*X^16 + 4*X^17 + X^18); unfold P; ring
lemma z_pow5 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^54=mk (4 + 3*X + X^2 + 2*X^4 + X^7 + 3*X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(27*2)=mk (4 + 3*X + X^2 + 2*X^4 + X^7 + 3*X^8 + 3*X^9); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (4 + 3*X + X^2 + 2*X^4 + X^7 + 3*X^8 + 3*X^9))^2=mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 4*X^7 + 4*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (X + 2*X^2 + 4*X^3 + X^4 + X^5 + 3*X^7 + 4*X^8) (3 + 4*X + X^2 - 3*X^3 - X^5 - 4*X^6 - 4*X^7 - X^8 + 6*X^9 + 2*X^10 - 2*X^11 + X^15 + 3*X^16 + 3*X^17 + X^18); unfold P; ring
lemma z_pow6 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^108=mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 4*X^7 + 4*X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(54*2)=mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 4*X^7 + 4*X^8 + 3*X^9); rw [pow_mul,z_pow5,z_sq6]
lemma z_sq7 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 4*X^7 + 4*X^8 + 3*X^9))^2=mk (4 + 4*X^2 + X^3 + 3*X^4 + 4*X^5 + 2*X^6 + 2*X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (3 + X + 2*X^2 + 4*X^4 + 4*X^5 + 4*X^7 + 4*X^8) (- 3 - 2*X - 2*X^2 - 3*X^3 - 4*X^4 - 7*X^5 - X^6 - 4*X^7 - 5*X^8 + 2*X^9 + X^10 + 3*X^11 + 4*X^12 + 6*X^13 + 8*X^14 + 8*X^15 + 8*X^16 + 4*X^17 + X^18); unfold P; ring
lemma z_pow7 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^216=mk (4 + 4*X^2 + X^3 + 3*X^4 + 4*X^5 + 2*X^6 + 2*X^7 + 2*X^8) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(108*2)=mk (4 + 4*X^2 + X^3 + 3*X^4 + 4*X^5 + 2*X^6 + 2*X^7 + 2*X^8); rw [pow_mul,z_pow6,z_sq7]
lemma z_sq8 : (mk (4 + 4*X^2 + X^3 + 3*X^4 + 4*X^5 + 2*X^6 + 2*X^7 + 2*X^8))^2=mk (4 + 3*X + X^2 + X^3 + X^5 + 3*X^6 + 2*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X + 2*X^2 + 4*X^3 + 2*X^4 + 3*X^5 + 4*X^6) (- 5*X + 3*X^2 - 5*X^3 + X^4 + X^5 - 2*X^6 + 6*X^7 + 5*X^8 + 4*X^9 + 7*X^10 + 4*X^11 + 6*X^12 + 4*X^13 + 2*X^14 + X^15); unfold P; ring
lemma z_mul8 : mk (4 + 3*X + X^2 + X^3 + X^5 + 3*X^6 + 2*X^8 + X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (1 + 4*X + 4*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 2*X^7 + X^8 + 3*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + 3*X^2 + 3*X^4 + 2*X^5 + X^6 + 2*X^7 + 4*X^8) (- 1 - 2*X - X^2 + X^3 - X^4 - X^5 + 3*X^6 + X^7 + 2*X^8 + 5*X^9 + 4*X^10 + 2*X^11 + 3*X^12 + 3*X^13 + 5*X^14 + 4*X^15 + 2*X^16 + 2*X^17); unfold P; ring
lemma z_pow8_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^432=mk (4 + 3*X + X^2 + X^3 + X^5 + 3*X^6 + 2*X^8 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(216*2)=mk (4 + 3*X + X^2 + X^3 + X^5 + 3*X^6 + 2*X^8 + X^9); rw [pow_mul,z_pow7,z_sq8]
lemma z_pow8 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^433=mk (1 + 4*X + 4*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 2*X^7 + X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(432+1)=mk (1 + 4*X + 4*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 2*X^7 + X^8 + 3*X^9); rw [pow_succ,z_pow8_even,z_mul8]
lemma z_sq9 : (mk (1 + 4*X + 4*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 2*X^7 + X^8 + 3*X^9))^2=mk (4 + 4*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5 + 4*X^6 + X^7 + 4*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^3 + 4*X^4 + 3*X^5 + 3*X^6 + X^7 + 4*X^8) (- 3 - 2*X + 2*X^2 - 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 8*X^7 + 2*X^8 + 6*X^9 + 12*X^10 + 3*X^11 + 10*X^12 + 7*X^13 + 4*X^14 + 5*X^15 + 2*X^16 + X^17 + X^18); unfold P; ring
lemma z_pow9 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^866=mk (4 + 4*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5 + 4*X^6 + X^7 + 4*X^8 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(433*2)=mk (4 + 4*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5 + 4*X^6 + X^7 + 4*X^8 + X^9); rw [pow_mul,z_pow8,z_sq9]
lemma z_sq10 : (mk (4 + 4*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5 + 4*X^6 + X^7 + 4*X^8 + X^9))^2=mk (4 + 4*X + 3*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^6 + X^7 + 2*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 3*X + 2*X^2 + 2*X^3 + 4*X^4 + X^5 + 3*X^6 + 3*X^7 + X^8) (2*X + 3*X^2 + X^3 - 2*X^4 + 2*X^5 + 6*X^6 + 3*X^7 + 9*X^8 + 8*X^9 + 5*X^10 + 6*X^11 + 5*X^12 + 6*X^13 + 7*X^14 + 3*X^15 + 3*X^16 + X^17); unfold P; ring
lemma z_mul10 : mk (4 + 4*X + 3*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^6 + X^7 + 2*X^8 + 3*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (4 + 3*X + X^2 + 3*X^3 + X^4 + 2*X^5 + 4*X^6 + 4*X^7 + 3*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (4 + 2*X + 3*X^2 + 2*X^3 + 3*X^4 + 3*X^5 + X^6 + 2*X^8) (- 4 - 3*X - X^2 - 2*X^3 + 5*X^6 + 7*X^7 + 8*X^8 + 13*X^9 + 12*X^10 + 11*X^11 + 11*X^12 + 8*X^13 + 8*X^14 + 7*X^15 + 4*X^16 + 4*X^17 + 2*X^18); unfold P; ring
lemma z_pow10_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^1732=mk (4 + 4*X + 3*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^6 + X^7 + 2*X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(866*2)=mk (4 + 4*X + 3*X^2 + 3*X^3 + 3*X^4 + X^5 + 4*X^6 + X^7 + 2*X^8 + 3*X^9); rw [pow_mul,z_pow9,z_sq10]
lemma z_pow10 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^1733=mk (4 + 3*X + X^2 + 3*X^3 + X^4 + 2*X^5 + 4*X^6 + 4*X^7 + 3*X^8 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(1732+1)=mk (4 + 3*X + X^2 + 3*X^3 + X^4 + 2*X^5 + 4*X^6 + 4*X^7 + 3*X^8 + X^9); rw [pow_succ,z_pow10_even,z_mul10]
lemma z_sq11 : (mk (4 + 3*X + X^2 + 3*X^3 + X^4 + 2*X^5 + 4*X^6 + 4*X^7 + 3*X^8 + X^9))^2=mk (4 + 3*X + 3*X^2 + 2*X^5 + X^6 + X^7 + 3*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + X^2 + 4*X^3 + 4*X^4 + 2*X^5 + 2*X^6 + X^7 + X^8) (3*X + 2*X^2 + 5*X^6 + 7*X^7 + 8*X^8 + 8*X^9 + 7*X^10 + 7*X^11 + 8*X^12 + 8*X^13 + 8*X^14 + 6*X^15 + 3*X^16 + X^17); unfold P; ring
lemma z_mul11 : mk (4 + 3*X + 3*X^2 + 2*X^5 + X^6 + X^7 + 3*X^8 + 2*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (3 + X + 3*X^2 + 3*X^3 + 3*X^4 + 4*X^6 + X^7 + 4*X^8) := by
  apply mk_mul_of_identity P _ _ _ (3 + 3*X + 3*X^2 + 2*X^6 + 3*X^8) (- 3 - 3*X - 2*X^2 + X^4 + 2*X^5 + 3*X^6 + 6*X^7 + 6*X^8 + 7*X^9 + 8*X^10 + 4*X^11 + 4*X^12 + 5*X^13 + 7*X^14 + 5*X^15 + 4*X^16 + 4*X^17 + X^18); unfold P; ring
lemma z_pow11_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^3466=mk (4 + 3*X + 3*X^2 + 2*X^5 + X^6 + X^7 + 3*X^8 + 2*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(1733*2)=mk (4 + 3*X + 3*X^2 + 2*X^5 + X^6 + X^7 + 3*X^8 + 2*X^9); rw [pow_mul,z_pow10,z_sq11]
lemma z_pow11 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^3467=mk (3 + X + 3*X^2 + 3*X^3 + 3*X^4 + 4*X^6 + X^7 + 4*X^8) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(3466+1)=mk (3 + X + 3*X^2 + 3*X^3 + 3*X^4 + 4*X^6 + X^7 + 4*X^8); rw [pow_succ,z_pow11_even,z_mul11]
lemma z_sq12 : (mk (3 + X + 3*X^2 + 3*X^3 + 3*X^4 + 4*X^6 + X^7 + 4*X^8))^2=mk (1 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + 3*X^3 + 3*X^4 + 3*X^5 + X^6) (- 2*X + 2*X^2 - X^5 + 4*X^6 + 3*X^7 + 7*X^8 + 5*X^9 + 9*X^10 + 5*X^11 + 8*X^12 + X^13 + 6*X^14 + X^15 + 3*X^16); unfold P; ring
lemma z_mul12 : mk (1 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^8)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (4 + 4*X^2 + 4*X^3 + 3*X^4 + 4*X^5 + 4*X^6 + 2*X^7 + 2*X^8 + 4*X^9) := by
  apply mk_mul_of_identity P _ _ _ (4 + 2*X + X^2 + X^3 + X^5 + 2*X^6 + 2*X^7) (- 4 - 3*X - 2*X^2 - 4*X^3 - X^4 + X^6 + 4*X^7 + 8*X^8 + 8*X^9 + 8*X^10 + 12*X^11 + 9*X^12 + 8*X^13 + 8*X^14 + 4*X^15 + 2*X^16 + 2*X^17); unfold P; ring
lemma z_pow12_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^6934=mk (1 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^8) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(3467*2)=mk (1 + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 3*X^6 + 3*X^8); rw [pow_mul,z_pow11,z_sq12]
lemma z_pow12 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^6935=mk (4 + 4*X^2 + 4*X^3 + 3*X^4 + 4*X^5 + 4*X^6 + 2*X^7 + 2*X^8 + 4*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(6934+1)=mk (4 + 4*X^2 + 4*X^3 + 3*X^4 + 4*X^5 + 4*X^6 + 2*X^7 + 2*X^8 + 4*X^9); rw [pow_succ,z_pow12_even,z_mul12]
lemma z_sq13 : (mk (4 + 4*X^2 + 4*X^3 + 3*X^4 + 4*X^5 + 4*X^6 + 2*X^7 + 2*X^8 + 4*X^9))^2=mk (4 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 3*X^9) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + 3*X^2 + 4*X^3 + 2*X^4 + X^7 + X^8) (- 3*X + 3*X^2 - X^3 + 2*X^4 + 8*X^5 + 9*X^6 + 10*X^7 + 14*X^8 + 19*X^9 + 13*X^10 + 17*X^11 + 14*X^12 + 10*X^13 + 10*X^14 + 8*X^15 + 4*X^16 + 3*X^17 + 3*X^18); unfold P; ring
lemma z_mul13 : mk (4 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 3*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (X + 3*X^3 + 2*X^4 + 3*X^6 + 3*X^7 + 4*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (2*X + 3*X^3 + 2*X^5 + X^6 + 4*X^7 + 2*X^8) (- X + X^2 + 4*X^5 + 2*X^6 + 3*X^7 + 3*X^8 + 10*X^9 + 5*X^10 + 8*X^11 + 9*X^12 + 7*X^13 + 8*X^14 + 7*X^15 + 4*X^16 + 4*X^17 + 2*X^18); unfold P; ring
lemma z_pow13_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^13870=mk (4 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 3*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(6935*2)=mk (4 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 3*X^9); rw [pow_mul,z_pow12,z_sq13]
lemma z_pow13 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^13871=mk (X + 3*X^3 + 2*X^4 + 3*X^6 + 3*X^7 + 4*X^8 + 2*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(13870+1)=mk (X + 3*X^3 + 2*X^4 + 3*X^6 + 3*X^7 + 4*X^8 + 2*X^9); rw [pow_succ,z_pow13_even,z_mul13]
lemma z_sq14 : (mk (X + 3*X^3 + 2*X^4 + 3*X^6 + 3*X^7 + 4*X^8 + 2*X^9))^2=mk (3*X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 4*X^9) := by
  apply mk_pow_of_identity P _ _ (3*X + X^2 + 3*X^3 + 3*X^4 + X^5 + 3*X^6 + X^7 + 4*X^8) (- 3*X - 2*X^2 - 3*X^3 - 5*X^4 - 3*X^5 - 5*X^6 - 2*X^7 - 5*X^8 - X^9 + 5*X^10 + 2*X^11 + 6*X^12 + 3*X^13 + 6*X^14 + 7*X^15 + 5*X^16 + 3*X^17); unfold P; ring
lemma z_mul14 : mk (3*X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 4*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (1 + 3*X + X^4 + 4*X^5 + X^7 + 2*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X^2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + X^8) (- 1 - X - X^2 - X^3 - 2*X^5 + X^6 + 2*X^8 + 4*X^9 + 7*X^10 + 7*X^11 + 7*X^12 + 8*X^13 + 9*X^14 + 7*X^15 + 6*X^16 + 6*X^17 + 3*X^18); unfold P; ring
lemma z_pow14_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^27742=mk (3*X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 4*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(13871*2)=mk (3*X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + X^7 + 4*X^8 + 4*X^9); rw [pow_mul,z_pow13,z_sq14]
lemma z_pow14 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^27743=mk (1 + 3*X + X^4 + 4*X^5 + X^7 + 2*X^8 + X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(27742+1)=mk (1 + 3*X + X^4 + 4*X^5 + X^7 + 2*X^8 + X^9); rw [pow_succ,z_pow14_even,z_mul14]
lemma z_sq15 : (mk (1 + 3*X + X^4 + 4*X^5 + X^7 + 2*X^8 + X^9))^2=mk (3 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + 4*X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + X^6 + 4*X^7 + X^8) (- 2 - 2*X - 2*X^2 - 4*X^3 - 6*X^4 - 6*X^5 - 8*X^7 - 5*X^8 - X^10 - 2*X^11 + 3*X^13 + X^14 + X^16); unfold P; ring
lemma z_pow15 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^55486=mk (3 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + 4*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(27743*2)=mk (3 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + 4*X^9); rw [pow_mul,z_pow14,z_sq15]
lemma z_sq16 : (mk (3 + 4*X + 3*X^2 + 2*X^3 + 4*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + 4*X^9))^2=mk (4 + 4*X + 3*X^2 + 3*X^3 + 4*X^6 + 2*X^7 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (4*X^2 + X^4 + 2*X^5 + 2*X^6 + X^7 + X^8) (1 + 4*X + 3*X^2 + 5*X^3 + 9*X^4 + 6*X^5 + 6*X^6 + 4*X^7 + 7*X^8 + 10*X^9 + 10*X^10 + 7*X^11 + 6*X^12 + 8*X^13 + 4*X^14 + 2*X^15 + 2*X^16 + 3*X^17 + 3*X^18); unfold P; ring
lemma z_mul16 : mk (4 + 4*X + 3*X^2 + 3*X^3 + 4*X^6 + 2*X^7 + 2*X^9)*mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)=mk (3 + 3*X + 3*X^3 + 3*X^5 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (3 + 3*X^2 + 3*X^3 + 2*X^5 + 4*X^6 + 3*X^7 + 3*X^8) (- 3 - X - 2*X^3 + 4*X^4 + 2*X^5 + 2*X^6 + 4*X^7 + 6*X^8 + 9*X^9 + 6*X^10 + 5*X^11 + 6*X^12 + 3*X^13 + 6*X^14 + 6*X^15 + 2*X^16 + X^17 + X^18); unfold P; ring
lemma z_pow16_even : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^110972=mk (4 + 4*X + 3*X^2 + 3*X^3 + 4*X^6 + 2*X^7 + 2*X^9) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(55486*2)=mk (4 + 4*X + 3*X^2 + 3*X^3 + 4*X^6 + 2*X^7 + 2*X^9); rw [pow_mul,z_pow15,z_sq16]
lemma z_pow16 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^110973=mk (3 + 3*X + 3*X^3 + 3*X^5 + 2*X^6 + X^7) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(110972+1)=mk (3 + 3*X + 3*X^3 + 3*X^5 + 2*X^6 + X^7); rw [pow_succ,z_pow16_even,z_mul16]
lemma z_sq17 : (mk (3 + 3*X + 3*X^3 + 3*X^5 + 2*X^6 + X^7))^2=mk (4 + 2*X^3 + 3*X^4 + 4*X^5 + 4*X^6) := by
  apply mk_pow_of_identity P _ _ (2*X + 4*X^3 + X^4) (1 + 2*X + X^2 - X^4 + 2*X^5 + 3*X^6 + 2*X^7 + 3*X^8 + 2*X^9 + 3*X^10 + 2*X^11 + 2*X^12); unfold P; ring
lemma z_pow17 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^221946=mk (4 + 2*X^3 + 3*X^4 + 4*X^5 + 4*X^6) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(110973*2)=mk (4 + 2*X^3 + 3*X^4 + 4*X^5 + 4*X^6); rw [pow_mul,z_pow16,z_sq17]
lemma z_sq18 : (mk (4 + 2*X^3 + 3*X^4 + 4*X^5 + 4*X^6))^2=mk (1 + 2*X + 2*X^2 + 4*X^3 + X^4 + X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2) (3 - 2*X - 2*X^2 + 2*X^3 + 3*X^4 + 5*X^5 + 6*X^6 + 2*X^7 + 5*X^8 + 8*X^9 + 8*X^10 + 6*X^11 + 3*X^12); unfold P; ring
lemma z_pow18 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^443892=mk (1 + 2*X + 2*X^2 + 4*X^3 + X^4 + X^5 + X^6) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(221946*2)=mk (1 + 2*X + 2*X^2 + 4*X^3 + X^4 + X^5 + X^6); rw [pow_mul,z_pow17,z_sq18]
lemma z_sq19 : (mk (1 + 2*X + 2*X^2 + 4*X^3 + X^4 + X^5 + X^6))^2=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^2) (- 3 - 2*X + 2*X^4 + 2*X^5 + 4*X^6 + 2*X^7 + 2*X^8 + 2*X^9); unfold P; ring
lemma z_pow19 : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^887784=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^(443892*2)=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8); rw [pow_mul,z_pow18,z_sq19]
lemma z_final : (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^887784=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := z_pow19
lemma rm_sq1 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^2=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (4 + 3*X + 2*X^2 + 4*X^5 + 4*X^6) (2*X + 3*X^2 + 5*X^3 + 8*X^4 + 4*X^5 + 4*X^6 + 7*X^7 + 7*X^8 + 4*X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma rm_pow1 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^2=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(1*2)=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8))^2=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 4*X^6) (- 2 - 3*X - 3*X^2 - 4*X^3 - X^4 - X^5 - 2*X^6 + X^7 + X^10 + 2*X^11 + 3*X^12); unfold P; ring
lemma rm_mul2 : mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8)*mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + 4*X^4 + 2*X^5 + 2*X^6) (3*X + 5*X^2 + 5*X^3 + 5*X^4 + 7*X^5 + 5*X^6 + 6*X^7 + 8*X^8 + 4*X^9 + 5*X^10 + 4*X^11 + 4*X^12 + 2*X^13 + X^15); unfold P; ring
lemma rm_pow2_even : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^4=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(2*2)=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_pow2 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^5=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(4+1)=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6); rw [pow_succ,rm_pow2_even,rm_mul2]
lemma rm_sq3 : (mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6))^2=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^2) (2*X + 5*X^2 + 2*X^3 + 7*X^4 + 10*X^5 + 15*X^6 + 10*X^7 + 9*X^8 + 8*X^9 + 9*X^10 + 6*X^11 + 3*X^12); unfold P; ring
lemma rm_pow3 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^10=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(5*2)=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_final : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^10=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := rm_pow3
lemma rk_sq1 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^2=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (4 + 3*X + 2*X^2 + 4*X^5 + 4*X^6) (2*X + 3*X^2 + 5*X^3 + 8*X^4 + 4*X^5 + 4*X^6 + 7*X^7 + 7*X^8 + 4*X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma rk_pow1 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^2=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(1*2)=mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (2*X + 3*X^2 + 3*X^3 + 4*X^4 + X^5 + X^7 + 2*X^8))^2=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 3*X^2 + 4*X^3 + X^4 + 4*X^5 + 4*X^6) (- 2 - 3*X - 3*X^2 - 4*X^3 - X^4 - X^5 - 2*X^6 + X^7 + X^10 + 2*X^11 + 3*X^12); unfold P; ring
lemma rk_mul2 : mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8)*mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + 4*X^4 + 2*X^5 + 2*X^6) (3*X + 5*X^2 + 5*X^3 + 5*X^4 + 7*X^5 + 5*X^6 + 6*X^7 + 8*X^8 + 4*X^9 + 5*X^10 + 4*X^11 + 4*X^12 + 2*X^13 + X^15); unfold P; ring
lemma rk_pow2_even : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^4=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(2*2)=mk (2 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^7 + X^8); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^5=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(4+1)=mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_sq3 : (mk (4 + 3*X + 3*X^2 + X^3 + 4*X^4 + 4*X^5 + 4*X^6))^2=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^2) (2*X + 5*X^2 + 2*X^3 + 7*X^4 + 10*X^5 + 15*X^6 + 10*X^7 + 9*X^8 + 8*X^9 + 9*X^10 + 6*X^11 + 3*X^12); unfold P; ring
lemma rk_mul3 : mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8)*mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (4*X + X^3 + 4*X^4 + X^5 + X^6) (3 + 4*X^3 - 2*X^4 + 3*X^7 + 7*X^8 + 3*X^9 + 5*X^10 + 5*X^11 + 4*X^12 + 2*X^13 + X^14 + 2*X^15 + X^16); unfold P; ring
lemma rk_pow3_even : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^10=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(5*2)=mk (4 + 2*X^3 + X^4 + X^6 + 4*X^7 + 3*X^8); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^11=mk (1) := by change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(10+1)=mk (1); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_final : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^11=mk (1) := rk_pow3
lemma gp0 : (mk (4 + 2*X))^0=mk 1 := by simp
lemma gp1 : (mk (4 + 2*X))^1=mk (4 + 2*X) := by simp
lemma gpstep2 : mk (4 + 2*X)*mk (4 + 2*X)=mk (1 + X + 4*X^2) := by
  apply mk_mul_of_identity P _ _ _ 0 (3 + 3*X); unfold P; ring
lemma gp2 : (mk (4 + 2*X))^2=mk (1 + X + 4*X^2) := by change (mk (4 + 2*X))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (1 + X + 4*X^2)*mk (4 + 2*X)=mk (4 + X + 3*X^2 + 3*X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 3*X^2 + X^3); unfold P; ring
lemma gp3 : (mk (4 + 2*X))^3=mk (4 + X + 3*X^2 + 3*X^3) := by change (mk (4 + 2*X))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (4 + X + 3*X^2 + 3*X^3)*mk (4 + 2*X)=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 (3 + 2*X + 2*X^2 + 3*X^3 + X^4); unfold P; ring
lemma gp4 : (mk (4 + 2*X))^4=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by change (mk (4 + 2*X))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4)*mk (4 + 2*X)=mk (4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X + 4*X^2 + 4*X^3 + 2*X^4); unfold P; ring
lemma gp5 : (mk (4 + 2*X))^5=mk (4 + 2*X^5) := by change (mk (4 + 2*X))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (4 + 2*X^5)*mk (4 + 2*X)=mk (1 + 3*X + 3*X^5 + 4*X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 (3 + X + X^5); unfold P; ring
lemma gp6 : (mk (4 + 2*X))^6=mk (1 + 3*X + 3*X^5 + 4*X^6) := by change (mk (4 + 2*X))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (1 + 3*X + 3*X^5 + 4*X^6)*mk (4 + 2*X)=mk (4 + 4*X + X^2 + 2*X^5 + 2*X^6 + 3*X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X + X^2 + 2*X^5 + 4*X^6 + X^7); unfold P; ring
lemma gp7 : (mk (4 + 2*X))^7=mk (4 + 4*X + X^2 + 2*X^5 + 2*X^6 + 3*X^7) := by change (mk (4 + 2*X))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (4 + 4*X + X^2 + 2*X^5 + 2*X^6 + 3*X^7)*mk (4 + 2*X)=mk (1 + 4*X + 2*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (3 + 4*X + 2*X^2 + X^5 + 2*X^6 + 3*X^7 + X^8); unfold P; ring
lemma gp8 : (mk (4 + 2*X))^8=mk (1 + 4*X + 2*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + X^7 + X^8) := by change (mk (4 + 2*X))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (1 + 4*X + 2*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + X^7 + X^8)*mk (4 + 2*X)=mk (4 + 3*X + X^2 + 2*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 3*X^7 + X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 (3*X + 3*X^2 + 2*X^3 + 2*X^5 + 2*X^6 + X^7 + X^8); unfold P; ring
lemma gp9 : (mk (4 + 2*X))^9=mk (4 + 3*X + X^2 + 2*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 3*X^7 + X^8 + 2*X^9) := by change (mk (4 + 2*X))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (4 + 3*X + X^2 + 2*X^3 + 4*X^4 + 2*X^5 + 4*X^6 + 3*X^7 + X^8 + 2*X^9)*mk (4 + 2*X)=mk (2*X + 4*X^3 + X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (4) (2*X + 2*X^2 - 2*X^3 + 3*X^4 + X^5 + 4*X^6 + 4*X^7 + 2*X^8 + 2*X^9); unfold P; ring
lemma gp10 : (mk (4 + 2*X))^10=mk (2*X + 4*X^3 + X^4 + 3*X^5) := by change (mk (4 + 2*X))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (2*X + 4*X^3 + X^4 + 3*X^5)*mk (4 + 2*X)=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 4*X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 3*X^3 + 2*X^4 + 2*X^5 + X^6); unfold P; ring
lemma gp11 : (mk (4 + 2*X))^11=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 4*X^5 + X^6) := by change (mk (4 + 2*X))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (3*X + 4*X^2 + X^3 + 2*X^4 + 4*X^5 + X^6)*mk (4 + 2*X)=mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X + 4*X^2 + 2*X^3 + 2*X^4 + 4*X^5 + 2*X^6); unfold P; ring
lemma gp12 : (mk (4 + 2*X))^12=mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by change (mk (4 + 2*X))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (2*X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7)*mk (4 + 2*X)=mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7); unfold P; ring
lemma gp13 : (mk (4 + 2*X))^13=mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8) := by change (mk (4 + 2*X))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (3*X + 2*X^2 + 2*X^3 + 4*X^4 + 3*X^6 + 2*X^7 + 4*X^8)*mk (4 + 2*X)=mk (2*X + 4*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + 4*X^7 + 3*X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X + 2*X^2 + 2*X^3 + 4*X^4 + X^5 + 2*X^6 + 2*X^7 + 4*X^8 + X^9); unfold P; ring
lemma gp14 : (mk (4 + 2*X))^14=mk (2*X + 4*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + 4*X^7 + 3*X^9) := by change (mk (4 + 2*X))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (2*X + 4*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + 4*X^7 + 3*X^9)*mk (4 + 2*X)=mk (1 + X + 2*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X + 4*X^2 + 2*X^3 + 2*X^5 + 2*X^6 + 4*X^7 + X^8 + 2*X^9 + X^10); unfold P; ring
lemma gp15 : (mk (4 + 2*X))^15=mk (1 + X + 2*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 2*X^9) := by change (mk (4 + 2*X))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
lemma gpstep16 : mk (1 + X + 2*X^3 + 3*X^4 + 4*X^6 + 3*X^8 + 2*X^9)*mk (4 + 2*X)=mk (3 + 3*X + 2*X^2 + 2*X^3 + 2*X^4 + 3*X^5 + X^6 + 3*X^7 + 2*X^8 + 4*X^9) := by
  apply mk_mul_of_identity P _ _ _ (4) (- 3 - X - 2*X^3 + 2*X^4 - X^5 + 3*X^6 + X^7 + 2*X^8 + 2*X^9); unfold P; ring
lemma gp16 : (mk (4 + 2*X))^16=mk (3 + 3*X + 2*X^2 + 2*X^3 + 2*X^4 + 3*X^5 + X^6 + 3*X^7 + 2*X^8 + 4*X^9) := by change (mk (4 + 2*X))^(15+1)=_; rw [pow_succ,gp15,gpstep16]
lemma gpstep17 : mk (3 + 3*X + 2*X^2 + 2*X^3 + 2*X^4 + 3*X^5 + X^6 + 3*X^7 + 2*X^8 + 4*X^9)*mk (4 + 2*X)=mk (2*X + 4*X^2 + 4*X^4 + 4*X^7 + 4*X^8) := by
  apply mk_mul_of_identity P _ _ _ (3) (2*X + 2*X^2 + X^4 + 2*X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 4*X^9 + X^10); unfold P; ring
lemma gp17 : (mk (4 + 2*X))^17=mk (2*X + 4*X^2 + 4*X^4 + 4*X^7 + 4*X^8) := by change (mk (4 + 2*X))^(16+1)=_; rw [pow_succ,gp16,gpstep17]
lemma gpstep18 : mk (2*X + 4*X^2 + 4*X^4 + 4*X^7 + 4*X^8)*mk (4 + 2*X)=mk (3*X + 3*X^3 + X^4 + 3*X^5 + X^7 + 4*X^8 + 3*X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + 4*X^2 + X^3 + 3*X^4 + X^5 + 3*X^7 + 4*X^8 + X^9); unfold P; ring
lemma gp18 : (mk (4 + 2*X))^18=mk (3*X + 3*X^3 + X^4 + 3*X^5 + X^7 + 4*X^8 + 3*X^9) := by change (mk (4 + 2*X))^(17+1)=_; rw [pow_succ,gp17,gpstep18]
lemma gpstep19 : mk (3*X + 3*X^3 + X^4 + 3*X^5 + X^7 + 4*X^8 + 3*X^9)*mk (4 + 2*X)=mk (1 + X^2 + 3*X^3 + 4*X^4 + 2*X^5 + X^6 + 4*X^7 + 3*X^8) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + 2*X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + 3*X^8 + 4*X^9 + X^10); unfold P; ring
lemma gp19 : (mk (4 + 2*X))^19=mk (1 + X^2 + 3*X^3 + 4*X^4 + 2*X^5 + X^6 + 4*X^7 + 3*X^8) := by change (mk (4 + 2*X))^(18+1)=_; rw [pow_succ,gp18,gpstep19]
lemma gpstep20 : mk (1 + X^2 + 3*X^3 + 4*X^4 + 2*X^5 + X^6 + 4*X^7 + 3*X^8)*mk (4 + 2*X)=mk (4 + 2*X + 4*X^2 + 4*X^3 + 2*X^4 + X^5 + 3*X^6 + 3*X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 (2*X^3 + 4*X^4 + 3*X^5 + X^6 + 3*X^7 + 4*X^8 + X^9); unfold P; ring
lemma gp20 : (mk (4 + 2*X))^20=mk (4 + 2*X + 4*X^2 + 4*X^3 + 2*X^4 + X^5 + 3*X^6 + 3*X^7 + X^9) := by change (mk (4 + 2*X))^(19+1)=_; rw [pow_succ,gp19,gpstep20]
def labels : Fin 11→Fin 11 := ![10,0,1,2,3,4,5,6,7,8,9]
lemma rpow1 : (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^11=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 10) : (mk (bpoly i))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 887784,pow_mul,g_final]
  · change (mk (4 + 2*X))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 887784,pow_mul,g_final]
  · change (mk (1 + X + 4*X^2))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 887784,pow_mul,g_final]
  · change (mk (4 + X + 3*X^2 + 3*X^3))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 887784,pow_mul,g_final]
  · change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 887784,pow_mul,g_final]
  · change (mk (4 + 2*X^5))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 887784,pow_mul,g_final]
  · change (mk (1 + 3*X + 3*X^5 + 4*X^6))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 887784,pow_mul,g_final]
  · change (mk (4 + 4*X + X^2 + 2*X^5 + 2*X^6 + 3*X^7))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 887784,pow_mul,g_final]
  · change (mk (1 + 4*X + 2*X^2 + 2*X^3 + 3*X^5 + 2*X^6 + X^7 + X^8))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 887784,pow_mul,g_final]
  · change (mk (4 + 2*X + 4*X^2 + 4*X^3 + 2*X^4 + X^5 + 3*X^6 + 3*X^7 + X^9))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^9
    rw [←gp20,←pow_mul,Nat.mul_comm 20 887784,pow_mul,g_final]
    change (mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(11+9)=_
    rw [pow_add,rpow1,one_mul]
lemma label_power (i:Fin 11) : (@Fin.cons 10 (fun _=>E) (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)) (fun j=>mk (bpoly j)) i)^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9))^887784=(mk (4 + 4*X + 2*X^2 + 4*X^3 + 3*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8))^10
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 11=>(@Fin.cons 10 (fun _=>E) (mk (X + 2*X^2 + 3*X^3 + 2*X^4 + 4*X^5 + 4*X^6 + 3*X^7 + 4*X^8 + 4*X^9)) (fun j=>mk (bpoly j)) i)^887784) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 5) K] [Module (ZMod 5) F] [IsScalarTower (ZMod 5) K K] [IsScalarTower (ZMod 5) K F]
    (hK:Fintype.card K=5) (hF:Fintype.card F=9765625) : hasProjectiveCircuitPartition K F 11 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 8 887784 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case10Q5K11
