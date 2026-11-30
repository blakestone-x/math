import Std

/-! Certificates for the first departure and the printed row's two-deletion deck. -/
namespace GoldenFourteen

def printed : List Nat := [11, 6, 1, 14, 9, 4, 12, 7, 2, 10, 5, 13, 8, 3]

/-- The order of negative golden phases agrees through length 14 with residues of -13/21. -/
def golden : List Nat := (List.range 21).flatMap fun r =>
  ((List.range 14).map (· + 1)).filter fun i => 8 * i % 21 == r

def cuts (w : List Nat) : List (List Nat) :=
  (List.range w.length).map fun i => w.drop i ++ w.take i

def standardize (w : List Nat) : List Nat :=
  w.map fun x => (w.filter (fun y => y < x)).length

def deck (w : List Nat) : List (List Nat) :=
  (List.range w.length).flatMap fun j =>
    (List.range j).map fun i => standardize ((w.eraseIdx j).eraseIdx i)

theorem golden_order : golden = [8,3,11,6,14,1,9,4,12,7,2,10,5,13] := by decide +kernel

theorem different_circles : printed ∉ cuts golden ++ cuts golden.reverse := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem printed_two_deletions : (deck printed).Nodup ∧ (deck printed).length = 91 := by
  decide +kernel

end GoldenFourteen
#print axioms GoldenFourteen.golden_order
#print axioms GoldenFourteen.different_circles
#print axioms GoldenFourteen.printed_two_deletions
