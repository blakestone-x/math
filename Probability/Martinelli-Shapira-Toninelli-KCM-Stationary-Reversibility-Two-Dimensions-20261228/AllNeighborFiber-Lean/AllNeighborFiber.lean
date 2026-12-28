import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Logic.Relation
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.Tauto
import Mathlib.Data.Int.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

set_option linter.unusedSectionVars false
open Set
namespace AllNeighborFiber
variable {V : Type*} (G : SimpleGraph V)

/-- Occupied endpoints of occupied edges: one simultaneous all-neighbor
bootstrap update. Vertices with no occupied neighbor are removed. -/
def core (S : Set V) : Set V := {x | x ∈ S ∧ ∃ y ∈ S, G.Adj x y}

def Independent (S : Set V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ¬ G.Adj x y

def residual (B : Set V) : Set V :=
  {x | x ∉ B ∧ ∀ y ∈ B, ¬ G.Adj x y}

def Stable (B : Set V) : Prop := core G B = B

theorem core_subset (S : Set V) : core G S ⊆ S := fun _ h => h.1

theorem core_idempotent (S : Set V) : core G (core G S) = core G S := by
  apply Subset.antisymm (core_subset G _)
  intro x hx
  obtain ⟨hxS,y,hyS,hxy⟩ := hx
  exact ⟨⟨hxS,y,hyS,hxy⟩,y,⟨hyS,x,hxS,hxy.symm⟩,hxy⟩

theorem core_iterate (S : Set V) (n : ℕ) :
    (core G)^[n+1] S = core G S := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,core_idempotent]

theorem empty_fiber (S : Set V) :
    core G S = ∅ ↔ Independent G S := by
  constructor
  · intro h x hx y hy hxy
    have hh : x ∈ core G S := ⟨hx,y,hy,hxy⟩
    rw [h] at hh
    exact hh
  · intro h
    apply eq_empty_iff_forall_notMem.2
    rintro x ⟨hx,y,hy,hxy⟩
    exact h x hx y hy hxy

theorem stable_core (S : Set V) : Stable G (core G S) := core_idempotent G S

theorem fiber_active_independent (S B : Set V) (h : core G S = B) :
    Independent G (S \ B) := by
  intro x hx y hy hxy
  exact hx.2 (h ▸ (show x ∈ core G S from ⟨hx.1,y,hy.1,hxy⟩))

theorem fiber_active_residual (S B : Set V) (h : core G S = B) :
    S \ B ⊆ residual G B := by
  intro x hx
  refine ⟨hx.2, ?_⟩
  intro y hyB hxy
  have hy : y ∈ S := core_subset G S (h.symm ▸ hyB)
  exact hx.2 (h ▸ (show x ∈ core G S from ⟨hx.1,y,hy,hxy⟩))

theorem fiber_union (S B : Set V) (h : core G S = B) :
    S = B ∪ (S \ B) := by
  have hB : B ⊆ S := h ▸ core_subset G S
  ext x
  constructor
  · intro hx
    by_cases hh : x ∈ B
    · exact Or.inl hh
    · exact Or.inr ⟨hx,hh⟩
  · rintro (hx | hx)
    · exact hB hx
    · exact hx.1

theorem union_fiber (B I : Set V) (hB : Stable G B)
    (hI : I ⊆ residual G B) (hind : Independent G I) :
    core G (B ∪ I) = B := by
  apply Subset.antisymm
  · rintro x ⟨hx,y,hy,hxy⟩
    rcases hx with hx | hx
    · exact hx
    · rcases hy with hy | hy
      · exact False.elim ((hI hx).2 y hy hxy)
      · exact False.elim (hind x hx y hy hxy)
  · intro x hx
    have hh : x ∈ core G B := hB.symm ▸ hx
    obtain ⟨hx,y,hy,hxy⟩ := hh
    exact ⟨Or.inl hx,y,Or.inl hy,hxy⟩

/-- Exact classification of every possible stable bootstrap fiber. -/
theorem fiber_iff (S B : Set V) :
    core G S = B ↔ Stable G B ∧
      ∃ I : Set V, I ⊆ residual G B ∧ Independent G I ∧ S = B ∪ I := by
  constructor
  · intro h
    exact ⟨h ▸ stable_core G S,S \ B,fiber_active_residual G S B h,
      fiber_active_independent G S B h,fiber_union G S B h⟩
  · rintro ⟨hb,I,hI,hi,rfl⟩
    exact union_fiber G B I hb hI hi

