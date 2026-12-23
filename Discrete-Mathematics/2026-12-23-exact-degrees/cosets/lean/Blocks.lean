import Groups

/-! For each coset record its representative and the elements of its subgroup.
A single tag function on G certifies that the left translates are disjoint. -/
namespace Packing49
set_option maxRecDepth 16384
set_option maxHeartbeats 6000000

def pt (a : Fin 24) (i : Fin 3) (b : Fin 4) : G := ((a,i),b)

def tag (x : G) : ℕ :=
  let y : Fin 24 × Fin 3 := x.1
  (([[5, 23, 17, 5, 22, 23, 16, 6, 15, 23, 15, 7],
    [26, 27, 6, 7, 26, 27, 0, 0, 26, 27, 21, 21],
    [24, 25, 14, 14, 24, 25, 0, 0, 24, 25, 11, 11],
    [30, 31, 8, 8, 30, 31, 9, 9, 30, 31, 10, 10],
    [42, 43, 44, 45, 42, 43, 44, 45, 42, 43, 44, 45],
    [32, 33, 16, 17, 32, 33, 0, 0, 32, 33, 20, 20],
    [28, 29, 16, 17, 28, 29, 1, 1, 28, 29, 3, 4],
    [48, 26, 28, 27, 3, 26, 28, 27, 4, 26, 28, 27],
    [13, 29, 10, 10, 22, 29, 8, 8, 12, 29, 9, 9],
    [33, 32, 18, 19, 33, 32, 1, 1, 33, 32, 11, 11],
    [34, 35, 12, 13, 34, 35, 1, 1, 34, 35, 21, 21],
    [18, 38, 17, 38, 19, 38, 16, 38, 15, 38, 15, 38],
    [4, 37, 39, 40, 22, 37, 39, 40, 3, 37, 39, 40],
    [36, 37, 3, 4, 36, 37, 20, 20, 36, 37, 2, 2],
    [41, 41, 2, 2, 41, 41, 6, 7, 41, 41, 12, 13],
    [19, 46, 47, 7, 5, 46, 47, 5, 18, 46, 47, 6],
    [48, 34, 36, 35, 12, 34, 36, 35, 13, 34, 36, 35],
    [45, 44, 14, 14, 45, 44, 2, 2, 45, 44, 18, 19],
    [42, 43, 14, 14, 42, 43, 3, 4, 42, 43, 21, 21],
    [3, 46, 17, 47, 4, 46, 16, 47, 15, 46, 15, 47],
    [12, 40, 39, 6, 13, 40, 39, 7, 5, 40, 39, 5],
    [23, 24, 16, 17, 23, 24, 18, 19, 23, 24, 6, 7],
    [30, 31, 20, 20, 30, 31, 12, 13, 30, 31, 11, 11],
    [49, 25, 9, 9, 18, 25, 10, 10, 19, 25, 8, 8]] : List (List ℕ)).get y.1).getD
    (4 * y.2.val + (show Fin 4 from x.2).val) 49

