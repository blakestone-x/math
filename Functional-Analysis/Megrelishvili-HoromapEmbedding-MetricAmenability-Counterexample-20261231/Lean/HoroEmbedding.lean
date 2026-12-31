import SignedSeparation
import Mathlib.Topology.UniformSpace.Cauchy
import Mathlib.Topology.Maps.Basic
import Mathlib.Topology.Algebra.MulAction
noncomputable section
namespace MegreCounterexample
open Topology Filter Set

instance : DiscreteUniformity M := ⟨Metric.uniformSpace_eq_bot.mpr ⟨1,by norm_num,fun _ _ h=>metric_separated h⟩⟩
instance : DiscreteTopology M := DiscreteTopology.of_forall_le_dist (by norm_num : (0:ℝ)<1) (fun _ _ h=>metric_separated h)
instance : Countable G := FreeGroup.toWord_injective.countable
instance : TopologicalSpace G := ⊥
instance : DiscreteTopology G := ⟨rfl⟩
instance : ContinuousSMul G M where continuous_smul:=continuous_of_discreteTopology

theorem metric_complete : CompleteSpace M := inferInstance
theorem metric_countable : Countable M := inferInstance
theorem bounded_metric : Bornology.IsBounded (Set.univ:Set M) := by
  rw [Metric.isBounded_iff]
  exact ⟨2,fun x _ y _ => (metric_bounds x y).2⟩
#print axioms metric_complete
#print axioms metric_countable
#print axioms bounded_metric

def horo (x:M) : M→ℝ := fun y=>dist x y-dist x none
lemma horo_none_some (g:G) : horo none (some g)=2 := by change (2:ℝ)-0=2; ring
lemma horo_some_self (g:G) : horo (some g) (some g)= -2 := by
  unfold horo
  rw [dist_self]
  change (0:ℝ)-2 = -2
  ring
lemma horo_some_le_zero (g h:G) : horo (some g) (some h)≤0 := by
  unfold horo
  change mdist (some g) (some h)-2≤0
  have hh:mdist (some g) (some h)≤2:=(mdist_bounds _ _).2
  linarith
lemma horo_some_other (g h:G) (hne:g≠h) : -1≤horo (some h) (some g) := by
  unfold horo
  change -1≤mdist (some h) (some g)-2
  have hh:=mdist_separated (some h) (some g) (by simpa using hne.symm)
  linarith
lemma horo_abs_bound (x y:M) : |horo x y|≤dist y none := by
  unfold horo
  rw [abs_le]
  have h1:=dist_triangle x y (none:M)
  have h2:=dist_triangle x (none:M) y
  rw [dist_comm (none:M) y] at h2
  constructor <;> linarith
#print axioms horo_abs_bound

lemma horo_isolation (x:M) : ∃ U:Set (M→ℝ), IsOpen U ∧ horo x∈U ∧ horo ⁻¹' U={x} := by
  cases x with
  | none =>
    let U : Set (M→ℝ) := {v | 1<v (some (1:G))}
    refine ⟨U,isOpen_lt continuous_const (continuous_apply _),?_,?_⟩
    · change 1<horo none (some 1); rw [horo_none_some]; norm_num
    · ext y; cases y with
      | none => change (1<horo none (some 1)) ↔ none∈({none}:Set M); rw [horo_none_some]; norm_num
      | some g =>
        change (1<horo (some g) (some 1)) ↔ some g∈({none}:Set M)
        have h:=horo_some_le_zero g 1
        simp only [Set.mem_singleton_iff,Option.some_ne_none,iff_false]
        linarith
  | some g =>
    let U : Set (M→ℝ) := {v | v (some g)< -(3/2:ℝ)}
    refine ⟨U,isOpen_lt (continuous_apply _) continuous_const,?_,?_⟩
    · change horo (some g) (some g)< -(3/2:ℝ); rw [horo_some_self]; norm_num
    · ext y; cases y with
      | none => change (horo none (some g)< -(3/2:ℝ)) ↔ none∈({some g}:Set M); rw [horo_none_some]; norm_num; simp
      | some h =>
        change (horo (some h) (some g)< -(3/2:ℝ)) ↔ some h∈({some g}:Set M)
        by_cases he:h=g
        · subst h; rw [horo_some_self]; norm_num
        · have hh:=horo_some_other g h (Ne.symm he)
          simp only [Set.mem_singleton_iff,Option.some.injEq,he,iff_false]
          linarith
#print axioms horo_isolation

lemma horo_injective : Function.Injective horo := by
  intro x y he
  obtain ⟨U,hU,hx,hpre⟩:=horo_isolation x
  have hy:y∈horo ⁻¹' U := by change horo y∈U; rw [←he]; exact hx
  rw [hpre,Set.mem_singleton_iff] at hy
  exact hy.symm

theorem horo_embedding : IsEmbedding horo := by
  apply IsEmbedding.mk' _ horo_injective
  intro x
  rw [nhds_discrete M]
  apply le_antisymm
  · apply Filter.le_pure_iff.mpr
    obtain ⟨U,hU,hx,hpre⟩:=horo_isolation x
    apply Filter.mem_comap.mpr
    exact ⟨U,hU.mem_nhds hx,by rw [hpre]⟩
  · rw [←Filter.map_le_iff_le_comap,Filter.map_pure]
    exact pure_le_nhds _
#print axioms horo_embedding
end MegreCounterexample
