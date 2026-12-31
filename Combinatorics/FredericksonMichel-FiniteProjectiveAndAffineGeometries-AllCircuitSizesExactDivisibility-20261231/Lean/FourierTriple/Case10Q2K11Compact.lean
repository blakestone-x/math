import Case10Q2K11
import LabelCert
import RowPoly
import PrimeLabels
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace Case10Q2K11
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 10→R := ![(1),(1 + X^3),(1 + X^6),(1 + X^3 + X^6 + X^9),(1 + X^2 + X^5),(1 + X^2 + X^3 + X^8),(1 + X + X^2 + X^4 + X^5 + X^6 + X^8),(X^2 + X^4 + X^5 + X^6 + X^7 + X^8),(X^3 + X^4),(X^3 + X^4 + X^6 + X^7)]
def bmat : Fin 10→Fin 10→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0],![1,0,0,1,0,0,0,0,0,0],![1,0,0,0,0,0,1,0,0,0],![1,0,0,1,0,0,1,0,0,1],![1,0,1,0,0,1,0,0,0,0],![1,0,1,1,0,0,0,0,1,0],![1,1,1,0,1,1,1,0,1,0],![0,0,1,0,1,1,1,1,1,0],![0,0,0,1,1,0,0,0,0,0],![0,0,0,1,1,0,1,1,0,0]]
def Lmat : Fin 10→Fin 10→ZMod 2 := ![![1,0,0,1,1,1,1,1,0,1],![0,0,0,1,1,0,0,0,1,1],![0,1,0,0,0,0,1,1,0,1],![0,0,0,0,0,0,0,0,0,1],![0,0,1,0,0,0,0,0,1,0],![0,0,1,0,0,1,0,0,0,0],![0,1,0,0,0,0,0,0,0,0],![0,1,1,0,0,1,0,0,1,0],![0,1,0,0,1,0,0,1,0,0],![0,1,1,0,0,1,0,1,1,0]]
lemma bpoly_row (i:Fin 10) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 10),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 10 10 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)=-(∑ i:Fin 10,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X + X^3 + X^5 + X^6 + X^8 + X^9):R)+(∑ i:Fin 10,bpoly i)=(2:R)*(4 + X + 2*X^2 + 3*X^3 + 2*X^4 + 2*X^5 + 3*X^6 + X^7 + 2*X^8 + X^9) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((1 + X + X^3 + X^5 + X^6 + X^8 + X^9):R).natDegree=9 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (1 + X + X^3 + X^6 + X^7 + X^8)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((1 + X + X^3 + X^6 + X^7 + X^8):R).natDegree=8 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (1 + X + X^3 + X^6 + X^7 + X^8)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((1 + X + X^3 + X^6 + X^7 + X^8)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((1 + X + X^3 + X^6 + X^7 + X^8):R)-1).natDegree=8 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (1 + X^3))^2=mk (1 + X^6) := by
  apply mk_pow_of_identity P _ _ 0 (X^3); unfold P; ring
lemma g_pow1 : (mk (1 + X^3))^2=mk (1 + X^6) := by change (mk (1 + X^3))^(1*2)=mk (1 + X^6); rw [pow_mul,pow_one,g_sq1]
lemma g_sq2 : (mk (1 + X^6))^2=mk (1 + X^2 + X^5) := by
  apply mk_pow_of_identity P _ _ (X^2) (- X^2 - X^5 + X^6); unfold P; ring
