import FixedLocus
noncomputable section
namespace MegreCounterexample
open Topology Set

theorem horo_equivariant (g:G) (x:M) : g•horo x=horo (g•x) := by
  funext y
  change dist x (g⁻¹•y)-dist x none=dist (g•x) y-dist (g•x) none
  have h1:dist (g•x) y=dist x (g⁻¹•y) := by
    simpa only [smul_inv_smul] using (metric_action g).dist_eq x (g⁻¹•y)
  have h2:dist (g•x) none=dist x none := by
    simpa only [smul_none] using (metric_action g).dist_eq x (none:M)
  rw [h1,h2]
#print axioms horo_equivariant

theorem func_action_continuous (g:G) : Continuous (fun v:M→ℝ=>g•v) := by
  apply continuous_pi
  intro y
  exact continuous_apply (g⁻¹•y)
instance : ContinuousSMul G (M→ℝ) where
  continuous_smul:=continuous_prod_of_discrete_left.mpr func_action_continuous
#print axioms func_action_continuous

lemma func_combo (g:G) (a b:ℝ) (u v:M→ℝ) :
    g•(a•u+b•v)=a•(g•u)+b•(g•v) := by rfl
lemma maps_convex_hull (g:G) :
    MapsTo (fun v:M→ℝ=>g•v) (convexHull ℝ (range horo)) (convexHull ℝ (range horo)) := by
  let T:=convexHull ℝ (range horo)
  have hc:Convex ℝ ((fun v:M→ℝ=>g•v) ⁻¹' T) := by
    intro u hu v hv a b ha hb hab
    change g•(a•u+b•v)∈T
    rw [func_combo]
    exact convex_convexHull ℝ (range horo) hu hv ha hb hab
  have hr:range horo⊆(fun v:M→ℝ=>g•v) ⁻¹' T := by
    rintro _ ⟨x,rfl⟩
    change g•horo x∈T
    rw [horo_equivariant]
    exact subset_convexHull ℝ _ ⟨g•x,rfl⟩
  exact convexHull_min hr hc

theorem C_invariant (g:G) : MapsTo (fun v:M→ℝ=>g•v) C C :=
  (maps_convex_hull g).closure (func_action_continuous g)
#print axioms C_invariant

-- Exact source-facing counterexample, with all topological and metric objects already constructed.
theorem q1566_counterexample :
    Countable M ∧ CompleteSpace M ∧ DiscreteTopology M ∧ Bornology.IsBounded (Set.univ:Set M) ∧
    (∃ x:M,x≠none) ∧ (∀ x y:M,x≠y→1≤dist x y) ∧
    (∀ g:G,Isometry (fun x:M=>g•x)) ∧ (∀ g:G,g•(none:M)=none) ∧
    ContinuousSMul G M ∧ IsEmbedding horo ∧
    (∀ g:G,∀ x:M,g•horo x=horo (g•x)) ∧
    ContinuousSMul G (M→ℝ) ∧ (∀ g:G,MapsTo (fun v:M→ℝ=>g•v) C C) ∧
    {v:M→ℝ | v∈C ∧ Fixed v}={horo none} ∧
    ¬∃ v:M→ℝ,v∈C\range horo ∧ Fixed v := by
  exact ⟨metric_countable,metric_complete,inferInstance,bounded_metric,⟨some (1:G),by simp⟩,
    fun _ _ h=>metric_separated h,metric_action,smul_none,inferInstance,horo_embedding,
    horo_equivariant,inferInstance,C_invariant,fixed_locus_exact,no_boundary_fixed⟩
#print axioms q1566_counterexample
end MegreCounterexample
