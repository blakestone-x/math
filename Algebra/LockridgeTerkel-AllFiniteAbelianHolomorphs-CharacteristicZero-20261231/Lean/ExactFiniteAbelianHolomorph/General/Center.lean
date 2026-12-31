import General.Split
namespace HolGeneral
open HolReal
variable {A : Type*} [AddCommGroup A]

def tr (a : A) : Hol A := ⟨a,1⟩
def negAut : AddAut A := AddEquiv.neg A

theorem center_fixed (w : Hol A) (h : ∀ x,w*x=x*w) :
    w.lin=1 ∧ ∀ e : AddAut A,e w.shift=w.shift := by
  have hlin : w.lin=1 := by
    ext a
    have h' := congrArg Hol.shift (h (tr a))
    simp [tr] at h'
    exact add_left_cancel (h'.trans (add_comm a w.shift))
  refine ⟨hlin,?_⟩
  intro e
  have h' := congrArg Hol.shift (h ⟨0,e⟩)
  simpa using h'.symm

theorem fixed_two (a : A) (h : ∀ e : AddAut A,e a=a) : (2:ℕ)•a=0 := by
  have h' : -a=a := h negAut
  rw [two_nsmul]
  calc a+a=(-a)+a:=congrArg (fun x=>x+a) h'.symm
    _=0:=neg_add_cancel _

theorem negAut_sq : (negAut (A:=A))*(negAut (A:=A))=1 := by
  ext a
  change -(-a)=a
  simp

theorem translate_add (a b : A) : tr (a+b)=tr a*tr b := by
  apply Hol.ext <;> simp [tr]

theorem translate_inv (a : A) : tr (-a)=(tr a)⁻¹ := by
  apply Hol.ext <;> simp [tr]

theorem inversion_conjugation (a : A) :
    (⟨0,negAut⟩:Hol A)*tr a*⟨0,negAut⟩=(tr a)⁻¹ := by
  apply Hol.ext
  · change 0+negAut a+(negAut*1) 0=-((1:AddAut A)⁻¹ a)
    simp [negAut]
  · simp [tr,negAut_sq]

theorem inversion_sq : (⟨0,negAut⟩:Hol A)*⟨0,negAut⟩=1 := by
  apply Hol.ext <;> simp [negAut_sq]

theorem neg_unit_nontrivial {R : Type*} [Ring R] [CharZero R] : (-1:Rˣ)≠1 := by
  intro h
  have hc := congrArg Units.val h
  change (-1:R)=1 at hc
  have hn : (2:R)=0 := by
    calc (2:R)=1-(-1) := by norm_num
      _=0 := by rw [hc,sub_self]
  exact (by norm_num : (2:ℕ)≠0) (by exact_mod_cast hn)

theorem unit_image_center {R : Type*} [Ring R] [CharZero R] (e : Rˣ ≃* Hol A) :
    ∃ z : A,z≠0 ∧ (∀ g : AddAut A,g z=z) ∧ (2:ℕ)•z=0 ∧ e (-1)=tr z := by
  let w := e (-1)
  have hcentral : ∀ x,w*x=x*w := by
    intro x
    obtain ⟨v,rfl⟩ := e.surjective x
    change e (-1)*e v=e v*e (-1)
    rw [←map_mul,←map_mul]
    apply congrArg e
    apply Units.ext
    simp
  obtain ⟨hl,hfix⟩ := center_fixed w hcentral
  have hn : w.shift≠0 := by
    intro h
    have he : w=1 := Hol.ext _ _ h hl
    exact neg_unit_nontrivial (e.injective (he.trans (map_one e).symm))
  exact ⟨w.shift,hn,hfix,fixed_two _ hfix,Hol.ext _ _ rfl hl⟩

theorem fixed_not_double {R : Type*} [Ring R] [CharZero R] [Finite Rˣ]
    (e : Rˣ ≃* Hol A) (z : A) (hz : e (-1)=tr z) : z∉doubles A := by
  rintro ⟨x,hx⟩
  change (2:ℕ)•x=z at hx
  let h := e.symm (tr x)
  let s := e.symm (⟨0,negAut⟩ : Hol A)
  have hhU : h*h=(-1:Rˣ) := by
    apply e.injective
    simp only [h,map_mul,MulEquiv.apply_symm_apply]
    rw [←translate_add,←two_nsmul,hx,←hz]
  have hsU : s*s=1 := by
    apply e.injective
    simp only [s,map_mul,MulEquiv.apply_symm_apply,map_one]
    exact inversion_sq
  have hshU : s*h*s=h⁻¹ := by
    apply e.injective
    simp only [s,h,map_mul,map_inv,MulEquiv.apply_symm_apply]
    exact inversion_conjugation x
  have hh : (h:R)*(h:R)=-1 := congrArg Units.val hhU
  have hs : (s:R)*(s:R)=1 := congrArg Units.val hsU
  have hneg : (↑h⁻¹:R)=-(h:R) := by
    have h' := congrArg (fun x : R=>(↑h⁻¹:R)*x) hh
    change (↑h⁻¹:R)*((h:R)*(h:R))=(↑h⁻¹:R)*(-1) at h'
    rw [←mul_assoc,Units.inv_mul,one_mul,mul_neg,mul_one] at h'
    simpa using (congrArg Neg.neg h').symm
  exact no_quaternion_reflection h s (by simpa [pow_two] using hh) (by simpa [pow_two] using hs)
    ((congrArg Units.val hshU).trans hneg)

end HolGeneral

#print axioms HolGeneral.tr
#print axioms HolGeneral.negAut
#print axioms HolGeneral.center_fixed
#print axioms HolGeneral.fixed_two
#print axioms HolGeneral.negAut_sq
#print axioms HolGeneral.translate_add
#print axioms HolGeneral.translate_inv
#print axioms HolGeneral.inversion_conjugation
#print axioms HolGeneral.inversion_sq
#print axioms HolGeneral.neg_unit_nontrivial
#print axioms HolGeneral.unit_image_center
#print axioms HolGeneral.fixed_not_double
