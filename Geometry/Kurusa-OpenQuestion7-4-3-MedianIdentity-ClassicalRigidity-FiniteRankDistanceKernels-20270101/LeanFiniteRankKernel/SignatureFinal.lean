import ActualDistance
namespace MedianKernel
open Classical Set Filter
variable {V:Type*} [AddCommGroup V] [Module ℝ V]
noncomputable def orthPart (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (f v:V) : V:=v-(B f v) • f
theorem orthPart_orthogonal (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (f v:V) (hff:B f f=1) :
    B f (orthPart B f v)=0 := by
  simp [orthPart,hff]
theorem orthPart_decomposition (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (f v:V) :
    v=(B f v) • f+orthPart B f v := by unfold orthPart; abel
theorem orthPart_pairing (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (hs:∀ u v,B u v=B v u)
    (f v:V) (hff:B f f=1) :
    B v v=(B f v)^2+B (orthPart B f v) (orthPart B f v) := by
  let u:=orthPart B f v
  have hu:B f u=0:=orthPart_orthogonal B f v hff
  have hu':B u f=0:=(hs u f).trans hu
  have H:v=(B f v) • f+u:=orthPart_decomposition B f v
  conv_lhs => rw [H]
  simp [hff,hu,hu']
  ring
theorem orthPart_positive (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (hs:∀ u v,B u v=B v u)
    (f:V) (hff:B f f=1)
    (hpos:∀ u≠0,B f u=0→0<B u u) {v:V} (hv:v≠0) : 0<B v v := by
  rw [orthPart_pairing B hs f v hff]
  by_cases H:orthPart B f v=0
  · rw [H,map_zero,add_zero]
    have hn:B f v≠0:=by
      intro Hzero
      apply hv
      rw [orthPart_decomposition B f v,Hzero,H,zero_smul,add_zero]
    exact sq_pos_of_ne_zero hn
  · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (hpos _ H (orthPart_orthogonal B f v hff))
theorem unit_orthogonal_rank [FiniteDimensional ℝ V] (B:V→ₗ[ℝ]V→ₗ[ℝ]ℝ) (f:V) (hff:B f f=1) :
    Module.finrank ℝ (LinearMap.ker (B f))+1=Module.finrank ℝ V := by
  have H:Function.Surjective (B f):=fun r=>⟨r • f,by simp [hff]⟩
  have hr:=LinearMap.finrank_range_add_finrank_ker (B f)
  rw [LinearMap.range_eq_top.mpr H,finrank_top,Module.finrank_self] at hr
  omega
variable {X:Type*}
theorem ellipticKernel_positive_all (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→0<D x y) (hsmall:∀ x y,D x y<Real.pi/2) (S:Set X) (hopen:IsOpen (positiveCone (ellipticDistanceKernel D) S))
    {x:X} (hx:x∈S) {v:kernelSpan (ellipticDistanceKernel D)} (hv:v≠0) :
    0<kernelBilin (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs) v v := by
  apply orthPart_positive _ (kernelBilin_symmetric _ _) (kernelVec (ellipticDistanceKernel D) x) _ _ hv
  · rw [kernelBilin_on_generators,ellipticDistanceKernel,hd,Real.cos_zero]
  · intro u hu H
    exact ellipticKernel_positive_orthogonal D hs hd hsep hsmall S hopen hx hu H
theorem hyperKernel_signature_of_rank_three (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→D x y≠0) (S:Set X) (hopen:IsOpen (positiveCone (hyperDistanceKernel D) S)) {x:X} (hx:x∈S)
    [FiniteDimensional ℝ (kernelSpan (hyperDistanceKernel D))]
    (hrank:Module.finrank ℝ (kernelSpan (hyperDistanceKernel D))=3) :
    let B:=kernelBilin (hyperDistanceKernel D) (hyperKernel_symmetric D hs)
    let f:=kernelVec (hyperDistanceKernel D) x
    B f f=1∧Module.finrank ℝ (LinearMap.ker (B f))=2∧
      (∀ v≠0,B f v=0→B v v<0)∧
      (∀ v,B f (orthPart B f v)=0∧v=(B f v) • f+orthPart B f v∧
        B v v=(B f v)^2+B (orthPart B f v) (orthPart B f v)) := by
  dsimp
  let B:=kernelBilin (hyperDistanceKernel D) (hyperKernel_symmetric D hs)
  let f:=kernelVec (hyperDistanceKernel D) x
  have hff:B f f=1:=by simp [B,f,kernelBilin_on_generators,hyperDistanceKernel,hd]
  have hr:=unit_orthogonal_rank B f hff
  rw [hrank] at hr
  change B f f=1∧Module.finrank ℝ (LinearMap.ker (B f))=2∧(∀ v≠0,B f v=0→B v v<0)∧_
  refine ⟨hff,by omega,?_,?_⟩
  · intro v hv horth
    exact hyperKernel_negative_orthogonal D hs hd hsep S hopen hx hv horth
  · intro v
    exact ⟨orthPart_orthogonal B f v hff,orthPart_decomposition B f v,orthPart_pairing B (kernelBilin_symmetric _ _) f v hff⟩
end MedianKernel

#print axioms MedianKernel.orthPart
#print axioms MedianKernel.orthPart_orthogonal
#print axioms MedianKernel.orthPart_decomposition
#print axioms MedianKernel.orthPart_pairing
#print axioms MedianKernel.orthPart_positive
#print axioms MedianKernel.unit_orthogonal_rank
#print axioms MedianKernel.ellipticKernel_positive_all
#print axioms MedianKernel.hyperKernel_signature_of_rank_three
