import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
set_option maxRecDepth 40000
set_option maxHeartbeats 0
noncomputable section
namespace HaightStability

open Set MeasureTheory ENNReal
open scoped BigOperators
def bps : Fin 10 → ℕ := ![720,800,810,900,960,972,1080,1200,1215,1440]
def weights : Fin 9 → ℕ := ![7080,7200,8260,7080,7200,7080,4425,3600,3540]
def breakpoints (i:Fin 344) : ℕ := #[720,800,810,900,960,972,1080,1200,1215,1440,1600,1620,1800,1920,1944,2160,2400,2430,2700,2880,2916,3200,3240,3600,3645,3840,3888,4000,4050,4320,4500,4800,4860,5040,5400,5600,5670,5760,5832,6000,6075,6300,6400,6480,6720,6804,7200,7290,7560,7680,7776,7920,8000,8100,8400,8505,8640,8748,8800,8910,9000,9360,9600,9720,9900,10080,10400,10530,10560,10692,10800,10935,11200,11340,11520,11664,11700,11880,12000,12150,12240,12480,12600,12636,12800,12960,13200,13365,13440,13500,13600,13608,13680,13770,14040,14400,14580,15120,15200,15300,15360,15390,15552,15600,15795,15840,16000,16200,16320,16524,16560,16800,17010,17100,17280,17496,17600,17820,18000,18225,18240,18360,18400,18468,18630,18720,18900,19200,19440,19800,20000,20160,20250,20400,20412,20520,20655,20700,20800,20880,21060,21120,21384,21600,21870,22080,22320,22356,22400,22500,22680,22800,23040,23085,23200,23328,23400,23490,23760,24000,24300,24480,24800,24840,24960,25110,25200,25272,25515,25600,25920,26100,26244,26400,26640,26730,26880,27000,27200,27216,27360,27540,27600,27840,27900,27945,28000,28080,28188,28350,28800,29160,29520,29600,29700,29760,29970,30000,30132,30240,30375,30400,30600,30720,30780,30960,31104,31200,31320,31500,31590,31680,32000,32076,32400,32640,32800,32805,33048,33120,33210,33300,33480,33600,33840,34020,34200,34400,34560,34800,34830,34992,35100,35200,35235,35280,35520,35640,35964,36000,36450,36480,36720,36800,36900,36936,37200,37260,37440,37600,37665,37800,37908,38070,38160,38400,38700,38880,39200,39360,39600,39690,39852,39960,40000,40095,40320,40500,40800,40824,41040,41280,41310,41400,41600,41760,41796,42000,42120,42240,42300,42400,42480,42525,42768,42930,43200,43740,43920,44000,44100,44160,44280,44400,44550,44640,44712,44800,44955,45000,45120,45360,45600,45684,45900,46080,46170,46400,46440,46656,46800,46980,47040,47200,47385,47520,47628,47700,47790,48000,48240,48600,48800,48960,49200,49410,49500,49572,49600,49680,49815,49920,50220,50400,50544,50760,50880,51030,51120,51200,51300,51516,51600,51840][i.val]'(by simp)
def points : List ℕ := List.ofFn breakpoints
def cellLo (k:Fin 343) : ℕ := breakpoints k.castSucc
def cellHi (k:Fin 343) : ℕ := breakpoints k.succ
def termNumerator (n:ℕ) (i:Fin 9) (a b:ℕ) : ℕ :=
  if 2*n*bps i.castSucc<a+b ∧ a+b<2*n*bps i.succ then
    weights i*(Nat.factorial 72/n) else 0
def profileNumerator (a b:ℕ) : ℕ :=
  ∑ n∈Finset.range 72, ∑ i:Fin 9, termNumerator (n+1) i a b
theorem bps_bounds : ∀ i:Fin 10, 720≤bps i ∧ bps i≤1440 := by unfold bps; decide +kernel
theorem weights_nonneg : ∀ i:Fin 9, 0<weights i := by unfold weights; decide +kernel
theorem breaks_endpoints : breakpoints 0=720 ∧ breakpoints 343=51840 := by unfold breakpoints; decide +kernel
theorem cells_strict : ∀ k:Fin 343, cellLo k<cellHi k := by unfold cellLo cellHi breakpoints; decide +kernel
def inside (m:ℕ) : Prop := (2*1215<m ∧ m<2*1600) ∨ (2*1800<m ∧ m<2*1920) ∨ (2*1944<m ∧ m<2*2160) ∨ (2*3240<m ∧ m<2*3600) ∨ (2*4800<m ∧ m<2*4860)
def exchangeCell (m:ℕ) : Prop := (2*1200<m ∧ m<2*1215) ∨ (2*1600<m ∧ m<2*1620) ∨ (2*1920<m ∧ m<2*1944)
structure Certified : Prop where
  grid : ∀ n:Fin 72, ∀ i:Fin 10, (n.val+1)*bps i≤51840 → (n.val+1)*bps i∈points
  cells : ∀ k:Fin 343, (inside (cellLo k+cellHi k) → profileNumerator (cellLo k) (cellHi k)=3540*Nat.factorial 72) ∧
    (¬inside (cellLo k+cellHi k) → 3600*Nat.factorial 72≤profileNumerator (cellLo k) (cellHi k) ∧
    (profileNumerator (cellLo k) (cellHi k)=3600*Nat.factorial 72 ↔ exchangeCell (cellLo k+cellHi k)))
end HaightStability

#print axioms HaightStability.bps
#print axioms HaightStability.weights
#print axioms HaightStability.breakpoints
#print axioms HaightStability.points
#print axioms HaightStability.cellLo
#print axioms HaightStability.cellHi
#print axioms HaightStability.termNumerator
#print axioms HaightStability.profileNumerator
#print axioms HaightStability.bps_bounds
#print axioms HaightStability.weights_nonneg
#print axioms HaightStability.breaks_endpoints
#print axioms HaightStability.cells_strict
#print axioms HaightStability.inside
#print axioms HaightStability.exchangeCell
#print axioms HaightStability.Certified
