import SignatureFinal
namespace MedianKernel
open Classical Set Real
variable {E:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
theorem hyperbolic_median_triangle_rank (D:E→E→ℝ) (a b c:E)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→∃ m∈openSegment ℝ x y,
      ∀ z∈triangle a b c,2*Real.sinh (D m z/2)^2-Real.sinh (D x z/2)^2-Real.sinh (D y z/2)^2=
        -2*Real.cosh (D m z)*Real.sinh (D x y/4)^2) :
    Module.finrank ℝ (kernelSpan (hyperDistanceKernel (fun x y:triangle a b c=>D x y)))≤3 := by
  apply curvedTriangle_rank D Real.cosh a b c Real.continuous_cosh hD
  · intro x _ y _
    exact (Real.cosh_pos (D x y/2)).ne'
  · intro x hx y hy hne
    obtain ⟨m,hm,H⟩:=hmid x hx y hy hne
    refine ⟨m,hm,?_⟩
    intro z hz
    have HH:=H z hz
    have HH':D x y/2/2=D x y/4:=by ring
    exact (hyperbolic_median_rewrite (D x y/2) (D m z) (D x z) (D y z)).mp (by rwa [HH'])
theorem elliptic_median_triangle_rank (D:E→E→ℝ) (a b c:E)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hn:∀ x∈triangle a b c,∀ y∈triangle a b c,0≤D x y)
    (hsmall:∀ x∈triangle a b c,∀ y∈triangle a b c,D x y<Real.pi/2)
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→∃ m∈openSegment ℝ x y,
      ∀ z∈triangle a b c,2*Real.sin (D m z/2)^2-Real.sin (D x z/2)^2-Real.sin (D y z/2)^2=
        -2*Real.cos (D m z)*Real.sin (D x y/4)^2) :
    Module.finrank ℝ (kernelSpan (ellipticDistanceKernel (fun x y:triangle a b c=>D x y)))≤3 := by
  apply curvedTriangle_rank D Real.cos a b c Real.continuous_cos hD
  · intro x hx y hy
    exact (Real.cos_pos_of_mem_Ioo ⟨by linarith [hn x hx y hy,Real.pi_pos],by linarith [hsmall x hx y hy,Real.pi_pos]⟩).ne'
  · intro x hx y hy hne
    obtain ⟨m,hm,H⟩:=hmid x hx y hy hne
    refine ⟨m,hm,?_⟩
    intro z hz
    have HH:=H z hz
    have HH':D x y/2/2=D x y/4:=by ring
    exact (elliptic_median_rewrite (D x y/2) (D m z) (D x z) (D y z)).mp (by rwa [HH'])
theorem flat_median_triangle_rank (D:E→E→ℝ) (a b c O:E) (hO:O∈triangle a b c)
    (hdiag:D O O=0) (hs:∀ y∈triangle a b c,D O y=D y O)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→∃ m∈openSegment ℝ x y,
      ∀ z∈triangle a b c,2*(D m z/2)^2-(D x z/2)^2-(D y z/2)^2=-2*(D x y/4)^2) :
    Module.finrank ℝ (Submodule.span ℝ (centeredKernel D O (triangle a b c) '' triangle a b c))≤2 := by
  apply centeredTriangle_rank D a b c O hO hdiag hs hD
  intro x hx y hy hne
  obtain ⟨m,hm,H⟩:=hmid x hx y hy hne
  refine ⟨m,hm,?_⟩
  intro z hz
  have HH:=H z hz
  have HH':D x y/2/2=D x y/4:=by ring
  have Hrew:=(flat_median_rewrite (D x y/2) (D m z) (D x z) (D y z)).mp (by rwa [HH'])
  nlinarith only [Hrew]
end MedianKernel

#print axioms MedianKernel.hyperbolic_median_triangle_rank
#print axioms MedianKernel.elliptic_median_triangle_rank
#print axioms MedianKernel.flat_median_triangle_rank