/-- A legal all-neighbor site. -/
def Legal (S : Set V) (x : V) : Prop :=
  ∀ y, G.Adj x y → y ∉ S

/-- A single flip changes precisely one occupancy. -/
def Step (S T : Set V) : Prop :=
  ∃ x, Legal G S x ∧
    ((x ∈ S ∧ T = S \ {x}) ∨ (x ∉ S ∧ T = insert x S))

theorem legal_iff_residual (B I : Set V) (hB : Stable G B)
    (_hI : I ⊆ residual G B) (x : V) :
    Legal G (B ∪ I) x ↔
      x ∈ residual G B ∧ ∀ y ∈ I, ¬ G.Adj x y := by
  constructor
  · intro h
    refine ⟨⟨?_,?_⟩,?_⟩
    · intro hx
      have hx' : x ∈ core G B := hB.symm ▸ hx
      obtain ⟨_,y,hy,hxy⟩ := hx'
      exact h y hxy (Or.inl hy)
    · intro y hy hxy
      exact h y hxy (Or.inl hy)
    · intro y hy hxy
      exact h y hxy (Or.inr hy)
  · rintro ⟨hx,hI'⟩ y hxy hy
    rcases hy with hy | hy
    · exact hx.2 y hy hxy
    · exact hI' y hy hxy

theorem core_delete_legal (S : Set V) (x : V) (h : Legal G S x) :
    core G (S \ {x}) = core G S := by
  apply Subset.antisymm
  · rintro z ⟨hz,y,hy,hzy⟩
    exact ⟨hz.1,y,hy.1,hzy⟩
  · rintro z ⟨hz,y,hy,hzy⟩
    have hz' : z ≠ x := by
      intro he
      subst z
      exact h y hzy hy
    have hy' : y ≠ x := by
      intro he
      subst y
      exact h z hzy.symm hz
    exact ⟨⟨hz,by simpa using hz'⟩,y,⟨hy,by simpa using hy'⟩,hzy⟩

theorem core_insert_legal (S : Set V) (x : V) (h : Legal G S x) :
    core G (insert x S) = core G S := by
  apply Subset.antisymm
  · rintro z ⟨hz,y,hy,hzy⟩
    rcases hz with hz | hz
    · subst z
      rcases hy with hy | hy
      · subst y; exact False.elim (G.loopless.irrefl _ hzy)
      · exact False.elim (h y hzy hy)
    · rcases hy with hy | hy
      · subst y; exact False.elim (h z hzy.symm hz)
      · exact ⟨hz,y,hy,hzy⟩
  · rintro z ⟨hz,y,hy,hzy⟩
    exact ⟨Or.inr hz,y,Or.inr hy,hzy⟩

theorem step_preserves_core {S T : Set V} (h : Step G S T) :
    core G S = core G T := by
  obtain ⟨x,hx, h | h⟩ := h
  · rw [h.2,core_delete_legal G S x hx]
  · rw [h.2,core_insert_legal G S x hx]

theorem reach_preserves_core {S T : Set V}
    (h : Relation.ReflTransGen (Step G) S T) : core G S = core G T := by
  induction h with
  | refl => rfl
  | tail h hs ih => exact ih.trans (step_preserves_core G hs)

variable [DecidableEq V]

theorem occupied_noncore_legal (S : Set V) (x : V) (hx : x ∈ S)
    (h : x ∉ core G S) : Legal G S x := by
  intro y hxy hy
  exact h ⟨hx,y,hy,hxy⟩

theorem delete_finite_active (S : Set V) (D : Finset V)
    (h : ∀ x ∈ D, x ∉ core G S) :
    Relation.ReflTransGen (Step G) S (S \ (D : Set V)) := by
  classical
  induction D using Finset.induction_on with
  | empty => simp [Relation.ReflTransGen.refl]
  | @insert x D hx ih =>
    have hprev := ih (fun y hy => h y (Finset.mem_insert_of_mem hy))
    have hh := reach_preserves_core G hprev
    let U := S \ (D : Set V)
    have htarget : S \ ((insert x D : Finset V) : Set V) = U \ {x} := by
      ext y
      simp [U]
      tauto
    rw [htarget]
    by_cases hU : x ∈ U
    · have hnc : x ∉ core G U := by
        rw [← hh]
        exact h x (Finset.mem_insert_self _ _)
      exact hprev.tail ⟨x,occupied_noncore_legal G U x hU hnc,Or.inl ⟨hU,rfl⟩⟩
    · have he : U \ {x} = U := by
        ext y
        constructor
        · exact fun hy => hy.1
        · intro hy
          refine ⟨hy,?_⟩
          intro he
          have hyx : y = x := he
          exact hU (hyx ▸ hy)
      rw [he]
      exact hprev

