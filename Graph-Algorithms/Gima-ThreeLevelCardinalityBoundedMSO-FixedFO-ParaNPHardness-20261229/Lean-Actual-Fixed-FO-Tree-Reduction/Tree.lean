import Reduction
import Mathlib.Combinatorics.SimpleGraph.Acyclic
namespace Gima
variable {q c:ℕ} (idx:Occ c→Fin q) (sign:Occ c→Bool)
abbrev Wt:=Vert idx sign
def root : Wt idx sign:=V.core .root

def coreWalk (x:Core c) : (graph idx sign).Walk (V.core x) (root idx sign) :=
  match x with
  | .root => .nil
  | .clause _k => .cons (Or.inl rfl) .nil
  | .occ _a => .cons (Or.inl rfl) (.cons (Or.inl rfl) .nil)
  | .bundle _a _b => .cons (Or.inl rfl) (.cons (Or.inl rfl) (.cons (Or.inl rfl) .nil))

def toRoot (v:Wt idx sign) : (graph idx sign).Walk v (root idx sign) :=
  match v with
  | .core x => coreWalk idx sign x
  | .middle x _i => .cons (Or.inl rfl) (coreWalk idx sign x)
  | .leaf x _i => .cons (Or.inl rfl) (.cons (Or.inl rfl) (coreWalk idx sign x))
  | .data a b _i => .cons (Or.inl rfl) (coreWalk idx sign (.bundle a b))

theorem rootWalk_length (v:Wt idx sign) : (toRoot idx sign v).length=depth idx sign v := by
  cases v with
  | core x => cases x <;> rfl
  | middle x i => cases x <;> rfl
  | leaf x i => cases x <;> rfl
  | data a b i => rfl

theorem graph_connected : (graph idx sign).Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  exact ⟨root idx sign,fun v=>(toRoot idx sign v).reachable.symm⟩

def up (v:Wt idx sign) : Wt idx sign := (parent idx sign v).getD (root idx sign)

theorem parent_some_of_ne (v:Wt idx sign) (h:v≠root idx sign) :
    parent idx sign v=some (up idx sign v) := by
  cases v with
  | core x => cases x <;> simp [root,parent,up] at h ⊢
  | middle x i => rfl
  | leaf x i => rfl
  | data a b i => rfl

theorem parent_ne_root_source (v w:Wt idx sign) (h:parent idx sign v=some w) : v≠root idx sign := by
  intro he
  subst v
  simp [root,parent] at h

def parentEdge (v:{v:Wt idx sign // v≠root idx sign}) : (graph idx sign).edgeSet :=
  ⟨s(v.val,up idx sign v.val),by exact Or.inl (parent_some_of_ne idx sign v.val v.property)⟩

theorem parentEdge_injective : Function.Injective (parentEdge idx sign) := by
  intro v w he
  have h:=Sym2.eq_iff.mp (congrArg Subtype.val he)
  rcases h with ⟨h,_⟩|⟨h1,h2⟩
  · exact Subtype.ext h
  · have hv:=parent_depth idx sign v.val (up idx sign v.val) (parent_some_of_ne idx sign v.val v.property)
    have hw:=parent_depth idx sign w.val (up idx sign w.val) (parent_some_of_ne idx sign w.val w.property)
    rw [h2] at hv
    rw [←h1] at hw
    omega

theorem parentEdge_surjective : Function.Surjective (parentEdge idx sign) := by
  intro e
  obtain ⟨s,hs⟩:=e
  induction s using Sym2.inductionOn with
  | _ v w =>
    have ha:adj idx sign v w:=hs
    rcases ha with h|h
    · refine ⟨⟨v,parent_ne_root_source idx sign v w h⟩,Subtype.ext ?_⟩
      simp [parentEdge,up,h]
    · refine ⟨⟨w,parent_ne_root_source idx sign w v h⟩,Subtype.ext ?_⟩
      simp [parentEdge,up,h]

theorem actual_tree : (graph idx sign).IsTree := by
  classical
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨graph_connected idx sign,?_⟩
  let e := Equiv.ofBijective (parentEdge idx sign) ⟨parentEdge_injective idx sign,parentEdge_surjective idx sign⟩
  have he : Nat.card {v:Wt idx sign // v≠root idx sign}=Nat.card (graph idx sign).edgeSet := Nat.card_congr e
  rw [←he]
  rw [Nat.card_eq_fintype_card (α:={v:Wt idx sign // v≠root idx sign}),Nat.card_eq_fintype_card (α:=Wt idx sign)]
  rw [Fintype.card_subtype_compl (fun v:Wt idx sign=>v=root idx sign)]
  have hroot : Fintype.card {v:Wt idx sign // v=root idx sign}=1 := by
    let e : {v:Wt idx sign // v=root idx sign} ≃ Unit :=
      ⟨fun _=>(),fun _=>⟨root idx sign,rfl⟩,fun v=>Subtype.ext v.property.symm,fun u=>by cases u; rfl⟩
    rw [Fintype.card_congr e]; rfl
  rw [hroot]
  have hp:Fintype.card (Wt idx sign)>0 := Fintype.card_pos_iff.mpr ⟨root idx sign⟩
  omega

theorem actual_tree_sat_reduction :
    (graph idx sign).IsTree ∧
    (∀ v,∃ w:(graph idx sign).Walk v (root idx sign),w.length≤5) ∧
    ((∃ assign,SAT idx sign assign) ↔
      BudgetQuery (Good idx sign) (Conflict idx sign) (Fintype.card (Occ c)) (q+1) q) := by
  exact ⟨actual_tree idx sign,fun v=>⟨toRoot idx sign v,(rootWalk_length idx sign v).trans_le (depth_bound idx sign v)⟩,
    actual_fixed_budget_sat idx sign⟩

end Gima

#print axioms Gima.Wt
#print axioms Gima.root
#print axioms Gima.coreWalk
#print axioms Gima.toRoot
#print axioms Gima.rootWalk_length
#print axioms Gima.graph_connected
#print axioms Gima.up
#print axioms Gima.parent_some_of_ne
#print axioms Gima.parent_ne_root_source
#print axioms Gima.parentEdge
#print axioms Gima.parentEdge_injective
#print axioms Gima.parentEdge_surjective
#print axioms Gima.actual_tree
#print axioms Gima.actual_tree_sat_reduction
