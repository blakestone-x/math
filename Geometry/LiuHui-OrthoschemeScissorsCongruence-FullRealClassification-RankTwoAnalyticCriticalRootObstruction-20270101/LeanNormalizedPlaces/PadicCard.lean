import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.FieldTheory.IsAlgClosed.Classification
import Mathlib.Analysis.Complex.Cardinality
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.RingTheory.Algebraic.Cardinality
noncomputable section
open scoped Cardinal
open Cardinal
namespace Orthoscheme
theorem padic_cardinality (p:ℕ) [Fact p.Prime] : #(Padic p)=𝔠 := by
  apply le_antisymm
  · have hsurj : Function.Surjective (Padic.mk (p:=p)) := Quotient.mk'_surjective
    calc
      #(Padic p) ≤ #(PadicSeq p) := Cardinal.mk_le_of_surjective hsurj
      _ ≤ #(ℕ→ℚ) := Cardinal.mk_le_of_injective (f:=fun x:PadicSeq p => (fun n=>x n)) (by intro x y h; exact CauSeq.ext (congrFun h))
      _ = 𝔠 := by
        rw [Cardinal.mk_arrow,Cardinal.lift_id,Cardinal.lift_id,Cardinal.mk_eq_aleph0 ℚ,Cardinal.mk_nat,Cardinal.aleph0_power_aleph0]
  · exact continuum_le_cardinal_of_nontriviallyNormedField (Padic p)
theorem padic_algcl_cardinality (p:ℕ) [Fact p.Prime] : #(PadicAlgCl p)=𝔠 := by
  apply le_antisymm
  · calc
      #(PadicAlgCl p) ≤ max #(Padic p) ℵ₀ := Algebra.IsAlgebraic.cardinalMk_le_max (Padic p) (PadicAlgCl p)
      _ = 𝔠 := by rw [padic_cardinality,max_eq_left Cardinal.aleph0_le_continuum]
  · rw [← padic_cardinality p]
    exact Cardinal.mk_le_of_injective (algebraMap (Padic p) (PadicAlgCl p)).injective
theorem complex_padic_algcl_equiv (p:ℕ) [Fact p.Prime] : Nonempty (ℂ≃+*PadicAlgCl p) := by
  apply IsAlgClosed.ringEquiv_of_equiv_of_charZero
  · rw [Cardinal.mk_complex]
    exact Cardinal.aleph0_lt_continuum
  · apply Cardinal.lift_mk_eq'.mp
    rw [Cardinal.lift_id,Cardinal.lift_id,Cardinal.mk_complex,padic_algcl_cardinality]
end Orthoscheme
#print axioms Orthoscheme.padic_cardinality
#print axioms Orthoscheme.padic_algcl_cardinality
#print axioms Orthoscheme.complex_padic_algcl_equiv
