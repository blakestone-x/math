import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Sum
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Nat.Log
import Mathlib.Data.Finset.Option
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

open Finset
namespace TreeCount
noncomputable section
variable {V : Type*}

/-- Nonempty connected vertex subsets, via the actual edge-cut criterion. -/
def CutConn (G : SimpleGraph V) (s : Finset V) : Prop :=
  s.Nonempty ∧ ∀ P : V → Prop,
    (∃ x ∈ s, P x) → (∃ y ∈ s, ¬ P y) →
    ∃ x ∈ s, ∃ y ∈ s, P x ∧ ¬ P y ∧ G.Adj x y

theorem cutConn_iff_connected (G : SimpleGraph V) (s : Finset V) :
    CutConn G s ↔ (G.induce (s : Set V)).Connected := by
  classical
  constructor
  · intro h
    obtain ⟨u₀,hu₀⟩ := h.1
    letI : Nonempty (s : Set V) := ⟨⟨u₀,hu₀⟩⟩
    refine ⟨?_⟩
    intro u v
    by_contra hn
    let P : V → Prop := fun x => ∃ hx : x ∈ s, (G.induce (s : Set V)).Reachable u ⟨x,hx⟩
    obtain ⟨x,hx,y,hy,hpx,hpy,hxy⟩ :=
      h.2 P ⟨u,u.prop,⟨u.prop,SimpleGraph.Reachable.rfl⟩⟩
        ⟨v,v.prop,by rintro ⟨hv,hv'⟩; exact hn hv'⟩
    obtain ⟨hx',hr⟩ := hpx
    exact hpy ⟨hy,hr.trans (SimpleGraph.Adj.reachable (G := G.induce (s : Set V)) hxy)⟩
  · intro h
    obtain ⟨u⟩ := h.nonempty
    refine ⟨⟨u,u.prop⟩,?_⟩
    intro P hx hy
    obtain ⟨x,hx,hpx⟩ := hx
    obtain ⟨y,hy,hpy⟩ := hy
    have hr := h.preconnected ⟨x,hx⟩ ⟨y,hy⟩
    obtain ⟨w⟩ := hr
    have aux {a b : (s : Set V)} (p : (G.induce (s : Set V)).Walk a b) :
        P a → ¬ P b → ∃ x ∈ s, ∃ y ∈ s, P x ∧ ¬ P y ∧ G.Adj x y := by
      induction p with
      | nil => tauto
      | @cons a b c hab p ih =>
        intro ha hc
        by_cases hb : P b
        · exact ih hb hc
        · exact ⟨a,a.prop,b,b.prop,ha,hb,hab⟩
    exact aux w hpx hpy

def addLeaf (G : SimpleGraph V) (r : V) : SimpleGraph (Option V) where
  Adj a b := match a,b with
    | some x,some y => G.Adj x y
    | none,some x => x=r
    | some x,none => x=r
    | none,none => False
  symm := by intro a b; cases a <;> cases b <;> simp [SimpleGraph.adj_comm]
  loopless := ⟨by intro a; cases a <;> simp⟩

theorem cutConn_singleton [DecidableEq V] (G : SimpleGraph V) (v : V) : CutConn G {v} := by
  constructor
  · simp
  · intro P hp hn
    simp at hp hn
    exact False.elim (hn hp)

def old (s : Finset V) : Finset (Option V) := s.map Function.Embedding.some

theorem addLeaf_old_iff (G : SimpleGraph V) (r : V) (s : Finset V) :
    CutConn (addLeaf G r) (old s) ↔ CutConn G s := by
  classical
  constructor
  · intro h
    refine ⟨by simpa [old] using h.1,?_⟩
    intro P hx hy
    let Q : Option V → Prop := fun x => x.elim False P
    obtain ⟨x,hx,hpx⟩ := hx
    obtain ⟨y,hy,hpy⟩ := hy
    obtain ⟨a,ha,b,hb,hpa,hpb,hab⟩ :=
      h.2 Q ⟨some x,by simp [old,hx],hpx⟩ ⟨some y,by simp [old,hy],hpy⟩
    cases a <;> cases b <;> simp [old] at ha hb
    exact ⟨_,ha,_,hb,hpa,hpb,hab⟩
  · intro h
    refine ⟨by simpa [old] using h.1,?_⟩
    intro Q hx hy
    obtain ⟨a,ha,hpa⟩ := hx
    obtain ⟨b,hb,hpb⟩ := hy
    cases a <;> cases b <;> simp [old] at ha hb
    obtain ⟨x,hx,y,hy,hpx,hpy,hxy⟩ :=
      h.2 (fun x => Q (some x)) ⟨_,ha,hpa⟩ ⟨_,hb,hpb⟩
    exact ⟨some x,by simp [old,hx],some y,by simp [old,hy],hpx,hpy,hxy⟩

