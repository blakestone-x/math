import Census
open CD Subgroup
namespace Spectrum.Census.Vector4
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

abbrev T := Cyc 2 × Cyc 2
def code (x : T) := x.1.toAdd.val*2 + x.2.toAdd.val*1
def seq : List T := [(Multiplicative.ofAdd 0,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 1)]
def data : Array ℕ := #[1,3,5,9,15]
def row (i : Fin 5) := data[i.val]?.getD 0

theorem certified : Cert code seq row 4 := by
  constructor <;> native_decide

theorem counted : total T = 5 := certified.count
end Spectrum.Census.Vector4