lemma g_mul2 : mk (1 + X^2 + X^5)*mk (1 + X^3)=mk (1 + X^2 + X^3 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^5); unfold P; ring
lemma g_pow2_even : (mk (1 + X^3))^4=mk (1 + X^2 + X^5) := by change (mk (1 + X^3))^(2*2)=mk (1 + X^2 + X^5); rw [pow_mul,g_pow1,g_sq2]
lemma g_pow2 : (mk (1 + X^3))^5=mk (1 + X^2 + X^3 + X^8) := by change (mk (1 + X^3))^(4+1)=mk (1 + X^2 + X^3 + X^8); rw [pow_succ,g_pow2_even,g_mul2]
lemma g_sq3 : (mk (1 + X^2 + X^3 + X^8))^2=mk (1 + X^4 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^6) (X^2 + X^3 + X^5 + X^8 - X^9 + X^10 + X^11); unfold P; ring
lemma g_mul3 : mk (1 + X^4 + X^9)*mk (1 + X^3)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (- X^2 - X^5); unfold P; ring
lemma g_pow3_even : (mk (1 + X^3))^10=mk (1 + X^4 + X^9) := by change (mk (1 + X^3))^(5*2)=mk (1 + X^4 + X^9); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (1 + X^3))^11=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9) := by change (mk (1 + X^3))^(10+1)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9))^2=mk (X + X^3 + X^4 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^8) (- X + X^2 + 2*X^5 + X^6 + 2*X^7 + X^8 + 3*X^9 + X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^16); unfold P; ring
lemma g_mul4 : mk (X + X^3 + X^4 + X^6 + X^7)*mk (1 + X^3)=mk (1 + X + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^4 + X^6 + X^7); unfold P; ring
lemma g_pow4_even : (mk (1 + X^3))^22=mk (X + X^3 + X^4 + X^6 + X^7) := by change (mk (1 + X^3))^(11*2)=mk (X + X^3 + X^4 + X^6 + X^7); rw [pow_mul,g_pow3,g_sq4]
lemma g_pow4 : (mk (1 + X^3))^23=mk (1 + X + X^9) := by change (mk (1 + X^3))^(22+1)=mk (1 + X + X^9); rw [pow_succ,g_pow4_even,g_mul4]
lemma g_sq5 : (mk (1 + X + X^9))^2=mk (1 + X + X^2 + X^4 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^8) (- X^4 - X^8 + X^9 + X^10 - X^11); unfold P; ring
lemma g_pow5 : (mk (1 + X^3))^46=mk (1 + X + X^2 + X^4 + X^8) := by change (mk (1 + X^3))^(23*2)=mk (1 + X + X^2 + X^4 + X^8); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (1 + X + X^2 + X^4 + X^8))^2=mk (1 + X^2 + X^4 + X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^6) (X + X^2 + X^3 + X^4 + X^5 + X^8 + X^10 + X^12); unfold P; ring
lemma g_mul6 : mk (1 + X^2 + X^4 + X^6 + X^8 + X^9)*mk (1 + X^3)=mk (1 + X + X^3 + X^6 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X + X^9); unfold P; ring
lemma g_pow6_even : (mk (1 + X^3))^92=mk (1 + X^2 + X^4 + X^6 + X^8 + X^9) := by change (mk (1 + X^3))^(46*2)=mk (1 + X^2 + X^4 + X^6 + X^8 + X^9); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (1 + X^3))^93=mk (1 + X + X^3 + X^6 + X^7 + X^8) := by change (mk (1 + X^3))^(92+1)=mk (1 + X + X^3 + X^6 + X^7 + X^8); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_final : (mk (1 + X^3))^93=mk (1 + X + X^3 + X^6 + X^7 + X^8) := g_pow6
lemma z_sq1 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^2=mk (X + X^3 + X^4 + X^5 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^6 + X^8) (2*X^6 + X^7 + X^8 + 2*X^9 + X^10 + X^11 + X^12 + X^13 + 2*X^14 + X^15 + X^17); unfold P; ring
lemma z_pow1 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^2=mk (X + X^3 + X^4 + X^5 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(1*2)=mk (X + X^3 + X^4 + X^5 + X^8 + X^9); rw [pow_mul,pow_one,z_sq1]
lemma z_sq2 : (mk (X + X^3 + X^4 + X^5 + X^8 + X^9))^2=mk (1 + X + X^2 + X^3 + X^4 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^6 + X^8) (- 1 - X - X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + 2*X^12 + 2*X^13 + X^14 + X^17); unfold P; ring
lemma z_mul2 : mk (1 + X + X^2 + X^3 + X^4 + X^9)*mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)=mk (X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8) (X^6 + 2*X^9 + X^10 + X^12); unfold P; ring
lemma z_pow2_even : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^4=mk (1 + X + X^2 + X^3 + X^4 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(2*2)=mk (1 + X + X^2 + X^3 + X^4 + X^9); rw [pow_mul,z_pow1,z_sq2]
lemma z_pow2 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^5=mk (X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(4+1)=mk (X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9); rw [pow_succ,z_pow2_even,z_mul2]
lemma z_sq3 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9))^2=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^6 + X^8) (- 1 - X + 2*X^5 + 2*X^6 + X^7 + 2*X^8 + 2*X^9 + 3*X^10 + 2*X^11 + 3*X^12 + 2*X^13 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma z_mul3 : mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9)*mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)=mk (1 + X + X^3 + X^4 + X^5 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^6 + X^7 + X^8) (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 2*X^12 + X^13 + X^15); unfold P; ring
lemma z_pow3_even : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^10=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(5*2)=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^11=mk (1 + X + X^3 + X^4 + X^5 + X^8) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(10+1)=mk (1 + X + X^3 + X^4 + X^5 + X^8); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (1 + X + X^3 + X^4 + X^5 + X^8))^2=mk (X^2 + X^3 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^6) (X + 2*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + X^9 + X^11 + X^12 + X^13); unfold P; ring
lemma z_mul4 : mk (X^2 + X^3 + X^8 + X^9)*mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^5 + X^6 + X^8) (- X^6 + X^9 + X^10 + X^11 + X^12 + X^14 + X^17); unfold P; ring
lemma z_pow4_even : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^22=mk (X^2 + X^3 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(11*2)=mk (X^2 + X^3 + X^8 + X^9); rw [pow_mul,z_pow3,z_sq4]
lemma z_pow4 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^23=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(22+1)=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8); rw [pow_succ,z_pow4_even,z_mul4]
lemma z_sq5 : (mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8))^2=mk (X^2 + X^5 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6) (- X^2 + X^6 + X^8 + X^9 + 3*X^10 + 2*X^11 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma z_pow5 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^46=mk (X^2 + X^5 + X^7 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(23*2)=mk (X^2 + X^5 + X^7 + X^8 + X^9); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (X^2 + X^5 + X^7 + X^8 + X^9))^2=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^6 + X^8) (- 1 - X - X^3 - X^4 - X^6 - X^8 + X^10 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma z_mul6 : mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^9)*mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)=mk (1 + X^3 + X^6 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^4 + X^5 + X^8) (X + X^4 + X^6 + X^7 + X^8 + 3*X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma z_pow6_even : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^92=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(46*2)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^9); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^93=mk (1 + X^3 + X^6 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^(92+1)=mk (1 + X^3 + X^6 + X^7 + X^9); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_final : (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^93=mk (1 + X^3 + X^6 + X^7 + X^9) := z_pow6
lemma rm_sq1 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^2=mk (1 + X^4 + X^5 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6) (X + X^3 - X^5 + X^6 + X^7 + 2*X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15); unfold P; ring
lemma rm_pow1 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^2=mk (1 + X^4 + X^5 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(1*2)=mk (1 + X^4 + X^5 + X^7 + X^9); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (1 + X^4 + X^5 + X^7 + X^9))^2=mk (X + X^3 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^8) (- X - X^3 + X^5 + 2*X^9 + X^12 + X^13 + X^14 + X^16); unfold P; ring
lemma rm_mul2 : mk (X + X^3 + X^7)*mk (1 + X + X^3 + X^6 + X^7 + X^8)=mk (X^2 + X^5 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5) (- X^5 + X^9 + X^10); unfold P; ring
lemma rm_pow2_even : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^4=mk (X + X^3 + X^7) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(2*2)=mk (X + X^3 + X^7); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_pow2 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^5=mk (X^2 + X^5 + X^7 + X^8) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(4+1)=mk (X^2 + X^5 + X^7 + X^8); rw [pow_succ,rm_pow2_even,rm_mul2]
lemma rm_sq3 : (mk (X^2 + X^5 + X^7 + X^8))^2=mk (1 + X^3 + X^6 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^6) (- 1 - X^3 - X^6 + X^10 + X^12 + X^13 + X^15); unfold P; ring
lemma rm_pow3 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^10=mk (1 + X^3 + X^6 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(5*2)=mk (1 + X^3 + X^6 + X^7 + X^9); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_final : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^10=mk (1 + X^3 + X^6 + X^7 + X^9) := rm_pow3
lemma rk_sq1 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^2=mk (1 + X^4 + X^5 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6) (X + X^3 - X^5 + X^6 + X^7 + 2*X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15); unfold P; ring
lemma rk_pow1 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^2=mk (1 + X^4 + X^5 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(1*2)=mk (1 + X^4 + X^5 + X^7 + X^9); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (1 + X^4 + X^5 + X^7 + X^9))^2=mk (X + X^3 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^8) (- X - X^3 + X^5 + 2*X^9 + X^12 + X^13 + X^14 + X^16); unfold P; ring
lemma rk_mul2 : mk (X + X^3 + X^7)*mk (1 + X + X^3 + X^6 + X^7 + X^8)=mk (X^2 + X^5 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5) (- X^5 + X^9 + X^10); unfold P; ring
lemma rk_pow2_even : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^4=mk (X + X^3 + X^7) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(2*2)=mk (X + X^3 + X^7); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^5=mk (X^2 + X^5 + X^7 + X^8) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(4+1)=mk (X^2 + X^5 + X^7 + X^8); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_sq3 : (mk (X^2 + X^5 + X^7 + X^8))^2=mk (1 + X^3 + X^6 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^6) (- 1 - X^3 - X^6 + X^10 + X^12 + X^13 + X^15); unfold P; ring
lemma rk_mul3 : mk (1 + X^3 + X^6 + X^7 + X^9)*mk (1 + X + X^3 + X^6 + X^7 + X^8)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (X + X^6 + X^7) (X^3 + X^6 + X^7 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma rk_pow3_even : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^10=mk (1 + X^3 + X^6 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(5*2)=mk (1 + X^3 + X^6 + X^7 + X^9); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^11=mk (1) := by change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(10+1)=mk (1); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_final : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^11=mk (1) := rk_pow3
lemma gp0 : (mk (1 + X^3))^0=mk 1 := by simp
lemma gp1 : (mk (1 + X^3))^1=mk (1 + X^3) := by simp
lemma gpstep2 : mk (1 + X^3)*mk (1 + X^3)=mk (1 + X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3); unfold P; ring
lemma gp2 : (mk (1 + X^3))^2=mk (1 + X^6) := by change (mk (1 + X^3))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (1 + X^6)*mk (1 + X^3)=mk (1 + X^3 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp3 : (mk (1 + X^3))^3=mk (1 + X^3 + X^6 + X^9) := by change (mk (1 + X^3))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (1 + X^3 + X^6 + X^9)*mk (1 + X^3)=mk (1 + X^2 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (- X^2 + X^3 - X^5 + X^6 + X^9); unfold P; ring
lemma gp4 : (mk (1 + X^3))^4=mk (1 + X^2 + X^5) := by change (mk (1 + X^3))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (1 + X^2 + X^5)*mk (1 + X^3)=mk (1 + X^2 + X^3 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^5); unfold P; ring
lemma gp5 : (mk (1 + X^3))^5=mk (1 + X^2 + X^3 + X^8) := by change (mk (1 + X^3))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (1 + X^2 + X^3 + X^8)*mk (1 + X^3)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X + X^3 - X^4); unfold P; ring
lemma gp6 : (mk (1 + X^3))^6=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8) := by change (mk (1 + X^3))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8)*mk (1 + X^3)=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X) (X^5 + X^8); unfold P; ring
lemma gp7 : (mk (1 + X^3))^7=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^9) := by change (mk (1 + X^3))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
lemma gpstep8 : mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^9)*mk (1 + X^3)=mk (X^3 + X^4) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2) (X^6 + X^7 + X^9); unfold P; ring
lemma gp8 : (mk (1 + X^3))^8=mk (X^3 + X^4) := by change (mk (1 + X^3))^(7+1)=_; rw [pow_succ,gp7,gpstep8]
lemma gpstep9 : mk (X^3 + X^4)*mk (1 + X^3)=mk (X^3 + X^4 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp9 : (mk (1 + X^3))^9=mk (X^3 + X^4 + X^6 + X^7) := by change (mk (1 + X^3))^(8+1)=_; rw [pow_succ,gp8,gpstep9]
lemma gpstep10 : mk (X^3 + X^4 + X^6 + X^7)*mk (1 + X^3)=mk (1 + X^4 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^6 + X^7); unfold P; ring
lemma gp10 : (mk (1 + X^3))^10=mk (1 + X^4 + X^9) := by change (mk (1 + X^3))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (1 + X^4 + X^9)*mk (1 + X^3)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (- X^2 - X^5); unfold P; ring
lemma gp11 : (mk (1 + X^3))^11=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9) := by change (mk (1 + X^3))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^9)*mk (1 + X^3)=mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2) (X^7); unfold P; ring
lemma gp12 : (mk (1 + X^3))^12=mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^9) := by change (mk (1 + X^3))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (X^3 + X^4 + X^5 + X^6 + X^8 + X^9)*mk (1 + X^3)=mk (X + X^2 + X^3 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X - X^2 + X^6 + X^8 + X^9); unfold P; ring
lemma gp13 : (mk (1 + X^3))^13=mk (X + X^2 + X^3 + X^7) := by change (mk (1 + X^3))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (X + X^2 + X^3 + X^7)*mk (1 + X^3)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1); unfold P; ring
lemma gp14 : (mk (1 + X^3))^14=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7) := by change (mk (1 + X^3))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7)*mk (1 + X^3)=mk (X + X^2 + X^6 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (X^4 + X^5 + X^7); unfold P; ring
lemma gp15 : (mk (1 + X^3))^15=mk (X + X^2 + X^6 + X^8 + X^9) := by change (mk (1 + X^3))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
lemma gpstep16 : mk (X + X^2 + X^6 + X^8 + X^9)*mk (1 + X^3)=mk (X^6 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (X^9); unfold P; ring
lemma gp16 : (mk (1 + X^3))^16=mk (X^6 + X^8) := by change (mk (1 + X^3))^(15+1)=_; rw [pow_succ,gp15,gpstep16]
lemma gpstep17 : mk (X^6 + X^8)*mk (1 + X^3)=mk (X + X^4 + X^6 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X - X^4); unfold P; ring
lemma gp17 : (mk (1 + X^3))^17=mk (X + X^4 + X^6 + X^8 + X^9) := by change (mk (1 + X^3))^(16+1)=_; rw [pow_succ,gp16,gpstep17]
lemma gpstep18 : mk (X + X^4 + X^6 + X^8 + X^9)*mk (1 + X^3)=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X^2 - X^5 + X^9); unfold P; ring
lemma gp18 : (mk (1 + X^3))^18=mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8) := by change (mk (1 + X^3))^(17+1)=_; rw [pow_succ,gp17,gpstep18]
def labels : Fin 11→Fin 11 := ![10,0,1,2,3,4,5,6,7,8,9]
lemma rpow1 : (mk (1 + X + X^3 + X^6 + X^7 + X^8))^11=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 10) : (mk (bpoly i))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 93,pow_mul,g_final]
  · change (mk (1 + X^3))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 93,pow_mul,g_final]
  · change (mk (1 + X^6))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 93,pow_mul,g_final]
  · change (mk (1 + X^3 + X^6 + X^9))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 93,pow_mul,g_final]
  · change (mk (1 + X^2 + X^5))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 93,pow_mul,g_final]
  · change (mk (1 + X^2 + X^3 + X^8))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 93,pow_mul,g_final]
  · change (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^6
    rw [←gp6,←pow_mul,Nat.mul_comm 6 93,pow_mul,g_final]
  · change (mk (X^2 + X^4 + X^5 + X^6 + X^7 + X^8))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^7
    rw [←gp18,←pow_mul,Nat.mul_comm 18 93,pow_mul,g_final]
    change (mk (1 + X + X^3 + X^6 + X^7 + X^8))^(11+7)=_
    rw [pow_add,rpow1,one_mul]
  · change (mk (X^3 + X^4))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 93,pow_mul,g_final]
  · change (mk (X^3 + X^4 + X^6 + X^7))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 93,pow_mul,g_final]
lemma label_power (i:Fin 11) : (@Fin.cons 10 (fun _=>E) (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)) (fun j=>mk (bpoly j)) i)^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9))^93=(mk (1 + X + X^3 + X^6 + X^7 + X^8))^10
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 11=>(@Fin.cons 10 (fun _=>E) (mk (1 + X + X^3 + X^5 + X^6 + X^8 + X^9)) (fun j=>mk (bpoly j)) i)^93) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=1024) : hasProjectiveCircuitPartition K F 11 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 8 93 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case10Q2K11