def block (i : Fin 49) : G × List G :=
  ([(pt 1 1 2, [pt 0 0 0, pt 0 0 1, pt 4 0 0, pt 4 0 1, pt 3 0 0, pt 3 0 1]),
    (pt 6 1 2, [pt 0 0 0, pt 0 0 1, pt 3 0 0, pt 3 0 1, pt 4 0 0, pt 4 0 1]),
    (pt 13 2 2, [pt 0 0 0, pt 0 0 1, pt 4 2 0, pt 4 2 1, pt 3 1 0, pt 3 1 1]),
    (pt 6 2 2, [pt 0 0 0, pt 1 1 2, pt 14 0 2, pt 15 2 0, pt 20 1 0, pt 21 2 2]),
    (pt 6 2 3, [pt 0 0 0, pt 1 0 3, pt 14 2 3, pt 15 2 0, pt 20 1 0, pt 21 1 3]),
    (pt 0 0 0, [pt 0 0 0, pt 0 0 3, pt 15 1 0, pt 15 1 3, pt 20 2 0, pt 20 2 3]),
    (pt 0 1 3, [pt 0 0 0, pt 1 2 1, pt 14 0 1, pt 15 1 0, pt 20 2 0, pt 21 1 1]),
    (pt 0 2 3, [pt 0 0 0, pt 1 1 0, pt 14 2 0, pt 15 1 0, pt 20 2 0, pt 21 0 0]),
    (pt 3 0 2, [pt 0 0 0, pt 0 0 1, pt 20 1 0, pt 20 1 1, pt 15 2 0, pt 15 2 1]),
    (pt 3 1 2, [pt 0 0 0, pt 0 0 1, pt 20 1 0, pt 20 1 1, pt 15 2 0, pt 15 2 1]),
    (pt 3 2 2, [pt 0 0 0, pt 0 0 1, pt 20 1 0, pt 20 1 1, pt 15 2 0, pt 15 2 1]),
    (pt 2 2 2, [pt 0 0 0, pt 0 0 1, pt 15 0 0, pt 15 0 1, pt 20 0 0, pt 20 0 1]),
    (pt 8 2 0, [pt 0 0 0, pt 5 1 2, pt 6 0 2, pt 11 2 0, pt 19 1 0, pt 21 2 2]),
    (pt 8 0 0, [pt 0 0 0, pt 5 0 3, pt 6 2 3, pt 11 2 0, pt 19 1 0, pt 21 1 3]),
    (pt 2 0 2, [pt 0 0 0, pt 0 0 1, pt 11 0 0, pt 11 0 1, pt 19 0 0, pt 19 0 1]),
    (pt 0 2 0, [pt 0 0 0, pt 0 0 2, pt 11 0 0, pt 11 0 2, pt 19 0 0, pt 19 0 2]),
    (pt 0 1 2, [pt 0 0 0, pt 5 2 0, pt 6 2 0, pt 11 0 0, pt 19 0 0, pt 21 2 0]),
    (pt 0 0 2, [pt 0 0 0, pt 5 0 1, pt 6 0 1, pt 11 0 0, pt 19 0 0, pt 21 0 1]),
    (pt 9 0 2, [pt 0 0 0, pt 2 0 2, pt 6 1 2, pt 8 1 0, pt 12 2 0, pt 14 2 2]),
    (pt 9 0 3, [pt 0 0 0, pt 2 2 3, pt 6 0 3, pt 8 1 0, pt 12 2 0, pt 14 1 3]),
    (pt 5 2 2, [pt 0 0 0, pt 0 0 1, pt 12 1 0, pt 12 1 1, pt 8 2 0, pt 8 2 1]),
    (pt 1 2 2, [pt 0 0 0, pt 0 0 1, pt 8 0 0, pt 8 0 1, pt 12 0 0, pt 12 0 1]),
    (pt 0 1 0, [pt 0 0 0, pt 8 0 0, pt 12 0 0]),
    (pt 21 0 0, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 21 0 1, pt 21 2 1, pt 21 1 1]),
    (pt 21 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 23 0 1, pt 23 2 1, pt 23 1 1]),
    (pt 23 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 21 0 0, pt 21 1 0, pt 21 2 0]),
    (pt 7 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 6 0 1, pt 6 1 1, pt 6 2 1]),
    (pt 7 0 3, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 6 0 2, pt 6 1 2, pt 6 2 2]),
    (pt 7 0 2, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 1 0 2, pt 1 1 2, pt 1 2 2]),
    (pt 6 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 2 0 0, pt 2 2 0, pt 2 1 0]),
    (pt 22 0 0, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 14 0 0, pt 14 2 0, pt 14 1 0]),
    (pt 22 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 14 0 0, pt 14 2 0, pt 14 1 0]),
    (pt 9 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 23 0 1, pt 23 2 1, pt 23 1 1]),
    (pt 9 0 0, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 23 0 1, pt 23 2 1, pt 23 1 1]),
    (pt 16 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 21 0 1, pt 21 1 1, pt 21 2 1]),
    (pt 16 0 3, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 21 0 2, pt 21 1 2, pt 21 2 2]),
    (pt 16 0 2, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 2 0 2, pt 2 1 2, pt 2 2 2]),
    (pt 13 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 1 0 0, pt 1 2 0, pt 1 1 0]),
    (pt 11 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 0 0 2, pt 0 1 2, pt 0 2 2]),
    (pt 20 0 2, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 23 0 0, pt 23 1 0, pt 23 2 0]),
    (pt 20 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 23 0 2, pt 23 1 2, pt 23 2 2]),
    (pt 14 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 0 0 1, pt 0 2 1, pt 0 1 1]),
    (pt 18 0 0, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 6 0 0, pt 6 2 0, pt 6 1 0]),
    (pt 18 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 6 0 0, pt 6 2 0, pt 6 1 0]),
    (pt 17 0 1, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 21 0 3, pt 21 2 3, pt 21 1 3]),
    (pt 17 0 0, [pt 0 0 0, pt 0 2 0, pt 0 1 0, pt 21 0 3, pt 21 2 3, pt 21 1 3]),
    (pt 19 0 1, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 16 0 0, pt 16 1 0, pt 16 2 0]),
    (pt 19 0 3, [pt 0 0 0, pt 0 1 0, pt 0 2 0, pt 16 0 1, pt 16 1 1, pt 16 2 1]),
    (pt 7 0 0, [pt 0 0 0, pt 23 0 0])] : List (G × List G)).get i

def idx (i : Fin 49) : ℕ := if i.val = 22 then 96 else if i.val = 48 then 144 else 48

def ok (i : Fin 49) (a : G) (s : List G) : Prop :=
  1 ∈ s ∧ (∀ x ∈ s, x⁻¹ ∈ s ∧ (∀ y ∈ s, x*y ∈ s) ∧ tag (a*x) = i.val) ∧
    s.Nodup ∧ 0 < s.length ∧ idx i * s.length = 288

private def check (i : Fin 49) (a : G) (s : List G) : Bool :=
  s.contains 1 && (s.all fun x =>
    s.contains x⁻¹ && (s.all fun y => s.contains (x*y)) && tag (a*x) == i.val) &&
    decide s.Nodup && decide (0 < s.length) && idx i * s.length == 288

private theorem tested : ∀ i : Fin 49, check i (block i).1 (block i).2 = true := by
  decide +kernel

theorem verify (i : Fin 49) : ok i (block i).1 (block i).2 := by
  have h := tested i
  simpa only [check, ok, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem,
    beq_iff_eq, decide_eq_true_eq, and_assoc] using h

#print axioms verify
end Packing49
