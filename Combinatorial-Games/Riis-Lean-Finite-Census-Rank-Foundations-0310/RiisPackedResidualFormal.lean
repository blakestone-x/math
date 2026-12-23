import Mathlib
import RiisUnequalFormal
/-! Certified centered-base polynomial encoding for exact integer residuals.
    Replaces quadratic coefficient convolution by a large-integer product
    and linear centered digit extraction. No native_decide or assumptions
    on the arithmetic algorithm are required. -/
open Finset
open scoped BigOperators
namespace RiisPackedResidual
open RiisUnequal
set_option maxHeartbeats 2000000

def sumRange (n : Nat) (f : Nat→Int) : Int :=
  match n with | 0=>0 | k+1=>sumRange k f+f k

theorem sumRange_correct (n : Nat) (f : Nat→Int) :
    sumRange n f=∑ i∈range n,f i := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih => rw [sumRange,sum_range_succ,ih]

def encode (B : Int) (n : Nat) (f : Nat→Int) : Int :=
  match n with | 0=>0 | k+1=>f 0+B*encode B k (fun j=>f (j+1))

theorem encode_correct (B : Int) (n : Nat) (f : Nat→Int) :
    encode B n f=∑ i∈range n,f i*B^i := by
  induction n generalizing f with
  | zero => simp [encode]
  | succ n ih =>
    rw [encode,ih,sum_range_succ',pow_zero,mul_one,mul_sum]
    simp_rw [pow_succ]
    rw [add_comm (f 0)]
    congr 1
    apply sum_congr rfl
    intro i hi
    ring

def radix (C : Int) : Int := 2*(C+1)
def center (C x : Int) : Int := (x+C+1)%radix C-(C+1)
def decodeL1 (C : Int) (n : Nat) (x : Int) : Int :=
  match n with
  | 0=>0
  | k+1=> |center C x|+decodeL1 C k ((x-center C x)/radix C)

theorem radix_pos (C : Int) (HC : 0 ≤ C) : 0 < radix C := by unfold radix;omega

theorem centered_digit (C a b : Int) (HC : 0 ≤ C) (Ha : |a|≤C) :
    center C (a+radix C*b)=a := by
  have Hbounds := abs_le.mp Ha
  unfold center
  rw [show a+radix C*b+C+1=(a+C+1)+radix C*b by ring,Int.add_mul_emod_self_left,
    Int.emod_eq_of_lt (by omega : 0 ≤ a+C+1) (by unfold radix;omega : a+C+1 < radix C)]
  ring

theorem decode_correct (C : Int) (n : Nat) (f : Nat→Int) (HC : 0 ≤ C)
    (H : ∀ i,i < n→|f i|≤C) :
    decodeL1 C n (encode (radix C) n f)=l1Z n f := by
  induction n generalizing f with
  | zero => simp [decodeL1,encode,l1Z]
  | succ n ih =>
    rw [encode,decodeL1,centered_digit C (f 0) _ HC (H 0 (by omega))]
    rw [show f 0+radix C*encode (radix C) n (fun j=>f (j+1))-f 0=radix C*encode (radix C) n (fun j=>f (j+1)) by ring]
    rw [Int.mul_ediv_cancel_left _ (radix_pos C HC).ne',ih (fun j=>f (j+1)) (fun i hi=>H (i+1) (by omega))]
    unfold l1Z
    rw [sum_range_succ',add_comm]

theorem scatter_int (s t u : Finset Nat) (P : Nat→Nat→Int) (pos : Nat→Nat→Nat)
    (w : Nat→Int) (hp : ∀ i∈s, ∀ d∈t,pos i d∈u) :
    (∑ k∈u,(∑ i∈s,∑ d∈t,if k=pos i d then P i d else 0)*w k)=
       ∑ i∈s,∑ d∈t,P i d*w (pos i d) := by
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro d hd
  simp [ite_mul,hp i hi d hd]

theorem encode_coeff (B : Int) (m n : Nat) (P Q T R : Nat→Int) :
    encode B (m+n) (coeffZ m n P Q T R) =
      encode B n T*encode B (m+1) P+
      encode B m R*encode B (n+1) (fun d=>Q (n-d)) := by
  simp_rw [encode_correct]
  unfold coeffZ
  simp_rw [add_mul,sum_add_distrib]
  congr 1
  · rw [scatter_int _ _ _ (fun i d=>T i*P d) (fun i d=>i+d) (fun k=>B^k)
        (by intro i hi d hd;simp only [mem_range] at *;omega)]
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    rw [mul_sum]
    apply sum_congr rfl
    intro d hd
    rw [pow_add]
    ring
  · rw [scatter_int _ _ _ (fun i d=>R i*Q d) (fun i d=>i+(n-d)) (fun k=>B^k)
        (by intro i hi d hd;simp only [mem_range] at *;omega)]
    rw [show (∑ d∈range (n+1),Q (n-d)*B^d)=∑ d∈range (n+1),Q d*B^(n-d) by
      rw [←sum_range_reflect]
      apply sum_congr rfl
      intro d hd
      have Hd:=mem_range.mp hd
      rw [show n+1-1-d=n-d by omega,Nat.sub_sub_self (by omega)]]
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    rw [mul_sum]
    apply sum_congr rfl
    intro d hd
    rw [pow_add]
    ring

def residue (D : Int) (m n : Nat) (P Q T R : Nat→Int) (k : Nat) : Int :=
  coeffZ m n P Q T R k-if k=m then D^2 else 0

theorem encode_residue (B D : Int) (m n : Nat) (P Q T R : Nat→Int) (hn : 0 < n) :
    encode B (m+n) (residue D m n P Q T R)=
      encode B n T*encode B (m+1) P+encode B m R*encode B (n+1) (fun d=>Q (n-d))-D^2*B^m := by
  rw [encode_correct]
  unfold residue
  simp_rw [sub_mul,sum_sub_distrib]
  rw [←encode_correct,encode_coeff]
  have E : (∑ k∈range (m+n),(if k=m then D^2 else 0)*B^k)=D^2*B^m := by
    rw [sum_eq_single m]
    · simp
    · intro k hk hne
      rw [if_neg hne,zero_mul]
    · intro Hnot
      exact False.elim (Hnot (mem_range.mpr (by omega)))
  rw [E]

def coeffBound (D : Int) (m n : Nat) (P Q T R : Nat→Int) : Int :=
  l1Z n T*l1Z (m+1) P+l1Z m R*l1Z (n+1) Q+D^2

theorem l1_nonneg (n : Nat) (f : Nat→Int) : 0 ≤ l1Z n f := sum_nonneg (fun _ _=>abs_nonneg _)

theorem inner_abs_bound (m n : Nat) (P T : Nat→Int) (pred : Nat→Nat→Prop) [DecidableRel pred] :
    |∑ i∈range n,∑ d∈range (m+1),if pred i d then T i*P d else 0| ≤
      l1Z n T*l1Z (m+1) P := by
  refine (abs_sum_le_sum_abs _ _).trans ?_
  unfold l1Z
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  refine (abs_sum_le_sum_abs _ _).trans ?_
  rw [mul_sum]
  apply sum_le_sum
  intro d hd
  split
  · rw [abs_mul]
  · rw [abs_zero]
    exact mul_nonneg (abs_nonneg _) (abs_nonneg _)

theorem coeffBound_nonneg (D : Int) (m n : Nat) (P Q T R : Nat→Int) :
    0 ≤ coeffBound D m n P Q T R := by
  unfold coeffBound
  exact add_nonneg (add_nonneg (mul_nonneg (l1_nonneg _ _) (l1_nonneg _ _)) (mul_nonneg (l1_nonneg _ _) (l1_nonneg _ _))) (sq_nonneg _)

theorem residue_bound (D : Int) (m n : Nat) (P Q T R : Nat→Int) (k : Nat) :
    |residue D m n P Q T R k|≤coeffBound D m n P Q T R := by
  unfold residue coeffBound
  have H1:=inner_abs_bound m n P T (fun i d=>k=i+d)
  have H2:=inner_abs_bound n m Q R (fun i d=>k=i+(n-d))
  have Hcoef : |coeffZ m n P Q T R k|≤l1Z n T*l1Z (m+1) P+l1Z m R*l1Z (n+1) Q := by
    unfold coeffZ
    exact (abs_add_le _ _).trans (add_le_add H1 H2)
  have Hδ : |if k=m then D^2 else 0|≤D^2 := by
    split
    · rw [abs_of_nonneg (sq_nonneg _)]
    · rw [abs_zero]
      exact sq_nonneg _
  rw [sub_eq_add_neg]
  refine (abs_add_le _ _).trans ?_
  rw [abs_neg]
  exact add_le_add Hcoef Hδ

def l1fast (n : Nat) (f : Nat→Int) := sumRange n (fun i=>|f i|)
def coeffBoundFast (D : Int) (m n : Nat) (P Q T R : Nat→Int) : Int :=
  l1fast n T*l1fast (m+1) P+l1fast m R*l1fast (n+1) Q+D^2

def packedL1 (D : Int) (m n : Nat) (P Q T R : Nat→Int) : Int :=
  let C:=coeffBoundFast D m n P Q T R
  let B:=radix C
  decodeL1 C (m+n) (encode B n T*encode B (m+1) P+
    encode B m R*encode B (n+1) (fun d=>Q (n-d))-D^2*B^m)

theorem packedL1_correct (D : Int) (m n : Nat) (P Q T R : Nat→Int) (hn : 0 < n) :
    packedL1 D m n P Q T R=l1Z (m+n) (residue D m n P Q T R) := by
  have HC : coeffBoundFast D m n P Q T R=coeffBound D m n P Q T R := by
    simp [coeffBoundFast,coeffBound,l1fast,l1Z,sumRange_correct]
  unfold packedL1
  dsimp only
  rw [HC,←encode_residue _ _ _ _ _ _ _ _ hn]
  exact decode_correct _ _ _ (coeffBound_nonneg D m n P Q T R) (fun i _=>residue_bound D m n P Q T R i)

def packedBound (D : Int) (m n : Nat) (P Q T R : Nat→Int) (EA EB : Int) : Int :=
  D*(packedL1 D m n P Q T R+EA*l1fast n T+EB*l1fast m R+
     |sumRange n T|+|sumRange m R|+2*|R 0|)

def packedMargin (D U V : Int) (m n : Nat) (T R : Nat→Int) : Int :=
  D*(U*sumRange n T-V*sumRange m R)+U*V*R 0

theorem packedBound_correct (D : Int) (m n : Nat) (P Q T R : Nat→Int) (EA EB : Int) (hn : 0 < n) :
    packedBound D m n P Q T R EA EB=boundZ D m n P Q T R EA EB := by
  simp [packedBound,boundZ,packedL1_correct D m n P Q T R hn,residue,l1fast,l1Z,sumRange_correct]

theorem packedMargin_correct (D U V : Int) (m n : Nat) (T R : Nat→Int) :
    packedMargin D U V m n T R=marginZ D U V m n T R := by
  simp [packedMargin,marginZ,sumRange_correct]

end RiisPackedResidual
#print axioms RiisPackedResidual.packedBound_correct
#print axioms RiisPackedResidual.packedMargin_correct

