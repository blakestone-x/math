import CertificateCore
open Polynomial
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime] (P:(ZMod p)[X])

theorem mk_mul_of_identity (A B C U V:(ZMod p)[X])
    (h : A*B-C=P*U+(p:(ZMod p)[X])*V) :
    AdjoinRoot.mk P A*AdjoinRoot.mk P B=AdjoinRoot.mk P C := by
  rw [←map_mul,AdjoinRoot.mk_eq_mk,h,CharP.cast_eq_zero (ZMod p)[X] p,zero_mul,add_zero]
  exact dvd_mul_right _ _
#print axioms mk_mul_of_identity

theorem mk_pow_of_identity (A B U V:(ZMod p)[X]) (n:ℕ)
    (h : A^n-B=P*U+(p:(ZMod p)[X])*V) :
    (AdjoinRoot.mk P A)^n=AdjoinRoot.mk P B := by
  rw [←map_pow,AdjoinRoot.mk_eq_mk,h,CharP.cast_eq_zero (ZMod p)[X] p,zero_mul,add_zero]
  exact dvd_mul_right _ _
#print axioms mk_pow_of_identity

theorem coprime_of_mk_inverse (G I:(ZMod p)[X])
    (h:AdjoinRoot.mk P (G*I)=1) : IsCoprime P G := by
  rw [←map_one (AdjoinRoot.mk P),AdjoinRoot.mk_eq_mk] at h
  obtain ⟨T,hT⟩ := h
  refine ⟨-T,I,?_⟩
  calc
    _ = G*I-P*T := by ring
    _ = 1 := by rw [←hT]; ring
#print axioms coprime_of_mk_inverse

end CircuitCertificate