theorem insert_finite_independent (S : Set V) (D : Finset V)
    (hD : Independent G (D : Set V))
    (hS : ∀ x ∈ D, Legal G S x) :
    Relation.ReflTransGen (Step G) S (S ∪ (D : Set V)) := by
  classical
  induction D using Finset.induction_on with
  | empty => simp [Relation.ReflTransGen.refl]
  | @insert x D hx ih =>
    have hD' : Independent G (D : Set V) := by
      intro a ha b hb
      exact hD a (Finset.mem_insert_of_mem ha) b (Finset.mem_insert_of_mem hb)
    have hprev := ih hD' (fun y hy => hS y (Finset.mem_insert_of_mem hy))
    let U := S ∪ (D : Set V)
    have htarget : S ∪ ((insert x D : Finset V) : Set V) = insert x U := by
      ext y
      simp [U]
    rw [htarget]
    by_cases hU : x ∈ U
    · rw [Set.insert_eq_of_mem hU]
      exact hprev
    · have hlegal : Legal G U x := by
        intro y hxy hy
        rcases hy with hy | hy
        · exact hS x (Finset.mem_insert_self _ _) y hxy hy
        · exact hD x (Finset.mem_insert_self _ _) y (Finset.mem_insert_of_mem hy) hxy
      exact hprev.tail ⟨x,hlegal,Or.inr ⟨hU,rfl⟩⟩

/-- Local agreement on a finite test set is reachable from the same fiber,
provided a finite set K contains all vertices in F and their neighbors.
No finiteness assumption on the ambient graph is needed beyond this. -/
theorem local_reach_of_core_eq (S T : Set V) (h : core G S = core G T)
    (F K : Finset V) (hFK : F ⊆ K)
    (hK : ∀ x ∈ F, ∀ y, G.Adj x y → y ∈ K) :
    ∃ U : Set V, Relation.ReflTransGen (Step G) S U ∧
      ∀ x ∈ F, (x ∈ U ↔ x ∈ T) := by
  classical
  let B := core G S
  let D := K.filter (fun x => x ∉ B)
  let W := S \ (D : Set V)
  let J := F.filter (fun x => x ∈ T ∧ x ∉ B)
  have hdel : Relation.ReflTransGen (Step G) S W := by
    apply delete_finite_active
    intro x hx
    exact (Finset.mem_filter.1 hx).2
  have hJind : Independent G (J : Set V) := by
    intro x hx y hy hxy
    have hx' := (Finset.mem_filter.1 hx).2
    have hy' := (Finset.mem_filter.1 hy).2
    exact hx'.2 (show x ∈ core G S from h.symm ▸ (show x ∈ core G T from ⟨hx'.1,y,hy'.1,hxy⟩))
  have hJok : ∀ x ∈ J, Legal G W x := by
    intro x hx y hxy hy
    have hxF := (Finset.mem_filter.1 hx).1
    have hx' := (Finset.mem_filter.1 hx).2
    have hyK := hK x hxF y hxy
    have hyD : y ∉ D := hy.2
    have hyB : y ∈ B := by
      by_contra hh
      exact hyD (Finset.mem_filter.2 ⟨hyK,hh⟩)
    have hyT : y ∈ T := core_subset G T (h ▸ hyB)
    exact hx'.2 (show x ∈ core G S from h.symm ▸ (show x ∈ core G T from ⟨hx'.1,y,hyT,hxy⟩))
  have hins : Relation.ReflTransGen (Step G) W (W ∪ (J : Set V)) :=
    insert_finite_independent G W J hJind hJok
  refine ⟨W ∪ (J : Set V),hdel.trans hins,?_⟩
  intro x hxF
  by_cases hxB : x ∈ B
  · have hxS : x ∈ S := core_subset G S hxB
    have hxT : x ∈ T := core_subset G T (h ▸ hxB)
    have hxW : x ∈ W := ⟨hxS,fun hd => (Finset.mem_filter.1 hd).2 hxB⟩
    exact ⟨fun _ => hxT, fun _ => Or.inl hxW⟩
  · have hxD : x ∈ D := Finset.mem_filter.2 ⟨hFK hxF,hxB⟩
    constructor
    · rintro (hxW | hxJ)
      · exact False.elim (hxW.2 hxD)
      · exact (Finset.mem_filter.1 hxJ).2.1
    · intro hxT
      exact Or.inr (Finset.mem_filter.2 ⟨hxF,hxT,hxB⟩)

