import Fuchs.Generated
import Mathlib.GroupTheory.Solvable
namespace Fuchs
variable (R : Type*) [Ring R]

def liftUnitHom : Rˣ→*(unitRing R)ˣ where
  toFun := liftUnit R
  map_one' := Units.ext (Subtype.ext rfl)
  map_mul' _ _ := Units.ext (Subtype.ext rfl)

def torsionUnitHom : Rˣ→*(TorsionQuotient (unitRing R))ˣ :=
    (Units.map (torMap (unitRing R)).toMonoidHom).comp (liftUnitHom R)

theorem torsionUnitHom_neg_one [CharZero R] : torsionUnitHom R (-1)≠1 := by
  intro h
  have H := congrArg (fun u : (TorsionQuotient (unitRing R))ˣ=>(u:TorsionQuotient (unitRing R))) h
  change torMap (unitRing R) (-1)=1 at H
  exact torMap_detects_neg_one (unitRing R) H

theorem finite_unit_quotient_detects_neg_one [CharZero R] [Finite Rˣ] :
    Finite (torsionUnitHom R).range ∧ Function.Surjective (torsionUnitHom R).rangeRestrict ∧
      (torsionUnitHom R).rangeRestrict (-1)≠1 := by
  letI : Finite (TorsionQuotient (unitRing R))ˣ := unit_generated_torsionQuotient_units_finite R
  let f := torsionUnitHom R
  refine ⟨inferInstance,f.rangeRestrict_surjective,?_⟩
  intro h
  exact torsionUnitHom_neg_one R (congrArg (fun x : f.range=>x.1) h)

theorem perfect_excluded_if_soluble [CharZero R]
    [IsSolvable (TorsionQuotient (unitRing R))ˣ] :
    commutator Rˣ≠⊤ := by
  intro hp
  let f := torsionUnitHom R
  have H : ⁅f.range,f.range⁆=f.range := by
    rw [MonoidHom.range_eq_map,← Subgroup.map_commutator,← commutator_def,hp]
  have hn : f.range≠⊥ := by
    intro h
    have hm : f (-1)∈f.range := ⟨-1,rfl⟩
    rw [h,Subgroup.mem_bot] at hm
    exact torsionUnitHom_neg_one R hm
  exact (IsSolvable.commutator_lt_of_ne_bot hn).ne H

end Fuchs

#print axioms Fuchs.torsionUnitHom_neg_one
#print axioms Fuchs.finite_unit_quotient_detects_neg_one
#print axioms Fuchs.perfect_excluded_if_soluble
