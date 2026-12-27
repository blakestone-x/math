import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DeleteEdges
import Mathlib.Data.Sym.Sym2
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open Finset
namespace DisjointBundle
variable {V : Type*} [Fintype V] [DecidableEq V]
abbrev Vertex (V : Type*) (L : ℕ) := Option (V ⊕ (V × Fin L))
def hub {L : ℕ} : Vertex V L := none
def old {L : ℕ} (v : V) : Vertex V L := some (Sum.inl v)
def inner {L : ℕ} (v : V) (i : Fin L) : Vertex V L := some (Sum.inr (v,i))
def directed (H : SimpleGraph V) {L : ℕ} (a b : Vertex V L) : Prop :=
  (∃ u v, H.Adj u v ∧ a=old u ∧ b=old v) ∨
  (∃ u i, a=old u ∧ b=inner u i) ∨
  (∃ u i, a=inner u i ∧ b=hub)
def graph (H : SimpleGraph V) (L : ℕ) : SimpleGraph (Vertex V L) where
  Adj a b := a ≠ b ∧ (directed H a b ∨ directed H b a)
  symm := fun _ _ h => ⟨h.1.symm,h.2.symm⟩
  loopless := ⟨fun _ h => h.1 rfl⟩
@[simp] theorem old_inj {L : ℕ} {u v : V} : (old u : Vertex V L)=old v ↔ u=v := by simp [old]
@[simp] theorem inner_inj {L : ℕ} {u v : V} {i j : Fin L} : inner u i=inner v j ↔ u=v ∧ i=j := by simp [inner]
theorem first_leg (H : SimpleGraph V) {L : ℕ} (u : V) (i : Fin L) :
    (graph H L).Adj (old u) (inner u i) := ⟨by simp [old,inner],Or.inl (Or.inr (Or.inl ⟨u,i,rfl,rfl⟩))⟩
theorem second_leg (H : SimpleGraph V) {L : ℕ} (u : V) (i : Fin L) :
    (graph H L).Adj (inner u i) hub := ⟨by simp [inner,hub],Or.inl (Or.inr (Or.inr ⟨u,i,rfl,rfl⟩))⟩
theorem old_adj (H : SimpleGraph V) {L : ℕ} {u v : V} (h : H.Adj u v) :
    (graph H L).Adj (old u) (old v) := ⟨by simpa using h.ne,Or.inl (Or.inl ⟨u,v,h,rfl,rfl⟩)⟩
theorem inner_neighbors (H : SimpleGraph V) {L : ℕ} (u : V) (i : Fin L) (b : Vertex V L) :
    (graph H L).Adj (inner u i) b ↔ b=old u ∨ b=hub := by
  constructor
  · rintro ⟨_,h|h⟩
    · rcases h with ⟨v,w,_,he,_⟩ | ⟨v,j,he,_⟩ | ⟨v,j,he,hb⟩
      · simp [old,inner] at he
      · simp [old,inner] at he
      · exact Or.inr hb
    · rcases h with ⟨v,w,_,_,he⟩ | ⟨v,j,hb,he⟩ | ⟨v,j,_,he⟩
      · simp [old,inner] at he
      · obtain ⟨rfl,rfl⟩ := inner_inj.mp he
        exact Or.inl hb
      · simp [inner,hub] at he
  · rintro (rfl|rfl)
    · exact (first_leg H u i).symm
    · exact second_leg H u i
theorem graph_connected (H : SimpleGraph V) {L : ℕ} (hL : 0<L) : (graph H L).Connected := by
  have hreach : ∀ v : Vertex V L,(graph H L).Reachable hub v := by
    intro v
    cases v with
    | none => exact SimpleGraph.Reachable.rfl
    | some v =>
      cases v with
      | inr p => exact (second_leg H p.1 p.2).reachable.symm
      | inl u =>
        let i : Fin L := ⟨0,hL⟩
        exact ((first_leg H u i).reachable.trans (second_leg H u i).reachable).symm
  constructor
  intro a b
  exact (hreach a).symm.trans (hreach b)

def Separates {L : ℕ} (H : SimpleGraph V) (F : Finset (Sym2 (Vertex V L))) (S : Set (Vertex V L)) : Prop :=
  ∀ u v, (graph H L).Adj u v → (u∈S ∧ v∉S ∨ u∉S ∧ v∈S) → s(u,v)∈F
def routeEdge {L : ℕ} (u : V) (i : Fin L) (second : Bool) : Sym2 (Vertex V L) :=
  if second then s(inner u i,hub) else s(old u,inner u i)
theorem routeEdge_inj {L : ℕ} {u v : V} {i j : Fin L} {a b : Bool}
    (h : routeEdge u i a=routeEdge v j b) : u=v ∧ i=j := by
  cases a <;> cases b <;> simp [routeEdge,Sym2.eq_iff,old,inner,hub] at h
  all_goals aesop

