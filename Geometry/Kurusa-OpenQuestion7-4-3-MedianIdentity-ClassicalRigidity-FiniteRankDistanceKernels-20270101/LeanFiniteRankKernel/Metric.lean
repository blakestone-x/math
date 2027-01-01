import Bilinear


namespace MedianKernel
open Classical Set Real
theorem hyperbolic_median_rewrite (r p u v:ℝ) :
    (2*Real.sinh (p/2)^2-Real.sinh (u/2)^2-Real.sinh (v/2)^2 =
      -2*Real.cosh p*Real.sinh (r/2)^2) ↔ Real.cosh u+Real.cosh v=2*Real.cosh r*Real.cosh p := by
  have h (t:ℝ):Real.cosh t=1+2*Real.sinh (t/2)^2:=by
    calc
      Real.cosh t=Real.cosh (2*(t/2)):=by congr 1; ring
      _=1+2*Real.sinh (t/2)^2:=by rw [Real.cosh_two_mul]; nlinarith [Real.cosh_sq_sub_sinh_sq (t/2)]
  rw [h p,h u,h v,h r]
  constructor <;> intro H <;> nlinarith
theorem elliptic_median_rewrite (r p u v:ℝ) :
    (2*Real.sin (p/2)^2-Real.sin (u/2)^2-Real.sin (v/2)^2 =
      -2*Real.cos p*Real.sin (r/2)^2) ↔ Real.cos u+Real.cos v=2*Real.cos r*Real.cos p := by
  have h (t:ℝ):Real.cos t=1-2*Real.sin (t/2)^2:=by
    calc
      Real.cos t=Real.cos (2*(t/2)):=by congr 1; ring
      _=1-2*Real.sin (t/2)^2:=by rw [Real.cos_two_mul]; nlinarith [Real.sin_sq_add_cos_sq (t/2)]
  rw [h p,h u,h v,h r]
  constructor <;> intro H <;> nlinarith
theorem flat_median_rewrite (r p u v:ℝ) :
    2*(p/2)^2-(u/2)^2-(v/2)^2 = -2*(r/2)^2 ↔ p^2=(u^2+v^2)/2-r^2 := by
  constructor <;> intro H <;> nlinarith
variable {E:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
def curvedKernel (D:E→E→ℝ) (η:ℝ→ℝ) (T:Set E) (x:E) (y:T) : ℝ := η (D x y)
omit [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem curvedKernel_continuousOn (D:E→E→ℝ) (η:ℝ→ℝ) (T:Set E)
    (hη:Continuous η) (hD:∀ y∈T,ContinuousOn (fun x=>D x y) T) :
    ContinuousOn (curvedKernel D η T) T := by
  apply continuousOn_pi.mpr
  intro y
  exact hη.comp_continuousOn (hD y.val y.prop)
theorem curvedTriangle_rank (D:E→E→ℝ) (η:ℝ→ℝ) (a b c:E) (hη:Continuous η)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hpos:∀ x∈triangle a b c,∀ y∈triangle a b c,η (D x y/2)≠0)
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∀ z∈triangle a b c,η (D x z)+η (D y z)=2*η (D x y/2)*η (D m z)) :
    Module.finrank ℝ (kernelSpan (fun x y:triangle a b c=>η (D x y)))≤3 := by
  let T:=triangle a b c
  let K:=curvedKernel D η T
  have hK:=curvedKernel_continuousOn D η T hη hD
  have hmiddle:∀ x∈T,∀ y∈T,x≠y→∃ m∈openSegment ℝ x y,∃ r:ℝ,K m=r • (K x+K y):=by
    intro x hx y hy hne
    obtain ⟨m,hm,hM⟩:=hmid x hx y hy hne
    refine ⟨m,hm,(2*η (D x y/2))⁻¹,?_⟩
    funext z
    have H:=hM z.val z.prop
    change η (D m z) = (2*η (D x y/2))⁻¹*(η (D x z)+η (D y z))
    rw [H,←mul_assoc,inv_mul_cancel₀ (mul_ne_zero (by norm_num) (hpos x hx y hy)),one_mul]
  have H:=triangle_rank_three K a b c hK hmiddle
  have hset:range (fun x y:T=>η (D x y))=K '' T := by
    ext f
    constructor
    · rintro ⟨x,rfl⟩; exact ⟨x.val,x.prop,rfl⟩
    · rintro ⟨x,hx,rfl⟩; exact ⟨⟨x,hx⟩,rfl⟩
  change Module.finrank ℝ (Submodule.span ℝ (range (fun x y:T=>η (D x y))))≤3
  rwa [hset]
