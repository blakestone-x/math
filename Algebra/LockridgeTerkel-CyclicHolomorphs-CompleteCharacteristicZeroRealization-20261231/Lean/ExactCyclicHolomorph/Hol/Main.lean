import Hol.Necessary
namespace HolReal

theorem allRingNecessary (n : ℕ) (hpos : 0<n) {R : Type*} [Ring R] [CharZero R]
    (e : Rˣ ≃* Hol (ZMod n)) : n%4=2 := by
  letI : NeZero n := ⟨Nat.ne_of_gt hpos⟩
  exact characteristicZeroNecessary (e.trans (holCyclic n))

theorem cyclic_holomorph_characteristic_zero_iff (n : ℕ) (hpos : 0<n) :
    (∃ (R : Type) (_ : Ring R) (_ : CharZero R), Nonempty (Rˣ ≃* Hol (ZMod n))) ↔ n%4=2 := by
  constructor
  · rintro ⟨R,_,_,⟨e⟩⟩
    exact allRingNecessary n hpos e
  · intro h
    let m := n/2
    have hm0 : 0<m := by dsimp [m]; omega
    have hmn : 2*m=n := by dsimp [m]; omega
    have hm : Nat.Coprime 2 m := by
      rw [Nat.coprime_two_left]
      refine ⟨m/2,?_⟩
      dsimp [m]; omega
    letI : NeZero m := ⟨Nat.ne_of_gt hm0⟩
    refine ⟨AddMonoid.End (ZMod m×ℤ),inferInstance,inferInstance,⟨?_⟩⟩
    rw [←hmn]
    exact positiveRealization m hm

end HolReal

#print axioms HolReal.allRingNecessary
#print axioms HolReal.cyclic_holomorph_characteristic_zero_iff