theorem egg_cut_lower {L : ℕ} (H : SimpleGraph V)
    (F : Finset (Sym2 (Vertex V L))) (S : Set (Vertex V L))
    (hF : Separates H F S) (hhub : hub∉S) (R : Finset V)
    (hR : ∀ u∈R,old u∈S) : R.card*L ≤ F.card := by
  classical
  let f : V × Fin L → Sym2 (Vertex V L) := fun p =>
    routeEdge p.1 p.2 (decide (inner p.1 p.2∈S))
  have hf : Function.Injective f := by
    intro a b h
    obtain ⟨hu,hi⟩ := routeEdge_inj h
    exact Prod.ext hu hi
  have hsub : (R.product univ).image f ⊆ F := by
    intro e he
    obtain ⟨⟨u,i⟩,hp,rfl⟩ := mem_image.mp he
    have hu := hR u (mem_product.mp hp).1
    by_cases hi : inner u i∈S
    · simpa [f,routeEdge,hi] using hF (inner u i) hub (second_leg H u i) (Or.inl ⟨hi,hhub⟩)
    · simpa [f,routeEdge,hi] using hF (old u) (inner u i) (first_leg H u i) (Or.inl ⟨hu,hi⟩)
  simpa [card_image_of_injective _ hf] using card_le_card hsub

theorem reachable_side_separates {L : ℕ} (H : SimpleGraph V) (F : Finset (Sym2 (Vertex V L))) (v : Vertex V L) :
    Separates H F {w | ((graph H L).deleteEdges (↑F : Set (Sym2 (Vertex V L)))).Reachable v w} := by
  intro u w hAdj hcross
  by_contra hn
  have he := (SimpleGraph.deleteEdges_adj.mpr ⟨hAdj,hn⟩).reachable
  rcases hcross with h|h
  · exact h.2 (h.1.trans he)
  · exact h.1 (h.2.trans he.symm)

