import Fuchs.Nilpotent
namespace Fuchs
variable (R : Type*) [Ring R]

theorem unitRing_span_top : unitSpan (unitRing R)=⊤ := by
  let f := (unitRing R).subtype.toAddMonoidHom.toIntLinearMap
  have H : (unitSpan (unitRing R)).map f=unitSpan R := by
    unfold unitSpan
    rw [Submodule.map_span]
    congr 1
    ext x
    constructor
    · rintro ⟨y,⟨u,rfl⟩,rfl⟩
      exact ⟨Units.map (unitRing R).subtype.toMonoidHom u,rfl⟩
    · rintro ⟨u,rfl⟩
      exact ⟨(liftUnit R u:unitRing R),⟨liftUnit R u,rfl⟩,rfl⟩
  apply top_unique
  intro x hx
  have hX : x.1∈(unitSpan (unitRing R)).map f := by rw [H]; exact x.2
  obtain ⟨y,hy,he⟩:=hX
  have hEQ : y=x := Subtype.ext he
  rwa [hEQ] at hy

theorem positiveChar_unitRing_finite (m : ℕ) (hm : 0<m) [CharP R m] [Finite Rˣ] :
    Finite (unitRing R) := by
  letI : Module.Finite ℤ (unitRing R) := unitRing_module_finite R
  apply finite_bounded_module m hm
  intro x
  apply Subtype.ext
  change m•(x:R)=0
  rw [nsmul_eq_mul,CharP.cast_eq_zero R m,zero_mul]

theorem commutes_all_of_units (hspan : unitSpan R=⊤) (j : R)
    (hu : ∀ u : Rˣ,j*(u:R)=(u:R)*j) : ∀ x : R,j*x=x*j := by
  intro x
  have hx : x∈unitSpan R := by rw [hspan]; trivial
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨u,rfl⟩:=hx
    exact hu u
  | zero => simp
  | add x y hx hy ihx ihy =>
    rw [mul_add,add_mul,ihx,ihy]
  | smul a x hx ih =>
    rw [smul_mul_assoc,mul_smul_comm,ih]

theorem central_kernel_from_unit_commutation {S : Type*} [Ring S] (φ : R→+* S)
    (hspan : unitSpan R=⊤)
    (hc : ∀ j,φ j=0→∀ u : Rˣ,(1+j)*(u:R)=(u:R)*(1+j)) :
    CentralKernel φ := by
  intro j hj
  apply commutes_all_of_units R hspan j
  intro u
  have H := hc j hj u
  rw [add_mul,one_mul,mul_add,mul_one] at H
  exact add_left_cancel (by simpa only [add_comm (↑u*j) ↑u] using H)

end Fuchs

#print axioms Fuchs.unitRing_span_top
#print axioms Fuchs.positiveChar_unitRing_finite
#print axioms Fuchs.commutes_all_of_units
#print axioms Fuchs.central_kernel_from_unit_commutation
