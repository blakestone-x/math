import StabilityCellCore
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cell_cert_256 : ∀ k:Fin 8,
  CCell ⟨256+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_264 : ∀ k:Fin 8,
  CCell ⟨264+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_272 : ∀ k:Fin 8,
  CCell ⟨272+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_280 : ∀ k:Fin 8,
  CCell ⟨280+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel
end HaightStability

#print axioms HaightStability.cell_cert_256
#print axioms HaightStability.cell_cert_264
#print axioms HaightStability.cell_cert_272
#print axioms HaightStability.cell_cert_280
