import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

namespace WalshSpectratope
noncomputable section
open scoped Matrix BigOperators
open Matrix Finset Set MeasureTheory

def Qq : Matrix (Fin 8) (Fin 8) ℚ :=
  !![1,1,1,1,1,0,0,0;
     1,1,-1,1,-1,0,0,0;
     1,1,1,-1,-1,0,0,0;
     1,1,-1,-1,1,0,0,0;
     1,-1,0,0,0,1,1,1;
     1,-1,0,0,0,-1,1,-1;
     1,-1,0,0,0,1,-1,-1;
     1,-1,0,0,0,-1,-1,1]

def Rq : Matrix (Fin 8) (Fin 8) ℚ :=
  !![1/8,1/8,1/8,1/8,1/8,1/8,1/8,1/8;
     1/8,1/8,1/8,1/8,-1/8,-1/8,-1/8,-1/8;
     1/4,-1/4,1/4,-1/4,0,0,0,0;
     1/4,1/4,-1/4,-1/4,0,0,0,0;
     1/4,-1/4,-1/4,1/4,0,0,0,0;
     0,0,0,0,1/4,-1/4,1/4,-1/4;
     0,0,0,0,1/4,1/4,-1/4,-1/4;
     0,0,0,0,1/4,-1/4,-1/4,1/4]


def Q : Matrix (Fin 8) (Fin 8) ℝ := Qq.map (Rat.castHom ℝ)
def R : Matrix (Fin 8) (Fin 8) ℝ := Rq.map (Rat.castHom ℝ)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem QRq : Qq*Rq=1 := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem RQq : Rq*Qq=1 := by decide +kernel

theorem QR : Q*R=1 := by
  unfold Q R
  rw [← Matrix.map_mul,QRq,Matrix.map_one] <;> simp

theorem RQ : R*Q=1 := by
  unfold Q R
  rw [← Matrix.map_mul,RQq,Matrix.map_one] <;> simp

theorem Q_first (i : Fin 8) : Q i 0=1 := by
  have h : ∀ i : Fin 8,Qq i 0=1 := by decide +kernel
  simp [Q,h i]
theorem R_first (i : Fin 8) : R 0 i=1/8 := by
  have h : ∀ i : Fin 8,Rq 0 i=1/8 := by decide +kernel
  simp [R,h i]

def xvec (t : ℝ) (z w : Fin 3→ℝ) : Fin 8→ℝ :=
  ![1,t,z 0,z 1,z 2,w 0,w 1,w 2]

def realize (t : ℝ) (z w : Fin 3→ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  Q*Matrix.diagonal (xvec t z w)*R

def localOK (a : ℝ) (z : Fin 3→ℝ) : Prop :=
  0≤a+z 0+z 1+z 2 ∧ 0≤a-z 0+z 1-z 2 ∧
  0≤a+z 0-z 1-z 2 ∧ 0≤a-z 0-z 1+z 2

def positive (A : Matrix (Fin 8) (Fin 8) ℝ) : Prop := ∀ i j,0≤A i j

def coords (t : ℝ) (z w : Fin 3→ℝ) : Prop :=
  -1≤t ∧ t≤1 ∧ localOK ((1+t)/2) z ∧ localOK ((1+t)/2) w

theorem realize_entry (t : ℝ) (z w : Fin 3→ℝ) (i j : Fin 8) :
    realize t z w i j=∑ l,Q i l*xvec t z w l*R l j := by
  unfold realize
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal]