/-- The boundary of a connected nonhub egg that contains at least two
vertices must contain the original endpoint of every included interior. -/
theorem inner_mem_forces_old {L : ℕ} (H : SimpleGraph V)
    (A : Set (Vertex V L)) (hA : ((graph H L).induce A).Connected)
    (hhub : hub∉A) {u : V} {i : Fin L} (hi : inner u i∈A)
    {b : Vertex V L} (hb : b∈A) (hne : inner u i≠b) : old u∈A := by
  let p : A := ⟨inner u i,hi⟩
  let q : A := ⟨b,hb⟩
  obtain ⟨w⟩ := hA p q
  have hn : ¬w.Nil := w.not_nil_of_ne (fun h=>hne (congrArg Subtype.val h))
  have hh : (graph H L).Adj (inner u i) w.snd.val := w.adj_snd hn
  rcases (inner_neighbors H u i w.snd.val).mp hh with h'|h'
  · exact h' ▸ w.snd.property
  · exact False.elim (hhub (h' ▸ w.snd.property))

theorem nonhub_no_old_singleton {L : ℕ} (H : SimpleGraph V)
    (A : Set (Vertex V L)) (hA : ((graph H L).induce A).Connected)
    (hhub : hub∉A) (hold : ∀ u : V,old u∉A) :
    ∃ u i,A={inner u i} := by
  obtain ⟨⟨a,ha⟩⟩ := hA.nonempty
  cases a with
  | none => exact False.elim (hhub ha)
  | some a =>
    cases a with
    | inl v => exact False.elim (hold v ha)
    | inr p =>
      refine ⟨p.1,p.2,?_⟩
      ext b
      constructor
      · intro hb
        by_contra hn
        have hne : inner p.1 p.2≠b := fun he=>hn (by simpa using he.symm)
        exact hold p.1 (inner_mem_forces_old H A hA hhub ha hb hne)
      · intro hb
        have he : b=inner p.1 p.2 := by simpa using hb
        exact he ▸ ha

theorem complement_connected_of_shape {L : ℕ} (H : SimpleGraph V) (hL : 0<L)
    (A : Set (Vertex V L)) (hhub : hub∉A)
    (hshape : ∀ u i, inner u i∈A → old u∈A) :
    ((graph H L).induce Aᶜ).Connected := by
  let z : (Aᶜ : Set (Vertex V L)) := ⟨hub,hhub⟩
  have hreach : ∀ v : (Aᶜ : Set (Vertex V L)),((graph H L).induce Aᶜ).Reachable v z := by
    rintro ⟨v,hv⟩
    cases v with
    | none => exact SimpleGraph.Reachable.rfl
    | some v =>
      cases v with
      | inr p => exact (SimpleGraph.induce_adj.mpr (second_leg H p.1 p.2)).reachable
      | inl u =>
        let i : Fin L := ⟨0,hL⟩
        let a : (Aᶜ : Set (Vertex V L)) := ⟨inner u i,fun h=>hv (hshape u i h)⟩
        have h1 : ((graph H L).induce Aᶜ).Adj ⟨old u,hv⟩ a := first_leg H u i
        have h2 : ((graph H L).induce Aᶜ).Adj a z := second_leg H u i
        exact h1.reachable.trans h2.reachable
  letI : Nonempty (Aᶜ : Set (Vertex V L)) := ⟨z⟩
  constructor
  intro u v
  exact (hreach u).trans (hreach v).symm

def oldSet {L : ℕ} (A : Set (Vertex V L)) : Set V := {u | old u∈A}
def oldFinset {L : ℕ} (A : Set (Vertex V L)) : Finset V := by
  classical exact univ.filter (fun u=>old u∈A)
@[simp] theorem oldFinset_mem {L : ℕ} (A : Set (Vertex V L)) (u : V) :
    u∈oldFinset A ↔ old u∈A := by simp [oldFinset]

def project {L : ℕ} (A : Set (Vertex V L)) (hhub : hub∉A)
    (hshape : ∀ u i,inner u i∈A → old u∈A) (a : A) : oldSet A := by
  rcases a with ⟨a,ha⟩
  cases a with
  | none => exact False.elim (hhub ha)
  | some a =>
    cases a with
    | inl u => exact ⟨u,ha⟩
    | inr p => exact ⟨p.1,hshape p.1 p.2 ha⟩

theorem project_adj_or_eq {L : ℕ} (H : SimpleGraph V)
    (A : Set (Vertex V L)) (hhub : hub∉A)
    (hshape : ∀ u i,inner u i∈A → old u∈A) (a b : A)
    (h : ((graph H L).induce A).Adj a b) :
    (H.induce (oldSet A)).Adj (project A hhub hshape a) (project A hhub hshape b) ∨
    project A hhub hshape a=project A hhub hshape b := by
  rcases a with ⟨a,ha⟩
  rcases b with ⟨b,hb⟩
  change (graph H L).Adj a b at h
  rcases h with ⟨_,hd|hd⟩
  · rcases hd with ⟨u,v,h,he,hf⟩ | ⟨u,i,he,hf⟩ | ⟨u,i,he,hf⟩
    · subst a; subst b
      exact Or.inl h
    · subst a; subst b; exact Or.inr (Subtype.ext rfl)
    · exact False.elim (hhub (hf ▸ hb))
  · rcases hd with ⟨u,v,h,he,hf⟩ | ⟨u,i,he,hf⟩ | ⟨u,i,he,hf⟩
    · subst a; subst b; exact Or.inl h.symm
    · subst a; subst b; exact Or.inr (Subtype.ext rfl)
    · exact False.elim (hhub (hf ▸ ha))

theorem oldSet_connected {L : ℕ} (H : SimpleGraph V)
    (A : Set (Vertex V L)) (hA : ((graph H L).induce A).Connected)
    (hhub : hub∉A) (hshape : ∀ u i,inner u i∈A → old u∈A)
    (hex : (oldSet A).Nonempty) : (H.induce (oldSet A)).Connected := by
  letI : Nonempty (oldSet A) := ⟨⟨hex.choose,hex.choose_spec⟩⟩
  constructor
  intro u v
  let a : A := ⟨old u.val,u.property⟩
  let b : A := ⟨old v.val,v.property⟩
  have h := (SimpleGraph.reachable_iff_reflTransGen _ _).mp (hA a b)
  have hp : ∀ {x y : A}, Relation.ReflTransGen ((graph H L).induce A).Adj x y →
      (H.induce (oldSet A)).Reachable (project A hhub hshape x) (project A hhub hshape y) := by
    intro x y hxy
    induction hxy with
    | refl => exact SimpleGraph.Reachable.rfl
    | tail h₁ h₂ ih =>
      rcases project_adj_or_eq H A hhub hshape _ _ h₂ with hg|hg
      · exact ih.trans hg.reachable
      · exact hg ▸ ih
  exact hp h

theorem egg_shape {L : ℕ} (H : SimpleGraph V)
    (A : Set (Vertex V L)) (hA : ((graph H L).induce A).Connected)
    (hhub : hub∉A) (hex : (oldSet A).Nonempty) :
    ∀ u i,inner u i∈A → old u∈A := by
  intro u i hi
  obtain ⟨v,hv⟩ := hex
  exact inner_mem_forces_old H A hA hhub hi hv (by simp [old,inner])


def cutEdges {L : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L)) : Finset (Sym2 (Vertex V L)) := by
  classical
  exact (univ.filter (fun p : Vertex V L × Vertex V L =>
    p.1∈A ∧ p.2∉A ∧ (graph H L).Adj p.1 p.2)).image (fun p=>s(p.1,p.2))

theorem cutEdges_mem {L : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L))
    (u v : Vertex V L) :
    s(u,v)∈cutEdges H A ↔ (graph H L).Adj u v ∧ (u∈A ∧ v∉A ∨ u∉A ∧ v∈A) := by
  classical
  constructor
  · intro h
    obtain ⟨⟨a,b⟩,hp,he⟩ := mem_image.mp h
    have hc := (mem_filter.mp hp).2
    change a∈A ∧ b∉A ∧ (graph H L).Adj a b at hc
    rw [Sym2.eq_iff] at he
    rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨hc.2.2,Or.inl ⟨hc.1,hc.2.1⟩⟩
    · exact ⟨hc.2.2.symm,Or.inr ⟨hc.2.1,hc.1⟩⟩
  · rintro ⟨h,ha|ha⟩
    · exact mem_image.mpr ⟨(u,v),mem_filter.mpr ⟨mem_univ _,ha.1,ha.2,h⟩,rfl⟩
    · exact mem_image.mpr ⟨(v,u),mem_filter.mpr ⟨mem_univ _,ha.2,ha.1,h.symm⟩,by simp⟩

