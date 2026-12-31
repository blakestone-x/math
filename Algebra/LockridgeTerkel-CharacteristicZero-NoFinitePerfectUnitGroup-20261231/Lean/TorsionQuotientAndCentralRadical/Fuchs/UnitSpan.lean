import Fuchs.Finite
namespace Fuchs
variable (R : Type*) [Ring R]

def unitSpan : Submodule ℤ R := Submodule.span ℤ (Set.range (fun u : Rˣ=>(u:R)))

theorem unit_mem (u : Rˣ) : (u:R)∈unitSpan R := Submodule.subset_span ⟨u,rfl⟩

theorem unitSpan_mul {x y : R} (hx : x∈unitSpan R) (hy : y∈unitSpan R) :
    x*y∈unitSpan R := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨u,rfl⟩:=hx
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨v,rfl⟩:=hy
      exact unit_mem R (u*v)
    | zero => simp
    | add y z hy hz ihy ihz =>
      rw [mul_add]
      exact (unitSpan R).add_mem ihy ihz
    | smul a y hy ih =>
      rw [mul_smul_comm]
      exact (unitSpan R).smul_mem a ih
  | zero => simp
  | add x z hx hz ihx ihz =>
    rw [add_mul]
    exact (unitSpan R).add_mem ihx ihz
  | smul a x hx ih =>
    rw [smul_mul_assoc]
    exact (unitSpan R).smul_mem a ih

def unitRing : Subring R where
  carrier := unitSpan R
  one_mem' := unit_mem R 1
  zero_mem' := (unitSpan R).zero_mem
  add_mem' := (unitSpan R).add_mem
  neg_mem' := (unitSpan R).neg_mem
  mul_mem' := unitSpan_mul R

def liftUnit (u : Rˣ) : (unitRing R)ˣ where
  val := ⟨u,unit_mem R u⟩
  inv := ⟨(u⁻¹:Rˣ),unit_mem R (u⁻¹:Rˣ)⟩
  val_inv := Subtype.ext u.mul_inv
  inv_val := Subtype.ext u.inv_mul

theorem units_map_surj : Function.Surjective (Units.map (unitRing R).subtype.toMonoidHom) := by
  intro u
  exact ⟨liftUnit R u,Units.ext rfl⟩

theorem units_map_inj : Function.Injective (Units.map (unitRing R).subtype.toMonoidHom) := by
  intro a b h
  apply Units.ext
  apply Subtype.ext
  exact congrArg (fun v : Rˣ=>(v:R)) h

noncomputable def unitRingUnitsEquiv : (unitRing R)ˣ ≃* Rˣ :=
  MulEquiv.ofBijective _ ⟨units_map_inj R,units_map_surj R⟩

theorem unitRing_units_finite [Finite Rˣ] : Finite (unitRing R)ˣ :=
  Finite.of_injective _ (units_map_inj R)

theorem unitRing_module_finite [Finite Rˣ] : Module.Finite ℤ (unitRing R) := by
  have H : (unitSpan R).FG := Submodule.fg_span (Set.finite_range _)
  letI : Module.Finite ℤ (unitSpan R) := Module.Finite.of_fg H
  let e : (unitSpan R) ≃ₗ[ℤ] unitRing R :=
    { toFun := fun x=>⟨x.1,x.2⟩
      invFun := fun x=>⟨x.1,x.2⟩
      left_inv := fun _=>rfl
      right_inv := fun _=>rfl
      map_add' := fun _ _=>rfl
      map_smul' := fun _ _=>rfl }
  exact Module.Finite.of_surjective e.toLinearMap e.surjective

theorem unit_generated_torsionQuotient_units_finite [Finite Rˣ] :
    Finite (TorsionQuotient (unitRing R))ˣ := by
  letI : Finite (unitRing R)ˣ := unitRing_units_finite R
  letI : Module.Finite ℤ (unitRing R) := unitRing_module_finite R
  exact actual_torsionQuotient_finite_units (unitRing R)

end Fuchs

#print axioms Fuchs.unit_mem
#print axioms Fuchs.unitSpan_mul
#print axioms Fuchs.units_map_surj
#print axioms Fuchs.units_map_inj
#print axioms Fuchs.unitRing_units_finite
#print axioms Fuchs.unitRing_module_finite
#print axioms Fuchs.unit_generated_torsionQuotient_units_finite
#print axioms Fuchs.unitRingUnitsEquiv
