import Case10Q3K11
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
namespace Case10Q3K11
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 10→R := ![(1),(X),(X^2),(X^3),(X^4),(X^5),(2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8),(X^7),(X^8),(X^9)]
def bmat : Fin 10→Fin 10→ZMod 3 := ![![1,0,0,0,0,0,0,0,0,0],![0,1,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,0,0],![0,0,0,0,0,1,0,0,0,0],![2,0,0,1,2,1,2,2,2,0],![0,0,0,0,0,0,0,1,0,0],![0,0,0,0,0,0,0,0,1,0],![0,0,0,0,0,0,0,0,0,1]]
def Lmat : Fin 10→Fin 10→ZMod 3 := ![![1,0,0,0,0,0,2,0,0,0],![0,1,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0],![0,0,0,1,0,0,1,0,0,0],![0,0,0,0,1,0,2,0,0,0],![0,0,0,0,0,1,1,0,0,0],![0,0,0,0,0,0,2,0,0,0],![0,0,0,0,0,0,2,1,0,0],![0,0,0,0,0,0,2,0,1,0],![0,0,0,0,0,0,0,0,0,1]]
lemma bpoly_row (i:Fin 10) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial,C_ofNat] <;> ring
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 10),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 3) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 10 10 bpoly Lmat bdegree bleft
lemma zsum : mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=-(∑ i:Fin 10,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9):R)+(∑ i:Fin 10,bpoly i)=(3:R)*(1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (3:R)=0 := CharP.cast_eq_zero R 3
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9):R).natDegree=9 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9):R).natDegree=9 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9):R)-1).natDegree=9 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_pow1 : (mk (X))^2=mk (X^2) := by change (mk (X))^(1*2)=mk (X^2); rw [pow_mul,pow_one,g_sq1]
lemma g_sq2 : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_mul2 : mk (X^4)*mk (X)=mk (X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow2_even : (mk (X))^4=mk (X^4) := by change (mk (X))^(2*2)=mk (X^4); rw [pow_mul,g_pow1,g_sq2]
lemma g_pow2 : (mk (X))^5=mk (X^5) := by change (mk (X))^(4+1)=mk (X^5); rw [pow_succ,g_pow2_even,g_mul2]
lemma g_sq3 : (mk (X^5))^2=mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X^3 - X^5 - X^7 - X^8 - X^9); unfold P; ring
lemma g_pow3 : (mk (X))^10=mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9) := by change (mk (X))^(5*2)=mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9); rw [pow_mul,g_pow2,g_sq3]
lemma g_sq4 : (mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9))^2=mk (2 + X + 2*X^4 + X^5 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^5 + 2*X^7 + X^8) (- X - 2*X^4 - X^5 - X^6 + X^7 - X^9 - 3*X^10 + X^15 + X^16); unfold P; ring
lemma g_pow4 : (mk (X))^20=mk (2 + X + 2*X^4 + X^5 + X^7 + X^8 + X^9) := by change (mk (X))^(10*2)=mk (2 + X + 2*X^4 + X^5 + X^7 + X^8 + X^9); rw [pow_mul,g_pow3,g_sq4]
lemma g_sq5 : (mk (2 + X + 2*X^4 + X^5 + X^7 + X^8 + X^9))^2=mk (1 + 2*X + 2*X^2 + X^5 + 2*X^6 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + X^4 + 2*X^6 + X^8) (1 - X^2 + X^4 + X^5 - 2*X^6 - X^7 + 2*X^8 - X^10 - 3*X^11 + X^12 - X^15); unfold P; ring
lemma g_mul5 : mk (1 + 2*X + 2*X^2 + X^5 + 2*X^6 + X^7 + X^8)*mk (X)=mk (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow5_even : (mk (X))^40=mk (1 + 2*X + 2*X^2 + X^5 + 2*X^6 + X^7 + X^8) := by change (mk (X))^(20*2)=mk (1 + 2*X + 2*X^2 + X^5 + 2*X^6 + X^7 + X^8); rw [pow_mul,g_pow4,g_sq5]
lemma g_pow5 : (mk (X))^41=mk (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7 + X^8 + X^9) := by change (mk (X))^(40+1)=mk (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7 + X^8 + X^9); rw [pow_succ,g_pow5_even,g_mul5]
lemma g_sq6 : (mk (X + 2*X^2 + 2*X^3 + X^6 + 2*X^7 + X^8 + X^9))^2=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^4 + X^6 + X^8) (- 1 - X + 2*X^5 - X^6 - X^7 + X^8 + X^9 + 3*X^10 + X^12 - X^13 + X^14 + X^15 + X^16); unfold P; ring
lemma g_mul6 : mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + X^8 + X^9)*mk (X)=mk (2 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3 - X^8 - X^9); unfold P; ring
lemma g_pow6_even : (mk (X))^82=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + X^8 + X^9) := by change (mk (X))^(41*2)=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + X^8 + X^9); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (X))^83=mk (2 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^8 + 2*X^9) := by change (mk (X))^(82+1)=mk (2 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^8 + 2*X^9); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_sq7 : (mk (2 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^8 + 2*X^9))^2=mk (1 + X + X^2 + X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + 2*X^3 + X^4 + X^5 + X^6 + X^8) (1 + 2*X + 2*X^2 + 3*X^3 + 4*X^4 + 3*X^5 + 2*X^7 + 2*X^8 + 4*X^9 + 3*X^10 + 2*X^11 + 3*X^12 - X^14 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma g_mul7 : mk (1 + X + X^2 + X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8)*mk (X)=mk (X + X^2 + X^3 + X^4 + 2*X^5 + X^7 + 2*X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow7_even : (mk (X))^166=mk (1 + X + X^2 + X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8) := by change (mk (X))^(83*2)=mk (1 + X + X^2 + X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8); rw [pow_mul,g_pow6,g_sq7]
lemma g_pow7 : (mk (X))^167=mk (X + X^2 + X^3 + X^4 + 2*X^5 + X^7 + 2*X^8 + 2*X^9) := by change (mk (X))^(166+1)=mk (X + X^2 + X^3 + X^4 + 2*X^5 + X^7 + 2*X^8 + 2*X^9); rw [pow_succ,g_pow7_even,g_mul7]
lemma g_sq8 : (mk (X + X^2 + X^3 + X^4 + 2*X^5 + X^7 + 2*X^8 + 2*X^9))^2=mk (1 + X + 2*X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 2*X^3 + X^5 + X^6 + X^8) (- 1 - X - 2*X^3 - X^4 - X^5 - X^6 - 2*X^8 + X^10 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma g_mul8 : mk (1 + X + 2*X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8 + X^9)*mk (X)=mk (2 + X + X^2 + X^3 + 2*X^4 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3); unfold P; ring
lemma g_pow8_even : (mk (X))^334=mk (1 + X + 2*X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8 + X^9) := by change (mk (X))^(167*2)=mk (1 + X + 2*X^3 + 2*X^4 + X^6 + 2*X^7 + 2*X^8 + X^9); rw [pow_mul,g_pow7,g_sq8]
lemma g_pow8 : (mk (X))^335=mk (2 + X + X^2 + X^3 + 2*X^4 + X^8) := by change (mk (X))^(334+1)=mk (2 + X + X^2 + X^3 + 2*X^4 + X^8); rw [pow_succ,g_pow8_even,g_mul8]
lemma g_sq9 : (mk (2 + X + X^2 + X^3 + 2*X^4 + X^8))^2=mk (X + X^2 + 2*X^4 + X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^5 + X^6) (1 + X + X^2 + X^3 + 3*X^4 + X^8 - X^9 - X^10 - X^11 - X^13 - X^14 - X^15); unfold P; ring
lemma g_mul9 : mk (X + X^2 + 2*X^4 + X^5 + 2*X^6 + X^7)*mk (X)=mk (X^2 + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow9_even : (mk (X))^670=mk (X + X^2 + 2*X^4 + X^5 + 2*X^6 + X^7) := by change (mk (X))^(335*2)=mk (X + X^2 + 2*X^4 + X^5 + 2*X^6 + X^7); rw [pow_mul,g_pow8,g_sq9]
lemma g_pow9 : (mk (X))^671=mk (X^2 + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8) := by change (mk (X))^(670+1)=mk (X^2 + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8); rw [pow_succ,g_pow9_even,g_mul9]
lemma g_sq10 : (mk (X^2 + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8))^2=mk (2*X^7 + 2*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (X^4 + 2*X^5 + X^6) (2*X^10 + X^11 + 2*X^12 + X^13); unfold P; ring
lemma g_pow10 : (mk (X))^1342=mk (2*X^7 + 2*X^8 + 2*X^9) := by change (mk (X))^(671*2)=mk (2*X^7 + 2*X^8 + 2*X^9); rw [pow_mul,g_pow9,g_sq10]
lemma g_sq11 : (mk (2*X^7 + 2*X^8 + 2*X^9))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + X^3 + 2*X^4 + 2*X^6 + X^8) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 3*X^5 - 3*X^6 - 4*X^7 - 3*X^8 - 6*X^9 - 3*X^10 - 5*X^11 - 2*X^12 - 3*X^13 + X^15 + 3*X^16 + 2*X^17 + X^18); unfold P; ring
lemma g_pow11 : (mk (X))^2684=mk (1 + X + X^2 + X^3 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9) := by change (mk (X))^(1342*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9); rw [pow_mul,g_pow10,g_sq11]
lemma g_sq12 : (mk (1 + X + X^2 + X^3 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9))^2=mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + X^8) (- X^4 - X^5 - 2*X^6 + X^8 + X^10 - 2*X^11 - X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 2*X^17 + X^18); unfold P; ring
lemma g_pow12 : (mk (X))^5368=mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9) := by change (mk (X))^(2684*2)=mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9); rw [pow_mul,g_pow11,g_sq12]
lemma g_final : (mk (X))^5368=mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9) := g_pow12
lemma z_sq1 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^2=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + 2*X^7 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^3 + 2*X^4 + 2*X^5 + X^7 + X^8) (- 1 - X + X^2 + X^3 - X^6 - 2*X^8 - 2*X^9 - X^10 + X^11 - X^12 - 3*X^13 - X^14 - X^16 - X^17 + X^18); unfold P; ring
lemma z_pow1 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^2=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + 2*X^7 + 2*X^8) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(1*2)=mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + 2*X^7 + 2*X^8); rw [pow_mul,pow_one,z_sq1]
lemma z_sq2 : (mk (2 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^6 + 2*X^7 + 2*X^8))^2=mk (2 + X^2 + 2*X^5 + X^6 + 2*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2 + 2*X^4 + X^6) (X + X^2 + 2*X^3 + 3*X^4 + 4*X^6 + 4*X^7 + 5*X^8 + X^9 + 5*X^10 + 3*X^11 + 3*X^12 + X^13 + 3*X^14 + 2*X^15 + X^16); unfold P; ring
lemma z_mul2 : mk (2 + X^2 + 2*X^5 + X^6 + 2*X^8 + X^9)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (1 + 2*X + 2*X^4 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + X^2 + 2*X^4 + 2*X^5 + X^6 + 2*X^8) (- 1 + X^2 - 2*X^4 - 2*X^5 - X^7 - 2*X^8 - 2*X^9 - X^10 - X^11 - X^12 - 3*X^13 - X^15 - X^16); unfold P; ring
lemma z_pow2_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^4=mk (2 + X^2 + 2*X^5 + X^6 + 2*X^8 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(2*2)=mk (2 + X^2 + 2*X^5 + X^6 + 2*X^8 + X^9); rw [pow_mul,z_pow1,z_sq2]
lemma z_pow2 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^5=mk (1 + 2*X + 2*X^4 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(4+1)=mk (1 + 2*X + 2*X^4 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9); rw [pow_succ,z_pow2_even,z_mul2]
lemma z_sq3 : (mk (1 + 2*X + 2*X^4 + X^5 + X^6 + 2*X^7 + X^8 + 2*X^9))^2=mk (2 + X + 2*X^3 + X^5 + 2*X^6 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (2 + X^2 + X^4 + X^6 + 2*X^7 + X^8) (- 1 + X + X^2 - 2*X^3 + X^4 + X^5 + X^6 + 3*X^8 + X^9 + 2*X^10 + X^11 + X^12 + 3*X^13 + 2*X^14 + X^15 + X^16 + X^18); unfold P; ring
lemma z_pow3 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^10=mk (2 + X + 2*X^3 + X^5 + 2*X^6 + 2*X^8) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(5*2)=mk (2 + X + 2*X^3 + X^5 + 2*X^6 + 2*X^8); rw [pow_mul,z_pow2,z_sq3]
lemma z_sq4 : (mk (2 + X + 2*X^3 + X^5 + 2*X^6 + 2*X^8))^2=mk (2 + X + 2*X^2 + 2*X^4 + X^5 + 2*X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + 2*X^4 + X^5 + X^6) (X - X^2 + X^3 - 2*X^5 + 3*X^6 - 2*X^7 + 2*X^8 - 2*X^10 + X^11 - X^12 - X^13 + X^14 - X^15 + X^16); unfold P; ring
lemma z_pow4 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^20=mk (2 + X + 2*X^2 + 2*X^4 + X^5 + 2*X^6) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(10*2)=mk (2 + X + 2*X^2 + 2*X^4 + X^5 + 2*X^6); rw [pow_mul,z_pow3,z_sq4]
lemma z_sq5 : (mk (2 + X + 2*X^2 + 2*X^4 + X^5 + 2*X^6))^2=mk (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2) (1 + 2*X^2 + 2*X^4 + X^5 + 4*X^6 + X^7 + 3*X^8 - X^9 + X^10 + X^12); unfold P; ring
lemma z_mul5 : mk (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^9)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (X + 2*X^4 + X^6 + X^7 + 2*X^8) := by
  apply mk_mul_of_identity P _ _ _ (2*X + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^7 + X^8) (- X + X^2 + 2*X^3 + X^4 + 2*X^5 + 2*X^7 + X^9 - X^13 - X^14 - X^17 + X^18); unfold P; ring
lemma z_pow5_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^40=mk (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(20*2)=mk (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^9); rw [pow_mul,z_pow4,z_sq5]
lemma z_pow5 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^41=mk (X + 2*X^4 + X^6 + X^7 + 2*X^8) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(40+1)=mk (X + 2*X^4 + X^6 + X^7 + 2*X^8); rw [pow_succ,z_pow5_even,z_mul5]
lemma z_sq6 : (mk (X + 2*X^4 + X^6 + X^7 + 2*X^8))^2=mk (2 + X^2 + 2*X^3 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X^3 + 2*X^5 + X^6) (- 1 - 2*X^3 - 2*X^6 - X^8 - X^10 + X^12 - X^13 + X^16); unfold P; ring
lemma z_mul6 : mk (2 + X^2 + 2*X^3 + X^6 + X^7)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (1 + X + X^2 + X^4 + 2*X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X^4 + X^5 + 2*X^6) (- 1 + X + X^2 + X^4 - X^7 + X^8 - X^9 - X^10 - X^11 + X^12 - 2*X^13 - 2*X^14 - X^15); unfold P; ring
lemma z_pow6_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^82=mk (2 + X^2 + 2*X^3 + X^6 + X^7) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(41*2)=mk (2 + X^2 + 2*X^3 + X^6 + X^7); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^83=mk (1 + X + X^2 + X^4 + 2*X^5 + 2*X^6) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(82+1)=mk (1 + X + X^2 + X^4 + 2*X^5 + 2*X^6); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_sq7 : (mk (1 + X + X^2 + X^4 + 2*X^5 + 2*X^6))^2=mk (2*X + 2*X^2 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^2) (X^4 + 3*X^6 + X^7 + X^8 + 2*X^10 + 2*X^11 + X^12); unfold P; ring
lemma z_mul7 : mk (2*X + 2*X^2 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (2*X + X^3 + 2*X^4 + 2*X^6 + 2*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + 2*X^4 + X^7 + 2*X^8) (- X + X^2 + 2*X^3 + X^7 + X^8 + 2*X^10 - X^12 - 2*X^13 + X^14 - X^17); unfold P; ring
lemma z_pow7_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^166=mk (2*X + 2*X^2 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(83*2)=mk (2*X + 2*X^2 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9); rw [pow_mul,z_pow6,z_sq7]
lemma z_pow7 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^167=mk (2*X + X^3 + 2*X^4 + 2*X^6 + 2*X^8 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(166+1)=mk (2*X + X^3 + 2*X^4 + 2*X^6 + 2*X^8 + X^9); rw [pow_succ,z_pow7_even,z_mul7]
lemma z_sq8 : (mk (2*X + X^3 + 2*X^4 + 2*X^6 + 2*X^8 + X^9))^2=mk (2*X^3 + X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4 + 2*X^6 + 2*X^7 + X^8) (X^2 - X^3 + X^4 + 2*X^5 - X^6 + 2*X^7 + X^9 + 2*X^10 - 2*X^11 + 2*X^12 - X^13 + X^14 - X^15 - X^16); unfold P; ring
lemma z_mul8 : mk (2*X^3 + X^8 + 2*X^9)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (1 + X^3 + X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + X^3 + X^4 + 2*X^6 + X^8) (- 1 - 2*X^3 + X^4 - X^6 - 2*X^7 - X^8 - 2*X^9 + X^10 - X^11 + X^12 - 2*X^13 - X^15 - X^16 + X^18); unfold P; ring
lemma z_pow8_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^334=mk (2*X^3 + X^8 + 2*X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(167*2)=mk (2*X^3 + X^8 + 2*X^9); rw [pow_mul,z_pow7,z_sq8]
lemma z_pow8 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^335=mk (1 + X^3 + X^6 + 2*X^7) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(334+1)=mk (1 + X^3 + X^6 + 2*X^7); rw [pow_succ,z_pow8_even,z_mul8]
lemma z_sq9 : (mk (1 + X^3 + X^6 + 2*X^7))^2=mk (2 + X + X^2 + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^3 + X^4) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 3*X^5 - 2*X^6 - 2*X^7 - 3*X^8 - 3*X^9 - 2*X^10 - 3*X^11 - 2*X^12 + X^14); unfold P; ring
lemma z_mul9 : mk (2 + X + X^2 + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^9)*mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)=mk (X + 2*X^2 + 2*X^3 + X^4 + X^5 + X^6 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^7 + 2*X^8) (X + X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^8 + 4*X^9 + 2*X^10 + X^12 + X^14 - X^17); unfold P; ring
lemma z_pow9_even : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^670=mk (2 + X + X^2 + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(335*2)=mk (2 + X + X^2 + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^9); rw [pow_mul,z_pow8,z_sq9]
lemma z_pow9 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^671=mk (X + 2*X^2 + 2*X^3 + X^4 + X^5 + X^6 + X^7 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(670+1)=mk (X + 2*X^2 + 2*X^3 + X^4 + X^5 + X^6 + X^7 + X^9); rw [pow_succ,z_pow9_even,z_mul9]
lemma z_sq10 : (mk (X + 2*X^2 + 2*X^3 + X^4 + X^5 + X^6 + X^7 + X^9))^2=mk (2*X + X^3 + X^4 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + X^8) (- X + X^3 + X^4 + 2*X^5 + 2*X^6 + X^7 + X^8 - X^11 - 2*X^13 - 2*X^14 - 2*X^15 - X^16 - X^17); unfold P; ring
lemma z_pow10 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^1342=mk (2*X + X^3 + X^4 + 2*X^8) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(671*2)=mk (2*X + X^3 + X^4 + 2*X^8); rw [pow_mul,z_pow9,z_sq10]
lemma z_sq11 : (mk (2*X + X^3 + X^4 + 2*X^8))^2=mk (2 + X + 2*X^5 + 2*X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2 + X^3 + X^5 + X^6) (- 1 - X + X^2 - X^3 - X^5 - 2*X^6 - X^7 - 2*X^8 - 3*X^10 - X^11 - X^13 - X^14 - X^15 + X^16); unfold P; ring
lemma z_pow11 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^2684=mk (2 + X + 2*X^5 + 2*X^7 + X^9) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(1342*2)=mk (2 + X + 2*X^5 + 2*X^7 + X^9); rw [pow_mul,z_pow10,z_sq11]
lemma z_sq12 : (mk (2 + X + 2*X^5 + 2*X^7 + X^9))^2=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^4 + 2*X^5 + X^6 + X^7 + X^8) (1 - X^2 - 2*X^4 - X^6 - X^7 - X^8 - 2*X^9 - 2*X^10 - 4*X^11 - 3*X^13 - 2*X^15 - X^17); unfold P; ring
lemma z_pow12 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^5368=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^(2684*2)=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_mul,z_pow11,z_sq12]
lemma z_final : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^5368=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := z_pow12
lemma rm_sq1 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^2=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + 2*X^3 + 2*X^5 + X^7 + X^8) (- X - X^4 + X^5 - X^6 - X^8 + X^9 - 3*X^10 - 2*X^13 + X^14 - X^16 - X^17 + X^18); unfold P; ring
lemma rm_pow1 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^2=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(1*2)=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9); rw [pow_mul,pow_one,rm_sq1]
lemma rm_sq2 : (mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9))^2=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^8) (- 1 - X^5 - X^6 - X^8 + X^9 + X^11 + X^12 - X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma rm_mul2 : mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8)*mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)=mk (1 + 2*X + X^5 + X^7 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7) (- X + X^2 + X^5 - X^6 - 2*X^10 + 2*X^11 - 2*X^12 - X^16 + X^17); unfold P; ring
lemma rm_pow2_even : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^4=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(2*2)=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_pow2 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^5=mk (1 + 2*X + X^5 + X^7 + 2*X^9) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(4+1)=mk (1 + 2*X + X^5 + X^7 + 2*X^9); rw [pow_succ,rm_pow2_even,rm_mul2]
lemma rm_sq3 : (mk (1 + 2*X + X^5 + X^7 + 2*X^9))^2=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^4 + 2*X^5 + X^6 + X^7 + X^8) (- 2*X^4 - 2*X^5 - X^6 - 3*X^7 - X^8 - 2*X^9 - X^10 - 4*X^11 - 2*X^12 - 3*X^13 - X^14 - 2*X^15 - X^17 + X^18); unfold P; ring
lemma rm_pow3 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^10=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(5*2)=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_mul,rm_pow2,rm_sq3]
lemma rm_final : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^10=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := rm_pow3
lemma rk_sq1 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^2=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + 2*X^3 + 2*X^5 + X^7 + X^8) (- X - X^4 + X^5 - X^6 - X^8 + X^9 - 3*X^10 - 2*X^13 + X^14 - X^16 - X^17 + X^18); unfold P; ring
lemma rk_pow1 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^2=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(1*2)=mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9); rw [pow_mul,pow_one,rk_sq1]
lemma rk_sq2 : (mk (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7 + 2*X^8 + 2*X^9))^2=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + X^8) (- 1 - X^5 - X^6 - X^8 + X^9 + X^11 + X^12 - X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma rk_mul2 : mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8)*mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)=mk (1 + 2*X + X^5 + X^7 + 2*X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + 2*X^3 + X^5 + X^6 + X^7) (- X + X^2 + X^5 - X^6 - 2*X^10 + 2*X^11 - 2*X^12 - X^16 + X^17); unfold P; ring
lemma rk_pow2_even : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^4=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(2*2)=mk (2 + 2*X^2 + X^5 + 2*X^6 + 2*X^8); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^5=mk (1 + 2*X + X^5 + X^7 + 2*X^9) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(4+1)=mk (1 + 2*X + X^5 + X^7 + 2*X^9); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_sq3 : (mk (1 + 2*X + X^5 + X^7 + 2*X^9))^2=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^4 + 2*X^5 + X^6 + X^7 + X^8) (- 2*X^4 - 2*X^5 - X^6 - 3*X^7 - X^8 - 2*X^9 - X^10 - 4*X^11 - 2*X^12 - 3*X^13 - X^14 - 2*X^15 - X^17 + X^18); unfold P; ring
lemma rk_mul3 : mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7)*mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (2*X + X^3 + 2*X^4 + 2*X^5 + X^6) (X^2 + X^3 + 2*X^5 + 2*X^7 + X^10 + X^11 - 2*X^13 - X^14 + X^16); unfold P; ring
lemma rk_pow3_even : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^10=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(5*2)=mk (1 + 2*X + 2*X^2 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_mul,rk_pow2,rk_sq3]
lemma rk_pow3 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^11=mk (1) := by change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(10+1)=mk (1); rw [pow_succ,rk_pow3_even,rk_mul3]
lemma rk_final : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^11=mk (1) := rk_pow3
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
lemma gpstep10 : mk (X^9)*mk (X)=mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3 - X^5 - X^7 - X^8 - X^9); unfold P; ring
lemma gp10 : (mk (X))^10=mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9) := by change (mk (X))^(9+1)=_; rw [pow_succ,gp9,gpstep10]
lemma gpstep11 : mk (2 + X^3 + X^5 + 2*X^7 + 2*X^8 + X^9)*mk (X)=mk (2 + 2*X + X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3 - X^5 - X^7); unfold P; ring
lemma gp11 : (mk (X))^11=mk (2 + 2*X + X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8) := by change (mk (X))^(10+1)=_; rw [pow_succ,gp10,gpstep11]
lemma gpstep12 : mk (2 + 2*X + X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8)*mk (X)=mk (2*X + 2*X^2 + X^4 + X^5 + X^6 + X^7 + 2*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp12 : (mk (X))^12=mk (2*X + 2*X^2 + X^4 + X^5 + X^6 + X^7 + 2*X^8 + X^9) := by change (mk (X))^(11+1)=_; rw [pow_succ,gp11,gpstep12]
lemma gpstep13 : mk (2*X + 2*X^2 + X^4 + X^5 + X^6 + X^7 + 2*X^8 + X^9)*mk (X)=mk (2 + 2*X^2 + 2*X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^5); unfold P; ring
lemma gp13 : (mk (X))^13=mk (2 + 2*X^2 + 2*X^5 + X^6) := by change (mk (X))^(12+1)=_; rw [pow_succ,gp12,gpstep13]
lemma gpstep14 : mk (2 + 2*X^2 + 2*X^5 + X^6)*mk (X)=mk (2*X + 2*X^3 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp14 : (mk (X))^14=mk (2*X + 2*X^3 + 2*X^6 + X^7) := by change (mk (X))^(13+1)=_; rw [pow_succ,gp13,gpstep14]
lemma gpstep15 : mk (2*X + 2*X^3 + 2*X^6 + X^7)*mk (X)=mk (2*X^2 + 2*X^4 + 2*X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp15 : (mk (X))^15=mk (2*X^2 + 2*X^4 + 2*X^7 + X^8) := by change (mk (X))^(14+1)=_; rw [pow_succ,gp14,gpstep15]
lemma gpstep16 : mk (2*X^2 + 2*X^4 + 2*X^7 + X^8)*mk (X)=mk (2*X^3 + 2*X^5 + 2*X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp16 : (mk (X))^16=mk (2*X^3 + 2*X^5 + 2*X^8 + X^9) := by change (mk (X))^(15+1)=_; rw [pow_succ,gp15,gpstep16]
lemma gpstep17 : mk (2*X^3 + 2*X^5 + 2*X^8 + X^9)*mk (X)=mk (2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^3 - X^5 - X^7 - X^8); unfold P; ring
lemma gp17 : (mk (X))^17=mk (2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8) := by change (mk (X))^(16+1)=_; rw [pow_succ,gp16,gpstep17]
def labels : Fin 11→Fin 11 := ![10,0,1,2,3,4,5,6,7,8,9]
lemma rpow1 : (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^11=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 10) : (mk (bpoly i))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (1))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^0
    rw [←gp0,←pow_mul,Nat.mul_comm 0 5368,pow_mul,g_final]
  · change (mk (X))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 5368,pow_mul,g_final]
  · change (mk (X^2))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 5368,pow_mul,g_final]
  · change (mk (X^3))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 5368,pow_mul,g_final]
  · change (mk (X^4))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 5368,pow_mul,g_final]
  · change (mk (X^5))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 5368,pow_mul,g_final]
  · change (mk (2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^6
    rw [←gp17,←pow_mul,Nat.mul_comm 17 5368,pow_mul,g_final]
    change (mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(11+6)=_
    rw [pow_add,rpow1,one_mul]
  · change (mk (X^7))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^7
    rw [←gp7,←pow_mul,Nat.mul_comm 7 5368,pow_mul,g_final]
  · change (mk (X^8))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^8
    rw [←gp8,←pow_mul,Nat.mul_comm 8 5368,pow_mul,g_final]
  · change (mk (X^9))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^9
    rw [←gp9,←pow_mul,Nat.mul_comm 9 5368,pow_mul,g_final]
lemma label_power (i:Fin 11) : (@Fin.cons 10 (fun _=>E) (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)) (fun j=>mk (bpoly j)) i)^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9))^5368=(mk (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^9))^10
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 11=>(@Fin.cons 10 (fun _=>E) (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^9)) (fun j=>mk (bpoly j)) i)^5368) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 3) K] [Module (ZMod 3) F] [IsScalarTower (ZMod 3) K K] [IsScalarTower (ZMod 3) K F]
    (hK:Fintype.card K=3) (hF:Fintype.card F=59049) : hasProjectiveCircuitPartition K F 11 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 8 5368 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne labels_inj
#print axioms case_partition
end Case10Q3K11