noncomputable def centeredKernel (D:E→E→ℝ) (O:E) (T:Set E) (x:E) (y:T) : ℝ :=
  (D x O ^2+D y O ^2-D x y ^2)/2
omit [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem centeredKernel_continuousOn (D:E→E→ℝ) (O:E) (T:Set E) (hO:O∈T)
    (hD:∀ y∈T,ContinuousOn (fun x=>D x y) T) :
    ContinuousOn (centeredKernel D O T) T := by
  apply continuousOn_pi.mpr
  intro y
  exact (((hD O hO).pow 2).add continuousOn_const |>.sub ((hD y.val y.prop).pow 2)).div_const 2
omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem centeredKernel_zero (D:E→E→ℝ) (O:E) (T:Set E) (_hO:O∈T)
    (hdiag:D O O=0) (hs:∀ y∈T,D O y=D y O) :
    centeredKernel D O T O=0 := by
  funext y
  simp [centeredKernel,hdiag,hs y.val y.prop]
omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem centeredKernel_midpoint (D:E→E→ℝ) (O:E) (T:Set E) (hO:O∈T) {x y m:E}
    (hM:∀ z∈T,D m z^2=(D x z^2+D y z^2)/2-D x y^2/4) :
    centeredKernel D O T m=(1/2:ℝ) • (centeredKernel D O T x+centeredKernel D O T y) := by
  funext z
  change (D m O^2+D z O^2-D m z^2)/2=(1/2)*((D x O^2+D z O^2-D x z^2)/2+(D y O^2+D z O^2-D y z^2)/2)
  rw [hM O hO,hM z.val z.prop]
  ring
theorem centeredTriangle_rank (D:E→E→ℝ) (a b c O:E) (hO:O∈triangle a b c)
    (hdiag:D O O=0) (hs:∀ y∈triangle a b c,D O y=D y O)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∀ z∈triangle a b c,D m z^2=(D x z^2+D y z^2)/2-D x y^2/4) :
    Module.finrank ℝ (Submodule.span ℝ (centeredKernel D O (triangle a b c) '' triangle a b c))≤2 := by
  apply triangle_rank_two_flat _ a b c O hO (centeredKernel_zero D O _ hO hdiag hs)
    (centeredKernel_continuousOn D O _ hO hD)
  intro x hx y hy hxy
  obtain ⟨m,hm,hM⟩:=hmid x hx y hy hxy
  exact ⟨m,hm,centeredKernel_midpoint D O _ hO hM⟩
end MedianKernel

#print axioms MedianKernel.hyperbolic_median_rewrite
#print axioms MedianKernel.elliptic_median_rewrite
#print axioms MedianKernel.flat_median_rewrite
#print axioms MedianKernel.curvedKernel
#print axioms MedianKernel.curvedKernel_continuousOn
#print axioms MedianKernel.curvedTriangle_rank
#print axioms MedianKernel.centeredKernel
#print axioms MedianKernel.centeredKernel_continuousOn
#print axioms MedianKernel.centeredKernel_zero
#print axioms MedianKernel.centeredKernel_midpoint
#print axioms MedianKernel.centeredTriangle_rank
