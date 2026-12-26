import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.Sum
import Mathlib.Combinatorics.SimpleGraph.Clique

namespace ForcedBipartite

open SimpleGraph

variable {V A C : Type*}

/-- Local definition of triangle-freeness, with looplessness built into SimpleGraph. -/
def TriangleFree (H : SimpleGraph V) : Prop :=
  ∀ ⦃x y z : V⦄, H.Adj x y → H.Adj x z → ¬ H.Adj y z

/-- Genuine shortest-distance two, including disconnected pairs via extended distance. -/
def IsRoot (H G : SimpleGraph V) : Prop :=
  ∀ x y, G.Adj x y ↔ H.edist x y = 2

theorem root_adj_iff (H G : SimpleGraph V) (hr : IsRoot H G)
    (ht : TriangleFree H) (x y : V) :
    G.Adj x y ↔ x ≠ y ∧ ∃ z, H.Adj x z ∧ H.Adj y z := by
  rw [hr, H.edist_eq_two_iff]
  constructor
  · rintro ⟨hxy, _, z, hz⟩
    exact ⟨hxy, z, H.mem_commonNeighbors.mp hz⟩
  · rintro ⟨hxy, z, hx, hy⟩
    exact ⟨hxy, ht hx.symm hy.symm, z, H.mem_commonNeighbors.mpr ⟨hx, hy⟩⟩

theorem root_disjoint (H G : SimpleGraph V) (hr : IsRoot H G)
    {x y : V} (h : G.Adj x y) : ¬ H.Adj x y :=
  ((H.edist_eq_two_iff.mp ((hr x y).mp h))).2.1

def target (G : SimpleGraph A) (C : Type*) : SimpleGraph (A ⊕ C) := G.sum ⊤

def CrossOnly (H : SimpleGraph (A ⊕ C)) : Prop :=
  (∀ a b : A, ¬ H.Adj (.inl a) (.inl b)) ∧
  (∀ c d : C, ¬ H.Adj (.inr c) (.inr d))

theorem cross_triangleFree (H : SimpleGraph (A ⊕ C)) (h : CrossOnly H) :
    TriangleFree H := by
  intro x y z hxy hxz hyz
  cases x <;> cases y <;> cases z <;> exact
    (by first | exact h.1 _ _ hxy | exact h.1 _ _ hxz | exact h.1 _ _ hyz |
                exact h.2 _ _ hxy | exact h.2 _ _ hxz | exact h.2 _ _ hyz)

theorem right_independent (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hr : IsRoot H (target G C)) (c d : C) :
    ¬ H.Adj (.inr c) (.inr d) := by
  by_cases he : c = d
  · subst d
    exact H.irrefl
  · apply root_disjoint H (target G C) hr
    change (⊤ : SimpleGraph C).Adj c d
    simpa using he

theorem cross_seed (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hr : IsRoot H (target G C)) (ht : TriangleFree H)
    (c d : C) (hne : c ≠ d) :
    ∃ a : A, ∃ c : C, H.Adj (.inl a) (.inr c) := by
  have hcd : (target G C).Adj (.inr c) (.inr d) := by
    change (⊤ : SimpleGraph C).Adj c d
    simpa using hne
  obtain ⟨_, z, hc, hd⟩ := (root_adj_iff H (target G C) hr ht _ _).mp hcd
  cases z with
  | inl a => exact ⟨a, c, hc.symm⟩
  | inr e => exact False.elim (right_independent G H hr c e hc)

theorem seed_left_independent (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hr : IsRoot H (target G C)) (ht : TriangleFree H)
    {a : A} {c : C} (hc : H.Adj (.inl a) (.inr c)) (b : A) :
    ¬ H.Adj (.inl a) (.inl b) := by
  intro hb
  have bad : (target G C).Adj (.inr c) (.inl b) :=
    (root_adj_iff H (target G C) hr ht _ _).mpr
      ⟨by simp, .inl a, hc.symm, hb.symm⟩
  simp [target, SimpleGraph.sum] at bad

theorem seed_propagates (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hr : IsRoot H (target G C)) (ht : TriangleFree H)
    {a b : A} (hab : G.Adj a b) (ha : ∃ c : C, H.Adj (.inl a) (.inr c)) :
    ∃ c : C, H.Adj (.inl b) (.inr c) := by
  obtain ⟨c, hc⟩ := ha
  have hg : (target G C).Adj (.inl a) (.inl b) := hab
  obtain ⟨_, z, hz, hb⟩ := (root_adj_iff H (target G C) hr ht _ _).mp hg
  cases z with
  | inl e => exact False.elim (seed_left_independent G H hr ht hc e hz)
  | inr e => exact ⟨e, hb⟩