def LocalReach (S T : Set V) : Prop :=
  ∀ F : Finset V, ∃ U : Set V, Relation.ReflTransGen (Step G) S U ∧
    ∀ x ∈ F, (x ∈ U ↔ x ∈ T)

theorem core_eq_of_local_reach (S T : Set V) (h : LocalReach G S T) :
    core G S = core G T := by
  ext x
  constructor
  · rintro ⟨hx,y,hy,hxy⟩
    obtain ⟨U,hU,hmatch⟩ := h {x,y}
    have hcore := reach_preserves_core G hU
    have hh : x ∈ core G U := hcore ▸ ⟨hx,y,hy,hxy⟩
    -- y is retained since it too is a core vertex.
    have hyU : y ∈ U := core_subset G U (hcore ▸ (show y ∈ core G S from ⟨hy,x,hx,hxy.symm⟩))
    exact ⟨(hmatch x (by simp)).1 hh.1,y,(hmatch y (by simp)).1 hyU,hxy⟩
  · rintro ⟨hx,y,hy,hxy⟩
    obtain ⟨U,hU,hmatch⟩ := h {x,y}
    have hcore := reach_preserves_core G hU
    have hxU := (hmatch x (by simp)).2 hx
    have hyU := (hmatch y (by simp)).2 hy
    exact hcore.symm ▸ (show x ∈ core G U from ⟨hxU,y,hyU,hxy⟩)

theorem local_reach_iff_core_eq (hfinite : ∀ F : Finset V,
    ∃ K : Finset V, F ⊆ K ∧ ∀ x ∈ F, ∀ y, G.Adj x y → y ∈ K)
    (S T : Set V) : LocalReach G S T ↔ core G S = core G T := by
  constructor
  · exact core_eq_of_local_reach G S T
  · intro h F
    obtain ⟨K,hFK,hK⟩ := hfinite F
    exact local_reach_of_core_eq G S T h F K hFK hK

theorem locallyFinite_reach_iff [G.LocallyFinite] (S T : Set V) :
    LocalReach G S T ↔ core G S = core G T := by
  apply local_reach_iff_core_eq G
  intro F
  refine ⟨F ∪ F.biUnion (fun x => G.neighborFinset x),Finset.subset_union_left,?_⟩
  intro x hx y hy
  exact Finset.mem_union_right F (Finset.mem_biUnion.2 ⟨x,hx,(G.mem_neighborFinset x y).2 hy⟩)

/-- The exact active hard-core flip system outside the frozen occupied core
and its blocked neighbors. -/
def ActiveStep (B I J : Set V) : Prop :=
  ∃ x ∈ residual G B, Legal G I x ∧
    ((x ∈ I ∧ J = I \ {x}) ∨ (x ∉ I ∧ J = insert x I))

theorem union_injective_on_residual (B I J : Set V)
    (hi : I ⊆ residual G B) (hj : J ⊆ residual G B) :
    B ∪ I = B ∪ J ↔ I = J := by
  constructor
  · intro h
    ext x
    constructor
    · intro hx
      have hu : x ∈ B ∪ J := h ▸ Or.inr hx
      exact hu.resolve_left (hi hx).1
    · intro hx
      have hu : x ∈ B ∪ I := h.symm ▸ Or.inr hx
      exact hu.resolve_left (hj hx).1
  · intro h; rw [h]

