import StabilityGridChunk0
import StabilityGridChunk1
import StabilityGridChunk2
import StabilityGridChunk3
import StabilityGridChunk4
import StabilityGridChunk5
import StabilityGridChunk6
import StabilityGridChunk7
import StabilityGridChunk8
namespace HaightStability
theorem grid_index_correct (n:Fin 72) (j:Fin 10) :
    (n.val+1)*bps j≤51840 → breakpoints (gridIndex n j)=(n.val+1)*bps j := by
  by_cases h0:n.val<8
  · have H:=grid_cert_0 ⟨n.val-0,by omega⟩ j
    have he:(⟨0+(n.val-0),by omega⟩:Fin 72)=n:=Fin.ext (by change 0+(n.val-0)=n.val;omega)
    have hnval : 0+(n.val-0)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h8:n.val<16
  · have H:=grid_cert_8 ⟨n.val-8,by omega⟩ j
    have he:(⟨8+(n.val-8),by omega⟩:Fin 72)=n:=Fin.ext (by change 8+(n.val-8)=n.val;omega)
    have hnval : 8+(n.val-8)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h16:n.val<24
  · have H:=grid_cert_16 ⟨n.val-16,by omega⟩ j
    have he:(⟨16+(n.val-16),by omega⟩:Fin 72)=n:=Fin.ext (by change 16+(n.val-16)=n.val;omega)
    have hnval : 16+(n.val-16)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h24:n.val<32
  · have H:=grid_cert_24 ⟨n.val-24,by omega⟩ j
    have he:(⟨24+(n.val-24),by omega⟩:Fin 72)=n:=Fin.ext (by change 24+(n.val-24)=n.val;omega)
    have hnval : 24+(n.val-24)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h32:n.val<40
  · have H:=grid_cert_32 ⟨n.val-32,by omega⟩ j
    have he:(⟨32+(n.val-32),by omega⟩:Fin 72)=n:=Fin.ext (by change 32+(n.val-32)=n.val;omega)
    have hnval : 32+(n.val-32)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h40:n.val<48
  · have H:=grid_cert_40 ⟨n.val-40,by omega⟩ j
    have he:(⟨40+(n.val-40),by omega⟩:Fin 72)=n:=Fin.ext (by change 40+(n.val-40)=n.val;omega)
    have hnval : 40+(n.val-40)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h48:n.val<56
  · have H:=grid_cert_48 ⟨n.val-48,by omega⟩ j
    have he:(⟨48+(n.val-48),by omega⟩:Fin 72)=n:=Fin.ext (by change 48+(n.val-48)=n.val;omega)
    have hnval : 48+(n.val-48)=n.val := by omega
    simpa only [he,hnval] using H
  by_cases h56:n.val<64
  · have H:=grid_cert_56 ⟨n.val-56,by omega⟩ j
    have he:(⟨56+(n.val-56),by omega⟩:Fin 72)=n:=Fin.ext (by change 56+(n.val-56)=n.val;omega)
    have hnval : 56+(n.val-56)=n.val := by omega
    simpa only [he,hnval] using H
  have H:=grid_cert_64 ⟨n.val-64,by omega⟩ j
  have he:(⟨64+(n.val-64),by omega⟩:Fin 72)=n:=Fin.ext (by change 64+(n.val-64)=n.val;omega)
  have hnval : 64+(n.val-64)=n.val := by omega
  simpa only [he,hnval] using H
theorem grid_correct : ∀ n:Fin 72, ∀ j:Fin 10,
    (n.val+1)*bps j≤51840 → (n.val+1)*bps j∈points := by
  intro n j h
  rw [points,List.mem_ofFn']
  exact ⟨gridIndex n j,grid_index_correct n j h⟩
end HaightStability

#print axioms HaightStability.grid_index_correct
#print axioms HaightStability.grid_correct
