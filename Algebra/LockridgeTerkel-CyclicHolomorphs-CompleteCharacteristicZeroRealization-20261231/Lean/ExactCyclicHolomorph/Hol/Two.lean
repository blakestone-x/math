import Hol.Cyclic
namespace HolReal
set_option linter.unnecessarySeqFocus false

theorem zmodTwo_cases (x : ZMod 2) : x=0 ∨ x=1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

def affTwo : Aff (ZMod 2) ≃* ℤˣ where
  toFun w := if w.shift=0 then 1 else -1
  invFun b := ⟨if b=1 then 0 else 1,1⟩
  left_inv w := by
    apply Aff.ext
    · rcases zmodTwo_cases w.shift with h|h <;> simp [h]
    · exact Subsingleton.elim _ _
  right_inv b := by
    rcases Int.units_eq_one_or b with h|h <;> simp [h]
  map_mul' u v := by
    have hlin : u.lin=1 := Subsingleton.elim _ _
    change (if (u*v).shift=0 then 1 else -1)=
      (if u.shift=0 then 1 else -1)*(if v.shift=0 then 1 else -1)
    rw [Aff.mul_shift,hlin]
    simp only [Units.val_one,one_mul]
    rcases zmodTwo_cases u.shift with hu|hu <;> rcases zmodTwo_cases v.shift with hv|hv <;> simp [hu,hv] <;> decide

def holTwo : Hol (ZMod 2) ≃* ℤˣ := (holCyclic 2).trans affTwo

noncomputable def positiveRealization (m : ℕ) [NeZero m] (hm : Nat.Coprime 2 m) :
    (AddMonoid.End (ZMod m×ℤ))ˣ ≃* Hol (ZMod (2*m)) :=
  ringUnitEquiv.trans ((MulEquiv.prodCongr (MulEquiv.refl _) holTwo.symm).trans
    ((MulEquiv.prodComm : Hol (ZMod m) × Hol (ZMod 2) ≃* Hol (ZMod 2) × Hol (ZMod m)).trans (cyclicCRT 2 m hm).symm))

end HolReal

#print axioms HolReal.zmodTwo_cases
#print axioms HolReal.affTwo
#print axioms HolReal.holTwo
#print axioms HolReal.positiveRealization
