import StabilityCellCore
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cell_cert_320 : ∀ k:Fin 8,
  CCell ⟨320+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_328 : ∀ k:Fin 8,
  CCell ⟨328+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_336 : ∀ k:Fin 7,
  CCell ⟨336+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel
end HaightStability

#print axioms HaightStability.cell_cert_320
#print axioms HaightStability.cell_cert_328
#print axioms HaightStability.cell_cert_336