theorem seed_along_walk (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hr : IsRoot H (target G C)) (ht : TriangleFree H)
    {a b : A} (p : G.Walk a b)
    (ha : ∃ c : C, H.Adj (.inl a) (.inr c)) :
    ∃ c : C, H.Adj (.inl b) (.inr c) := by
  induction p with
  | nil => exact ha
  | cons hadj p ih =>
    exact ih (seed_propagates G H hr ht hadj ha)

/-- All roots of a connected graph disjoint union a complete component of size
at least two are forced bipartite along those very parts if triangle-free. -/
theorem forced_bipartite (G : SimpleGraph A) (H : SimpleGraph (A ⊕ C))
    (hG : G.Preconnected) (hr : IsRoot H (target G C)) (ht : TriangleFree H)
    (hc : ∃ c d : C, c ≠ d) : CrossOnly H := by
  obtain ⟨c,d,hcd⟩ := hc
  obtain ⟨a,e,ha⟩ := cross_seed G H hr ht c d hcd
  refine ⟨?_, right_independent G H hr⟩
  intro b b'
  obtain ⟨p⟩ := hG a b
  obtain ⟨f,hf⟩ := seed_along_walk G H hr ht p ⟨e,ha⟩
  exact seed_left_independent G H hr ht hf b'

#print axioms root_adj_iff
#print axioms root_disjoint
#print axioms cross_triangleFree
#print axioms right_independent
#print axioms cross_seed
#print axioms seed_left_independent
#print axioms seed_propagates
#print axioms seed_along_walk
#print axioms forced_bipartite

/-- Join one universal vertex to F, modelled by none. -/
def universalJoin (F : SimpleGraph A) : SimpleGraph (Option A) where
  Adj
    | none, none => False
    | some x, some y => F.Adj x y
    | _, _ => True
  symm := by intro x y h; cases x <;> cases y <;> first | exact h | exact h.symm
  loopless := ⟨fun x => by cases x <;> first | exact id | exact F.irrefl⟩

theorem universal_preconnected (F : SimpleGraph A) :
    (universalJoin F).Preconnected := by
  intro x y
  have hx : (universalJoin F).Reachable x none := by
    cases x with
    | none => exact ⟨.nil⟩
    | some a => exact ⟨.cons (show (universalJoin F).Adj (some a) none from trivial) .nil⟩
  have hy : (universalJoin F).Reachable none y := by
    cases y with
    | none => exact ⟨.nil⟩
    | some a => exact ⟨.cons (show (universalJoin F).Adj none (some a) from trivial) .nil⟩
  exact hx.trans hy

/-- An edge clique cover indexed by C. Empty sets are legitimate padding. -/
def EdgeCliqueCover (F : SimpleGraph A) (C : Type*) : Prop :=
  ∃ B : C → A → Prop,
    (∀ c x y, x ≠ y → B c x → B c y → F.Adj x y) ∧
    (∀ x y, F.Adj x y → ∃ c, B c x ∧ B c y)

/-- Actual bipartite incidence construction, universal left vertex attached to
all right vertices, and the remaining cross edges exactly the clique labels. -/
def incidence (B : C → A → Prop) : SimpleGraph (Option A ⊕ C) where
  Adj
    | .inl none, .inr _ => True
    | .inr _, .inl none => True
    | .inl (some a), .inr c => B c a
    | .inr c, .inl (some a) => B c a
    | _, _ => False
  symm := by
    intro x y h
    cases x with
    | inl x =>
      cases y with
      | inl y => cases x <;> cases y <;> exact h
      | inr y => cases x <;> exact h
    | inr x => cases y with
      | inl y => cases y <;> exact h
      | inr y => exact h
  loopless := ⟨fun x => by cases x with | inl x => cases x <;> exact id | inr x => exact id⟩

theorem incidence_cross (B : C → A → Prop) : CrossOnly (incidence B) := by
  constructor
  · intro a b
    cases a <;> cases b <;> exact id
  · intro c d
    exact id

theorem incidence_left_adj (B : C → A → Prop) (x : Option A) (c : C) :
    (incidence B).Adj (.inl x) (.inr c) ↔
      (match x with | none => True | some a => B c a) := by cases x <;> rfl

theorem incidence_right_adj (B : C → A → Prop) (x : Option A) (c : C) :
    (incidence B).Adj (.inr c) (.inl x) ↔
      (match x with | none => True | some a => B c a) := by cases x <;> rfl

theorem incidence_common_left (B : C → A → Prop) (x y : Option A) :
    (∃ z, (incidence B).Adj (.inl x) z ∧ (incidence B).Adj (.inl y) z) ↔
    ∃ c : C, (incidence B).Adj (.inl x) (.inr c) ∧
      (incidence B).Adj (.inl y) (.inr c) := by
  constructor
  · rintro ⟨z,hx,hy⟩
    cases z with
    | inl z => exact False.elim ((incidence_cross B).1 x z hx)
    | inr c => exact ⟨c,hx,hy⟩
  · rintro ⟨c,hx,hy⟩
    exact ⟨.inr c,hx,hy⟩

