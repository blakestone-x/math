import StabilityCellCore
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cell_cert_160 : ∀ k:Fin 8,
  CCell ⟨160+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_168 : ∀ k:Fin 8,
  CCell ⟨168+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_176 : ∀ k:Fin 8,
  CCell ⟨176+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel

theorem cell_cert_184 : ∀ k:Fin 8,
  CCell ⟨184+k.val,by omega⟩ := by
  unfold CCell profileNumerator termNumerator weights bps cellLo cellHi breakpoints inside exchangeCell
  decide +kernel
end HaightStability

#print axioms HaightStability.cell_cert_160
#print axioms HaightStability.cell_cert_168
#print axioms HaightStability.cell_cert_176
#print axioms HaightStability.cell_cert_184