theorem addLeaf_insert_iff (G : SimpleGraph V) (r : V) (s : Finset V) :
    CutConn (addLeaf G r) (s.insertNone) ↔ (s = ∅ ∨ (r ∈ s ∧ CutConn G s)) := by
  classical
  constructor
  · intro h
    by_cases he : s=∅
    · exact Or.inl he
    right
    obtain ⟨u,hu⟩ := nonempty_iff_ne_empty.mpr he
    have hr : r ∈ s := by
      obtain ⟨x,hx,y,hy,hpx,hpy,hxy⟩ :=
        h.2 (fun a => a=none) ⟨none,by simp,rfl⟩
          ⟨some u,by simp [hu],by simp⟩
      subst x
      cases y with
      | none => contradiction
      | some y =>
        have hyr : y=r := hxy
        simpa [hyr] using hy
    refine ⟨hr,⟨⟨u,hu⟩,?_⟩⟩
    intro P hp hn
    obtain ⟨a,ha,hpa⟩ := hp
    obtain ⟨b,hb,hpb⟩ := hn
    let Q : Option V → Prop := fun x => x.elim (P r) P
    obtain ⟨x,hx,y,hy,hqx,hqy,hxy⟩ :=
      h.2 Q ⟨some a,by simp [ha],hpa⟩ ⟨some b,by simp [hb],hpb⟩
    cases x <;> cases y
    · exact False.elim (hxy)
    · have h : _ = r := hxy
      subst h
      exact False.elim (hqy hqx)
    · have h : _ = r := hxy
      subst h
      exact False.elim (hqy hqx)
    · exact ⟨_,by simpa using hx,_,by simpa using hy,hqx,hqy,hxy⟩
  · rintro (rfl|⟨hr,h⟩)
    · simpa using cutConn_singleton (addLeaf G r) none
    · refine ⟨insertNone_nonempty,?_⟩
      intro Q hx hy
      obtain ⟨x,hx,hqx⟩ := hx
      obtain ⟨y,hy,hqy⟩ := hy
      by_cases hqr : Q (some r)
      · by_cases hqn : Q none
        · have hOldNeg : ∃ a ∈ s, ¬Q (some a) := by
            cases y with
            | none => contradiction
            | some y => exact ⟨y,by simpa using hy,hqy⟩
          obtain ⟨a,ha,b,hb,hpa,hpb,hab⟩ := h.2 (fun a => Q (some a))
            ⟨r,hr,hqr⟩ hOldNeg
          exact ⟨some a,by simp [ha],some b,by simp [hb],hpa,hpb,hab⟩
        · exact ⟨some r,by simp [hr],none,by simp,hqr,hqn,rfl⟩
      · by_cases hqn : Q none
        · exact ⟨none,by simp,some r,by simp [hr],hqn,hqr,rfl⟩
        · have hOldPos : ∃ a ∈ s, Q (some a) := by
            cases x with
            | none => contradiction
            | some x => exact ⟨x,by simpa using hx,hqx⟩
          obtain ⟨a,ha,b,hb,hpa,hpb,hab⟩ := h.2 (fun a => Q (some a))
            hOldPos ⟨r,hr,hqr⟩
          exact ⟨some a,by simp [ha],some b,by simp [hb],hpa,hpb,hab⟩