def neighbors (H : SimpleGraph V) (u : V) : Finset V := by
  classical exact univ.filter (H.Adj u)
@[simp] theorem neighbors_mem (H : SimpleGraph V) (u v : V) :
    v∈neighbors H u ↔ H.Adj u v := by simp [neighbors]
def oldEdges {L : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L)) : Finset (Sym2 (Vertex V L)) := by
  classical
  exact (oldFinset A).biUnion (fun u => (neighbors H u).image (fun v=>s(old u,old v)))
def routeEdges {L : ℕ} (A : Set (Vertex V L)) : Finset (Sym2 (Vertex V L)) := by
  classical
  exact ((oldFinset A).product univ).image (fun p : V × Fin L =>
    routeEdge p.1 p.2 (decide (inner p.1 p.2∈A)))
theorem oldEdges_card_le {L D : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L))
    (hD : ∀ u, (neighbors H u).card≤D) :
    (oldEdges H A).card ≤ (oldFinset A).card*D := by
  classical
  unfold oldEdges
  calc
    _ ≤ ∑ u∈oldFinset A, ((neighbors H u).image (fun v=>s(old u,old v))).card := card_biUnion_le
    _ ≤ ∑ u∈oldFinset A, D := sum_le_sum (fun u _=>card_image_le.trans (hD u))
    _ = _ := by simp

theorem routeEdges_card_le {L : ℕ} (A : Set (Vertex V L)) :
    (routeEdges A).card ≤ (oldFinset A).card*L := by
  classical
  unfold routeEdges
  exact card_image_le.trans (by simp)

theorem boundary_shape_subset {L : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L))
    (hhub : hub∉A) (hshape : ∀ u i,inner u i∈A → old u∈A) :
    cutEdges H A ⊆ oldEdges H A ∪ routeEdges A := by
  classical
  intro e he
  obtain ⟨⟨a,b⟩,hp,rfl⟩ := mem_image.mp he
  have hc := (mem_filter.mp hp).2
  change a∈A ∧ b∉A ∧ (graph H L).Adj a b at hc
  obtain ⟨ha,hb,_,hd|hd⟩ := hc
  · rcases hd with ⟨u,v,h,he,hf⟩ | ⟨u,i,he,hf⟩ | ⟨u,i,he,hf⟩
    · subst a; subst b
      apply mem_union_left
      exact mem_biUnion.mpr ⟨u,(oldFinset_mem A u).2 ha,mem_image.mpr ⟨v,(neighbors_mem H u v).2 h,rfl⟩⟩
    · subst a; subst b
      apply mem_union_right
      exact mem_image.mpr ⟨(u,i),mem_product.mpr ⟨(oldFinset_mem A u).2 ha,mem_univ _⟩,by simp [routeEdge,hb]⟩
    · subst a; subst b
      apply mem_union_right
      exact mem_image.mpr ⟨(u,i),mem_product.mpr ⟨(oldFinset_mem A u).2 (hshape u i ha),mem_univ _⟩,by simp [routeEdge,ha]⟩
  · rcases hd with ⟨u,v,h,he,hf⟩ | ⟨u,i,he,hf⟩ | ⟨u,i,he,hf⟩
    · subst a; subst b
      apply mem_union_left
      exact mem_biUnion.mpr ⟨v,(oldFinset_mem A v).2 ha,mem_image.mpr ⟨u,(neighbors_mem H v u).2 h.symm,rfl⟩⟩
    · subst a; subst b
      exact False.elim (hb (hshape u i ha))
    · subst a; subst b
      exact False.elim (hhub ha)

theorem boundary_card_le {L D : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L))
    (hhub : hub∉A) (hshape : ∀ u i,inner u i∈A → old u∈A)
    (hD : ∀ u, (neighbors H u).card≤D) :
    (cutEdges H A).card ≤ (oldFinset A).card*(L+D) := by
  classical
  calc
    _ ≤ (oldEdges H A ∪ routeEdges A).card := card_le_card (boundary_shape_subset H A hhub hshape)
    _ ≤ (oldEdges H A).card+(routeEdges A).card := card_union_le _ _
    _ ≤ (oldFinset A).card*D+(oldFinset A).card*L := Nat.add_le_add (oldEdges_card_le H A hD) (routeEdges_card_le A)
    _ = _ := by ring

theorem singleton_cut_card_le {L : ℕ} (H : SimpleGraph V) (u : V) (i : Fin L) :
    (cutEdges H {inner u i}).card≤2 := by
  classical
  let F : Finset (Sym2 (Vertex V L)) := {s(inner u i,old u),s(inner u i,hub)}
  have hsub : cutEdges H {inner u i} ⊆ F := by
    intro e he
    induction e using Sym2.inductionOn with
    | _ a b =>
      have hc := (cutEdges_mem H {inner u i} a b).1 he
      rcases hc.2 with ha|hb
      · have he' : a=inner u i := ha.1
        subst a
        rcases (inner_neighbors H u i b).mp hc.1 with rfl|rfl <;> simp [F]
      · have he' : b=inner u i := hb.2
        subst b
        rcases (inner_neighbors H u i a).mp hc.1.symm with rfl|rfl <;> simp [F,Sym2.eq_swap]
  exact (card_le_card hsub).trans (by simp [F]; exact card_insert_le _ _)

