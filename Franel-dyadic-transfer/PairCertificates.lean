import Std.Tactic

/-!
Finite checks for the exponent-pair and Hensel follow-up.
Replay with stock Lean 4.24.0. This checks no infinite analytic assertions.
-/
namespace WiesnerPairs

def row : Nat → List Nat
  | 0 => [1]
  | n + 1 => List.zipWith (· + ·) (0 :: row n) (row n ++ [0])

def moment (q h maxTwoPart : Nat) : Nat :=
  (((row (2^q - 1)).map fun a => a * ((a^2 - 1)^h / maxTwoPart)).sum) %
    (2^(3*q - 1))

def table (q : Nat) : List Nat :=
  [moment q 1 1, moment q 2 2, moment q 3 2, moment q 4 4]

theorem generalized_base_2 : table 2 = [16,0,0,0] := by decide
theorem generalized_base_3 : table 3 = [128,0,0,0] := by decide
theorem generalized_base_4 : table 4 = [1024,0,0,0] := by decide
theorem generalized_base_5 : table 5 = [8192,0,0,0] := by decide

def tieMoment (q m h : Nat) : Nat :=
  (((row (2^q - 1)).map fun a => a * ((a^(2^m) - 1)^h)).sum) %
    (2^(2^q + 2))

theorem tie_3_linear : tieMoment 3 1 1 = 384 := by decide
theorem tie_3_quadratic : tieMoment 3 1 2 = 512 := by decide
theorem tie_4_quadratic : tieMoment 4 6 2 = 0 := by decide

#print axioms generalized_base_2
#print axioms generalized_base_3
#print axioms generalized_base_4
#print axioms generalized_base_5
#print axioms tie_3_linear
#print axioms tie_3_quadratic
#print axioms tie_4_quadratic
end WiesnerPairs
