import StabilityCellCore
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cell_cert_288 : ∀ k:Fin 8,
  CCell ⟨288+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_296 : ∀ k:Fin 8,
  CCell ⟨296+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_304 : ∀ k:Fin 8,
  CCell ⟨304+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_312 : ∀ k:Fin 8,
  CCell ⟨312+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel
end HaightStability

#print axioms HaightStability.cell_cert_288
#print axioms HaightStability.cell_cert_296
#print axioms HaightStability.cell_cert_304
#print axioms HaightStability.cell_cert_312