theorem step_fiber_iff_active (B I J : Set V) (hb : Stable G B)
    (hi : I ⊆ residual G B) (hj : J ⊆ residual G B) :
    Step G (B ∪ I) (B ∪ J) ↔ ActiveStep G B I J := by
  constructor
  · rintro ⟨x,hleg, hstep | hstep⟩
    · obtain ⟨hr,hlegI⟩ := (legal_iff_residual G B I hb hi x).1 hleg
      have hxI := hstep.1.resolve_left hr.1
      have he : (B ∪ I) \ {x} = B ∪ (I \ {x}) := by
        ext y
        simp only [mem_diff,mem_union,mem_singleton_iff]
        constructor
        · rintro ⟨hy,hne⟩
          exact hy.elim Or.inl (fun h => Or.inr ⟨h,hne⟩)
        · rintro (hy | hy)
          · exact ⟨Or.inl hy,fun he => hr.1 (he ▸ hy)⟩
          · exact ⟨Or.inr hy.1,hy.2⟩
      have hJ : J = I \ {x} :=
        (union_injective_on_residual G B J (I \ {x}) hj (fun y hy => hi hy.1)).1
          (hstep.2.trans he)
      exact ⟨x,hr,(fun y hxy hy => hlegI y hy hxy),Or.inl ⟨hxI,hJ⟩⟩
    · obtain ⟨hr,hlegI⟩ := (legal_iff_residual G B I hb hi x).1 hleg
      have hxI : x ∉ I := fun hh => hstep.1 (Or.inr hh)
      have he : insert x (B∪I) = B ∪ insert x I := by
        ext y; simp only [mem_insert_iff,mem_union]; tauto
      have hJ : J = insert x I :=
        (union_injective_on_residual G B J (insert x I) hj
          (fun y hy => hy.elim (fun he => he.symm ▸ hr) (fun hy => hi hy))).1 (hstep.2.trans he)
      exact ⟨x,hr,(fun y hxy hy => hlegI y hy hxy),Or.inr ⟨hxI,hJ⟩⟩
  · rintro ⟨x,hr,hleg,hstep|hstep⟩
    · have hL : Legal G (B∪I) x :=
        (legal_iff_residual G B I hb hi x).2 ⟨hr,fun y hy hxy => hleg y hxy hy⟩
      refine ⟨x,hL,Or.inl ⟨Or.inr hstep.1,?_⟩⟩
      rw [hstep.2]
      ext y
      simp only [mem_diff,mem_union,mem_singleton_iff]
      constructor
      · rintro (hy | hy)
        · exact ⟨Or.inl hy,fun he => hr.1 (he ▸ hy)⟩
        · exact ⟨Or.inr hy.1,hy.2⟩
      · rintro ⟨hy,hne⟩
        exact hy.elim Or.inl (fun h => Or.inr ⟨h,hne⟩)
    · have hL : Legal G (B∪I) x :=
        (legal_iff_residual G B I hb hi x).2 ⟨hr,fun y hy hxy => hleg y hxy hy⟩
      refine ⟨x,hL,Or.inr ⟨fun hx => hx.elim hr.1 hstep.1,?_⟩⟩
      rw [hstep.2]
      ext y
      simp only [mem_union,mem_insert_iff]
      tauto

/-- Literal square lattice graph of the FA-4f counterexample. -/
def squareGrid : SimpleGraph (ℤ × ℤ) where
  Adj x y :=
    (x.1 = y.1 ∧ (x.2 = y.2+1 ∨ y.2 = x.2+1)) ∨
    (x.2 = y.2 ∧ (x.1 = y.1+1 ∨ y.1 = x.1+1))
  symm := by
    intro x y h
    rcases h with h|h
    · exact Or.inl ⟨h.1.symm,h.2.symm⟩
    · exact Or.inr ⟨h.1.symm,h.2.symm⟩
  loopless := ⟨by
    intro x h
    rcases h with h|h <;> rcases h.2 with h|h <;> omega⟩

def gridNeighbors (x : ℤ × ℤ) : Finset (ℤ × ℤ) :=
  {(x.1+1,x.2),(x.1-1,x.2),(x.1,x.2+1),(x.1,x.2-1)}

theorem mem_gridNeighbors (x y : ℤ × ℤ) :
    y ∈ gridNeighbors x ↔ squareGrid.Adj x y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  simp only [gridNeighbors,Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq,squareGrid]
  omega

theorem squareGrid_local_reach_iff (S T : Set (ℤ × ℤ)) :
    LocalReach squareGrid S T ↔ core squareGrid S = core squareGrid T := by
  apply local_reach_iff_core_eq squareGrid
  intro F
  refine ⟨F ∪ F.biUnion gridNeighbors,Finset.subset_union_left,?_⟩
  intro x hx y hy
  exact Finset.mem_union_right F (Finset.mem_biUnion.2 ⟨x,hx,(mem_gridNeighbors x y).2 hy⟩)

