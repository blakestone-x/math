import Zeiner.Final
namespace Zeiner

theorem L_contains_15 (x : Z4) : 15•x∈L := by
  rw [mem_L]
  simp only [Pi.smul_apply,nsmul_eq_mul,Int.cast_mul]
  simp [show (15:ZMod 3)=0 by decide,show (15:ZMod 5)=0 by decide]

theorem Gamma_contains_scaled15 (x : Z4) : matHom D (intReal (15•x))∈Gamma :=
    AddSubgroup.mem_map.mpr ⟨intReal (15•x),AddSubgroup.mem_map.mpr ⟨15•x,L_contains_15 x,rfl⟩,rfl⟩

theorem Gamma_subset_scaled_integer : Gamma ≤ (AddSubgroup.map (matHom D) (AddSubgroup.map intReal ⊤)) := by
  exact AddSubgroup.map_mono (AddSubgroup.map_mono le_top)

end Zeiner

#print axioms Zeiner.L_contains_15
#print axioms Zeiner.Gamma_contains_scaled15
#print axioms Zeiner.Gamma_subset_scaled_integer
