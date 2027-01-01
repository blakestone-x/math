import Kummer.FiniteFibers
import Mathlib.Topology.Algebra.Module.Basic
namespace SegmentSummand
noncomputable section
open Classical Set Pointwise
variable {E V : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [T2Space E] [ContinuousAdd E]
  [AddCommGroup V] [Module ℝ V]
omit [Module ℝ E] in theorem anchor_compact {P : Set E} (hP : IsCompact P) (f : E) : IsCompact (anchor P f) :=
  hP.inter_right (hP.isClosed.preimage (continuous_id.add continuous_const))
/-- Compact convex version: translated symmetric segment summand. -/
theorem symmetric_segment_summand {P : Set E} (hP : Convex ℝ P) (hc : IsCompact P) (f : E)
    (ε : ℝ) (h : P=anchor P (ε•f)+segment ℝ 0 (ε•f)) :
    ∃ A : Set E,Convex ℝ A ∧ IsCompact A ∧ P=A+segment ℝ (-(ε/2)•f) ((ε/2)•f) := by
  let w : E := (ε/2)•f
  let A : Set E := (fun x=>w+x) '' anchor P (ε•f)
  refine ⟨A,?_,?_,?_⟩
  · exact (anchor_convex hP _).translate w
  · exact (anchor_compact hc _).image (continuous_const.add continuous_id)
  · rw [h]
    ext x
    constructor
    · rintro ⟨a,ha,b,hb,rfl⟩
      refine ⟨w+a,⟨a,ha,rfl⟩,b-w,?_,by abel_nf⟩
      rw [segment_eq_image] at hb ⊢
      obtain ⟨t,ht,rfl⟩ := hb
      refine ⟨t,ht,?_⟩
      simp only [smul_zero,zero_add]
      unfold w
      rw [smul_smul,smul_smul,smul_smul,←add_smul,←sub_smul]
      congr 1
      ring
    · rintro ⟨a,⟨y,hy,rfl⟩,b,hb,rfl⟩
      refine ⟨y,hy,w+b,?_,by change y+(w+b)=(w+y)+b; rw [←add_assoc,add_comm y w]⟩
      rw [segment_eq_image] at hb ⊢
      obtain ⟨t,ht,rfl⟩ := hb
      refine ⟨t,ht,?_⟩
      simp only [smul_zero,zero_add]
      unfold w
      module
end
end SegmentSummand

#print axioms SegmentSummand.anchor_compact
#print axioms SegmentSummand.symmetric_segment_summand