theorem squareGrid_all_empty_fiber_is_single_local_component (S T : Set (ℤ × ℤ))
    (hs : Independent squareGrid S) (ht : Independent squareGrid T) :
    LocalReach squareGrid S T :=
  (squareGrid_local_reach_iff S T).2 (((empty_fiber squareGrid S).2 hs).trans
    ((empty_fiber squareGrid T).2 ht).symm)

section FiniteGibbs
open Finset
open scoped BigOperators
variable [Fintype V]

def Birth (S T : Finset V) : Prop :=
  ∃ x, x ∉ S ∧ T = insert x S ∧ Legal G (S : Set V) x

def Death (S T : Finset V) : Prop :=
  ∃ x, x ∈ S ∧ T = S.erase x ∧ Legal G (S : Set V) x

theorem legal_insert_iff (S : Finset V) (x : V) :
    Legal G ((insert x S : Finset V) : Set V) x ↔ Legal G (S : Set V) x := by
  constructor
  · intro h y hxy hy
    exact h y hxy (Finset.mem_insert_of_mem hy)
  · intro h y hxy hy
    rcases Finset.mem_insert.1 hy with he | hy
    · subst y
      exact G.loopless.irrefl _ hxy
    · exact h y hxy hy

theorem birth_reverse_death (S T : Finset V) : Birth G S T ↔ Death G T S := by
  constructor
  · rintro ⟨x,hx,rfl,hl⟩
    exact ⟨x,Finset.mem_insert_self _ _,(Finset.erase_insert hx).symm,(legal_insert_iff G S x).2 hl⟩
  · rintro ⟨x,hx,rfl,hl⟩
    refine ⟨x,Finset.notMem_erase _ _,(Finset.insert_erase hx).symm,?_⟩
    intro y hxy hy
    exact hl y hxy (Finset.mem_of_mem_erase hy)

theorem birth_card (S T : Finset V) (h : Birth G S T) : T.card = S.card+1 := by
  obtain ⟨x,hx,rfl,_⟩ := h
  exact Finset.card_insert_of_notMem hx

theorem death_card (S T : Finset V) (h : Death G S T) : S.card = T.card+1 :=
  birth_card G T S ((birth_reverse_death G T S).2 h)

theorem birth_not_death (S T : Finset V) (h : Birth G S T) : ¬ Death G S T := by
  intro hd
  have hb := birth_card G S T h
  have hd' := death_card G S T hd
  omega

theorem death_not_birth (S T : Finset V) (h : Death G S T) : ¬ Birth G S T :=
  fun hb => birth_not_death G S T hb h

theorem birth_preserves_independent (S T : Finset V) (h : Birth G S T) :
    Independent G (S : Set V) ↔ Independent G (T : Set V) := by
  obtain ⟨x,hx,rfl,hl⟩ := h
  have he : core G ((insert x S : Finset V) : Set V) = core G (S : Set V) := by
    rw [Finset.coe_insert]
    exact core_insert_legal G (S : Set V) x hl
  rw [← empty_fiber,← empty_fiber,he]

theorem death_preserves_independent (S T : Finset V) (h : Death G S T) :
    Independent G (S : Set V) ↔ Independent G (T : Set V) :=
  (birth_preserves_independent G T S ((birth_reverse_death G T S).2 h)).symm

/-- Actual finite single-site birth/death rate: resampling at λ/(1+λ)
and 1/(1+λ), with all-neighbor legal constraint. No multi-site transitions. -/
noncomputable def Rate (lam : ℝ) (S T : Finset V) : ℝ := by
  classical
  exact if Birth G S T then lam/(1+lam) else if Death G S T then 1/(1+lam) else 0

noncomputable def Weight (lam : ℝ) (S : Finset V) : ℝ := by
  classical
  exact if Independent G (S : Set V) then lam^S.card else 0

theorem weight_nonneg (lam : ℝ) (hl : 0 ≤ lam) (S : Finset V) : 0 ≤ Weight G lam S := by
  classical
  unfold Weight
  split <;> positivity

theorem rate_nonneg (lam : ℝ) (hl : 0 ≤ lam) (S T : Finset V) : 0 ≤ Rate G lam S T := by
  classical
  unfold Rate
  split
  · exact div_nonneg hl (by linarith)
  · split
    · exact div_nonneg (by norm_num) (by linarith)
    · exact le_rfl