theorem singleton_complement_connected {L : ℕ} (H : SimpleGraph V) (hL : 2≤L) (u : V) (i : Fin L) :
    ((graph H L).induce ({inner u i} : Set (Vertex V L))ᶜ).Connected := by
  let A : Set (Vertex V L) := ({inner u i} : Set (Vertex V L))ᶜ
  let z : A := ⟨hub,by simp [hub,inner,A]⟩
  have hreach : ∀ v : A,((graph H L).induce A).Reachable v z := by
    rintro ⟨v,hv⟩
    cases v with
    | none => exact SimpleGraph.Reachable.rfl
    | some v =>
      cases v with
      | inr p => exact (SimpleGraph.induce_adj.mpr (second_leg H p.1 p.2)).reachable
      | inl v =>
        let j : Fin L := if i.val=0 then ⟨1,by omega⟩ else ⟨0,by omega⟩
        have hj : j≠i := by
          intro h
          have he := congrArg Fin.val h
          dsimp [j] at he
          split at he <;> simp_all
        let a : A := ⟨inner v j,by simp [A,hj]⟩
        have h1 : ((graph H L).induce A).Adj ⟨old v,hv⟩ a := first_leg H v j
        have h2 : ((graph H L).induce A).Adj a z := second_leg H v j
        exact h1.reachable.trans h2.reachable
  letI : Nonempty A := ⟨z⟩
  constructor
  intro a b
  exact (hreach a).trans (hreach b).symm

/-- Deleting every crossing edge leaves exactly the two connected sides.
We state this as actual reachability iff equality of side membership. -/
theorem exact_two_components {L : ℕ} (H : SimpleGraph V) (A : Set (Vertex V L))
    (hA : ((graph H L).induce A).Connected)
    (hAc : ((graph H L).induce Aᶜ).Connected) (u v : Vertex V L) :
    ((graph H L).deleteEdges (↑(cutEdges H A) : Set (Sym2 (Vertex V L)))).Reachable u v ↔
      (u∈A ↔ v∈A) := by
  classical
  let G := (graph H L).deleteEdges (↑(cutEdges H A) : Set (Sym2 (Vertex V L)))
  constructor
  · intro h
    have h' := (SimpleGraph.reachable_iff_reflTransGen _ _).mp h
    induction h' with
    | refl => rfl
    | tail h₁ h₂ ih =>
      apply (ih ((SimpleGraph.reachable_iff_reflTransGen _ _).2 h₁)).trans
      have hh := SimpleGraph.deleteEdges_adj.mp h₂
      by_contra hn
      apply hh.2
      apply (cutEdges_mem H A _ _).2
      exact ⟨hh.1,by tauto⟩
  · intro he
    by_cases hu : u∈A
    · let hom : (graph H L).induce A →g G := {
        toFun := Subtype.val
        map_rel' := by
          intro a b hab
          exact SimpleGraph.deleteEdges_adj.mpr ⟨hab,fun h=>by
            rcases ((cutEdges_mem H A _ _).1 h).2 with hc|hc
            · exact hc.2 b.property
            · exact hc.1 a.property⟩}
      exact (hA ⟨u,hu⟩ ⟨v,he.mp hu⟩).map hom
    · have hv := fun hh=>hu (he.mpr hh)
      let hom : (graph H L).induce Aᶜ →g G := {
        toFun := Subtype.val
        map_rel' := by
          intro a b hab
          exact SimpleGraph.deleteEdges_adj.mpr ⟨hab,fun h=>by
            rcases ((cutEdges_mem H A _ _).1 h).2 with hc|hc
            · exact a.property hc.1
            · exact b.property hc.2⟩}
      exact (hAc ⟨u,hu⟩ ⟨v,hv⟩).map hom

/-- Exact source-order certificate for K labelled vertex-disjoint eggs:
all eggs connected and every deletion with exactly two components
separating two eggs has at least K edges. -/
def OrderCertificate {L K : ℕ} (H : SimpleGraph V)
    (E : Fin K → Set (Vertex V L)) : Prop :=
  (∀ i,((graph H L).induce (E i)).Connected) ∧
  (∀ i j,i≠j → Disjoint (E i) (E j)) ∧
  ∀ (F : Finset (Sym2 (Vertex V L))) (S : Set (Vertex V L)),
    (∀ u v,((graph H L).deleteEdges (↑F : Set (Sym2 (Vertex V L)))).Reachable u v ↔ (u∈S ↔ v∈S)) →
    (∃ i j,i≠j ∧ E i⊆S ∧ E j⊆Sᶜ) → K≤F.card

