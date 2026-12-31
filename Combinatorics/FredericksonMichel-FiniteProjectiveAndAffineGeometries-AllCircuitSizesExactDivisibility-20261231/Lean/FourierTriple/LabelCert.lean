import PrimeWitness
open Polynomial
noncomputable section
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime]
theorem mk_labels_injective (P:(ZMod p)[X]) (hP:P.Monic) (k d:ℕ)
    (R:Fin k→(ZMod p)[X]) (hdeg:∀ i,(R i).natDegree<P.natDegree)
    (M:Fin k→Fin d→ZMod p)
    (hM:∀ i (j:Fin d),(R i).coeff j=M i j) (hinj:Function.Injective M) :
    Function.Injective (fun i=>AdjoinRoot.mk P (R i)) := by
  intro i j h
  apply hinj
  ext s
  have hh := congrArg (AdjoinRoot.modByMonicHom hP) h
  simp only [AdjoinRoot.modByMonicHom_mk] at hh
  rw [(modByMonic_eq_self_iff hP).mpr (degree_lt_degree (hdeg i)),
      (modByMonic_eq_self_iff hP).mpr (degree_lt_degree (hdeg j))] at hh
  rw [←hM i s,←hM j s,hh]
#print axioms mk_labels_injective
end CircuitCertificate