theorem hard_core_balance (lam : ℝ) (_hl : 0 < lam) (S T : Finset V) :
    Weight G lam S * Rate G lam S T = Weight G lam T * Rate G lam T S := by
  classical
  by_cases hb : Birth G S T
  · have hd : Death G T S := (birth_reverse_death G S T).1 hb
    have hnb := death_not_birth G T S hd
    have hcard := birth_card G S T hb
    have hind := birth_preserves_independent G S T hb
    unfold Weight Rate
    rw [if_pos hb,if_neg hnb,if_pos hd]
    by_cases hi : Independent G (S : Set V)
    · rw [if_pos hi,if_pos (hind.1 hi),hcard,pow_succ]
      ring
    · rw [if_neg hi,if_neg (fun hh => hi (hind.2 hh))]
      simp
  · by_cases hd : Death G S T
    · have hb' : Birth G T S := (birth_reverse_death G T S).2 hd
      have hcard := death_card G S T hd
      have hind := death_preserves_independent G S T hd
      unfold Weight Rate
      rw [if_neg hb,if_pos hd,if_pos hb']
      by_cases hi : Independent G (S : Set V)
      · rw [if_pos hi,if_pos (hind.1 hi),hcard,pow_succ]
        ring
      · rw [if_neg hi,if_neg (fun hh => hi (hind.2 hh))]
        simp
    · have hnB : ¬ Birth G T S := fun hh => hd ((birth_reverse_death G T S).1 hh)
      have hnD : ¬ Death G T S := fun hh => hb ((birth_reverse_death G S T).2 hh)
      simp [Rate,hb,hd,hnB,hnD]

noncomputable def partitionFunction (lam : ℝ) : ℝ :=
  ∑ S : Finset V, Weight G lam S

theorem partitionFunction_pos (lam : ℝ) (hl : 0 < lam) : 0 < partitionFunction G lam := by
  classical
  have he : Weight G lam ∅ = 1 := by simp [Weight,Independent]
  have h := single_le_sum (s := (univ : Finset (Finset V)))
    (fun S _ => weight_nonneg G lam hl.le S) (a := (∅ : Finset V)) (mem_univ _)
  rw [he] at h
  exact zero_lt_one.trans_le h

noncomputable def Gibbs (lam : ℝ) (S : Finset V) : ℝ :=
  Weight G lam S / partitionFunction G lam

theorem Gibbs_normalized (lam : ℝ) (hl : 0 < lam) :
    (∀ S, 0 ≤ Gibbs G lam S) ∧ ∑ S : Finset V, Gibbs G lam S = 1 := by
  constructor
  · intro S
    exact div_nonneg (weight_nonneg G lam hl.le S) (partitionFunction_pos G lam hl).le
  · simp only [Gibbs,div_eq_mul_inv,← sum_mul]
    change partitionFunction G lam * (partitionFunction G lam)⁻¹ = 1
    exact mul_inv_cancel₀ (partitionFunction_pos G lam hl).ne'

theorem Gibbs_balance (lam : ℝ) (hl : 0 < lam) (S T : Finset V) :
    Gibbs G lam S * Rate G lam S T = Gibbs G lam T * Rate G lam T S := by
  unfold Gibbs
  calc
    Weight G lam S / partitionFunction G lam * Rate G lam S T =
        (Weight G lam S * Rate G lam S T) / partitionFunction G lam := by ring
    _ = (Weight G lam T * Rate G lam T S) / partitionFunction G lam := by rw [hard_core_balance G lam hl S T]
    _ = Weight G lam T / partitionFunction G lam * Rate G lam T S := by ring

/-- Exact finite generator stationarity against every real observable. -/
theorem Gibbs_stationary_generator (lam : ℝ) (hl : 0 < lam) (f : Finset V → ℝ) :
    ∑ S : Finset V, Gibbs G lam S *
      (∑ T : Finset V, Rate G lam S T * (f T-f S)) = 0 := by
  simp only [mul_sum,mul_sub,sum_sub_distrib,← mul_assoc]
  apply sub_eq_zero.2
  calc
    (∑ S : Finset V, ∑ T : Finset V, Gibbs G lam S * Rate G lam S T * f T) =
      ∑ S : Finset V, ∑ T : Finset V, Gibbs G lam T * Rate G lam T S * f T := by
        apply sum_congr rfl; intro S hS
        apply sum_congr rfl; intro T hT
        rw [Gibbs_balance G lam hl S T]
    _ = ∑ S : Finset V, ∑ T : Finset V, Gibbs G lam S * Rate G lam S T * f S := sum_comm

theorem lambda_six_birth (S T : Finset V) (h : Birth G S T) :
    Rate G 6 S T = 6/7 := by
  classical norm_num [Rate,h]

theorem lambda_six_death (S T : Finset V) (h : Death G S T) :
    Rate G 6 S T = 1/7 := by
  classical norm_num [Rate,h,death_not_birth G S T h]

theorem lambda_six_exceeds_analytic_threshold :
    (5+3*Real.sqrt 5)/2 < (6:ℝ) := by
  have h : Real.sqrt 5 < (7:ℝ)/3 := by
    have hs := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 5)
    have hp := Real.sqrt_nonneg 5
    nlinarith
  linarith

