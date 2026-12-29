import Certificate
namespace Frasser
open Finset
open scoped BigOperators

def neighborsTable : List (List Vertex) := [
[3, 4, 5],
[2, 3],
[1, 3],
[0, 1, 2, 4, 6],
[0, 3, 7],
[0, 8, 9, 10],
[3, 7, 8],
[4, 6, 8],
[5, 6, 7, 9, 11],
[5, 8, 12],
[5, 13, 14, 15],
[8, 12, 13],
[9, 11, 13],
[10, 11, 12, 14, 16],
[10, 13, 17],
[10, 18, 19, 20],
[13, 17, 18],
[14, 16, 18],
[15, 16, 17, 19, 21],
[15, 18, 22],
[15, 23, 24, 25],
[18, 22, 23],
[19, 21, 23],
[20, 21, 22, 24, 26],
[20, 23, 27],
[20, 28, 29, 30],
[23, 27, 28],
[24, 26, 28],
[25, 26, 27, 29, 31],
[25, 28, 32],
[25, 33, 34, 35],
[28, 32, 33],
[29, 31, 33],
[30, 31, 32, 34, 36],
[30, 33, 37],
[30, 38, 39, 40],
[33, 37, 38],
[34, 36, 38],
[35, 36, 37, 39, 41],
[35, 38, 42],
[35, 43, 44, 45],
[38, 42, 43],
[39, 41, 43],
[40, 41, 42, 44, 46],
[40, 43, 47],
[40, 48, 49, 50],
[43, 47, 48],
[44, 46, 48],
[45, 46, 47, 49, 51],
[45, 48, 52],
[45, 53, 54, 55],
[48, 52, 53],
[49, 51, 53],
[50, 51, 52, 54, 56],
[50, 53, 57],
[50, 58, 59, 60],
[53, 57, 58],
[54, 56, 58],
[55, 56, 57, 59, 61],
[55, 58, 62],
[55, 63, 64, 65],
[58, 62, 63],
[59, 61, 63],
[60, 61, 62, 64, 66],
[60, 63, 67],
[60, 68, 69, 70],
[63, 67, 68],
[64, 66, 68],
[65, 66, 67, 69, 71],
[65, 68, 72],
[65, 73, 74, 75],
[68, 72, 73],
[69, 71, 73],
[70, 71, 72, 74, 76],
[70, 73, 77],
[70, 78, 79, 80],
[73, 77, 78],
[74, 76, 78],
[75, 76, 77, 79, 81],
[75, 78, 82],
[75, 83, 84],
[78, 82, 83],
[79, 81, 83],
[80, 81, 82, 84],
[80, 83]]

def neighbors (v : Vertex) : List Vertex := neighborsTable[v.val]?.getD []

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem neighbors_nodup : ∀ v : Vertex, (neighbors v).Nodup := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem neighbors_exact : ∀ u v : Vertex, v∈neighbors u ↔ Adj u v := by decide

theorem neighbors_sum (u : Vertex) (f : Vertex → ℕ) : ((neighbors u).map f).sum =
    ∑ w : Vertex, if Adj u w then f w else 0 := by
  rw [← List.sum_toFinset _ (neighbors_nodup u),← Finset.sum_filter]
  congr 1
  ext v
  simp [neighbors_exact]

end Frasser

#print axioms Frasser.neighbors_nodup
#print axioms Frasser.neighbors_exact
#print axioms Frasser.neighbors_sum
