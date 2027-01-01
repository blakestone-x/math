import Census
open CD Subgroup
namespace Spectrum.Census.Vector9
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

abbrev T := Cyc 3 × Cyc 3
def code (x : T) := x.1.toAdd.val*3 + x.2.toAdd.val*1
def seq : List T := [(Multiplicative.ofAdd 0,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 2)]
def data : Array ℕ := #[1,7,73,161,273,511]
def row (i : Fin 6) := data[i.val]?.getD 0

theorem certified : Cert code seq row 4 := by
  constructor <;> native_decide

theorem counted : total T = 6 := certified.count
end Spectrum.Census.Vector9
