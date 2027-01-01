import Census
open CD Subgroup
namespace Spectrum.Census.Vector27
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

abbrev T := Cyc 3 × Cyc 3 × Cyc 3
def code (x : T) := x.1.toAdd.val*9 + x.2.1.toAdd.val*3 + x.2.2.toAdd.val*1
def seq : List T := [(Multiplicative.ofAdd 0,Multiplicative.ofAdd 0,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 0,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 0,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 1,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 1,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 1,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 2,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 2,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 0,Multiplicative.ofAdd 2,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 0,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 0,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 0,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 1,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 1,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 1,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 2,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 2,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 1,Multiplicative.ofAdd 2,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 0,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 0,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 0,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 1,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 1,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 1,Multiplicative.ofAdd 2),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 2,Multiplicative.ofAdd 0),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 2,Multiplicative.ofAdd 1),(Multiplicative.ofAdd 2,Multiplicative.ofAdd 2,Multiplicative.ofAdd 2)]
def data : Array ℕ := #[1,7,73,161,273,511,262657,526337,1049601,1838599,2129921,4325377,8454145,14909447,16781313,19173961,22156449,25762065,33570817,36750609,38422601,42287777,67117057,69773473,71705361,76620873,117469191,134217727]
def row (i : Fin 28) := data[i.val]?.getD 0

theorem certified : Cert code seq row 4 := by
  constructor <;> native_decide

theorem counted : total T = 28 := certified.count
end Spectrum.Census.Vector27
