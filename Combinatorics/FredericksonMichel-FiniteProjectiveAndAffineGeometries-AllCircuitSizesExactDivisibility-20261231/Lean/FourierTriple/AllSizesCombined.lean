import AllNonHamilton
import HamiltonCovered
open ProjectiveTiling
namespace CircuitCertificate
variable {F K:Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem all_sizes_except_hamilton_cases_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (he: r+3≤Module.finrank K F ∨ (Module.finrank K F,Fintype.card K)∉HamiltonScreen.exceptions) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) ∧ r+2≤Module.finrank K F := by
  constructor
  · intro h
    rw [←point_card (K:=K) (F:=F)]
    exact partition_necessary h
  · rintro ⟨hd,hr⟩
    by_cases hkn:r+3≤Module.finrank K F
    · exact (nonHamilton_all_iff (p:=p) hkn).mpr hd
    · have hn:Module.finrank K F=r+2 := by omega
      exact (HamiltonScreen.hamilton_outside_exceptions_iff (p:=p) hn (he.resolve_left hkn)).mpr hd
#print axioms all_sizes_except_hamilton_cases_iff
end CircuitCertificate