end FiniteGibbs
end AllNeighborFiber

#print axioms AllNeighborFiber.core
#print axioms AllNeighborFiber.Independent
#print axioms AllNeighborFiber.residual
#print axioms AllNeighborFiber.Stable
#print axioms AllNeighborFiber.core_subset
#print axioms AllNeighborFiber.core_idempotent
#print axioms AllNeighborFiber.core_iterate
#print axioms AllNeighborFiber.empty_fiber
#print axioms AllNeighborFiber.stable_core
#print axioms AllNeighborFiber.fiber_active_independent
#print axioms AllNeighborFiber.fiber_active_residual
#print axioms AllNeighborFiber.fiber_union
#print axioms AllNeighborFiber.union_fiber
#print axioms AllNeighborFiber.fiber_iff
#print axioms AllNeighborFiber.Legal
#print axioms AllNeighborFiber.Step
#print axioms AllNeighborFiber.legal_iff_residual
#print axioms AllNeighborFiber.core_delete_legal
#print axioms AllNeighborFiber.core_insert_legal
#print axioms AllNeighborFiber.step_preserves_core
#print axioms AllNeighborFiber.reach_preserves_core
#print axioms AllNeighborFiber.occupied_noncore_legal
#print axioms AllNeighborFiber.delete_finite_active
#print axioms AllNeighborFiber.insert_finite_independent
#print axioms AllNeighborFiber.local_reach_of_core_eq
#print axioms AllNeighborFiber.LocalReach
#print axioms AllNeighborFiber.core_eq_of_local_reach
#print axioms AllNeighborFiber.local_reach_iff_core_eq
#print axioms AllNeighborFiber.locallyFinite_reach_iff
#print axioms AllNeighborFiber.ActiveStep
#print axioms AllNeighborFiber.union_injective_on_residual
#print axioms AllNeighborFiber.step_fiber_iff_active
#print axioms AllNeighborFiber.squareGrid
#print axioms AllNeighborFiber.gridNeighbors
#print axioms AllNeighborFiber.mem_gridNeighbors
#print axioms AllNeighborFiber.squareGrid_local_reach_iff
#print axioms AllNeighborFiber.squareGrid_all_empty_fiber_is_single_local_component
#print axioms AllNeighborFiber.Birth
#print axioms AllNeighborFiber.Death
#print axioms AllNeighborFiber.legal_insert_iff
#print axioms AllNeighborFiber.birth_reverse_death
#print axioms AllNeighborFiber.birth_card
#print axioms AllNeighborFiber.death_card
#print axioms AllNeighborFiber.birth_not_death
#print axioms AllNeighborFiber.death_not_birth
#print axioms AllNeighborFiber.birth_preserves_independent
#print axioms AllNeighborFiber.death_preserves_independent
#print axioms AllNeighborFiber.Rate
#print axioms AllNeighborFiber.Weight
#print axioms AllNeighborFiber.weight_nonneg
#print axioms AllNeighborFiber.rate_nonneg
#print axioms AllNeighborFiber.hard_core_balance
#print axioms AllNeighborFiber.partitionFunction
#print axioms AllNeighborFiber.partitionFunction_pos
#print axioms AllNeighborFiber.Gibbs
#print axioms AllNeighborFiber.Gibbs_normalized
#print axioms AllNeighborFiber.Gibbs_balance
#print axioms AllNeighborFiber.Gibbs_stationary_generator
#print axioms AllNeighborFiber.lambda_six_birth
#print axioms AllNeighborFiber.lambda_six_death
#print axioms AllNeighborFiber.lambda_six_exceeds_analytic_threshold
