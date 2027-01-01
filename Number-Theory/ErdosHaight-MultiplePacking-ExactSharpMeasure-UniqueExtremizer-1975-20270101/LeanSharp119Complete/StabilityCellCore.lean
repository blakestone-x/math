import StabilityCertBase
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
def CCell (k:Fin 343) : Prop :=
    (inside (cellLo k+cellHi k) → profileNumerator (cellLo k) (cellHi k)=3540*Nat.factorial 72) ∧
    (¬inside (cellLo k+cellHi k) → 3600*Nat.factorial 72≤profileNumerator (cellLo k) (cellHi k) ∧
    (profileNumerator (cellLo k) (cellHi k)=3600*Nat.factorial 72 ↔ exchangeCell (cellLo k+cellHi k)))
end HaightStability

#print axioms HaightStability.CCell
