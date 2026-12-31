import General.Center
namespace HolGeneral
set_option linter.unusedVariables false
open HolReal
variable {A : Type*} [AddCommGroup A]

def shear (f : A→+ZMod 2) (b : A) (hb2 : (2:ℕ)•b=0) (hfb : f b=0) : AddAut A where
  toFun a:=a+sectionTwo b hb2 (f a)
  invFun a:=a+sectionTwo b hb2 (f a)
  left_inv a:=by
    have h : f (sectionTwo b hb2 (f a))=0 := by
      rcases zmodTwo_cases (f a) with ha|ha
      · rw [ha,map_zero,map_zero]
      · rw [ha,sectionTwo_one,hfb]
    simp only [map_add,h,add_zero,add_assoc]
    rw [←two_nsmul]
    have he : (2:ℕ)•sectionTwo b hb2 (f a)=0 := by
      rcases zmodTwo_cases (f a) with ha|ha <;> simp [ha,sectionTwo_one,hb2]
    rw [he,add_zero]
  right_inv a:=by
    have h : f (sectionTwo b hb2 (f a))=0 := by
      rcases zmodTwo_cases (f a) with ha|ha
      · rw [ha,map_zero,map_zero]
      · rw [ha,sectionTwo_one,hfb]
    simp only [map_add,h,add_zero,add_assoc]
    rw [←two_nsmul]
    have he : (2:ℕ)•sectionTwo b hb2 (f a)=0 := by
      rcases zmodTwo_cases (f a) with ha|ha <;> simp [ha,sectionTwo_one,hb2]
    rw [he,add_zero]
  map_add' a c:=by simp [map_add]; abel

theorem kernel_no_two_torsion (z : A) (hfixed : ∀ g : AddAut A,g z=z)
    (f : A→+ZMod 2) (hf : f z=1) (b : f.ker) (hb : (2:ℕ)•b=0) : b=0 := by
  have h2 : (2:ℕ)•(b:A)=0 := congrArg Subtype.val hb
  have h := hfixed (shear f b h2 b.property)
  change z+sectionTwo (b:A) h2 (f z)=z at h
  rw [hf,sectionTwo_one] at h
  have h' : (b:A)=0 := add_left_cancel (h.trans (add_zero z).symm)
  exact Subtype.ext h'

theorem odd_card_of_no_two (B : Type*) [AddCommGroup B] [Finite B]
    (h : ∀ b : B,(2:ℕ)•b=0→b=0) : Odd (Nat.card B) := by
  classical
  letI : Fintype B := Fintype.ofFinite B
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  by_contra! hn
  rw [Nat.odd_iff] at hn
  have hd : 2 ∣ Fintype.card B := by rw [←Nat.card_eq_fintype_card]; omega
  obtain ⟨b,hb⟩:=exists_prime_addOrderOf_dvd_card 2 hd
  have hb2 : (2:ℕ)•b=0 := by rw [←hb,addOrderOf_nsmul_eq_zero]
  rw [h b hb2,addOrderOf_zero] at hb
  omega

theorem order_two_not_double [Finite A] (hcard : Nat.card A%4=2) (z : A) (hz : z≠0)
    (hz2 : (2:ℕ)•z=0) : z∉doubles A := by
  classical
  letI : Fintype A := Fintype.ofFinite A
  rintro ⟨a,ha⟩
  change (2:ℕ)•a=z at ha
  have ha4 : (4:ℕ)•a=0 := by rw [show (4:ℕ)=2*2 by decide,mul_nsmul,ha,hz2]
  have hd : addOrderOf a ∣ 4 := addOrderOf_dvd_iff_nsmul_eq_zero.mpr ha4
  have hnd : ¬addOrderOf a ∣ 2 := by
    intro h
    have hh := addOrderOf_dvd_iff_nsmul_eq_zero.mp h
    exact hz (ha.symm.trans hh)
  have he : addOrderOf a=4 := by
    have hpos := addOrderOf_pos a
    have hle := Nat.le_of_dvd (by decide : 0<4) hd
    interval_cases hh : addOrderOf a <;> simp_all
  have hd4 : 4 ∣ Fintype.card A := he ▸ addOrderOf_dvd_card (x:=a)
  rw [←Nat.card_eq_fintype_card] at hd4
  omega

theorem card_two_splits [Finite A] (hcard : Nat.card A%4=2) :
    ∃ z : A, ∃ hz2 : (2:ℕ)•z=0, ∃ f : A→+ZMod 2, ∃ hf : f z=1,
      Odd (Nat.card f.ker) := by
  classical
  letI : Fintype A := Fintype.ofFinite A
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  have hd : 2 ∣ Fintype.card A := by rw [←Nat.card_eq_fintype_card]; omega
  obtain ⟨z,hz⟩ := exists_prime_addOrderOf_dvd_card 2 hd
  have hne : z≠0 := by rintro rfl; simp at hz
  have hz2 : (2:ℕ)•z=0 := by rw [←hz,addOrderOf_nsmul_eq_zero]
  obtain ⟨f,hf⟩ := separates_mod_two z (order_two_not_double hcard z hne hz2)
  have he := Nat.card_congr (splitTwo z hz2 f hf).toEquiv
  rw [Nat.card_prod,Nat.card_zmod] at he
  exact ⟨z,hz2,f,hf,by rw [Nat.odd_iff]; omega⟩

theorem necessary_general [Finite A] {R : Type*} [Ring R] [CharZero R]
    (e : Rˣ ≃* Hol A) : Nat.card A%4=2 := by
  letI : Finite (Hol A) := Finite.of_injective (fun w : Hol A=>(w.shift,w.lin))
    (by intro x y h; exact Hol.ext _ _ (congrArg Prod.fst h) (congrArg Prod.snd h))
  letI : Finite Rˣ := Finite.of_injective e e.injective
  obtain ⟨z,hzne,hfixed,hz2,hz⟩ := unit_image_center e
  obtain ⟨f,hf⟩ := separates_mod_two z (fixed_not_double e z hz)
  have hodd := odd_card_of_no_two f.ker (kernel_no_two_torsion z hfixed f hf)
  rw [Nat.odd_iff] at hodd
  have he := Nat.card_congr (splitTwo z hz2 f hf).toEquiv
  rw [Nat.card_prod,Nat.card_zmod] at he
  omega

end HolGeneral

#print axioms HolGeneral.shear
#print axioms HolGeneral.kernel_no_two_torsion
#print axioms HolGeneral.odd_card_of_no_two
#print axioms HolGeneral.order_two_not_double
#print axioms HolGeneral.card_two_splits
#print axioms HolGeneral.necessary_general
