import Mathlib.Analysis.Matrix.Order
import Mathlib.Tactic

namespace HGM
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
abbrev Mat := Matrix ι ι ℝ

def Tau (J T : Mat (ι:=ι)) := Jᵀ*T*J

omit [DecidableEq ι] in
theorem tau_add (J A B : Mat (ι:=ι)) : Tau J (A+B) = Tau J A+Tau J B := by
  unfold Tau
  noncomm_ring

omit [DecidableEq ι] in
theorem tau_sub (J A B : Mat (ι:=ι)) : Tau J (A-B) = Tau J A-Tau J B := by
  unfold Tau
  noncomm_ring

theorem tau_involution (J A : Mat (ι:=ι)) (hJ : Jᵀ = -J) (hJJ : J*J = -1) :
    Tau J (Tau J A) = A := by
  unfold Tau
  rw [hJ]
  calc
    -J * (-J*A*J)*J = (J*J)*A*(J*J) := by noncomm_ring
    _ = A := by rw [hJJ]; simp

omit [DecidableEq ι] in
theorem tau_symmetric (J A : Mat (ι:=ι)) (hA : Aᵀ=A) :
    (Tau J A)ᵀ = Tau J A := by
  unfold Tau
  rw [transpose_mul,transpose_mul,transpose_transpose,hA,Matrix.mul_assoc]

theorem tau_trace (J A : Mat (ι:=ι)) (hJ : Jᵀ = -J) (hJJ : J*J = -1) :
    trace (Tau J A) = trace A := by
  unfold Tau
  rw [trace_mul_cycle,hJ,Matrix.mul_neg,hJJ]
  simp

omit [DecidableEq ι] in
theorem tau_trace_adjoint (J A B : Mat (ι:=ι)) (hJ : Jᵀ = -J) :
    trace (Tau J A*B) = trace (A*Tau J B) := by
  unfold Tau
  simp only [hJ,Matrix.neg_mul,Matrix.mul_neg,trace_neg]
  congr 1
  calc
    trace (J*A*J*B) = trace (J*(A*J*B)) := by rw [Matrix.mul_assoc,Matrix.mul_assoc,Matrix.mul_assoc]
    _ = trace ((A*J*B)*J) := trace_mul_comm _ _
    _ = trace (A*(J*B*J)) := by rw [Matrix.mul_assoc,Matrix.mul_assoc,Matrix.mul_assoc]

theorem difference_anticommutes (J T : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hJJ : J*J=-1) :
    (T-Tau J T)*J = -J*(T-Tau J T) := by
  unfold Tau
  rw [hJ]
  calc
    (T-(-J*T*J))*J = T*J + J*T*(J*J) := by noncomm_ring
    _ = -J*(T-(-J*T*J)) := by
      rw [hJJ]
      have h : J*(J*T*J) = -T*J := by
        calc
          J*(J*T*J) = (J*J)*T*J := by noncomm_ring
          _ = -T*J := by rw [hJJ]; simp
      calc
        T*J+J*T*(-1) = -(J*T) + T*J := by noncomm_ring
        _ = -J*(T-(-J*T*J)) := by
          have hr : -J*(T-(-J*T*J)) = -(J*T)-J*(J*T*J) := by noncomm_ring
          rw [hr,h]
          noncomm_ring

omit [DecidableEq ι] in
theorem symmetric_trace_square_zero (H : Mat (ι:=ι)) (hH : Hᵀ=H)
    (hz : trace (H*H)=0) : H=0 := by
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  rwa [Matrix.conjTranspose_eq_transpose_of_trivial,hH]

theorem stationarity_balance (J T : Mat (ι:=ι)) (hJ : Jᵀ=-J) (hJJ : J*J=-1)
    (hT : Tᵀ=T) (hstat : ∀ H : Mat (ι:=ι), Hᵀ=H → H*J = -J*H → trace (T*H)=0) :
    Tau J T = T := by
  let H := T-Tau J T
  have hs : Hᵀ=H := by unfold H; rw [transpose_sub,hT,tau_symmetric J T hT]
  have htau : Tau J H = -H := by
    unfold H
    rw [tau_sub,tau_involution J T hJ hJJ]
    noncomm_ring
  have hz := hstat H hs (difference_anticommutes J T hJ hJJ)
  have hz' : trace (Tau J T*H)=0 := by
    rw [tau_trace_adjoint J T H hJ,htau,Matrix.mul_neg,trace_neg,hz,neg_zero]
  have hh : trace (H*H)=0 := by
    conv_lhs => unfold H
    change trace ((T-Tau J T)*H) = 0
    rw [Matrix.sub_mul,trace_sub,hz,hz',sub_zero]
  have he := symmetric_trace_square_zero H hs hh
  have hdiff : T-Tau J T=0 := he
  exact (sub_eq_zero.mp hdiff).symm

end HGM

#print axioms HGM.tau_add
#print axioms HGM.tau_sub
#print axioms HGM.tau_involution
#print axioms HGM.tau_symmetric
#print axioms HGM.tau_trace
#print axioms HGM.tau_trace_adjoint
#print axioms HGM.difference_anticommutes
#print axioms HGM.symmetric_trace_square_zero
#print axioms HGM.stationarity_balance