theorem incidence_common_cross (B : C → A → Prop) (x : Option A) (c : C) :
    ¬ (∃ z, (incidence B).Adj (.inl x) z ∧ (incidence B).Adj (.inr c) z) := by
  rintro ⟨z,hx,hc⟩
  cases z with
  | inl z => exact (incidence_cross B).1 x z hx
  | inr z => exact (incidence_cross B).2 c z hc

theorem incidence_edist_iff (B : C → A → Prop) (x y : Option A ⊕ C) :
    (incidence B).edist x y = 2 ↔
      x ≠ y ∧ ∃ z, (incidence B).Adj x z ∧ (incidence B).Adj y z := by
  rw [(incidence B).edist_eq_two_iff]
  have ht := cross_triangleFree (incidence B) (incidence_cross B)
  constructor
  · rintro ⟨hne,_,z,hz⟩
    exact ⟨hne,z,(incidence B).mem_commonNeighbors.mp hz⟩
  · rintro ⟨hne,z,hxz,hyz⟩
    exact ⟨hne,ht hxz.symm hyz.symm,z,(incidence B).mem_commonNeighbors.mpr ⟨hxz,hyz⟩⟩

theorem cover_incidence_root (F : SimpleGraph A) (B : C → A → Prop)
    (hcl : ∀ c x y, x ≠ y → B c x → B c y → F.Adj x y)
    (hcov : ∀ x y, F.Adj x y → ∃ c, B c x ∧ B c y)
    (hnoiso : ∀ x, ∃ y, F.Adj x y) :
    IsRoot (incidence B) (target (universalJoin F) C) := by
  intro u v
  rw [incidence_edist_iff]
  cases u with
  | inl x =>
    cases v with
    | inl y =>
      rw [incidence_common_left]
      simp only [incidence_left_adj]
      cases x with
      | none =>
        cases y with
        | none => simp [target, SimpleGraph.sum, universalJoin]
        | some y =>
          obtain ⟨z,hz⟩ := hnoiso y
          obtain ⟨c,hc,_⟩ := hcov y z hz
          simp [target, SimpleGraph.sum, universalJoin]
          exact ⟨c,hc⟩
      | some x =>
        cases y with
        | none =>
          obtain ⟨z,hz⟩ := hnoiso x
          obtain ⟨c,hc,_⟩ := hcov x z hz
          simp [target, SimpleGraph.sum, universalJoin]
          exact ⟨c,hc⟩
        | some y =>
          change F.Adj x y ↔ Sum.inl (some x) ≠ Sum.inl (some y) ∧ ∃ c, B c x ∧ B c y
          constructor
          · intro h
            exact ⟨by simpa using h.ne, hcov x y h⟩
          · rintro ⟨hne,c,hx,hy⟩
            exact hcl c x y (by simpa using hne) hx hy
    | inr c =>
      constructor
      · intro h
        simp [target, SimpleGraph.sum] at h
      · rintro ⟨_,hz⟩
        exact (incidence_common_cross B x c hz).elim
  | inr c =>
    cases v with
    | inl x =>
      constructor
      · intro h
        simp [target, SimpleGraph.sum] at h
      · rintro ⟨_,z,hc,hx⟩
        exact (incidence_common_cross B x c ⟨z,hx,hc⟩).elim
    | inr d =>
      change c ≠ d ↔ Sum.inr c ≠ Sum.inr d ∧
        ∃ z, (incidence B).Adj (.inr c) z ∧ (incidence B).Adj (.inr d) z
      constructor
      · intro h
        exact ⟨by simpa using h, .inl none, trivial, trivial⟩
      · rintro ⟨h,_⟩
        simpa using h

theorem root_gives_cover (F : SimpleGraph A) (H : SimpleGraph (Option A ⊕ C))
    (hr : IsRoot H (target (universalJoin F) C)) (ht : TriangleFree H)
    (hc : ∃ c d : C, c ≠ d) : EdgeCliqueCover F C := by
  have hb := forced_bipartite (universalJoin F) H (universal_preconnected F) hr ht hc
  let B : C → A → Prop := fun c x => H.Adj (.inl (some x)) (.inr c)
  refine ⟨B,?_,?_⟩
  · intro c x y hne hx hy
    have h := (root_adj_iff H (target (universalJoin F) C) hr ht
      (.inl (some x)) (.inl (some y))).mpr ⟨by simpa using hne,.inr c,hx,hy⟩
    exact h
  · intro x y hxy
    have hg : (target (universalJoin F) C).Adj (.inl (some x)) (.inl (some y)) := hxy
    obtain ⟨_,z,hx,hy⟩ := (root_adj_iff H (target (universalJoin F) C) hr ht _ _).mp hg
    cases z with
    | inl a => exact False.elim (hb.1 _ _ hx)
    | inr c => exact ⟨c,hx,hy⟩

