import Mathlib.Tactic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Powerset

open scoped BigOperators
namespace EOP

structure Graph (V : Type*) where
  Adj : V → V → Prop
  symm : ∀ {u v}, Adj u v → Adj v u
  loopless : ∀ v, ¬Adj v v

structure Forest {V : Type*} (G : Graph V) where
  sel : Finset V
  parent : V → V
  parent_mem : ∀ x∈sel, parent x ∈ sel
  parent_fix : ∀ x∈sel, parent (parent x) = parent x
  edge_iff : ∀ x∈sel, ∀ y∈sel,
    G.Adj x y ↔ (x ≠ y ∧ parent x = y) ∨ (y ≠ x ∧ parent y = x)

namespace Forest
variable {V : Type*} {G : Graph V}

theorem parent_adj (F : Forest G) {x : V} (hx : x∈F.sel) (h : F.parent x ≠ x) :
    G.Adj x (F.parent x) :=
  (F.edge_iff x hx _ (F.parent_mem x hx)).2 (Or.inl ⟨Ne.symm h,rfl⟩)

theorem leaf_unique_neighbor (F : Forest G) {x y : V} (hx : x∈F.sel) (hy : y∈F.sel)
    (h : F.parent x ≠ x) (he : G.Adj x y) : y=F.parent x := by
  rcases (F.edge_iff x hx y hy).1 he with h1 | h2
  · exact h1.2.symm
  · have H := F.parent_fix y hy
    rw [h2.2] at H
    exact (h H).elim

theorem edge_iff_parent (F : Forest G) {x y : V} (hx : x∈F.sel) (hy : y∈F.sel)
    (hne : x≠y) : G.Adj x y ↔ F.parent x=y ∨ F.parent y=x := by
  rw [F.edge_iff x hx y hy]
  simp [hne,Ne.symm hne]

noncomputable def leaves (F : Forest G) : Finset V := by
  classical
  exact F.sel.filter fun x => F.parent x ≠ x

noncomputable def score (F : Forest G) : ℕ := F.leaves.card

theorem mem_leaves (F : Forest G) {x : V} :
    x∈F.leaves ↔ x∈F.sel ∧ F.parent x≠x := by
  classical
  simp [leaves]

noncomputable def leafWeight (F : Forest G) (x : V) : ℕ := by
  classical
  exact if x∈F.sel ∧ F.parent x≠x then 1 else 0

theorem score_sum [Fintype V] (F : Forest G) :
    F.score = ∑ x : V, F.leafWeight x := by
  classical
  rw [score,show F.leaves = Finset.univ.filter (fun x => x∈F.sel ∧ F.parent x≠x) from by
    ext x; simp [mem_leaves],Finset.card_filter]
  rfl

def HasLeaf (F : Forest G) (x : V) : Prop :=
  ∃ y∈F.sel, F.parent y=x ∧ y≠x

theorem leaf_not_hasLeaf (F : Forest G) {x : V} (h : F.parent x≠x) :
    ¬F.HasLeaf x := by
  rintro ⟨y,hy,he,_⟩
  have H := F.parent_fix y hy
  rw [he] at H
  exact h H

theorem singleton_no_neighbor (F : Forest G) {x y : V}
    (hx : x∈F.sel) (hy : y∈F.sel) (hf : F.parent x=x)
    (hn : ¬F.HasLeaf x) : ¬G.Adj x y := by
  intro he
  rcases (F.edge_iff x hx y hy).1 he with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1 (hf.symm.trans h2)
  · exact hn ⟨y,hy,h2,h1⟩

def empty (G : Graph V) : Forest G where
  sel := ∅
  parent := id
  parent_mem := by simp
  parent_fix := by simp
  edge_iff := by simp

