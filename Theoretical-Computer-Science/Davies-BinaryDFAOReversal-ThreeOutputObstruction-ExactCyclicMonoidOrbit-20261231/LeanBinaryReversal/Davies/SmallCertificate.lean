import Davies.Deficit
namespace Davies
def balancedSmall (n : ℕ) : ℕ :=
  if n % 2 = 1 then (n-1)/2 else if n % 4 = 0 then n/2-1 else n/2-2
def targetDeficit (n : ℕ) : ℕ :=
  3 * (2 ^ balancedSmall n + 2 ^ (n-balancedSmall n)-2) - (n-balancedSmall n)
def cycleThree (L : ℕ) : ℕ := if L % 2 = 0 then 2^L+2 else 2^L-2
def sameCycleLower (n m L : ℕ) : ℕ :=
  cycleThree L ^ (m/L) * 3 ^ (n-m) - m * 3 ^ ((n-m+2)/3)
theorem small_same_cycle_certificate :
    ∀ n : Fin 12, 7 ≤ n.val → ∀ m : Fin 12, 2 ≤ m.val → m.val ≤ n.val →
      ∀ L : Fin 12, 2 ≤ L.val → L.val ≤ m.val → L.val ∣ m.val →
      targetDeficit n.val < sameCycleLower n.val m.val L.val := by decide
theorem small_target_table : (List.range 5).map (fun j => targetDeficit (j+7)) =
    [62,109,133,395,276] := by decide
end Davies

#print axioms Davies.balancedSmall
#print axioms Davies.targetDeficit
#print axioms Davies.cycleThree
#print axioms Davies.sameCycleLower
#print axioms Davies.small_same_cycle_certificate
#print axioms Davies.small_target_table
