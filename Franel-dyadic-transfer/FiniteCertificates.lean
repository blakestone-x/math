import Std.Tactic

/-!
Finite certificates for the dyadic binomial-power distance theorem.
Lean 4.24.0, standard distribution only. This checks just the finite tables
used by the proof; the manuscript proves the infinite 2-adic transfer.
-/

namespace WiesnerDyadic

/-- Pascal rows, with zeros adjoined at opposite ends before addition. -/
def row : Nat → List Nat
  | 0 => [1]
  | n + 1 => List.zipWith (· + ·) (0 :: row n) (row n ++ [0])

/-- Mask on the parity of a summation index. -/
def sign (k : Nat) : Int := if k % 2 = 0 then 1 else -1

/-- Integer square minus one, on positive odd entries. -/
def sqm (a : Nat) : Nat := a^2 - 1

/-- Both signed finite bases, already multiplied by the coefficient filter. -/
def signedMoment (d h halfDenom : Nat) : Int :=
  ((2:Nat)^((d+1)/2) : Int) *
    (((row 15).zipIdx).map fun (a,k) =>
      sign k * a * ((k : Int) - 8)^d * (sqm a ^ h / halfDenom : Nat)).sum

def Utable : List Int :=
  (List.range 9).map fun d => signedMoment d 1 1 % 512

def Wtable : List Int :=
  (List.range 9).map fun d => signedMoment d 2 2 % 512

theorem transfer_U :
    Utable = [0,256,256,256,0,0,0,0,0] := by decide

theorem transfer_W :
    Wtable = [0,0,0,0,0,0,0,0,0] := by decide

/-- The same moments without alternating signs, for each small dyadic row.
Only the power of two in the denominator is removed: the odd part is a unit. -/
def smallMoment (q h halfDenom : Nat) : Nat :=
  (((row (2^q - 1)).map fun a => a * (sqm a ^ h / halfDenom)).sum) %
    (2^(3*q - 1))

def smallTable (q : Nat) : List Nat :=
  [smallMoment q 1 1, smallMoment q 2 2,
   smallMoment q 3 1, smallMoment q 4 4]

theorem initial_row_2 : smallTable 2 = [16,0,0,0] := by decide
theorem initial_row_3 : smallTable 3 = [128,0,0,0] := by decide
theorem initial_row_4 : smallTable 4 = [1024,0,0,0] := by decide
theorem initial_row_5 : smallTable 5 = [8192,0,0,0] := by decide

theorem row_fifteen_odd : ((row 15).map fun a => a % 2) = List.replicate 16 1 := by
  decide

#print axioms transfer_U
#print axioms transfer_W
#print axioms initial_row_2
#print axioms initial_row_3
#print axioms initial_row_4
#print axioms initial_row_5
#print axioms row_fifteen_odd

end WiesnerDyadic