def coeff (c : Fin 9) (l : Fin 8) : ℚ :=
  match c.val,l.val with
  | 0,0 => 1/8
  | 0,1 => 1/8
  | 0,2 => 2/8
  | 0,3 => 2/8
  | 0,4 => 2/8
  | 0,5 => 0/8
  | 0,6 => 0/8
  | 0,7 => 0/8
  | 1,0 => 1/8
  | 1,1 => 1/8
  | 1,2 => -2/8
  | 1,3 => 2/8
  | 1,4 => -2/8
  | 1,5 => 0/8
  | 1,6 => 0/8
  | 1,7 => 0/8
  | 2,0 => 1/8
  | 2,1 => 1/8
  | 2,2 => 2/8
  | 2,3 => -2/8
  | 2,4 => -2/8
  | 2,5 => 0/8
  | 2,6 => 0/8
  | 2,7 => 0/8
  | 3,0 => 1/8
  | 3,1 => 1/8
  | 3,2 => -2/8
  | 3,3 => -2/8
  | 3,4 => 2/8
  | 3,5 => 0/8
  | 3,6 => 0/8
  | 3,7 => 0/8
  | 4,0 => 1/8
  | 4,1 => 1/8
  | 4,2 => 0/8
  | 4,3 => 0/8
  | 4,4 => 0/8
  | 4,5 => 2/8
  | 4,6 => 2/8
  | 4,7 => 2/8
  | 5,0 => 1/8
  | 5,1 => 1/8
  | 5,2 => 0/8
  | 5,3 => 0/8
  | 5,4 => 0/8
  | 5,5 => -2/8
  | 5,6 => 2/8
  | 5,7 => -2/8
  | 6,0 => 1/8
  | 6,1 => 1/8
  | 6,2 => 0/8
  | 6,3 => 0/8
  | 6,4 => 0/8
  | 6,5 => 2/8
  | 6,6 => -2/8
  | 6,7 => -2/8
  | 7,0 => 1/8
  | 7,1 => 1/8
  | 7,2 => 0/8
  | 7,3 => 0/8
  | 7,4 => 0/8
  | 7,5 => -2/8
  | 7,6 => -2/8
  | 7,7 => 2/8
  | 8,0 => 1/8
  | 8,1 => -1/8
  | 8,2 => 0/8
  | 8,3 => 0/8
  | 8,4 => 0/8
  | 8,5 => 0/8
  | 8,6 => 0/8
  | 8,7 => 0/8
  | _,_ => 0

def entryClass (i j : Fin 8) : Fin 9 :=
  if i.val/4=j.val/4 then ⟨(4*(i.val/4)+((i.val%4)^^^(j.val%4)))%9,Nat.mod_lt _ (by decide)⟩ else 8


set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem coefficient_certificate :
    ∀ i j l : Fin 8, Qq i l*Rq l j=coeff (entryClass i j) l := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem class_all : ∀ c : Fin 9, ∃ i j : Fin 8, entryClass i j=c := by decide +kernel

def form (t : ℝ) (z w : Fin 3→ℝ) (c : Fin 9) : ℝ :=
  ∑ l,(coeff c l:ℝ)*xvec t z w l

theorem entry_form (t : ℝ) (z w : Fin 3→ℝ) (i j : Fin 8) :
    realize t z w i j=form t z w (entryClass i j) := by
  rw [realize_entry]
  unfold form
  apply Finset.sum_congr rfl
  intro l hl
  have hc : Q i l*R l j=(coeff (entryClass i j) l:ℝ) := by
    simp [Q,R,← Rat.cast_mul,coefficient_certificate]
  calc
    _ = (Q i l*R l j)*xvec t z w l := by ring
    _ = _ := by rw [hc]

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 10000 in
theorem form_positive_iff (t : ℝ) (z w : Fin 3→ℝ) :
    (∀ c,0≤form t z w c) ↔ coords t z w := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    have h2 := h 2
    have h3 := h 3
    have h4 := h 4
    have h5 := h 5
    have h6 := h 6
    have h7 := h 7
    have h8 := h 8
    norm_num [form,coeff,xvec,Fin.sum_univ_succ] at h0 h1 h2 h3 h4 h5 h6 h7 h8
    unfold coords localOK
    refine ⟨?_,?_,⟨?_,?_,?_,?_⟩,⟨?_,?_,?_,?_⟩⟩ <;> linarith
  · rintro ⟨ht0,ht1,⟨hz0,hz1,hz2,hz3⟩,⟨hw0,hw1,hw2,hw3⟩⟩ c
    fin_cases c <;> norm_num [form,coeff,xvec,Fin.sum_univ_succ] <;> linarith