/-- Full graph-theoretic many-one equivalence of the source reduction, with
arbitrary clique-index type; on finite C this is an at-most-|C| clique cover.
No isolated vertices in F, and at least two labels in C. -/
theorem ecc_iff_triangleFree_root (F : SimpleGraph A)
    (hnoiso : ∀ x, ∃ y, F.Adj x y) (hc : ∃ c d : C, c ≠ d) :
    EdgeCliqueCover F C ↔
      ∃ H : SimpleGraph (Option A ⊕ C),
        TriangleFree H ∧ IsRoot H (target (universalJoin F) C) := by
  constructor
  · rintro ⟨B,hcl,hcov⟩
    exact ⟨incidence B,cross_triangleFree _ (incidence_cross B),
      cover_incidence_root F B hcl hcov hnoiso⟩
  · rintro ⟨H,ht,hr⟩
    exact root_gives_cover F H hr ht hc

#print axioms universal_preconnected
#print axioms incidence_cross
#print axioms incidence_common_left
#print axioms incidence_common_cross
#print axioms incidence_edist_iff
#print axioms cover_incidence_root
#print axioms root_gives_cover
#print axioms ecc_iff_triangleFree_root

/-- Fixed YES and NO instances of the same promised form. -/
theorem complete_graph_cover (A C : Type*) [Nonempty C] :
    EdgeCliqueCover (⊤ : SimpleGraph A) C := by
  refine ⟨fun _ _ => True,?_,?_⟩
  · intro c x y hne _ _
    simpa using hne
  · intro x y h
    exact ⟨Classical.choice inferInstance,trivial,trivial⟩

theorem fixedYes :
    ∃ H : SimpleGraph (Option (Fin 2) ⊕ Fin 2),
      TriangleFree H ∧ IsRoot H (target (universalJoin (⊤ : SimpleGraph (Fin 2))) (Fin 2)) := by
  apply (ecc_iff_triangleFree_root (C:=Fin 2) (⊤ : SimpleGraph (Fin 2)) ?_ ?_).mp
    (complete_graph_cover (Fin 2) (Fin 2))
  · intro x
    refine ⟨1-x,?_⟩
    change x ≠ 1-x
    omega
  · exact ⟨0,1,by decide⟩

def matchingThree : SimpleGraph (Fin 3 × Bool) where
  Adj x y := x.1 = y.1 ∧ x.2 ≠ y.2
  symm := by intro x y h; exact ⟨h.1.symm,Ne.symm h.2⟩
  loopless := ⟨fun _ h => h.2 rfl⟩

theorem matching_no_isolates : ∀ x, ∃ y, matchingThree.Adj x y := by
  rintro ⟨i,b⟩
  refine ⟨(i,!b),rfl,?_⟩
  change b ≠ !b
  cases b <;> decide

theorem matching_three_not_cover_two : ¬ EdgeCliqueCover matchingThree (Fin 2) := by
  rintro ⟨B,hcl,hcov⟩
  have hc (i : Fin 3) : ∃ c : Fin 2, B c (i,false) ∧ B c (i,true) :=
    hcov (i,false) (i,true) ⟨rfl,by exact Bool.noConfusion⟩
  classical
  let f : Fin 3 → Fin 2 := fun i => Classical.choose (hc i)
  have hf (i : Fin 3) : B (f i) (i,false) := (Classical.choose_spec (hc i)).1
  have hinj : Function.Injective f := by
    intro i j hij
    by_contra hn
    have hp : (i,false) ≠ (j,false) := fun h => hn (congrArg Prod.fst h)
    have hj : B (f i) (j,false) := hij ▸ hf j
    have hbad := hcl (f i) (i,false) (j,false) hp (hf i) hj
    exact hn hbad.1
  have hcard := Fintype.card_le_of_injective f hinj
  simp at hcard

theorem fixedNo :
    ¬ ∃ H : SimpleGraph (Option (Fin 3 × Bool) ⊕ Fin 2),
      TriangleFree H ∧ IsRoot H (target (universalJoin matchingThree) (Fin 2)) := by
  intro h
  exact matching_three_not_cover_two
    ((ecc_iff_triangleFree_root matchingThree matching_no_isolates ⟨0,1,by decide⟩).mpr h)

#print axioms complete_graph_cover
#print axioms fixedYes
#print axioms matching_no_isolates
#print axioms matching_three_not_cover_two
#print axioms fixedNo

end ForcedBipartite
