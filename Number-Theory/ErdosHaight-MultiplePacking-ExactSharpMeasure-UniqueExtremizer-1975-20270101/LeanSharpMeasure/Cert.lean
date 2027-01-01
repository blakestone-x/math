import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
open scoped BigOperators
def bps : Fin 7 → ℕ := ![72,80,81,90,108,120,144]
def weights : Fin 6 → ℕ := ![120,126,140,120,75,60]
def breakpoints : Fin 209 → ℕ := ![72,80,81,90,108,120,144,160,162,180,216,240,243,270,288,320,324,360,400,405,432,450,480,486,504,540,560,567,576,600,630,640,648,720,729,756,792,800,810,840,864,880,891,900,936,960,972,990,1008,1040,1053,1080,1120,1134,1152,1170,1188,1200,1215,1224,1260,1280,1296,1320,1350,1360,1368,1377,1404,1440,1458,1512,1520,1530,1539,1560,1584,1600,1620,1656,1680,1701,1710,1728,1760,1782,1800,1836,1840,1863,1872,1890,1920,1944,1980,2000,2016,2025,2040,2052,2070,2080,2088,2106,2160,2187,2232,2240,2250,2268,2280,2304,2320,2340,2349,2376,2400,2430,2448,2480,2484,2511,2520,2560,2592,2610,2640,2664,2673,2700,2720,2736,2754,2760,2790,2800,2808,2835,2880,2916,2952,2960,2970,2997,3000,3024,3040,3060,3078,3096,3120,3132,3150,3159,3168,3200,3240,3280,3312,3321,3330,3348,3360,3384,3402,3420,3440,3456,3480,3483,3510,3520,3528,3564,3600,3645,3672,3680,3690,3720,3726,3744,3760,3780,3807,3816,3840,3870,3888,3920,3960,3969,3996,4000,4032,4050,4080,4104,4131,4140,4160,4176,4200,4212,4230,4240,4248,4293,4320]
def points : List ℕ := List.ofFn breakpoints
def cellLo (k:Fin 208) : ℕ := breakpoints k.castSucc
def cellHi (k:Fin 208) : ℕ := breakpoints k.succ
def termNumerator (n:ℕ) (i:Fin 6) (a b:ℕ) : ℕ :=
  if 2*n*bps i.castSucc<a+b ∧ a+b<2*n*bps i.succ then
    weights i*(Nat.factorial 60/n) else 0
def profileNumerator (a b:ℕ) : ℕ :=
  ∑ n∈Finset.range 60, ∑ i:Fin 6, termNumerator (n+1) i a b
theorem bps_bounds : ∀ i:Fin 7, 72≤bps i ∧ bps i≤144 := by unfold bps; decide +kernel
theorem weights_nonneg : ∀ i:Fin 6, 0<weights i := by unfold weights; decide +kernel
theorem breaks_endpoints : breakpoints 0=72 ∧ breakpoints 208=4320 := by unfold breakpoints; decide +kernel
theorem cells_strict : ∀ k:Fin 208, cellLo k<cellHi k := by unfold cellLo cellHi breakpoints; decide +kernel
theorem breakpoints_contains : ∀ n:Fin 60, ∀ i:Fin 7,
    (n.val+1)*bps i≤4320 → (n.val+1)*bps i∈points := by
  unfold bps points breakpoints
  decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finite_cover_certificate :
    ∀ k:Fin 208, 60*Nat.factorial 60≤profileNumerator (cellLo k) (cellHi k) := by
  unfold profileNumerator termNumerator weights bps cellLo cellHi breakpoints
  decide +kernel
end Haight
#print axioms Haight.bps
#print axioms Haight.weights
#print axioms Haight.breakpoints
#print axioms Haight.points
#print axioms Haight.cellLo
#print axioms Haight.cellHi
#print axioms Haight.termNumerator
#print axioms Haight.profileNumerator
#print axioms Haight.bps_bounds
#print axioms Haight.weights_nonneg
#print axioms Haight.breaks_endpoints
#print axioms Haight.cells_strict
#print axioms Haight.breakpoints_contains
#print axioms Haight.finite_cover_certificate
