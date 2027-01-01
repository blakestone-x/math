import StabilityCellCore
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cell_cert_64 : ∀ k:Fin 8,
  CCell ⟨64+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_72 : ∀ k:Fin 8,
  CCell ⟨72+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_80 : ∀ k:Fin 8,
  CCell ⟨80+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_88 : ∀ k:Fin 8,
  CCell ⟨88+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel
end HaightStability

#print axioms HaightStability.cell_cert_64
#print axioms HaightStability.cell_cert_72
#print axioms HaightStability.cell_cert_80
#print axioms HaightStability.cell_cert_88
