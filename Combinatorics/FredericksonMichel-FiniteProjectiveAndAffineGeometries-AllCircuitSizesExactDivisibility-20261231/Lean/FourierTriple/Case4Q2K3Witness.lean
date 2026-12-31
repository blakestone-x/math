import Case4Q2K3
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Case4Q2K3
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 2→R := ![(1 + X),(1 + X + X^2)]
def Cpoly : Fin 3→R := ![(X^2),(1 + X),(1 + X + X^2)]
def bmat : Fin 2→Fin 4→ZMod 2 := ![![1,1,0,0],![1,1,1,0]]
def Lmat : Fin 2→Fin 4→ZMod 2 := ![![1,0,1,0],![0,0,1,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 4),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 2 4 bpoly Lmat bdegree bleft
lemma zsum : mk (X^2)=-(∑ i:Fin 2,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X^2):R)+(∑ i:Fin 2,bpoly i)=(2:R)*(1 + X + X^2) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X^2)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((X^2):R).natDegree=2 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (X^2))^2=mk (1 + X^3) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X^3); unfold P; ring
lemma pow0_1 : (mk (X^2))^2=mk (1 + X^3) := by change (mk (X^2))^(1*2)=mk (1 + X^3); rw [pow_mul,pow_one,sq0_1]
lemma sq0_2 : (mk (1 + X^3))^2=mk (X + X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (- X - X^2 - X^4 - X^5); unfold P; ring
lemma mul0_2 : mk (X + X^2 + X^3)*mk (X^2)=mk (X + X^3) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X); unfold P; ring
lemma pow0_2_even : (mk (X^2))^4=mk (X + X^2 + X^3) := by change (mk (X^2))^(2*2)=mk (X + X^2 + X^3); rw [pow_mul,pow0_1,sq0_2]
lemma pow0_2 : (mk (X^2))^5=mk (X + X^3) := by change (mk (X^2))^(4+1)=mk (X + X^3); rw [pow_succ,pow0_2_even,mul0_2]
lemma sq1_1 : (mk (1 + X))^2=mk (1 + X^2) := by
  apply mk_pow_of_identity P _ _ 0 (X); unfold P; ring
lemma pow1_1 : (mk (1 + X))^2=mk (1 + X^2) := by change (mk (1 + X))^(1*2)=mk (1 + X^2); rw [pow_mul,pow_one,sq1_1]
lemma sq1_2 : (mk (1 + X^2))^2=mk (X^3) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 - X^3); unfold P; ring
lemma mul1_2 : mk (X^3)*mk (1 + X)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1); unfold P; ring
lemma pow1_2_even : (mk (1 + X))^4=mk (X^3) := by change (mk (1 + X))^(2*2)=mk (X^3); rw [pow_mul,pow1_1,sq1_2]
lemma pow1_2 : (mk (1 + X))^5=mk (1) := by change (mk (1 + X))^(4+1)=mk (1); rw [pow_succ,pow1_2_even,mul1_2]
lemma sq2_1 : (mk (1 + X + X^2))^2=mk (X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (1) (X + X^2); unfold P; ring
lemma pow2_1 : (mk (1 + X + X^2))^2=mk (X^2 + X^3) := by change (mk (1 + X + X^2))^(1*2)=mk (X^2 + X^3); rw [pow_mul,pow_one,sq2_1]
lemma sq2_2 : (mk (X^2 + X^3))^2=mk (X + X^2) := by
  apply mk_pow_of_identity P _ _ (X + X^2) (- X - X^2); unfold P; ring
lemma mul2_2 : mk (X + X^2)*mk (1 + X + X^2)=mk (1 + X + X^3) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^2); unfold P; ring
lemma pow2_2_even : (mk (1 + X + X^2))^4=mk (X + X^2) := by change (mk (1 + X + X^2))^(2*2)=mk (X + X^2); rw [pow_mul,pow2_1,sq2_2]
lemma pow2_2 : (mk (1 + X + X^2))^5=mk (1 + X + X^3) := by change (mk (1 + X + X^2))^(4+1)=mk (1 + X + X^3); rw [pow_succ,pow2_2_even,mul2_2]
def Rpoly : Fin 3→R := ![(X + X^3),(1),(1 + X + X^3)]
def Rmat : Fin 3→Fin 4→ZMod 2 := ![![0,1,0,1],![1,0,0,0],![1,1,0,1]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 4),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 3 4 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 3,(mk (Cpoly i))^5=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_2
  · exact pow1_2
  · exact pow2_2
lemma hc_cons : ∀ i:Fin 3, (mk (Cpoly i))=@Fin.cons 2 (fun _=>E) (mk (X^2)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 3=>(@Fin.cons 2 (fun _=>E) (mk (X^2)) (fun i=>mk (bpoly i)) i)^(5)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=16) : hasProjectiveCircuitPartition K F 3 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 0 5 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case4Q2K3