abbrev All (G : SimpleGraph V) := {s : Finset V // CutConn G s}
abbrev Root (G : SimpleGraph V) (r : V) := {s : Finset V // r ∈ s ∧ CutConn G s}

theorem old_none (s : Finset V) : none ∉ old s := by simp [old]
theorem old_some (s : Finset V) (r : V) : some r ∈ old s ↔ r ∈ s := by simp [old]

theorem old_erase [DecidableEq V] (s : Finset (Option V)) (hn : none ∉ s) :
    old s.eraseNone = s := by
  rw [old, map_some_eraseNone, erase_eq_of_notMem hn]

theorem insert_erase [DecidableEq V] (s : Finset (Option V)) (hn : none ∈ s) :
    s.eraseNone.insertNone = s := by
  rw [insertNone_eraseNone,insert_eq_of_mem hn]

def allLeafEquiv (G : SimpleGraph V) (r : V) : All (addLeaf G r) ≃
    All G ⊕ (Unit ⊕ Root G r) := by
  classical
  let forward : All (addLeaf G r) → All G ⊕ (Unit ⊕ Root G r) := fun s =>
    if hn : none ∈ s.val then
      if he : s.val.eraseNone = ∅ then Sum.inr (Sum.inl ())
      else
        Sum.inr (Sum.inr ⟨s.val.eraseNone,
          ((addLeaf_insert_iff G r _).mp (by rw [insert_erase _ hn]; exact s.prop)).resolve_left he⟩)
    else Sum.inl ⟨s.val.eraseNone,(addLeaf_old_iff G r _).mp (by rw [old_erase _ hn]; exact s.prop)⟩
  let backward : All G ⊕ (Unit ⊕ Root G r) → All (addLeaf G r) := fun s =>
    match s with
    | Sum.inl a => ⟨old a.val,(addLeaf_old_iff G r _).mpr a.prop⟩
    | Sum.inr (Sum.inl _) => ⟨{none}, cutConn_singleton _ _⟩
    | Sum.inr (Sum.inr a) => ⟨a.val.insertNone,(addLeaf_insert_iff G r _).mpr (Or.inr a.prop)⟩
  refine ⟨forward,backward,?_,?_⟩
  · intro s
    by_cases hn : none ∈ s.val
    · by_cases he : s.val.eraseNone = ∅
      · simp [forward,backward,hn,he]
        apply Subtype.ext
        have h := insert_erase s.val hn
        rw [he] at h
        simpa using h
      · simp [forward,backward,hn,he]
    · simp [forward,backward,hn]
      exact Subtype.ext (old_erase s.val hn)
  · intro a
    rcases a with a|(_|a)
    · simp [forward,backward,old]
    · simp [forward,backward]
    · have he : a.val ≠ ∅ := by
        intro he
        have h := a.prop.1
        rw [he] at h
        simp at h
      simp [forward,backward,he]

def rootNewEquiv (G : SimpleGraph V) (r : V) : Root (addLeaf G r) none ≃ Unit ⊕ Root G r := by
  classical
  let forward : Root (addLeaf G r) none → Unit ⊕ Root G r := fun s =>
    if he : s.val.eraseNone=∅ then Sum.inl ()
    else Sum.inr ⟨s.val.eraseNone,
      ((addLeaf_insert_iff G r _).mp (by rw [insert_erase _ s.prop.1]; exact s.prop.2)).resolve_left he⟩
  let backward : Unit ⊕ Root G r → Root (addLeaf G r) none := fun s =>
    match s with
    | Sum.inl _ => ⟨{none},by simp,cutConn_singleton _ _⟩
    | Sum.inr a => ⟨a.val.insertNone,by simp,(addLeaf_insert_iff G r _).mpr (Or.inr a.prop)⟩
  refine ⟨forward,backward,?_,?_⟩
  · intro s
    by_cases he : s.val.eraseNone=∅
    · simp [forward,backward,he]
      apply Subtype.ext
      have h := insert_erase s.val s.prop.1
      rw [he] at h
      simpa using h
    · simp [forward,backward,he]
      simp [s.prop.1]
  · intro a
    rcases a with _|a
    · simp [forward,backward]
    · have he : a.val ≠ ∅ := by
        intro he
        have h := a.prop.1
        rw [he] at h
        simp at h
      simp [forward,backward,he]

def rootOldEquiv (G : SimpleGraph V) (r : V) : Root (addLeaf G r) (some r) ≃
    Root G r ⊕ Root G r := by
  classical
  let forward : Root (addLeaf G r) (some r) → Root G r ⊕ Root G r := fun s =>
    if hn : none ∈ s.val then
      Sum.inr ⟨s.val.eraseNone,
        ((addLeaf_insert_iff G r _).mp (by rw [insert_erase _ hn]; exact s.prop.2)).resolve_left
          (by
            intro he
            have h : r ∈ s.val.eraseNone := by simpa using s.prop.1
            rw [he] at h
            simp at h)⟩
    else Sum.inl ⟨s.val.eraseNone,by simpa using s.prop.1,
      (addLeaf_old_iff G r _).mp (by rw [old_erase _ hn]; exact s.prop.2)⟩
  let backward : Root G r ⊕ Root G r → Root (addLeaf G r) (some r) := fun s =>
    match s with
    | Sum.inl a => ⟨old a.val,(old_some _ _).mpr a.prop.1,(addLeaf_old_iff G r _).mpr a.prop.2⟩
    | Sum.inr a => ⟨a.val.insertNone,by simpa using a.prop.1,(addLeaf_insert_iff G r _).mpr (Or.inr a.prop)⟩
  refine ⟨forward,backward,?_,?_⟩
  · intro s
    by_cases hn : none ∈ s.val
    · simp [forward,backward,hn]
    · simp [forward,backward,hn]
      exact Subtype.ext (old_erase s.val hn)
  · intro a
    rcases a with a|a
    · simp [forward,backward,old]
    · simp [forward,backward]

def totalCount (G : SimpleGraph V) : ℕ := Nat.card (All G)
def rootCount (G : SimpleGraph V) (r : V) : ℕ := Nat.card (Root G r)

theorem total_leaf [Finite V] (G : SimpleGraph V) (r : V) :
    totalCount (addLeaf G r) = totalCount G + rootCount G r + 1 := by
  unfold totalCount rootCount
  rw [Nat.card_congr (allLeafEquiv G r)]
  simp
  omega

theorem root_leaf [Finite V] (G : SimpleGraph V) (r : V) :
    rootCount (addLeaf G r) (some r) = 2*rootCount G r := by
  unfold rootCount
  rw [Nat.card_congr (rootOldEquiv G r),Nat.card_sum]
  omega

theorem root_new [Finite V] (G : SimpleGraph V) (r : V) :
    rootCount (addLeaf G r) none = rootCount G r + 1 := by
  unfold rootCount
  rw [Nat.card_congr (rootNewEquiv G r),Nat.card_sum]
  simp
  omega

theorem addLeaf_connected [Fintype V] (G : SimpleGraph V) (r : V) (h : G.Connected) :
    (addLeaf G r).Connected := by
  classical
  have huni : CutConn G univ := by
    rw [cutConn_iff_connected]
    rw [Finset.coe_univ]
    exact (G.induceUnivIso).connected_iff.mpr h
  have hc := (addLeaf_insert_iff G r (univ : Finset V)).2 (Or.inr ⟨mem_univ _,huni⟩)
  have hu : (univ : Finset V).insertNone = univ := by ext (_|a) <;> simp
  rw [hu,cutConn_iff_connected] at hc
  rw [Finset.coe_univ] at hc
  exact (SimpleGraph.induceUnivIso (addLeaf G r)).connected_iff.mp hc

theorem addLeaf_degree_none [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (r : V) [DecidableRel (addLeaf G r).Adj] :
    (addLeaf G r).degree none = 1 := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree]
  have he : (addLeaf G r).neighborFinset none = {some r} := by
    ext (_|a) <;> simp [SimpleGraph.mem_neighborFinset,addLeaf]
  simp [he]

theorem addLeaf_degree_some [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (r v : V) [DecidableRel (addLeaf G r).Adj] :
    (addLeaf G r).degree (some v) = G.degree v + if v=r then 1 else 0 := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree,← SimpleGraph.card_neighborFinset_eq_degree]
  by_cases hv : v=r
  · have he : (addLeaf G r).neighborFinset (some v) = (G.neighborFinset v).insertNone := by
      ext (_|a) <;> simp [SimpleGraph.mem_neighborFinset,addLeaf,hv]
    simp [he,hv]
  · have he : (addLeaf G r).neighborFinset (some v) = old (G.neighborFinset v) := by
      ext (_|a) <;> simp [SimpleGraph.mem_neighborFinset,addLeaf,hv,old]
    simp [he,hv,old]

theorem addLeaf_tree [Fintype V] (G : SimpleGraph V) (r : V) (h : G.IsTree) :
    (addLeaf G r).IsTree := by
  classical
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨addLeaf_connected G r h.connected,?_⟩
  have h₁ := G.sum_degrees_eq_twice_card_edges
  have h₂ := (addLeaf G r).sum_degrees_eq_twice_card_edges
  rw [Fintype.sum_option,addLeaf_degree_none] at h₂
  simp_rw [addLeaf_degree_some] at h₂
  rw [Finset.sum_add_distrib] at h₂
  have ht : G.edgeFinset.card+1 = Fintype.card V := h.card_edgeFinset
  simp at h₂
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,← SimpleGraph.edgeFinset_card,Fintype.card_option]
  omega

structure RootedTree where
  Vert : Type
  [finite : Fintype Vert]
  graph : SimpleGraph Vert
  root : Vert
  tree : graph.IsTree
attribute [instance] RootedTree.finite

def RootedTree.R (T : RootedTree) : ℕ := rootCount T.graph T.root
def RootedTree.U (T : RootedTree) : ℕ := totalCount T.graph
def RootedTree.n (T : RootedTree) : ℕ := Nat.card T.Vert

def base : RootedTree where
  Vert := Unit
  graph := ⊥
  root := ()
  tree := by
    rw [SimpleGraph.isTree_iff_connected_and_card]
    constructor
    · exact SimpleGraph.connected_bot_iff.mpr ⟨inferInstance,inferInstance⟩
    · simp

def leaf (T : RootedTree) : RootedTree where
  Vert := Option T.Vert
  graph := addLeaf T.graph T.root
  root := some T.root
  tree := addLeaf_tree _ _ T.tree

def newRoot (T : RootedTree) : RootedTree where
  Vert := Option T.Vert
  graph := addLeaf T.graph T.root
  root := none
  tree := addLeaf_tree _ _ T.tree

theorem leaf_counts (T : RootedTree) :
    (leaf T).R = 2*T.R ∧ (leaf T).U = T.U+T.R+1 ∧ (leaf T).n = T.n+1 := by
  exact ⟨root_leaf _ _,total_leaf _ _,by simp [RootedTree.n,leaf,Fintype.card_option]⟩

theorem newRoot_counts (T : RootedTree) :
    (newRoot T).R = T.R+1 ∧ (newRoot T).U = T.U+T.R+1 ∧ (newRoot T).n = T.n+1 := by
  exact ⟨root_new _ _,total_leaf _ _,by simp [RootedTree.n,newRoot,Fintype.card_option]⟩

theorem base_counts : base.R = 1 ∧ base.U = 1 ∧ base.n = 1 := by
  classical
  have hU : ∀ s : All base.graph, s.val = {()} := by
    intro s
    ext x
    cases x
    obtain ⟨u,hu⟩ := s.prop.1
    cases u
    exact iff_of_true hu (mem_singleton_self _)
  have hR : ∀ s : Root base.graph base.root, s.val = {()} := by
    intro s
    exact hU ⟨s.val,s.prop.2⟩
  let eU : All base.graph ≃ Unit :=
    { toFun := fun _ => (), invFun := fun _ => ⟨{()},cutConn_singleton _ _⟩
      left_inv := fun s => Subtype.ext (hU s).symm, right_inv := fun _ => rfl }
  let eR : Root base.graph base.root ≃ Unit :=
    { toFun := fun _ => (), invFun := fun _ => ⟨{()},by exact mem_singleton_self _,cutConn_singleton _ _⟩
      left_inv := fun s => Subtype.ext (hR s).symm, right_inv := fun _ => rfl }
  exact ⟨by rw [RootedTree.R,rootCount,Nat.card_congr eR]; simp,
    by rw [RootedTree.U,totalCount,Nat.card_congr eU]; simp,by simp [RootedTree.n,base]⟩

theorem rooted_binary_realization (r : ℕ) (hr : 0 < r) :
    ∃ T : RootedTree, T.R=r ∧ r ≤ T.U ∧ T.U ≤ 3*r ∧ T.n ≤ 1+2*Nat.log 2 r := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    by_cases h1 : r=1
    · subst r
      obtain ⟨hR,hU,hn⟩ := base_counts
      exact ⟨base,hR,by omega,by omega,by omega⟩
    · have hd : 0 < r/2 := by omega
      have hlt : r/2 < r := by omega
      obtain ⟨T,hR,hU,hu,hn⟩ := ih (r/2) hlt hd
      have hlog : Nat.log 2 r = Nat.log 2 (r/2)+1 := by
        have h := Nat.log_div_base 2 r
        have hpos := Nat.log_pos (by decide : 1 < 2) (by omega : 2 ≤ r)
        omega
      obtain ⟨hlR,hlU,hln⟩ := leaf_counts T
      by_cases he : r%2=0
      · exact ⟨leaf T,by omega,by omega,by omega,by omega⟩
      · obtain ⟨hnR,hnU,hnn⟩ := newRoot_counts (leaf T)
        exact ⟨newRoot (leaf T),by omega,by omega,by omega,by omega⟩

def growLeaves : ℕ → RootedTree → RootedTree
  | 0,T => T
  | n+1,T => leaf (growLeaves n T)

theorem growLeaves_counts (T : RootedTree) (L : ℕ) :
    (growLeaves L T).R = 2^L*T.R ∧
    (growLeaves L T).U + T.R = T.U+2^L*T.R+L ∧
    (growLeaves L T).n = T.n+L := by
  induction L with
  | zero => simp [growLeaves]
  | succ L ih =>
    obtain ⟨hR,hU,hn⟩ := ih
    obtain ⟨hR',hU',hn'⟩ := leaf_counts (growLeaves L T)
    simp only [growLeaves]
    rw [hR',hU',hn',hR,hn,pow_succ]
    constructor
    · ring
    constructor
    · rw [show 2^L*2*T.R = 2*(2^L*T.R) by ring]
      omega
    · omega

def component (T : RootedTree) (L : ℕ) : RootedTree := growLeaves L (newRoot T)

theorem component_counts (T : RootedTree) (L : ℕ) :
    (component T L).U = 2^L*(T.R+1)+T.U+L ∧
    (component T L).n = T.n+L+1 := by
  obtain ⟨hR,hU,hn⟩ := newRoot_counts T
  obtain ⟨_,hUc,hnc⟩ := growLeaves_counts (newRoot T) L
  unfold component
  rw [hR,hU] at hUc
  rw [hn] at hnc
  exact ⟨by omega,by omega⟩

variable {W : Type*}

theorem sum_cutConn_left (G : SimpleGraph V) (H : SimpleGraph W) (s : Finset V) :
    CutConn (G.sum H) (s.disjSum (∅ : Finset W)) ↔ CutConn G s := by
  constructor
  · intro h
    refine ⟨by simpa using h.1,?_⟩
    intro P hp hn
    obtain ⟨a,ha,hpa⟩ := hp
    obtain ⟨b,hb,hpb⟩ := hn
    obtain ⟨x,hx,y,hy,hqx,hqy,hxy⟩ := h.2 (Sum.elim P (fun _ => False))
      ⟨Sum.inl a,by simp [ha],hpa⟩ ⟨Sum.inl b,by simp [hb],hpb⟩
    cases x <;> cases y <;> simp at hx hy
    exact ⟨_,hx,_,hy,hqx,hqy,hxy⟩
  · intro h
    refine ⟨by simpa using h.1,?_⟩
    intro P hp hn
    obtain ⟨x,hx,hpx⟩ := hp
    obtain ⟨y,hy,hpy⟩ := hn
    cases x <;> cases y <;> simp at hx hy
    obtain ⟨a,ha,b,hb,hqa,hqb,hab⟩ := h.2 (fun v => P (Sum.inl v))
      ⟨_,hx,hpx⟩ ⟨_,hy,hpy⟩
    exact ⟨Sum.inl a,by simp [ha],Sum.inl b,by simp [hb],hqa,hqb,hab⟩

theorem sum_cutConn_right (G : SimpleGraph V) (H : SimpleGraph W) (s : Finset W) :
    CutConn (G.sum H) ((∅ : Finset V).disjSum s) ↔ CutConn H s := by
  constructor
  · intro h
    refine ⟨by simpa using h.1,?_⟩
    intro P hp hn
    obtain ⟨a,ha,hpa⟩ := hp
    obtain ⟨b,hb,hpb⟩ := hn
    obtain ⟨x,hx,y,hy,hqx,hqy,hxy⟩ := h.2 (Sum.elim (fun _ => False) P)
      ⟨Sum.inr a,by simp [ha],hpa⟩ ⟨Sum.inr b,by simp [hb],hpb⟩
    cases x <;> cases y <;> simp at hx hy
    exact ⟨_,hx,_,hy,hqx,hqy,hxy⟩
  · intro h
    refine ⟨by simpa using h.1,?_⟩
    intro P hp hn
    obtain ⟨x,hx,hpx⟩ := hp
    obtain ⟨y,hy,hpy⟩ := hn
    cases x <;> cases y <;> simp at hx hy
    obtain ⟨a,ha,b,hb,hqa,hqb,hab⟩ := h.2 (fun v => P (Sum.inr v))
      ⟨_,hx,hpx⟩ ⟨_,hy,hpy⟩
    exact ⟨Sum.inr a,by simp [ha],Sum.inr b,by simp [hb],hqa,hqb,hab⟩

theorem sum_one_side (G : SimpleGraph V) (H : SimpleGraph W)
    (s : All (G.sum H)) : s.val.toLeft=∅ ∨ s.val.toRight=∅ := by
  classical
  by_contra hn
  push Not at hn
  obtain ⟨a,ha⟩ := hn.1
  obtain ⟨b,hb⟩ := hn.2
  obtain ⟨x,hx,y,hy,hpx,hpy,hxy⟩ := s.prop.2 (Sum.elim (fun _ => True) (fun _ => False))
    ⟨Sum.inl a,by simpa using ha,trivial⟩ ⟨Sum.inr b,by simpa using hb,by simp⟩
  cases x <;> cases y <;> simp at hpx hpy hxy

def sumAllEquiv (G : SimpleGraph V) (H : SimpleGraph W) : All (G.sum H) ≃ All G ⊕ All H := by
  classical
  let F : All (G.sum H) → All G ⊕ All H := fun s =>
    if he : s.val.toRight=∅ then
      Sum.inl ⟨s.val.toLeft,(sum_cutConn_left G H _).mp (by
        have hh := Finset.toLeft_disjSum_toRight (u := s.val)
        rw [he] at hh
        rw [hh]
        exact s.prop)⟩
    else
      Sum.inr ⟨s.val.toRight,(sum_cutConn_right G H _).mp (by
        have hl := (sum_one_side G H s).resolve_right he
        have hh := Finset.toLeft_disjSum_toRight (u := s.val)
        rw [hl] at hh
        rw [hh]
        exact s.prop)⟩
  let B : All G ⊕ All H → All (G.sum H) := fun s => match s with
    | Sum.inl a => ⟨a.val.disjSum ∅,(sum_cutConn_left G H _).mpr a.prop⟩
    | Sum.inr b => ⟨(∅ : Finset V).disjSum b.val,(sum_cutConn_right G H _).mpr b.prop⟩
  refine ⟨F,B,?_,?_⟩
  · intro s
    by_cases he : s.val.toRight=∅
    · simp [F,B,he]
      apply Subtype.ext
      have hh := Finset.toLeft_disjSum_toRight (u := s.val)
      rw [he] at hh
      simpa using hh
    · simp [F,B,he]
      apply Subtype.ext
      have hh := Finset.toLeft_disjSum_toRight (u := s.val)
      rw [(sum_one_side G H s).resolve_right he] at hh
      simpa using hh
  · rintro (a|b)
    · simp only [F,B,Finset.toRight_disjSum,Finset.toLeft_disjSum,dif_pos trivial]
    · have hb := b.prop.1.ne_empty
      simp only [F,B,Finset.toRight_disjSum,Finset.toLeft_disjSum,dif_neg hb]

theorem total_sum [Finite V] [Finite W] (G : SimpleGraph V) (H : SimpleGraph W) :
    totalCount (G.sum H) = totalCount G+totalCount H := by
  unfold totalCount
  rw [Nat.card_congr (sumAllEquiv G H),Nat.card_sum]

/-- Source residual component with exact integer arithmetic and a geometric
decrease in binary logarithm. The estimate is intentionally slightly looser. -/
theorem residual_component (t : ℕ) (ht : 4096 ≤ t) :
    ∃ S : RootedTree, 0 < S.U ∧ S.U ≤ t ∧
      S.n ≤ 4*Nat.log 2 t ∧
      (t-S.U=0 ∨ 4*Nat.log 2 (t-S.U) ≤ 3*Nat.log 2 t) ∧ t-S.U<t := by
  let k := Nat.log 2 t
  let L := k/2
  let B := 2^L
  let q := (t-L)/(B+3)
  let r := q-1
  have hk : 12 ≤ k := Nat.le_log_of_pow_le (by decide : 1<2) (by norm_num; omega)
  have hL : 6 ≤ L := by dsimp [L]; omega
  have hB : 64 ≤ B := by
    dsimp [B]
    exact Nat.pow_le_pow_right (by decide : 0<2) hL
  have hLB : L ≤ B := by
    dsimp [B]
    exact Nat.lt_pow_self (by decide : 1<2) |>.le
  have hBsq : B*B ≤ t := by
    calc
      B*B = 2^(L+L) := by simp [B,pow_add]
      _ ≤ t := Nat.pow_le_of_le_log (by omega) (by dsimp [L,k]; omega)
  have hBup : t < 4*B*B := by
    have htup := Nat.lt_pow_succ_log_self (by decide : 1<2) t
    calc
      t < 2^(k+1) := htup
      _ ≤ 2^(L+L+2) := Nat.pow_le_pow_right (by decide : 0<2) (by dsimp [L]; omega)
      _ = 4*B*B := by simp [B,pow_add]; ring
  have hLle : L ≤ t := by nlinarith
  have hq2 : 2 ≤ q := by
    dsimp [q]
    apply (Nat.le_div_iff_mul_le (by omega : 0<B+3)).2
    have hh : 2*(B+3)+L ≤ t := by nlinarith
    omega
  have hr : 0 < r := by dsimp [r]; omega
  have hqr : r+1=q := by dsimp [r]; omega
  have hqmul : q*(B+3) ≤ t-L := Nat.div_mul_le_self _ _
  have hqle : q ≤ 4*B := by
    by_contra hn
    have hbad : 4*B*B ≤ t := calc
      _ ≤ q*B := Nat.mul_le_mul_right B (by omega)
      _ ≤ q*(B+3) := Nat.mul_le_mul_left q (by omega)
      _ ≤ t-L := hqmul
      _ ≤ t := Nat.sub_le _ _
    exact (not_le_of_gt hBup) hbad
  have hrt : r ≤ t := by
    have hdiv : q ≤ t-L := Nat.div_le_self _ _
    dsimp [r]
    omega
  obtain ⟨T,hR,hU,hu,hn⟩ := rooted_binary_realization r hr
  let S := component T L
  have hS : S.U = B*q+T.U+L := by
    change (component T L).U = _
    rw [(component_counts T L).1,hR,hqr]
  have hSn : S.n = T.n+L+1 := (component_counts T L).2
  have hSpos : 0 < S.U := by rw [hS]; nlinarith
  have hSle : S.U ≤ t := by
    rw [hS]
    have he : q*(B+3) = B*q+3*q := by ring
    rw [he] at hqmul
    omega
  have hrem : (t-L) % (B+3) < B+3 := Nat.mod_lt _ (by omega)
  have hmod := Nat.mod_add_div (t-L) (B+3)
  change (t-L) % (B+3)+(B+3)*q=t-L at hmod
  have hres : t-S.U < 16*B := by
    have he : (B+3)*q = B*q+3*q := by ring
    rw [he] at hmod
    omega
  have hlogr : Nat.log 2 r ≤ k := Nat.log_mono_right hrt
  have hsize : S.n ≤ 4*k := by rw [hSn]; dsimp [L]; omega
  refine ⟨S,hSpos,hSle,hsize,?_,by omega⟩
  by_cases hz : t-S.U=0
  · exact Or.inl hz
  · right
    have h16 : 16*B=2^(L+4) := by simp [B,pow_add]; ring
    rw [h16] at hres
    have hl := Nat.log_lt_of_lt_pow hz hres
    dsimp [L,k] at *
    omega

structure ForestGraph where
  Vert : Type
  [finite : Fintype Vert]
  graph : SimpleGraph Vert
attribute [instance] ForestGraph.finite

def forestGraph : List RootedTree → ForestGraph
  | [] => {Vert := Empty, graph := ⊥}
  | T::ts =>
    { Vert := T.Vert ⊕ (forestGraph ts).Vert
      graph := T.graph.sum (forestGraph ts).graph }

theorem empty_total : totalCount (⊥ : SimpleGraph Empty) = 0 := by
  unfold totalCount
  letI : IsEmpty (All (⊥ : SimpleGraph Empty)) := ⟨fun s => by
    obtain ⟨x,_⟩ := s.prop.1
    exact x.elim⟩
  simp

theorem forest_graph_count (ts : List RootedTree) :
    totalCount (forestGraph ts).graph = (ts.map RootedTree.U).sum := by
  induction ts with
  | nil => exact empty_total
  | cons T ts ih =>
    simp only [forestGraph,List.map_cons,List.sum_cons]
    rw [total_sum]
    exact congrArg (fun x => T.U+x) ih

theorem forest_graph_size (ts : List RootedTree) :
    Nat.card (forestGraph ts).Vert = (ts.map RootedTree.n).sum := by
  induction ts with
  | nil => simp [forestGraph]
  | cons T ts ih =>
    simp only [forestGraph,List.map_cons,List.sum_cons,Nat.card_sum]
    exact congrArg (fun x => T.n+x) ih

theorem isolated_forest (t : ℕ) :
    ((List.replicate t base).map RootedTree.U).sum=t ∧
    ((List.replicate t base).map RootedTree.n).sum=t := by
  obtain ⟨_,hU,hn⟩ := base_counts
  constructor <;> simp [List.map_replicate,hU,hn]

/-- Constructive all-integer realization, with the source square-root residual
replaced by a slightly looser exact binary-log budget. Every component is an actual tree. -/
theorem all_forest_realization (t : ℕ) :
    ∃ ts : List RootedTree, (ts.map RootedTree.U).sum=t ∧
      (ts.map RootedTree.n).sum ≤ 16*Nat.log 2 t+4095 := by
  induction t using Nat.strong_induction_on with
  | h t ih =>
    by_cases ht : t<4096
    · obtain ⟨hU,hn⟩ := isolated_forest t
      exact ⟨List.replicate t base,hU,by omega⟩
    · obtain ⟨S,hp,hle,hn,hlog,hr⟩ := residual_component t (by omega)
      obtain ⟨ts,hU,hn'⟩ := ih (t-S.U) hr
      refine ⟨S::ts,?_ ,?_⟩
      · simp only [List.map_cons,List.sum_cons]
        omega
      · simp only [List.map_cons,List.sum_cons]
        rcases hlog with hz|hz
        · rw [hz,Nat.log_zero_right] at hn'
          omega
        · omega

/-- Literal finite simple graph built by disjoint sums of verified tree components,
with every integer target and the logarithmic vertex bound. -/
theorem actual_forest_graph_realization (t : ℕ) :
    ∃ ts : List RootedTree, totalCount (forestGraph ts).graph=t ∧
      Nat.card (forestGraph ts).Vert ≤ 16*Nat.log 2 t+4095 := by
  obtain ⟨ts,hU,hn⟩ := all_forest_realization t
  exact ⟨ts,(forest_graph_count ts).trans hU,by rw [forest_graph_size]; exact hn⟩

theorem sum_walk_left_support (G : SimpleGraph V) (H : SimpleGraph W)
    {u v : V ⊕ W} (p : (G.sum H).Walk u v) (hu : u ∈ Set.range (@Sum.inl V W)) :
    ∀ x ∈ p.support, x ∈ Set.range (@Sum.inl V W) := by
  induction p with
  | nil => simpa using hu
  | @cons a b c hab p ih =>
    have hb : b ∈ Set.range (@Sum.inl V W) := by
      rcases hu with ⟨a,rfl⟩
      cases b with
      | inl b => exact ⟨b,rfl⟩
      | inr b => simp at hab
    intro x hx
    simp only [SimpleGraph.Walk.support_cons,List.mem_cons] at hx
    rcases hx with rfl|hx
    · exact hu
    · exact ih hb x hx

theorem sum_walk_right_support (G : SimpleGraph V) (H : SimpleGraph W)
    {u v : V ⊕ W} (p : (G.sum H).Walk u v) (hu : u ∈ Set.range (@Sum.inr V W)) :
    ∀ x ∈ p.support, x ∈ Set.range (@Sum.inr V W) := by
  induction p with
  | nil => simpa using hu
  | @cons a b c hab p ih =>
    have hb : b ∈ Set.range (@Sum.inr V W) := by
      rcases hu with ⟨a,rfl⟩
      cases b with
      | inr b => exact ⟨b,rfl⟩
      | inl b => simp at hab
    intro x hx
    simp only [SimpleGraph.Walk.support_cons,List.mem_cons] at hx
    rcases hx with rfl|hx
    · exact hu
    · exact ih hb x hx

theorem sum_acyclic (G : SimpleGraph V) (H : SimpleGraph W)
    (hG : G.IsAcyclic) (hH : H.IsAcyclic) : (G.sum H).IsAcyclic := by
  classical
  have hleft : ((G.sum H).induce (Set.range (@Sum.inl V W))).IsAcyclic := by
    let f : (G.sum H).induce (Set.range (@Sum.inl V W)) →g G :=
      { toFun := fun x => Classical.choose x.prop
        map_rel' := by
          intro a b hab
          have ha := Classical.choose_spec a.prop
          have hb := Classical.choose_spec b.prop
          change (G.sum H).Adj a.val b.val at hab
          rw [← ha,← hb] at hab
          exact hab }
    apply hG.comap f
    intro a b hab
    apply Subtype.ext
    exact (Classical.choose_spec a.prop).symm.trans
      ((congrArg Sum.inl hab).trans (Classical.choose_spec b.prop))
  have hright : ((G.sum H).induce (Set.range (@Sum.inr V W))).IsAcyclic := by
    let f : (G.sum H).induce (Set.range (@Sum.inr V W)) →g H :=
      { toFun := fun x => Classical.choose x.prop
        map_rel' := by
          intro a b hab
          have ha := Classical.choose_spec a.prop
          have hb := Classical.choose_spec b.prop
          change (G.sum H).Adj a.val b.val at hab
          rw [← ha,← hb] at hab
          exact hab }
    apply hH.comap f
    intro a b hab
    apply Subtype.ext
    exact (Classical.choose_spec a.prop).symm.trans
      ((congrArg Sum.inr hab).trans (Classical.choose_spec b.prop))
  intro v p hp
  cases v with
  | inl v =>
    have hsupport := sum_walk_left_support G H p ⟨v,rfl⟩
    let q := p.induce _ hsupport
    have hmap : q.map (SimpleGraph.Embedding.induce _).toHom = p := by simp [q]
    have hq : q.IsCycle := by
      apply (SimpleGraph.Walk.map_isCycle_iff_of_injective (f := (SimpleGraph.Embedding.induce _).toHom)
        (p := q) Subtype.val_injective).mp
      rwa [hmap]
    exact hleft q hq
  | inr v =>
    have hsupport := sum_walk_right_support G H p ⟨v,rfl⟩
    let q := p.induce _ hsupport
    have hmap : q.map (SimpleGraph.Embedding.induce _).toHom = p := by simp [q]
    have hq : q.IsCycle := by
      apply (SimpleGraph.Walk.map_isCycle_iff_of_injective (f := (SimpleGraph.Embedding.induce _).toHom)
        (p := q) Subtype.val_injective).mp
      rwa [hmap]
    exact hright q hq

theorem forest_graph_acyclic (ts : List RootedTree) : (forestGraph ts).graph.IsAcyclic := by
  induction ts with
  | nil => exact SimpleGraph.isAcyclic_bot
  | cons T ts ih => exact sum_acyclic T.graph _ T.tree.isAcyclic ih

theorem full_forest_graph_realization (t : ℕ) :
    ∃ ts : List RootedTree, (forestGraph ts).graph.IsAcyclic ∧
      totalCount (forestGraph ts).graph=t ∧
      Nat.card (forestGraph ts).Vert ≤ 16*Nat.log 2 t+4095 := by
  obtain ⟨ts,hU,hn⟩ := actual_forest_graph_realization t
  exact ⟨ts,forest_graph_acyclic ts,hU,hn⟩

theorem tree_subgraph_induced [Finite V] (G : SimpleGraph V) (hG : G.IsAcyclic)
    (H : G.Subgraph) (hH : H.coe.IsTree) : H.IsInduced := by
  classical
  letI := Fintype.ofFinite H.verts
  have hc : H.Connected := H.connected_iff'.mpr hH.connected
  have ht : (G.induce H.verts).IsTree := ⟨hc.induce_verts,hG.induce _⟩
  have hle : H.coe ≤ G.induce H.verts := fun a b hab => H.coe_adj_sub a b hab
  have hcard1 := hH.card_edgeFinset
  have hcard2 := ht.card_edgeFinset
  have he : H.coe.edgeFinset = (G.induce H.verts).edgeFinset :=
    Finset.eq_of_subset_of_card_le (SimpleGraph.edgeFinset_mono hle) (by omega)
  have hge : G.induce H.verts ≤ H.coe :=
    SimpleGraph.edgeFinset_subset_edgeFinset.mp (by rw [he])
  intro a ha b hb hab
  have hab' : (G.induce H.verts).Adj ⟨a,ha⟩ ⟨b,hb⟩ := hab
  exact hge hab'

abbrev TreeSubgraphs (G : SimpleGraph V) := {H : G.Subgraph // H.coe.IsTree}

def treeSubgraphEquiv [Finite V] (G : SimpleGraph V) (hG : G.IsAcyclic) :
    All G ≃ TreeSubgraphs G := by
  classical
  letI := Fintype.ofFinite V
  let F : All G → TreeSubgraphs G := fun s =>
    ⟨(⊤ : G.Subgraph).induce (s.val : Set V),
      ⟨((SimpleGraph.connected_induce_iff).mp ((cutConn_iff_connected G _).mp s.prop)).coe,
       hG.subgraph _⟩⟩
  let B : TreeSubgraphs G → All G := fun H =>
    ⟨H.val.verts.toFinset,
      (cutConn_iff_connected G _).mpr (by
        rw [Set.coe_toFinset]
        exact (H.val.connected_iff'.mpr H.prop.connected).induce_verts)⟩
  refine ⟨F,B,?_,?_⟩
  · intro s
    apply Subtype.ext
    simp [F,B,SimpleGraph.Subgraph.induce_verts]
  · intro H
    apply Subtype.ext
    change (⊤ : G.Subgraph).induce (H.val.verts.toFinset : Set V) = H.val
    rw [Set.coe_toFinset]
    exact (tree_subgraph_induced G hG H.val H.prop).induce_top_verts

theorem actual_tree_subgraph_count [Finite V] (G : SimpleGraph V) (hG : G.IsAcyclic) :
    totalCount G = Nat.card (TreeSubgraphs G) :=
  Nat.card_congr (treeSubgraphEquiv G hG)

theorem all_tree_subgraph_counts_logarithmic (t : ℕ) :
    ∃ ts : List RootedTree, (forestGraph ts).graph.IsAcyclic ∧
      Nat.card (TreeSubgraphs (forestGraph ts).graph)=t ∧
      Nat.card (forestGraph ts).Vert ≤ 16*Nat.log 2 t+4095 := by
  obtain ⟨ts,hacyc,hU,hn⟩ := full_forest_graph_realization t
  exact ⟨ts,hacyc,(actual_tree_subgraph_count _ hacyc).symm.trans hU,hn⟩

theorem total_count_upper [Finite V] (G : SimpleGraph V) :
    totalCount G < 2^(Nat.card V) := by
  classical
  letI : Fintype V := Fintype.ofFinite V
  letI : Fintype (All G) := Fintype.ofFinite _
  unfold totalCount
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,← Fintype.card_finset]
  apply Fintype.card_lt_of_injective_of_notMem (f := fun a : All G => a.val)
    Subtype.val_injective (b := (∅ : Finset V))
  rintro ⟨a,ha⟩
  exact a.prop.1.ne_empty ha

theorem tree_count_lower_log [Finite V] (G : SimpleGraph V) (hG : G.IsAcyclic) :
    Nat.log 2 (Nat.card (TreeSubgraphs G)+1) ≤ Nat.card V := by
  have h := total_count_upper G
  rw [actual_tree_subgraph_count G hG] at h
  have hp : Nat.card (TreeSubgraphs G)+1 < 2^(Nat.card V+1) := by
    rw [pow_succ]
    have hpos : 0 < 2^Nat.card V := by positivity
    omega
  exact Nat.le_of_lt_succ (Nat.log_lt_of_lt_pow (by omega) hp)

end
end TreeCount

#print axioms TreeCount.cutConn_iff_connected
#print axioms TreeCount.cutConn_singleton
#print axioms TreeCount.addLeaf_old_iff
#print axioms TreeCount.addLeaf_insert_iff
#print axioms TreeCount.old_none
#print axioms TreeCount.old_some
#print axioms TreeCount.old_erase
#print axioms TreeCount.insert_erase
#print axioms TreeCount.total_leaf
#print axioms TreeCount.root_leaf
#print axioms TreeCount.root_new
#print axioms TreeCount.addLeaf_connected
#print axioms TreeCount.addLeaf_degree_none
#print axioms TreeCount.addLeaf_degree_some
#print axioms TreeCount.addLeaf_tree
#print axioms TreeCount.leaf_counts
#print axioms TreeCount.newRoot_counts
#print axioms TreeCount.base_counts
#print axioms TreeCount.rooted_binary_realization
#print axioms TreeCount.growLeaves_counts
#print axioms TreeCount.component_counts
#print axioms TreeCount.sum_cutConn_left
#print axioms TreeCount.sum_cutConn_right
#print axioms TreeCount.sum_one_side
#print axioms TreeCount.total_sum
#print axioms TreeCount.residual_component
#print axioms TreeCount.empty_total
#print axioms TreeCount.forest_graph_count
#print axioms TreeCount.forest_graph_size
#print axioms TreeCount.isolated_forest
#print axioms TreeCount.all_forest_realization
#print axioms TreeCount.actual_forest_graph_realization
#print axioms TreeCount.sum_walk_left_support
#print axioms TreeCount.sum_walk_right_support
#print axioms TreeCount.sum_acyclic
#print axioms TreeCount.forest_graph_acyclic
#print axioms TreeCount.full_forest_graph_realization
#print axioms TreeCount.tree_subgraph_induced
#print axioms TreeCount.actual_tree_subgraph_count
#print axioms TreeCount.all_tree_subgraph_counts_logarithmic
#print axioms TreeCount.total_count_upper
#print axioms TreeCount.tree_count_lower_log
