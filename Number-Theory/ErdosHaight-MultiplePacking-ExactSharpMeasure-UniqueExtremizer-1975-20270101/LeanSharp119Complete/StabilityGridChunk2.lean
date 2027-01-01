import StabilityGridIndex
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem grid_cert_16 : ∀ n:Fin 8, ∀ j:Fin 10,
    let k : Fin 72 := ⟨16+n.val,by omega⟩
    (k.val+1)*bps j≤51840 → breakpoints (gridIndex k j)=(k.val+1)*bps j := by
  intro n j
  fin_cases n <;> fin_cases j <;> decide +kernel
end HaightStability

#print axioms HaightStability.grid_cert_16
