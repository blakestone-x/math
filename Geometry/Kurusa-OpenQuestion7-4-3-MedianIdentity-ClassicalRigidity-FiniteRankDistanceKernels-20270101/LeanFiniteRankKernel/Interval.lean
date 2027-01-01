import Mathlib.Analysis.Convex.Join
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Arcosh
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp





namespace MedianKernel
open Set
theorem closed_interval_between {S:Set ℝ} (hS:IsClosed S) (hzero:0∈S) (hone:1∈S)
    (hbet:∀ x∈S,∀ y∈S,0≤x→y≤1→x<y→∃ z∈S,x<z∧z<y) :
    Icc (0:ℝ) 1⊆S := by
  intro t ht
  by_contra hn
  let A:=S∩Icc (0:ℝ) t
  let B:=S∩Icc t 1
  have hA:A.Nonempty:=⟨0,hzero,le_rfl,ht.1⟩
  have hB:B.Nonempty:=⟨1,hone,ht.2,le_rfl⟩
  have hAb:BddAbove A:=⟨t,fun _ h=>h.2.2⟩
  have hBb:BddBelow B:=⟨t,fun _ h=>h.2.1⟩
  let a:=sSup A
  let b:=sInf B
  have ha:a∈A:=(hS.inter isClosed_Icc).csSup_mem hA hAb
  have hb:b∈B:=(hS.inter isClosed_Icc).csInf_mem hB hBb
  have hat:a<t:=lt_of_le_of_ne ha.2.2 (fun H=>hn (H▸ha.1))
  have hbt:t<b:=lt_of_le_of_ne hb.2.1 (fun H=>hn (H.symm▸hb.1))
  obtain ⟨z,hz,haz,hzb⟩:=hbet a ha.1 b hb.1 ha.2.1 hb.2.2 (hat.trans hbt)
  by_cases hzt:z≤t
  · have hzA:z∈A:=⟨hz,ha.2.1.trans haz.le,hzt⟩
    exact (not_lt_of_ge (le_csSup hAb hzA)) haz
  · have hzB:z∈B:=⟨hz,(lt_of_not_ge hzt).le,hzb.le.trans hb.2.2⟩
    exact (not_lt_of_ge (csInf_le hBb hzB)) hzb
theorem lineMap_between {u v t:ℝ} (huv:u<v) (ht:0<t∧t<1) :
    u<(1-t)*u+t*v ∧ (1-t)*u+t*v<v := by constructor <;> nlinarith [mul_pos ht.1 (sub_pos.mpr huv),mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr huv)]
variable {E F:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
    [TopologicalSpace F]
theorem closed_segment_propagation {T:Set E} (hT:Convex ℝ T) (K:E→F) (hK:ContinuousOn K T)
    (W:Set F) (hW:IsClosed W)
    (hbet:∀ a∈T,∀ b∈T,a≠b→K a∈W→K b∈W→∃ m∈openSegment ℝ a b,K m∈W)
    {a b:E} (ha:a∈T) (hb:b∈T) (hKa:K a∈W) (hKb:K b∈W) :
    ∀ x∈segment ℝ a b,K x∈W := by
  by_cases hab:a=b
  · subst b; simpa
  let γ:=fun t:ℝ=>AffineMap.lineMap a b t
  have hγ:Continuous γ:=by
    change Continuous (fun t:ℝ=>AffineMap.lineMap a b t)
    simp_rw [AffineMap.lineMap_apply_module]
    fun_prop
  have hγT:MapsTo γ (Icc 0 1) T:=by
    intro t ht
    exact hT.segment_subset ha hb ((segment_eq_image_lineMap ℝ a b).symm ▸ mem_image_of_mem _ ht)
  have hc:ContinuousOn (K∘γ) (Icc 0 1):=hK.comp hγ.continuousOn hγT
  let S:=Icc (0:ℝ) 1∩(K∘γ)⁻¹' W
  have hS:IsClosed S:=hc.preimage_isClosed_of_isClosed isClosed_Icc hW
  have h0:0∈S:=⟨by norm_num,by simpa [γ] using hKa⟩
  have h1:1∈S:=⟨by norm_num,by simpa [γ] using hKb⟩
  have H:=closed_interval_between hS h0 h1 (by
    intro u hu v hv hu0 hv1 huv
    have hneq:γ u≠γ v:=fun H=>(ne_of_lt huv) (AffineMap.lineMap_injective ℝ hab H)
    obtain ⟨m,hm,hKm⟩:=hbet (γ u) (hγT hu.1) (γ v) (hγT hv.1) hneq hu.2 hv.2
    rw [openSegment_eq_image_lineMap] at hm
    obtain ⟨t,ht,rfl⟩:=hm
    let r:ℝ:=(1-t)*u+t*v
    have hr:=lineMap_between huv ht
    have hrEq:γ r=AffineMap.lineMap (γ u) (γ v) t:=by
      simp only [γ,r,AffineMap.lineMap_apply_module,smul_add,smul_smul]
      module
    exact ⟨r,⟨⟨hu0.trans hr.1.le,hr.2.le.trans hv1⟩,by change K (γ r)∈W; rwa [hrEq]⟩,hr.1,hr.2⟩)
  intro x hx
  rw [segment_eq_image_lineMap] at hx
  obtain ⟨t,ht,rfl⟩:=hx
  exact (H ht).2
end MedianKernel

#print axioms MedianKernel.closed_interval_between
#print axioms MedianKernel.lineMap_between
#print axioms MedianKernel.closed_segment_propagation