noncomputable def restrict (F : Forest G) (S : Finset V) : Forest G := by
  classical
  refine {
    sel := F.sel ∩ S
    parent := fun x => if F.parent x∈S then F.parent x else x
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    obtain ⟨hF,hS⟩ := Finset.mem_inter.mp hx
    by_cases hp : F.parent x∈S
    · simp [hp,F.parent_mem x hF]
    · simp [hp,hF,hS]
  · intro x hx
    obtain ⟨hF,hS⟩ := Finset.mem_inter.mp hx
    by_cases hp : F.parent x∈S
    · simp [hp,F.parent_fix x hF]
    · simp [hp]
  · intro x hx y hy
    obtain ⟨hxF,hxS⟩ := Finset.mem_inter.mp hx
    obtain ⟨hyF,hyS⟩ := Finset.mem_inter.mp hy
    rw [F.edge_iff x hxF y hyF]
    by_cases hpx : F.parent x∈S <;> by_cases hpy : F.parent y∈S
    · simp [hpx,hpy]
    · have hne : F.parent y ≠ x := fun he => hpy (he ▸ hxS)
      simp [hpx,hpy,hne]
    · have hne : F.parent x ≠ y := fun he => hpx (he ▸ hyS)
      simp [hpx,hpy,hne]
    · have hnx : F.parent x ≠ y := fun he => hpx (he ▸ hyS)
      have hny : F.parent y ≠ x := fun he => hpy (he ▸ hxS)
      simp [hpx,hpy,hnx,hny]

noncomputable def adjoinIsolated (F : Forest G) (r : V) (hr : r∉F.sel)
    (hn : ∀ x∈F.sel, ¬G.Adj r x) : Forest G := by
  classical
  refine {
    sel := insert r F.sel
    parent := fun x => if x=r then r else F.parent x
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    rcases Finset.mem_insert.mp hx with rfl|hx
    · simp
    · by_cases he : x=r
      · simp [he]
      · simp [he,F.parent_mem x hx]
  · intro x hx
    rcases Finset.mem_insert.mp hx with rfl|hx
    · simp
    · have he : x≠r := fun h => hr (h ▸ hx)
      have hp : F.parent x≠r := fun h => hr (h ▸ F.parent_mem x hx)
      simp [he,hp,F.parent_fix x hx]
  · intro x hx y hy
    rcases Finset.mem_insert.mp hx with hxr|hxF <;>
      rcases Finset.mem_insert.mp hy with hyr|hyF
    · subst x; subst y; simp [G.loopless]
    · subst x
      have hy' : y≠r := fun h => hr (h ▸ hyF)
      have hp : F.parent y≠r := fun h => hr (h ▸ F.parent_mem y hyF)
      simp [hy',hp,hn y hyF]
    · subst y
      have hx' : x≠r := fun h => hr (h ▸ hxF)
      have hp : F.parent x≠r := fun h => hr (h ▸ F.parent_mem x hxF)
      have H : ¬G.Adj x r := fun h => hn x hxF (G.symm h)
      simp [hx',hp,H]
    · have hx' : x≠r := fun h => hr (h ▸ hxF)
      have hy' : y≠r := fun h => hr (h ▸ hyF)
      simpa [hx',hy'] using F.edge_iff x hxF y hyF

theorem adjoin_score (F : Forest G) (r : V) (hr : r∉F.sel)
    (hn : ∀ x∈F.sel, ¬G.Adj r x) :
    (F.adjoinIsolated r hr hn).score=F.score := by
  classical
  have h : (F.adjoinIsolated r hr hn).leaves = F.leaves := by
    ext x
    rw [mem_leaves,mem_leaves]
    change (x∈insert r F.sel ∧ (if x=r then r else F.parent x)≠x) ↔ _
    by_cases he : x=r <;> simp_all
  simp [score,h]

end Forest

def independent {V : Type*} (G : Graph V) (S : Finset V) : Prop :=
  ∀ x∈S, ∀ y∈S, ¬G.Adj x y

def rootedProduct {V W : Type*} (G : Graph V) (H : Graph W) (r : W) : Graph (V×W) where
  Adj := fun x y => (x.1=y.1 ∧ H.Adj x.2 y.2) ∨
    (x.2=r ∧ y.2=r ∧ G.Adj x.1 y.1)
  symm := by
    rintro x y (⟨he,h⟩ | ⟨he,hf,h⟩)
    · exact Or.inl ⟨he.symm,H.symm h⟩
    · exact Or.inr ⟨hf,he,G.symm h⟩
  loopless := by
    rintro x (⟨_,h⟩ | ⟨_,_,h⟩)
    · exact H.loopless _ h
    · exact G.loopless _ h

end EOP

#print axioms EOP.Forest.parent_adj
#print axioms EOP.Forest.leaf_unique_neighbor
#print axioms EOP.Forest.edge_iff_parent
#print axioms EOP.Forest.mem_leaves
#print axioms EOP.Forest.score_sum
#print axioms EOP.Forest.leaf_not_hasLeaf
#print axioms EOP.Forest.singleton_no_neighbor
#print axioms EOP.Forest.adjoin_score