theorem realize_nonneg_iff (t : ℝ) (z w : Fin 3→ℝ) :
    positive (realize t z w) ↔ coords t z w := by
  rw [← form_positive_iff]
  constructor
  · intro hp c
    obtain ⟨i,j,hc⟩ := class_all c
    rw [← hc,← entry_form]
    exact hp i j
  · intro hf i j
    rw [entry_form]
    exact hf _

theorem class_symmetric : ∀ i j : Fin 8, entryClass i j=entryClass j i := by decide +kernel

theorem realize_symmetric (t : ℝ) (z w : Fin 3→ℝ) :
    (realize t z w)ᵀ=realize t z w := by
  ext i j
  rw [Matrix.transpose_apply,entry_form,entry_form,class_symmetric]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem row_certificate : ∀ i l : Fin 8, (∑ j, Qq i l*Rq l j)=if l=0 then 1 else 0 := by decide +kernel

theorem realize_row_sum (t : ℝ) (z w : Fin 3→ℝ) (i : Fin 8) :
    ∑ j,realize t z w i j=1 := by
  simp only [realize_entry]
  rw [Finset.sum_comm]
  have h : ∀ l : Fin 8, (∑ j,Q i l*xvec t z w l*R l j) =
      xvec t z w l*(if l=0 then 1 else 0) := by
    intro l
    have he : ∀ j, Q i l*xvec t z w l*R l j = xvec t z w l*(Q i l*R l j) := by intro j; ring
    simp only [he,← Finset.mul_sum]
    congr 1
    have hc := row_certificate i l
    have hh := congrArg (fun r : ℚ => (r:ℝ)) hc
    rw [Finset.mul_sum]
    change (∑ j,(Qq i l:ℝ)*(Rq l j:ℝ))=(if l=0 then 1 else 0)
    push_cast at hh
    simpa only [apply_ite,Rat.cast_one,Rat.cast_zero] using hh
  simp only [h]
  simp [xvec]

theorem realize_column_sum (t : ℝ) (z w : Fin 3→ℝ) (j : Fin 8) :
    ∑ i,realize t z w i j=1 := by
  have h : ∀ i,realize t z w i j=realize t z w j i := fun i=>
    congrArg (fun A : Matrix (Fin 8) (Fin 8) ℝ=>A j i) (realize_symmetric t z w)
  simp_rw [h]
  exact realize_row_sum t z w j

theorem simultaneous_eigen (t : ℝ) (z w : Fin 3→ℝ) :
    realize t z w*Q=Q*Matrix.diagonal (xvec t z w) := by
  unfold realize
  rw [Matrix.mul_assoc,RQ,Matrix.mul_one]

end
end WalshSpectratope

#print axioms WalshSpectratope.Qq
#print axioms WalshSpectratope.Rq
#print axioms WalshSpectratope.Q
#print axioms WalshSpectratope.R
#print axioms WalshSpectratope.QRq
#print axioms WalshSpectratope.RQq
#print axioms WalshSpectratope.QR
#print axioms WalshSpectratope.RQ
#print axioms WalshSpectratope.Q_first
#print axioms WalshSpectratope.R_first
#print axioms WalshSpectratope.xvec
#print axioms WalshSpectratope.realize
#print axioms WalshSpectratope.localOK
#print axioms WalshSpectratope.positive
#print axioms WalshSpectratope.coords
#print axioms WalshSpectratope.realize_entry
#print axioms WalshSpectratope.coeff
#print axioms WalshSpectratope.entryClass
#print axioms WalshSpectratope.coefficient_certificate
#print axioms WalshSpectratope.class_all
#print axioms WalshSpectratope.form
#print axioms WalshSpectratope.entry_form
#print axioms WalshSpectratope.form_positive_iff
#print axioms WalshSpectratope.realize_nonneg_iff
#print axioms WalshSpectratope.class_symmetric
#print axioms WalshSpectratope.realize_symmetric
#print axioms WalshSpectratope.row_certificate
#print axioms WalshSpectratope.realize_row_sum
#print axioms WalshSpectratope.realize_column_sum
#print axioms WalshSpectratope.simultaneous_eigen
