import ProductPair
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I:Type*} [Fintype I] [DecidableEq I]

noncomputable def unitUniform:Measure ℝ:=volume.restrict (Set.Icc 0 1)
instance : IsProbabilityMeasure unitUniform:=by
  constructor
  simp [unitUniform,Real.volume_Icc]
instance : NoAtoms unitUniform:=by unfold unitUniform; infer_instance

noncomputable def clip01 (x:ℝ):ℝ:=max 0 (min 1 x)
theorem clip_bounds (x:ℝ):0≤clip01 x ∧ clip01 x≤1:=by
  unfold clip01
  exact ⟨le_max_left _ _,max_le (by norm_num) (min_le_left _ _)⟩
theorem clip_eq (x:ℝ) (h:x∈Set.Icc (0:ℝ) 1):clip01 x=x:=by
  unfold clip01
  rw [min_eq_right h.2,max_eq_right h.1]

noncomputable def clockA (x:ℝ):ℝ:=1/4+clip01 x/8
noncomputable def clockB (x:ℝ):ℝ:=5/8+clip01 x/8

theorem clockA_pos (x:ℝ):0<clockA x:=by unfold clockA; linarith [(clip_bounds x).1]
theorem clockB_lt_one (x:ℝ):clockB x<1:=by unfold clockB; linarith [(clip_bounds x).2]
theorem clock_sep (x y:ℝ):clockA x<clockB y:=by unfold clockA clockB; linarith [(clip_bounds x).2,(clip_bounds y).1]

theorem raw_unit_support (x:ℝ) (h:x∈Set.Icc (0:ℝ) 1):clip01 x=x:=clip_eq x h

omit [DecidableEq I] in theorem uniform_array_support :
    ∀ᵐ x:I→ℝ ∂Measure.pi (fun _:I=>unitUniform),∀ i:I,x i∈Set.Icc (0:ℝ) 1:=by
  have h:∀ᵐ x:ℝ∂unitUniform,x∈Set.Icc (0:ℝ) 1:=ae_restrict_mem measurableSet_Icc
  refine ae_all_iff.2 (fun i=>?_ )
  exact (measurePreserving_eval (fun _:I=>unitUniform) i).quasiMeasurePreserving.ae h

theorem uniform_array_distinct :
    ∀ᵐ x:I→ℝ ∂Measure.pi (fun _:I=>unitUniform),Function.Injective x:=
  atomless_pair_no_tie (Measure.pi (fun _:I=>unitUniform)) unitUniform (fun x:I→ℝ=>x)
    (fun i j hij=>product_pair_preserving unitUniform i j hij)

theorem explicit_uniform_iid_attainment (p d:ℝ) (hd:0<d) (hd1:d<1) (hN:3≤Fintype.card I):
    (∫ x:I→ℝ,expected (I:=I) (bernoulli p) (fun f:I→Bool=>holdout
      (mask (sampleTwo d (fun i=>clockA (x i)) (fun i=>clockB (x i)) hd hd1
        (fun i=>clockA_pos (x i)) (fun i=>clock_sep (x i) (x i)) (fun i=>clockB_lt_one (x i))) (activeSet f)) univ d)
      ∂Measure.pi (fun _:I=>unitUniform))=
      lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=by
  let μ:=Measure.pi (fun _:I=>unitUniform)
  have he:(fun x:I→ℝ=>expected (I:=I) (bernoulli p) (fun f:I→Bool=>holdout
      (mask (sampleTwo d (fun i=>clockA (x i)) (fun i=>clockB (x i)) hd hd1
        (fun i=>clockA_pos (x i)) (fun i=>clock_sep (x i) (x i)) (fun i=>clockB_lt_one (x i))) (activeSet f)) univ d))
      =ᵐ[μ](fun _=>lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d):=by
    filter_upwards [uniform_array_support (I:=I),uniform_array_distinct (I:=I)] with x hSup hInj
    have hA:Function.Injective (fun i=>clockA (x i)):=by
      intro i j he
      change 1/4+clip01 (x i)/8 = 1/4+clip01 (x j)/8 at he
      rw [clip_eq (x i) (hSup i),clip_eq (x j) (hSup j)] at he
      exact hInj (by linarith)
    have hB:Function.Injective (fun i=>clockB (x i)):=by
      intro i j he
      change 5/8+clip01 (x i)/8 = 5/8+clip01 (x j)/8 at he
      rw [clip_eq (x i) (hSup i),clip_eq (x j) (hSup j)] at he
      exact hInj (by linarith)
    exact exact_two_layer_flag_expectation d p _ _ hd hd1 _ _ _ (fun i j=>clock_sep (x i) (x j)) hA hB hN
  rw [integral_congr_ae he,integral_const]
  simp [μ]

end Conformal
#print axioms Conformal.clip_bounds
#print axioms Conformal.clip_eq
#print axioms Conformal.clockA_pos
#print axioms Conformal.clockB_lt_one
#print axioms Conformal.clock_sep
#print axioms Conformal.raw_unit_support
#print axioms Conformal.uniform_array_support
#print axioms Conformal.uniform_array_distinct
#print axioms Conformal.explicit_uniform_iid_attainment