theorem nonhub_egg_large {L K t D : ℕ} (H : SimpleGraph V)
    (hL : 2≤L) (hK : 3≤K) (hgap : (t-1)*(L+D)<K) (ht : 1≤t)
    (hD : ∀ u, (neighbors H u).card≤D)
    (E : Fin K → Set (Vertex V L)) (hE : OrderCertificate H E)
    (i : Fin K) (hi : hub∉E i) :
    (H.induce (oldSet (E i))).Connected ∧ t≤(oldFinset (E i)).card := by
  classical
  let j : Fin K := if i.val=0 then ⟨1,by omega⟩ else ⟨0,by omega⟩
  have hj : j≠i := by
    intro he
    have h := congrArg Fin.val he
    dsimp [j] at h
    split at h <;> simp_all
  have hdis : E j⊆(E i)ᶜ := by
    intro u hu hv
    exact Set.disjoint_left.mp (hE.2.1 i j hj.symm) hv hu
  by_cases hex : (oldSet (E i)).Nonempty
  · have hs := egg_shape H (E i) (hE.1 i) hi hex
    refine ⟨oldSet_connected H (E i) (hE.1 i) hi hs hex,?_⟩
    have hcomp := complement_connected_of_shape H (by omega) (E i) hi hs
    have hk := hE.2.2 (cutEdges H (E i)) (E i)
      (exact_two_components H (E i) (hE.1 i) hcomp) ⟨i,j,hj.symm,(fun _ h=>h),hdis⟩
    have hbound := boundary_card_le H (E i) hi hs hD
    by_contra! hn
    have hh : (oldFinset (E i)).card≤t-1 := by omega
    have hm := Nat.mul_le_mul_right (L+D) hh
    omega
  · have hn : ∀ u : V,old u∉E i := fun u hu=>hex ⟨u,hu⟩
    obtain ⟨u,l,he⟩ := nonhub_no_old_singleton H (E i) (hE.1 i) hi hn
    have hcomp : ((graph H L).induce (E i)ᶜ).Connected := by
      rw [he]; exact singleton_complement_connected H hL u l
    have hk := hE.2.2 (cutEdges H (E i)) (E i)
      (exact_two_components H (E i) (hE.1 i) hcomp) ⟨i,j,hj.symm,(fun _ h=>h),hdis⟩
    have hbound := singleton_cut_card_le H u l
    rw [←he] at hbound
    omega

open scoped Classical in
theorem nonhub_index_count {L K : ℕ} (E : Fin K → Set (Vertex V L))
    (hE : ∀ i j,i≠j → Disjoint (E i) (E j)) :
    K-1≤(univ.filter (fun i=>hub∉E i)).card := by
  classical
  let B := (univ : Finset (Fin K)).filter (fun i=>hub∈E i)
  have hc : B.card≤1 := by
    apply card_le_one.mpr
    intro a ha b hb
    by_contra hn
    exact Set.disjoint_left.mp (hE a b hn) (mem_filter.mp ha).2 (mem_filter.mp hb).2
  have H := card_filter_add_card_filter_not (s:=(univ : Finset (Fin K))) (fun i=>hub∈E i)
  change B.card+_=_ at H
  simp only [card_univ,Fintype.card_fin] at H
  omega

/-- Necessity half of source transfer, as an explicit packing of at least
K−1 connected old sets each of size at least t. -/
theorem actual_packing_necessary {L K t D : ℕ} (H : SimpleGraph V)
    (hL : 2≤L) (hK : 3≤K) (hgap : (t-1)*(L+D)<K) (ht : 1≤t)
    (hD : ∀ u, (neighbors H u).card≤D)
    (E : Fin K → Set (Vertex V L)) (hE : OrderCertificate H E) :
    ∃ I : Finset (Fin K), K-1≤I.card ∧
      (∀ i∈I,(H.induce (oldSet (E i))).Connected ∧ t≤(oldFinset (E i)).card) ∧
      ∀ i∈I,∀ j∈I,i≠j → Disjoint (oldSet (E i)) (oldSet (E j)) := by
  classical
  refine ⟨univ.filter (fun i=>hub∉E i),nonhub_index_count E hE.2.1,?_,?_⟩
  · intro i hi
    exact nonhub_egg_large H hL hK hgap ht hD E hE i (mem_filter.mp hi).2
  · intro i hi j hj hne
    apply Set.disjoint_left.mpr
    intro u hu hv
    exact Set.disjoint_left.mp (hE.2.1 i j hne) hu hv

