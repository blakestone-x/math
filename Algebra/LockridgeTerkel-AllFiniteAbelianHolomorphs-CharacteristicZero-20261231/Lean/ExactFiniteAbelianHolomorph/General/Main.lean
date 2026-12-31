import General.Product
namespace HolGeneral
open HolReal
variable {B : Type*} [AddCommGroup B] [Finite B]

theorem odd_no_two (h : Odd (Nat.card B)) (b : B) (hb : (2:ℕ)•b=0) : b=0 := by
  classical
  letI : Fintype B := Fintype.ofFinite B
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  by_contra! hn
  have h2 := addOrderOf_eq_prime hb hn
  have hd := addOrderOf_dvd_card (x:=b)
  rw [h2,←Nat.card_eq_fintype_card] at hd
  rw [Nat.odd_iff] at h
  omega

theorem fromTwo_zero (h : Odd (Nat.card B)) (f : ZMod 2→+B) (x : ZMod 2) :
    f x=0 := by
  apply odd_no_two h
  rw [←map_nsmul]
  have hx : (2:ℕ)•x=0 := by rw [nsmul_eq_mul]; change (2:ZMod 2)*x=0; rw [show (2:ZMod 2)=0 by decide,zero_mul]
  rw [hx,map_zero]

theorem intoTwo_zero (h : Odd (Nat.card B)) (f : B→+ZMod 2) (x : B) :
    f x=0 := by
  classical
  letI : Fintype B := Fintype.ofFinite B
  rcases zmodTwo_cases (f x) with h0|h1
  · exact h0
  · have he : addOrderOf (f x) ∣ addOrderOf x := by
      apply addOrderOf_dvd_iff_nsmul_eq_zero.mpr
      rw [←map_nsmul,addOrderOf_nsmul_eq_zero,map_zero]
    rw [h1,ZMod.addOrderOf_one] at he
    have hd := he.trans (addOrderOf_dvd_card (x:=x))
    rw [←Nat.card_eq_fintype_card] at hd
    rw [Nat.odd_iff] at h
    omega

noncomputable def oddComplementRealization (h : Odd (Nat.card B)) :
    (AddMonoid.End (B×ℤ))ˣ ≃* Hol (ZMod 2×B) :=
  ringUnitEquiv.trans ((MulEquiv.prodCongr (MulEquiv.refl _) holTwo.symm).trans
    ((MulEquiv.prodComm : Hol B×Hol (ZMod 2) ≃* Hol (ZMod 2)×Hol B).trans
      (holProdEquiv (fromTwo_zero h) (intoTwo_zero h))))

variable {A : Type} [AddCommGroup A] [Finite A]

theorem finite_abelian_holomorph_characteristic_zero_iff :
    (∃ (R : Type) (_ : Ring R) (_ : CharZero R), Nonempty (Rˣ ≃* Hol A)) ↔ Nat.card A%4=2 := by
  constructor
  · rintro ⟨R,_,_,⟨e⟩⟩
    exact necessary_general e
  · intro hc
    obtain ⟨z,hz2,f,hf,hodd⟩ := card_two_splits hc
    refine ⟨AddMonoid.End (f.ker×ℤ),inferInstance,inferInstance,⟨?_⟩⟩
    exact (oddComplementRealization hodd).trans (holCongr (splitTwo z hz2 f hf))

end HolGeneral

#print axioms HolGeneral.odd_no_two
#print axioms HolGeneral.fromTwo_zero
#print axioms HolGeneral.intoTwo_zero
#print axioms HolGeneral.oddComplementRealization
#print axioms HolGeneral.finite_abelian_holomorph_characteristic_zero_iff
