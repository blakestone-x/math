import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic
namespace GraphicRank
open Classical
variable {V K:Type*} [Field K]
noncomputable def diff (u v:V) : V→₀ K := Finsupp.single u 1-Finsupp.single v 1
noncomputable def edgeSpan (G:SimpleGraph V) : Submodule K (V→₀ K) :=
  Submodule.span K {x | ∃ u v,G.Adj u v∧x=diff u v}
theorem adj_diff_mem (G:SimpleGraph V) {u v:V} (h:G.Adj u v) :
    diff (K:=K) u v∈edgeSpan G := Submodule.subset_span ⟨u,v,h,rfl⟩
theorem walk_diff_mem (G:SimpleGraph V) {u v:V} (w:G.Walk u v) :
    diff (K:=K) u v∈edgeSpan G := by
  induction w with
  | nil=>simp [diff]
  | @cons u w v h p ih=>
    have he:=adj_diff_mem (K:=K) G h
    have heq:diff (K:=K) u v=diff u w+diff w v:=by unfold diff; abel
    rw [heq]
    exact Submodule.add_mem _ he ih
noncomputable def collapse (G:SimpleGraph V) : (V→₀ K)→ₗ[K](G.ConnectedComponent→₀ K) :=
  Finsupp.lmapDomain K K G.connectedComponentMk
theorem collapse_single (G:SimpleGraph V) (u:V) (a:K) :
    collapse G (Finsupp.single u a)=Finsupp.single (G.connectedComponentMk u) a := by
  simp [collapse,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single]
theorem edgeSpan_le_ker (G:SimpleGraph V) : edgeSpan (K:=K) G≤LinearMap.ker (collapse G) := by
  apply Submodule.span_le.mpr
  rintro x ⟨u,v,h,rfl⟩
  rw [SetLike.mem_coe,LinearMap.mem_ker,diff,map_sub,collapse_single,collapse_single,
    SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj h,sub_self]
theorem component_surjective (G:SimpleGraph V) : Function.Surjective G.connectedComponentMk := by
  intro B
  induction B using SimpleGraph.ConnectedComponent.ind with
  | _ v=>exact ⟨v,rfl⟩
noncomputable def root (G:SimpleGraph V) (B:G.ConnectedComponent) : V :=
  Classical.choose (component_surjective G B)
theorem root_mem (G:SimpleGraph V) (B:G.ConnectedComponent) :
    G.connectedComponentMk (root G B)=B := Classical.choose_spec (component_surjective G B)
noncomputable def lift (G:SimpleGraph V) : (G.ConnectedComponent→₀ K)→ₗ[K](V→₀ K) :=
  Finsupp.lmapDomain K K (root G)
theorem lift_single (G:SimpleGraph V) (B:G.ConnectedComponent) (a:K) :
    lift G (Finsupp.single B a)=Finsupp.single (root G B) a := by
  simp [lift,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single]
theorem collapse_lift (G:SimpleGraph V) (x:G.ConnectedComponent→₀ K) :
    collapse G (lift G x)=x := by
  induction x using Finsupp.induction_linear with
  | zero=>simp
  | add x y hx hy=>simp [hx,hy]
  | single B a=>rw [lift_single,collapse_single,root_mem]
theorem collapse_surjective (G:SimpleGraph V) : Function.Surjective (collapse (K:=K) G) :=
  fun x=>⟨lift G x,collapse_lift G x⟩
theorem lift_diff_mem (G:SimpleGraph V) (x:V→₀ K) :
    x-lift G (collapse G x)∈edgeSpan G := by
  induction x using Finsupp.induction_linear with
  | zero=>simp
  | add x y hx hy=>
    rw [map_add,map_add,show x+y-(lift G (collapse G x)+lift G (collapse G y))=
       (x-lift G (collapse G x))+(y-lift G (collapse G y)) by abel]
    exact Submodule.add_mem _ hx hy
  | single u a=>
    rw [collapse_single,lift_single]
    have H:G.connectedComponentMk u=G.connectedComponentMk (root G (G.connectedComponentMk u)) := (root_mem G _).symm
    obtain ⟨w⟩:=SimpleGraph.ConnectedComponent.exact H
    have hm:=walk_diff_mem (K:=K) G w
    have hs:=Submodule.smul_mem (edgeSpan G) a hm
    simpa [diff,smul_sub,Finsupp.smul_single] using hs
theorem edgeSpan_eq_ker (G:SimpleGraph V) :
    edgeSpan (K:=K) G=LinearMap.ker (collapse G) := by
  apply le_antisymm (edgeSpan_le_ker G)
  intro x hx
  have H:=lift_diff_mem G x
  rw [LinearMap.mem_ker] at hx
  simpa [hx] using H
theorem graphic_rank_add_components [Fintype V] (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    Module.finrank K (edgeSpan (K:=K) G)+Fintype.card G.ConnectedComponent=Fintype.card V := by
  rw [edgeSpan_eq_ker]
  have H:=LinearMap.finrank_range_add_finrank_ker (collapse (K:=K) G)
  rw [LinearMap.range_eq_top.mpr (collapse_surjective G),finrank_top,Module.finrank_finsupp_self,Module.finrank_finsupp_self] at H
  omega
theorem graphic_rank_formula [Fintype V] (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    Module.finrank K (edgeSpan (K:=K) G)=Fintype.card V-Fintype.card G.ConnectedComponent := by
  have H:=graphic_rank_add_components (K:=K) G
  omega
end GraphicRank

#print axioms GraphicRank.diff
#print axioms GraphicRank.edgeSpan
#print axioms GraphicRank.adj_diff_mem
#print axioms GraphicRank.walk_diff_mem
#print axioms GraphicRank.collapse
#print axioms GraphicRank.collapse_single
#print axioms GraphicRank.edgeSpan_le_ker
#print axioms GraphicRank.component_surjective
#print axioms GraphicRank.root
#print axioms GraphicRank.root_mem
#print axioms GraphicRank.lift
#print axioms GraphicRank.lift_single
#print axioms GraphicRank.collapse_lift
#print axioms GraphicRank.collapse_surjective
#print axioms GraphicRank.lift_diff_mem
#print axioms GraphicRank.edgeSpan_eq_ker
#print axioms GraphicRank.graphic_rank_add_components
#print axioms GraphicRank.graphic_rank_formula