def oldLift {L : ℕ} (R : Finset V) : Set (Vertex V L) := {a | ∃ u∈R,a=old u}
theorem lift_connected {L : ℕ} (H : SimpleGraph V) (R : Finset V)
    (hR : (H.induce (↑R : Set V)).Connected) :
    ((graph H L).induce (oldLift R)).Connected := by
  let f : (↑R : Set V) → (oldLift R : Set (Vertex V L)) := fun u=>⟨old u.val,u.val,u.property,rfl⟩
  let hom : (H.induce (↑R : Set V)) →g ((graph H L).induce (oldLift R)) := {
    toFun := f
    map_rel' := fun h=>old_adj H h }
  letI : Nonempty (oldLift R : Set (Vertex V L)) := ⟨f (Classical.choice hR.nonempty)⟩
  constructor
  intro a b
  obtain ⟨u,hu,he⟩ := a.property
  obtain ⟨v,hv,hf⟩ := b.property
  have ha : a=f ⟨u,hu⟩ := Subtype.ext he
  have hb : b=f ⟨v,hv⟩ := Subtype.ext hf
  rw [ha,hb]
  exact (hR ⟨u,hu⟩ ⟨v,hv⟩).map hom

def family {L K : ℕ} (R : Fin K → Finset V) : Fin (K+1) → Set (Vertex V L) :=
  Fin.cases {hub} (fun i=>oldLift (R i))

theorem family_connected {L K : ℕ} (H : SimpleGraph V) (R : Fin K → Finset V)
    (hR : ∀ i,(H.induce (↑(R i) : Set V)).Connected) :
    ∀ i,((graph H L).induce (family R i)).Connected := by
  intro i
  refine Fin.cases ?_ (fun j=>lift_connected H (R j) (hR j)) i
  change ((graph H L).induce ({hub} : Set (Vertex V L))).Connected
  letI : Nonempty ({hub} : Set (Vertex V L)) := ⟨⟨hub,rfl⟩⟩
  constructor
  intro a b
  have he : a=b := Subtype.ext (a.property.trans b.property.symm)
  exact he ▸ SimpleGraph.Reachable.rfl

theorem family_disjoint {L K : ℕ} (R : Fin K → Finset V)
    (hR : ∀ i j,i≠j → Disjoint (R i) (R j)) :
    ∀ i j : Fin (K+1),i≠j → Disjoint (family (L:=L) R i) (family R j) := by
  intro i j
  refine Fin.cases ?_ (fun a=>?_) i
  · refine Fin.cases (fun hn=>False.elim (hn rfl)) (fun b _=>?_) j
    apply Set.disjoint_left.mpr
    intro v hv h
    change v=hub at hv
    obtain ⟨u,hu,he⟩ := h
    subst v
    simp [hub,old] at he
  · refine Fin.cases (fun _=>?_) (fun b hn=>?_) j
    · apply Set.disjoint_left.mpr
      intro v h hv
      change v=hub at hv
      obtain ⟨u,hu,he⟩ := h
      subst v
      simp [hub,old] at he
    · apply Set.disjoint_left.mpr
      intro v hv hw
      obtain ⟨u,hu,he⟩ := hv
      obtain ⟨w,hw,hf⟩ := hw
      have h : u=w := old_inj.mp (he.symm.trans hf)
      subst w
      exact Finset.disjoint_left.mp (hR a b (fun e=>hn (congrArg Fin.succ e))) hu hw

theorem family_side_lower {L K t : ℕ} (H : SimpleGraph V) (R : Fin K → Finset V)
    (hsize : ∀ i,t≤(R i).card) (F : Finset (Sym2 (Vertex V L))) (S : Set (Vertex V L))
    (hF : Separates H F S) (hhub : hub∉S)
    (i : Fin (K+1)) (hi : family R i⊆S) : t*L≤F.card := by
  refine Fin.cases ?_ (fun j=>?_) i hi
  · intro h
    exact False.elim (hhub (h rfl))
  · intro h
    exact (Nat.mul_le_mul_right L (hsize j)).trans
      (egg_cut_lower H F S hF hhub (R j) (fun u hu=>h ⟨u,hu,rfl⟩))

/-- Sufficiency half of the source transfer for two-edge bundles, with
the exact actual deleted graph and literal two-component egg-cut. -/
theorem actual_packing_sufficient {L K t : ℕ} (H : SimpleGraph V)
    (R : Fin K → Finset V)
    (hR : ∀ i,(H.induce (↑(R i) : Set V)).Connected)
    (hdis : ∀ i j,i≠j → Disjoint (R i) (R j))
    (hsize : ∀ i,t≤(R i).card) (hk : K+1≤t*L) :
    OrderCertificate H (family (L:=L) R) := by
  refine ⟨family_connected H R hR,family_disjoint R hdis,?_⟩
  intro F S hf he
  obtain ⟨i,j,hne,hi,hj⟩ := he
  have hF : Separates H F S := by
    intro a b hab hc
    by_contra hn
    have hr := (SimpleGraph.deleteEdges_adj.mpr ⟨hab,hn⟩).reachable
    have hh := (hf a b).1 hr
    tauto
  by_cases hz : hub∈S
  · have hc : Separates H F Sᶜ := by
      intro a b hab hc
      apply hF a b hab
      change (¬a∈S ∧ ¬¬b∈S ∨ ¬¬a∈S ∧ ¬b∈S) at hc
      tauto
    exact hk.trans (family_side_lower H R hsize F Sᶜ hc (fun hh=>hh hz) j hj)
  · exact hk.trans (family_side_lower H R hsize F S hF hz i hi)

/-- Complete source packing equivalence for the actual simple two-edge
bundle graph. Packing uses connected sets of at least t vertices. -/
theorem two_edge_bundle_transfer {L K t D : ℕ} (H : SimpleGraph V)
    (hL : 2≤L) (hK : 3≤K+1) (hgap : (t-1)*(L+D)<K+1) (ht : 1≤t)
    (hupper : K+1≤t*L) (hD : ∀ u,(neighbors H u).card≤D) :
    (∃ E : Fin (K+1) → Set (Vertex V L),OrderCertificate H E) ↔
    ∃ R : Fin K → Finset V,
      (∀ i,(H.induce (↑(R i) : Set V)).Connected) ∧
      (∀ i j,i≠j → Disjoint (R i) (R j)) ∧ (∀ i,t≤(R i).card) := by
  classical
  constructor
  · rintro ⟨E,hE⟩
    obtain ⟨I,hcard,hconn,hdis⟩ := actual_packing_necessary H hL hK hgap ht hD E hE
    obtain ⟨J,hJ,hJcard⟩ := exists_subset_card_eq (s:=I) (n:=K) (by omega)
    let e : (↑J : Set (Fin (K+1))) ≃ Fin K :=
      Fintype.equivFinOfCardEq (by simpa using hJcard)
    let R : Fin K → Finset V := fun i=>oldFinset (E (e.symm i).val)
    have hmem : ∀ i : Fin K,(e.symm i).val∈I := fun i=>hJ (e.symm i).property
    have hsets : ∀ i : Fin K,(↑(R i) : Set V)=oldSet (E (e.symm i).val) := by
      intro i
      ext u
      exact oldFinset_mem _ _
    refine ⟨R,?_,?_,?_⟩
    · intro i
      rw [hsets i]
      exact (hconn _ (hmem i)).1
    · intro i j hij
      apply Finset.disjoint_left.mpr
      intro u hu hv
      have hne : (e.symm i).val≠(e.symm j).val := fun h=>hij (e.symm.injective (Subtype.ext h))
      exact Set.disjoint_left.mp (hdis _ (hmem i) _ (hmem j) hne) ((oldFinset_mem _ _).1 hu) ((oldFinset_mem _ _).1 hv)
    · intro i
      exact (hconn _ (hmem i)).2
  · rintro ⟨R,hR,hdis,hsize⟩
    exact ⟨family R,actual_packing_sufficient H R hR hdis hsize hupper⟩

/-- The hitting number of the K disjoint induced connected eggs is
exactly K, including all actual vertices of the bundle graph. -/
theorem actual_hitting_number {L K : ℕ} (H : SimpleGraph V)
    (E : Fin K → Set (Vertex V L)) (hE : OrderCertificate H E) :
    (∀ T : Finset (Vertex V L), (∀ i,∃ v∈T,v∈E i) → K≤T.card) ∧
    ∃ T : Finset (Vertex V L), T.card=K ∧ (∀ i,∃ v∈T,v∈E i) := by
  classical
  constructor
  · intro T hT
    choose f hmem hEgg using hT
    have hinj : Function.Injective f := by
      intro i j he
      by_contra hn
      exact Set.disjoint_left.mp (hE.2.1 i j hn) (hEgg i) (he.symm ▸ hEgg j)
    have hsub : (univ.image f)⊆T := by
      intro x hx
      obtain ⟨i,_,rfl⟩ := mem_image.mp hx
      exact hmem i
    simpa [card_image_of_injective _ hinj] using card_le_card hsub
  · let f : Fin K → Vertex V L := fun i=>(Classical.choice (hE.1 i).nonempty).val
    have hf : ∀ i,f i∈E i := fun i=>(Classical.choice (hE.1 i).nonempty).property
    have hinj : Function.Injective f := by
      intro i j he
      by_contra hn
      exact Set.disjoint_left.mp (hE.2.1 i j hn) (hf i) (he.symm ▸ hf j)
    refine ⟨univ.image f,by simp [card_image_of_injective _ hinj],?_⟩
    intro i
    exact ⟨f i,mem_image.mpr ⟨i,mem_univ _,rfl⟩,hf i⟩
#print axioms old_inj
#print axioms inner_inj
#print axioms first_leg
#print axioms second_leg
#print axioms old_adj
#print axioms inner_neighbors
#print axioms graph_connected
#print axioms routeEdge_inj
#print axioms egg_cut_lower
#print axioms reachable_side_separates
#print axioms inner_mem_forces_old
#print axioms nonhub_no_old_singleton
#print axioms complement_connected_of_shape
#print axioms oldFinset_mem
#print axioms project_adj_or_eq
#print axioms oldSet_connected
#print axioms egg_shape
#print axioms cutEdges_mem
#print axioms neighbors_mem
#print axioms oldEdges_card_le
#print axioms routeEdges_card_le
#print axioms boundary_shape_subset
#print axioms boundary_card_le
#print axioms singleton_cut_card_le
#print axioms singleton_complement_connected
#print axioms exact_two_components
#print axioms nonhub_egg_large
#print axioms nonhub_index_count
#print axioms actual_packing_necessary
#print axioms lift_connected
#print axioms family_connected
#print axioms family_disjoint
#print axioms family_side_lower
#print axioms actual_packing_sufficient
#print axioms two_edge_bundle_transfer
#print axioms actual_hitting_number
end DisjointBundle








