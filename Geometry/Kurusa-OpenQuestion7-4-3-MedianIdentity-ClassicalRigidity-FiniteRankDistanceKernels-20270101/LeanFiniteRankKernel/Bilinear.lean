import Rank
namespace MedianKernel
open Classical Set
variable {X:Type*}
noncomputable def kernelSpan (K:X→X→ℝ) : Submodule ℝ (X→ℝ) :=
  Submodule.span ℝ (range K)
noncomputable def kernelVec (K:X→X→ℝ) (x:X) : kernelSpan K :=
  ⟨K x,Submodule.subset_span (mem_range_self x)⟩
noncomputable def evaluation (K:X→X→ℝ) (y:X) : kernelSpan K→ₗ[ℝ]ℝ where
  toFun f:=f.val y
  map_add' _ _:=rfl
  map_smul' _ _:=rfl
theorem kernelVec_span_top (K:X→X→ℝ) :
    Submodule.span ℝ (range (kernelVec K))=⊤ :=
  (Submodule.span_range_subtype_eq_top_iff (kernelSpan K) (fun x=>(kernelVec K x).prop)).mpr rfl
theorem exists_kernel_functional (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f:kernelSpan K) :
    ∃ L:kernelSpan K→ₗ[ℝ]ℝ,∀ y,L (kernelVec K y)=f.val y := by
  have H : ∀ (g:X→ℝ) (hg:g∈kernelSpan K),∃ L:kernelSpan K→ₗ[ℝ]ℝ,∀ y,L (kernelVec K y)=g y := by
    intro g hg
    induction hg using Submodule.span_induction with
    | mem g hg=>
      obtain ⟨x,rfl⟩:=hg
      exact ⟨evaluation K x,fun y=>hs y x⟩
    | zero=>exact ⟨0,fun _=>rfl⟩
    | add u v hu hv Hua Hva=>
      obtain ⟨L,hL⟩:=Hua
      obtain ⟨M,hM⟩:=Hva
      exact ⟨L+M,fun y=>by simp [hL y,hM y]⟩
    | smul c u hu Hu=>
      obtain ⟨L,hL⟩:=Hu
      exact ⟨c • L,fun y=>by simp [hL y]⟩
  exact H f.val f.prop
noncomputable def kernelFunctional (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f:kernelSpan K) :
    kernelSpan K→ₗ[ℝ]ℝ := Classical.choose (exists_kernel_functional K hs f)
theorem kernelFunctional_eval (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f:kernelSpan K) (y:X) :
    kernelFunctional K hs f (kernelVec K y)=f.val y :=
  Classical.choose_spec (exists_kernel_functional K hs f) y
theorem kernelFunctional_of_vec (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (x:X) :
    kernelFunctional K hs (kernelVec K x)=evaluation K x := by
  apply LinearMap.ext_on_range (kernelVec_span_top K)
  intro y
  rw [kernelFunctional_eval]
  exact hs x y
noncomputable def kernelBilin (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) :
    kernelSpan K→ₗ[ℝ]kernelSpan K→ₗ[ℝ]ℝ where
  toFun:=kernelFunctional K hs
  map_add' f g:=by
    apply LinearMap.ext_on_range (kernelVec_span_top K)
    intro y
    simp [kernelFunctional_eval]
  map_smul' a f:=by
    apply LinearMap.ext_on_range (kernelVec_span_top K)
    intro y
    simp [kernelFunctional_eval]
theorem kernelBilin_right_vec (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f:kernelSpan K) (y:X) :
    kernelBilin K hs f (kernelVec K y)=f.val y := kernelFunctional_eval K hs f y
theorem kernelBilin_left_vec (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (x:X) (f:kernelSpan K) :
    kernelBilin K hs (kernelVec K x) f=f.val x := by
  change kernelFunctional K hs (kernelVec K x) f=_
  rw [kernelFunctional_of_vec]
  rfl
theorem kernelBilin_on_generators (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (x y:X) :
    kernelBilin K hs (kernelVec K x) (kernelVec K y)=K x y :=
  kernelBilin_right_vec K hs (kernelVec K x) y
theorem kernelBilin_symmetric (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f g:kernelSpan K) :
    kernelBilin K hs f g=kernelBilin K hs g f := by
  have h : kernelBilin K hs=LinearMap.flip (kernelBilin K hs):=by
    apply LinearMap.ext_on_range (kernelVec_span_top K)
    intro x
    ext y
    exact (kernelBilin_left_vec K hs x y).trans (kernelBilin_right_vec K hs y x).symm
  exact congrArg (fun L:kernelSpan K→ₗ[ℝ]kernelSpan K→ₗ[ℝ]ℝ=>L f g) h
theorem kernelBilin_nondegenerate (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (f:kernelSpan K)
    (h:∀ g,kernelBilin K hs f g=0) : f=0 := by
  apply Subtype.ext
  funext y
  exact (kernelBilin_right_vec K hs f y).symm.trans (h (kernelVec K y))
theorem kernelBilin_unique (K:X→X→ℝ) (hs:∀ x y,K x y=K y x)
    (B:kernelSpan K→ₗ[ℝ]kernelSpan K→ₗ[ℝ]ℝ)
    (h:∀ x y,B (kernelVec K x) (kernelVec K y)=K x y) :
    B=kernelBilin K hs := by
  apply LinearMap.ext_on_range (kernelVec_span_top K)
  intro x
  apply LinearMap.ext_on_range (kernelVec_span_top K)
  intro y
  rw [h,kernelBilin_on_generators]
end MedianKernel

#print axioms MedianKernel.kernelSpan
#print axioms MedianKernel.kernelVec
#print axioms MedianKernel.evaluation
#print axioms MedianKernel.kernelVec_span_top
#print axioms MedianKernel.exists_kernel_functional
#print axioms MedianKernel.kernelFunctional
#print axioms MedianKernel.kernelFunctional_eval
#print axioms MedianKernel.kernelFunctional_of_vec
#print axioms MedianKernel.kernelBilin
#print axioms MedianKernel.kernelBilin_right_vec
#print axioms MedianKernel.kernelBilin_left_vec
#print axioms MedianKernel.kernelBilin_on_generators
#print axioms MedianKernel.kernelBilin_symmetric
#print axioms MedianKernel.kernelBilin_nondegenerate
#print axioms MedianKernel.kernelBilin_unique
